import struct
import unittest
from types import SimpleNamespace

from tools.elf import ET_REL, SHT_REL, Section, Symbol
from tools.project import digest, relocation_sites
from tools.relocate import (
    ABS32, BASE_PREL, GOT_BREL, GOT_PREL, GOT_SYMBOL, REL32, RELATIVE, Extent, Retail, apply,
    branch, check_locals, link_script, relocated, resolve, resolved_view,
)

GOT = 0x9000


def compiled_object(kind=27, symbol=2, code=struct.pack("<II", 0xEBFFFFFE, 0), text=b"hi\0"):
    """An object with one function, one undefined symbol, one string and one relocation."""
    data = code + text + b"\0" * (4 - len(text) % 4) + struct.pack("<II", 0, symbol << 8 | kind)
    strings, table = len(code), len(data) - 8

    def section(index, name, sh_type, flags, offset, size, link=0, info=0, entsize=0):
        return Section(index, name, sh_type, flags, 0, offset, size, link, info, 4, entsize)

    sections = [
        section(0, "", 0, 0, 0, 0),
        section(1, ".text.caller", 1, 6, 0, len(code)),
        section(2, ".rodata.str1.4", 1, 0x32, strings, len(text), entsize=1),
        section(3, ".rel.text.caller", SHT_REL, 0, table, 8, 4, 1, 8),
        section(4, ".symtab", 2, 0, 0, 64, entsize=16),
    ]
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("caller", 0, len(code), 0x12, 0, 1),
               Symbol("callee", 0, 0, 0x10, 0, 0), Symbol(".LC0", 0, 0, 0, 0, 2)]
    return SimpleNamespace(e_type=ET_REL, data=data, sections=sections, symbols=symbols)


class FakeRetail:
    """A retail index with text at 0x1000 and strings at 0x2000."""

    def __init__(self, code, strings=b"xhi\0"):
        self.got = GOT
        self.defined = {"callee": SimpleNamespace(is_func=True, st_value=0x1100)}
        self.imports, self.plt = {"imported"}, {}
        self.slots, self.import_slots, self.dynamic = {}, {}, {}
        sections = [
            Section(0, ".text", 1, 6, 0x1000, 0, len(code), 0, 0, 4, 0),
            Section(1, ".rodata", 1, 2, 0x2000, len(code), len(strings), 0, 0, 4, 0),
        ]
        self.elf = SimpleNamespace(
            data=code + strings,
            section_for_address=lambda value: next((s for s in sections if s.contains(value)), None))
        self.starts, self.ends = [0x1000], [0x1008]

    overlaps_named = Retail.overlaps_named
    dynamic_words = Retail.dynamic_words


EXTENTS = [Extent("caller", 1, 0, 8, 0x1000)]


class FormulaTests(unittest.TestCase):
    def test_branches_keep_condition_and_reject_unencodable_targets(self):
        self.assertEqual(branch(0xEBFFFFFE, 0x1000, 0x1100, "f"), 0xEB00003E)
        self.assertEqual(branch(0x0AFFFFFE, 0x1000, 0x1000, "f"), 0x0AFFFFFE)
        for word, target, message in ((0xEBFFFFFE, 0x1101, "Thumb"), (0xEBFFFFFE, 0x1102, "misaligned"),
                                      (0xEBFFFFFE, 0x4000000, "out of range")):
            with self.assertRaisesRegex(ValueError, message):
                branch(word, 0x1000, target, "f")

    def test_got_and_data_words(self):
        local = {"kind": "object", "address": "0x5000", "got": "0x9010"}
        imported = {"kind": "import", "got": "0x9014"}
        self.assertEqual(apply(GOT_BREL, 0, 0x1000, "x", local, GOT, "f"), (0x10, None))
        self.assertEqual(apply(GOT_PREL, 4, 0x1000, "x", imported, GOT, "f"), (0x8018, None))
        self.assertEqual(apply(REL32, 4, 0x1000, "x", local, GOT, "f"), (0x4004, None))
        self.assertEqual(apply(BASE_PREL, 4, 0x1000, GOT_SYMBOL, {}, GOT, "f"), (0x8004, None))
        self.assertEqual(apply(ABS32, 4, 0x1000, "x", local, GOT, "f"), (0x5004, "relative"))
        self.assertEqual(apply(ABS32, 8, 0x1000, "x", imported, GOT, "f"), (8, "x"))
        with self.assertRaisesRegex(ValueError, "no retail address"):
            apply(REL32, 0, 0x1000, "x", imported, GOT, "f")
        with self.assertRaisesRegex(ValueError, "no retail plt"):
            apply(27, 0xEBFFFFFE, 0x1000, "x", imported, GOT, "f")


