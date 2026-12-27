import contextlib
import io
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import __main__ as cli
from tools.bytematch import demangled_names, export, game_objects, group_units, unit_reports
from tools.project import CONFIG, ROOT


class ReportingTests(unittest.TestCase):
    def test_probe_report_excludes_library_matches_from_game_progress(self):
        evidence = json.loads((ROOT / "config/android-arm-evidence.json").read_text())
        records = {"probe": {"png_access_version_number": {
            "origin": "libraries", "section": ".text", "size": 8, "sha256": "0" * 64}}}
        config = {**CONFIG, "units": {"probe": {"source": "tests/probes/libpng.c", "symbols": {
            "png_access_version_number": {"address": "0x8633a0", "kind": "code"}}}}}
        probes = 1
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            with (patch("tools.bytematch.CONFIG", config),
                  contextlib.redirect_stdout(io.StringIO())):
                export(evidence["inventory"], records, out)
            progress = json.loads((out / "progress.json").read_text())
            report = json.loads((out / "report.json").read_text())
            self.assertEqual(progress["scope"], "gameloft_game_only")
            self.assertEqual(progress["verified_probe_functions"], probes)
            self.assertNotIn("decompiled_functions", progress)
            self.assertEqual(progress["linked_code_bytes"], 0)
            self.assertEqual(progress["linked_data_bytes"], 0)
            self.assertEqual(report["measures"]["matched_functions"], 0)
            self.assertEqual(report["measures"]["complete_code"], 0)
            for measures in ([unit["measures"] for unit in report["units"]],
                             [category["measures"] for category in report["categories"]]):
                for key in ("total_code", "total_data", "total_functions", "total_units"):
                    self.assertEqual(sum(item[key] for item in measures), report["measures"][key])

    @staticmethod
    def function(address, name, source="", area="ai"):
        return {"address": address, "size": 8, "area": area, "name": name, "source": source}

    def test_units_use_reconstructed_source_then_retail_file_then_class(self):
        functions = [
            self.function(0x10, "_ZN3Foo3oneEv"), self.function(0x20, "_ZN3Foo3twoEv"),
            self.function(0x30, "_ZN3Bar3oneEv", "Bar.cpp"), self.function(0x40, "helper"),
            self.function(0x50, "_ZN3Foo5otherEv", area="ui"),
        ]
        verified = {"code": {(0x10, 8): ("_ZN3Foo3oneEv", "src/game/ai/Foo.cpp")}, "data": {}}
        groups = group_units(functions, [], verified)
        self.assertEqual({name: len(group["functions"]) for name, group in groups.items()},
                         {"ai/Foo.cpp": 2, "ai/Bar.cpp": 1, "ai/<no-class>": 1, "ui/Foo": 1})
        with patch("tools.bytematch.shutil.which", return_value=None):
            reports = {unit["name"]: unit for unit in unit_reports(groups)}
        self.assertEqual(reports["ai/Foo.cpp"]["metadata"]["source_path"], "src/game/ai/Foo.cpp")
        self.assertEqual(reports["ai/Foo.cpp"]["measures"]["matched_code_percent"], 50)
        self.assertEqual([row["fuzzy_match_percent"] for row in reports["ai/Foo.cpp"]["functions"]], [100, 0])
        self.assertNotIn("source_path", reports["ai/Bar.cpp"]["metadata"])

    def test_verified_symbols_must_be_catalogued(self):
        verified = {"code": {(0x10, 8): ("missing", "src/game/ai/Foo.cpp")}, "data": {}}
        with self.assertRaisesRegex(ValueError, "missing from the game catalogue"):
            group_units([], [], verified)

    def test_overlapping_objects_count_shared_bytes_once(self):
        def row(value, size, area="ai"):
            return {"type": "1", "size": str(size), "value": hex(value), "section": ".data",
                    "area": area, "name": "object", "source_file": ""}
        objects = game_objects([row(0x10, 8), row(0x10, 8), row(0x14, 8), row(0x20, 4, "libraries")])
        self.assertEqual([(item["address"], item["size"]) for item in objects], [(0x10, 8), (0x14, 4)])

    def test_names_stay_mangled_without_a_demangler(self):
        with patch("tools.bytematch.shutil.which", return_value=None):
            self.assertEqual(demangled_names(["_Z1fv"]), {"_Z1fv": "_Z1fv"})

    def test_failed_ci_removes_stale_reports(self):
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            for name in ("report.json", "progress.json"):
                (out / name).write_text("{}")
            with (patch.object(cli, "BUILD", out),
                  patch.object(cli, "verify", side_effect=ValueError("probe mismatch")),
                  patch("sys.argv", ["tools", "ci"]),
                  contextlib.redirect_stderr(io.StringIO())):
                self.assertEqual(cli.main(), 1)
            self.assertFalse((out / "report.json").exists())
            self.assertFalse((out / "progress.json").exists())

    def test_mismatched_evidence_does_not_publish_report(self):
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            with (patch.object(cli, "BUILD", out),
                  patch.object(cli, "load_retail"),
                  patch.object(cli, "inventory", return_value={}),
                  patch.object(cli, "split_sections"),
                  patch.object(cli, "retail_records", return_value={}),
                  patch.object(cli, "prepare_targets"),
                  patch.object(cli, "verify") as verify,
                  patch.object(cli, "export") as publish,
                  patch("sys.argv", ["tools", "build"]),
                  contextlib.redirect_stderr(io.StringIO())):
                self.assertEqual(cli.main(), 1)
            verify.assert_not_called()
            publish.assert_not_called()


if __name__ == "__main__":
    unittest.main()
