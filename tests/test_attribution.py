import unittest
from types import SimpleNamespace

from tools.attribution import attribute_symbols, outer_scope, rodata_paths, source_stem
from tools.elf import STT_FUNC, Symbol


def function(name, value=0x100):
    return Symbol(name, value, 4, STT_FUNC | 16, 0, 1, ".dynsym")


def image(names, rodata=b""):
    section = SimpleNamespace(sh_offset=0, sh_size=len(rodata), sh_addr=0x1000)
    return SimpleNamespace(symbols=[function(name) for name in names], data=rodata,
                           section=lambda name: section if name == ".rodata" else None)


def labels(names, rodata=b""):
    return list(attribute_symbols(image(names, rodata)).values())


class AttributionTests(unittest.TestCase):
    def test_scope_and_embedded_path(self):
        path = rb"e:\HRP\GangstarRio\project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Vehicle.cpp"
        vehicle, hud = labels(["_ZN7Vehicle6UpdateEv", "_ZN14CJetpackingHud6UpdateEv"],
                              b"\0" + path + b"\0")
        self.assertEqual((vehicle.area, vehicle.source_file), ("vehicles", "Vehicle.cpp"))
        self.assertIn("candidate", vehicle.evidence)
        self.assertEqual((hud.area, hud.source_file), ("hud", ""))

    def test_paths_need_a_directory_and_a_source_suffix(self):
        elf = image([], b"\0Vehicle.cpp\0../sources/Game/Camera/Camera.h\0a/b.txt\0c\\d.cpp\0")
        self.assertEqual([path for _, path in rodata_paths(elf)],
                         ["../sources/Game/Camera/Camera.h", "c\\d.cpp"])
        self.assertEqual(rodata_paths(elf)[0][0], 0x1000 + 13)
        self.assertEqual(source_stem("c\\d.cpp"), "d")

    def test_library_scopes_keep_game_like_names_out_of_progress(self):
        result = labels(["_ZN6glitch3gui7Vehicle6UpdateEv", "_ZNSt6vectorI4ItemE3endEv",
                         "_ZN10TiXmlTextD1Ev", "_ZN4Json5ValueC1Ev", "_ZN3iap9StoreItemC1Ev"])
        self.assertEqual([r.area for r in result], ["libraries"] * 5)
        self.assertEqual([r.component for r in result],
                         ["glitch", "libstdc++", "tinyxml", "jsoncpp", "in-app-purchase"])

    def test_named_c_api_families(self):
        result = labels(["X509_NAME_get_text_by_NID", "png_handle_tIME", "Curl_ssl_set_engine_default",
                         "FT_New_Face", "jinit_huff_decoder", "__aeabi_f2uiz", "__cxa_throw"])
        self.assertEqual([r.component for r in result],
                         ["openssl", "libpng", "libcurl", "freetype", "libjpeg",
                          "compiler-runtime", "libstdc++"])

    def test_jni_entry_points_are_split_by_java_class(self):
        prefix = "Java_com_gameloft_android_ANMP_GloftG4HM_"
        result = labels([prefix + "GL2JNILib_step", prefix + "iab_InAppBilling_nativeSendData",
                         prefix + "installer_GDRMPolicy_setTime"])
        self.assertEqual([(r.area, r.component) for r in result],
                         [("app", ""), ("libraries", "in-app-purchase"), ("libraries", "installer")])

    def test_script_callbacks_and_data_records(self):
        result = labels(["_Z14NativeQuitGameRKN7gameswf12FunctionCallE",
                         "_ZN4Data12ActorSetPathC1Ev", "_ZN4Data9TrainPathC1Ev"])
        self.assertEqual([r.area for r in result], ["ui", "scripting", "world"])

    def test_game_helpers_are_separate_from_library_helpers(self):
        result = labels(["_ZN11CByteStream8ReadBoolERb", "_ZnwjiiPKci", "_ZdlPv", "uI64ToChar",
                         "_ZN4Data12AnimationSetaSERKS0_", "updatePrefs", "_Z24NVThreadGetCurrentJNIEnvv",
                         "_Z5fgetcPN3vox21StreamCursorInterfaceE", "_Z26get_stb_vorbis_struct_sizev"])
        self.assertEqual([(r.area, r.component) for r in result],
                         [("persistence", ""), ("core", ""), ("core", ""), ("app", ""), ("characters", ""),
                          ("libraries", "installer"), ("libraries", "glf"), ("libraries", "vox"),
                          ("libraries", "stb-vorbis")])

    def test_unrecognised_scope_stays_unassigned(self):
        self.assertEqual(labels(["_ZN12NoSuchEntity3FooEv"])[0].area, "unassigned")

    def test_scope_parser_handles_thunks_qualifiers_and_truncated_names(self):
        self.assertEqual(outer_scope("_ZNK7Vehicle3FooEv"), "Vehicle")
        self.assertEqual(outer_scope("_ZThn8_N7Vehicle3FooEv"), "Vehicle")
        self.assertEqual(outer_scope("_ZTv0_n24_N7Vehicle3FooEv"), "Vehicle")
        self.assertEqual(outer_scope("_ZThn16_ZN6glitch3Foo3barEv"), "glitch")
        self.assertEqual(outer_scope("_ZNSsC1Ev"), "std")
        self.assertIsNone(outer_scope("_ZN999Vehicle"))


if __name__ == "__main__":
    unittest.main()