class ResolveTests(unittest.TestCase):
    def test_call_uses_the_named_retail_function(self):
        compiled = compiled_object()
        bindings, _ = resolve(FakeRetail(bytes(8)), compiled, EXTENTS, {})
        self.assertEqual(bindings, {"callee": {"kind": "function", "address": "0x1100"}})
        data, dynamic = relocated(compiled, compiled.symbols, {1: self.sites(compiled)}, EXTENTS[0], bindings, GOT)
        self.assertEqual((data, dynamic), (struct.pack("<II", 0xEB00003E, 0), {}))

    @staticmethod
    def sites(compiled):
        return relocation_sites(compiled)[1]

    def test_string_needs_a_declared_address_with_equal_contents(self):
        compiled = compiled_object(kind=REL32, symbol=3, code=bytes(8))
        retail = FakeRetail(struct.pack("<II", 0x1001, 0))
        with self.assertRaisesRegex(ValueError, "undeclared local targets: .LC0"):
            resolve(retail, compiled, EXTENTS, {})
        bindings, used = resolve(retail, compiled, EXTENTS, {}, suggest=True)
        self.assertEqual(used, {".LC0": "0x2001"})
        self.assertEqual(bindings[".LC0"], {"kind": "local", "address": "0x2001", "size": 3,
                                             "sha256": digest(b"hi\0")})
        check_locals(compiled, EXTENTS, bindings, GOT)
        with self.assertRaisesRegex(ValueError, "contents differ from retail"):
            resolve(FakeRetail(bytes(8), b"xho\0"), compiled, EXTENTS, used)
        with self.assertRaisesRegex(ValueError, "unused locals: other"):
            resolve(retail, compiled, EXTENTS, {**used, "other": "0x2000"})
        changed = compiled_object(kind=REL32, symbol=3, code=bytes(8), text=b"ho\0")
        with self.assertRaisesRegex(ValueError, "differ from the recorded"):
            check_locals(changed, EXTENTS, bindings, GOT)

    def test_undeclared_names_cannot_borrow_a_named_symbol(self):
        compiled = compiled_object()
        retail = FakeRetail(bytes(8))
        retail.defined = {}
        with self.assertRaisesRegex(ValueError, "undeclared local targets: callee"):
            resolve(retail, compiled, EXTENTS, {})
        with self.assertRaisesRegex(ValueError, "inside a named retail symbol"):
            resolve(retail, compiled, EXTENTS, {"callee": "0x1004"})

    def test_recorded_bindings_must_cover_the_object_exactly(self):
        compiled = compiled_object()
        binding = {"callee": {"kind": "function", "address": "0x1100"}}
        check_locals(compiled, EXTENTS, binding, GOT)
        with self.assertRaisesRegex(ValueError, "no recorded binding for callee"):
            check_locals(compiled, EXTENTS, {}, GOT)
        with self.assertRaisesRegex(ValueError, "not used: other"):
            check_locals(compiled, EXTENTS, {**binding, "other": binding["callee"]}, GOT)

    def test_functions_sharing_a_section_need_one_retail_base(self):
        # GCC puts an inline virtual function 8 bytes after its thunk.
        compiled = compiled_object(kind=27, code=struct.pack("<III", 0xE2400008, 0xEAFFFFFF, 0xE12FFF1E))
        compiled.data = compiled.data[:-8] + bytes(8)
        compiled.sections[3] = compiled.sections[4]
        thunk, function = Extent("thunk", 1, 0, 8, 0x1000), Extent("function", 1, 8, 4, 0x1008)
        self.assertIn(".text.caller 0x1000", link_script(compiled, [thunk, function], {}, GOT))
        moved = Extent("function", 1, 8, 4, 0x1010)
        with self.assertRaisesRegex(ValueError, "two retail addresses"):
            link_script(compiled, [thunk, moved], {}, GOT)

    def test_unsupported_relocations_fail(self):
        with self.assertRaisesRegex(ValueError, "type 10 is unsupported"):
            resolve(FakeRetail(bytes(8)), compiled_object(kind=10), EXTENTS, {})
        with self.assertRaisesRegex(ValueError, "absolute address in code"):
            resolve(FakeRetail(bytes(8)), compiled_object(kind=ABS32), EXTENTS, {})

    def test_view_holds_resolved_bytes_and_no_active_relocation(self):
        compiled = compiled_object()
        view = resolved_view(compiled, EXTENTS, {"caller": b"resolved"})
        self.assertEqual(view[:8], b"resolved")
        self.assertEqual(struct.unpack("<II", view[-8:]), (0, 2 << 8))


    def test_string_table_words_name_pool_entries_by_offset(self):
        compiled = compiled_object(kind=ABS32, symbol=3, code=struct.pack("<II", 1, 0), text=b"xhi\0")
        compiled.symbols[3].st_info = 3
        compiled.sections[1].sh_flags = 3
        extent = [Extent("table", 1, 0, 8, 0x3000)]
        bindings = {".rodata.str1.4+0x1": {"kind": "local", "address": "0x2001", "size": 3,
                                          "sha256": digest(b"hi\0")}}
        check_locals(compiled, extent, bindings, GOT)
        sites = {1: self.sites(compiled)}
        self.assertEqual(relocated(compiled, compiled.symbols, sites, extent[0], bindings, GOT),
                         (struct.pack("<II", 0x2001, 0), {"0": "relative"}))


class DynamicTests(unittest.TestCase):
    def test_words_are_described_and_partial_overlap_fails(self):
        retail = FakeRetail(bytes(8))
        retail.dynamic = {0x2000: (RELATIVE, None), 0x2004: (ABS32, "imported")}
        self.assertEqual(retail.dynamic_words(0x2000, 8), {"0": "relative", "4": "imported"})
        with self.assertRaisesRegex(ValueError, "unsupported retail relocation"):
            retail.dynamic_words(0x2002, 6)


if __name__ == "__main__":
    unittest.main()
