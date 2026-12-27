"""Resolve the relocations of a compiled unit to retail addresses.

GNU ld cannot rebuild the retail GOT from one unit, so relocated bytes are
computed here with the ARM ELF formulas and compared with retail. Every value
comes from the identity of the referenced symbol, never from the retail bytes
being checked:

- a name in the retail .dynsym supplies its address, PLT entry or GOT slot;
- an unnamed target (string, static object, static function) needs an address
  in the unit's "locals", and its own contents must equal retail there.

check_linked() then confirms the formulas against a real GNU ld link.
"""

import struct
from bisect import bisect_right
from dataclasses import dataclass

from .project import address, digest, relocation_sites, relocations, symbol_table

ABS32, REL32, GOTOFF32, BASE_PREL, GOT_BREL, GOT_PREL = 2, 3, 24, 25, 26, 96
BRANCHES = {1, 27, 28, 29}  # PC24, PLT32, CALL, JUMP24
GOT_SITES = {GOT_BREL, GOT_PREL}
SUPPORTED = BRANCHES | GOT_SITES | {ABS32, REL32, GOTOFF32, BASE_PREL}
GLOB_DAT, JUMP_SLOT, RELATIVE = 21, 22, 23
STT_SECTION = 3
SHF_MERGE, SHF_STRINGS = 0x10, 0x20
GOT_SYMBOL = "_GLOBAL_OFFSET_TABLE_"


def signed(value, bits):
    return (value & ((1 << bits) - 1)) - ((value >> (bits - 1) & 1) << bits)


def word_at(data, offset):
    return struct.unpack_from("<I", data, offset)[0]


def read_memory(elf, start, size):
    """Read file-backed bytes, or None for a range held entirely in .bss."""
    section = elf.section_for_address(start)
    if section is None or start + size > section.sh_addr + section.sh_size:
        raise ValueError(f"0x{start:x}: {size} bytes are not inside one retail section")
    if section.is_nobits:
        return None
    offset = section.file_offset(start)
    return elf.data[offset:offset + size]


class Retail:
    """Index the retail image by the identities a compiled object can refer to."""

    def __init__(self, elf):
        self.elf = elf
        symbols = symbol_table(elf)
        self.defined = {s.name: s for s in symbols
                        if s.name and not s.is_undefined and (s.is_func or s.is_object)}
        self.imports = {s.name for s in symbols if s.name and s.is_undefined}
        self.got = elf.section(".got").sh_addr
        self.dynamic = {}
        self.slots, import_slots, jump_slots = {}, {}, {}
        for entry in relocations(elf):
            name = symbols[entry.symbol_index].name if entry.symbol_index else None
            self.dynamic[entry.location] = (entry.type_id, name)
            if elf.section_for_address(entry.location).name != ".got":
                continue
            if entry.type_id == RELATIVE:
                value = word_at(read_memory(elf, entry.location, 4), 0)
                self.slots.setdefault(value, []).append(entry.location)
            elif entry.type_id == GLOB_DAT:
                import_slots.setdefault(name, []).append(entry.location)
            elif entry.type_id == JUMP_SLOT:
                jump_slots[entry.location] = name
        self.import_slots = import_slots
        self.plt = self._plt(jump_slots)
        spans = sorted({(address(s), address(s) + s.st_size) for s in self.defined.values() if s.st_size})
        self.starts = [start for start, _ in spans]
        self.ends = []
        for _, end in spans:
            self.ends.append(max(end, self.ends[-1] if self.ends else 0))

    def _plt(self, jump_slots):
        section = self.elf.section(".plt")
        data = read_memory(self.elf, section.sh_addr, section.sh_size)
        entries = {}
        for offset in range(0, len(data) - 11, 4):
            first, second, third = struct.unpack_from("<III", data, offset)
            # add ip, pc, #imm; add ip, ip, #imm; ldr pc, [ip, #imm]!
            if (first & 0xFFFFF000, second & 0xFFFFF000, third & 0xFFFFF000) != (
                    0xE28FC000, 0xE28CC000, 0xE5BCF000):
                continue
            slot = section.sh_addr + offset + 8 + (third & 0xFFF)
            for word in (first, second):
                rotation = (word >> 8 & 15) * 2
                value = word & 255
                slot += (value >> rotation | value << (32 - rotation)) & 0xFFFFFFFF
            name = jump_slots.get(slot & 0xFFFFFFFF)
            if name is None or name in entries:
                raise ValueError(f"PLT entry 0x{section.sh_addr + offset:x} has no unique import")
            entries[name] = section.sh_addr + offset
        if set(entries) != set(jump_slots.values()):
            raise ValueError("retail PLT does not cover every jump slot")
        return entries

    def overlaps_named(self, start, end):
        index = bisect_right(self.starts, end - 1) - 1
        return index >= 0 and self.ends[index] > start

    def dynamic_words(self, start, size):
        """Describe the dynamic relocations that overlap a retail range."""
        found = {}
        for location in range(start - 3, start + size):
            if location in self.dynamic:
                kind, name = self.dynamic[location]
                if location % 4 or location < start or location + 4 > start + size or kind not in (ABS32, RELATIVE):
                    raise ValueError(f"0x{location:x}: unsupported retail relocation type {kind}")
                found[str(location - start)] = name or "relative"
        return found


@dataclass(frozen=True)
class Extent:
    """A piece of the compiled object and the retail address it belongs at."""

    label: str
    section: int
    offset: int
    size: int
    address: int


@dataclass(frozen=True)
class Target:
    key: str
    section: int      # zero when the object does not define the symbol
    value: int
    size: int
    local: bool
    function: bool
    mergeable: bool
    by_offset: bool   # the relocated word itself holds the target's section offset


def target_of(compiled, symbols, site):
    symbol = symbols[site.symbol_index]
    if symbol.name.startswith(".LTHUNK"):
        # GCC names a thunk's target by a local alias of the real function.
        symbol = next((s for s in symbols if s.is_func and s.st_bind
                       and (s.st_shndx, s.st_value) == (symbol.st_shndx, symbol.st_value)), symbol)
    section = compiled.sections[symbol.st_shndx] if 0 < symbol.st_shndx < len(compiled.sections) else None
    if section is None:
        if not symbol.is_undefined:
            raise ValueError(f"{symbol.name}: common and absolute symbols are unsupported; use -fno-common")
        return Target(symbol.name, 0, 0, 0, False, False, False, False)
    is_section = symbol.st_type == STT_SECTION
    value = address(symbol)
    mergeable = bool(section.sh_flags & SHF_MERGE)
    key = section.name if is_section else symbol.name
    if mergeable and is_section:
        # A pointer table names pool entries by section offset; ld moves each one alone.
        if site.type_id != ABS32:
            raise ValueError(f"{key}: section reference to merged constants in code is unsupported")
        value = word_at(compiled.data, compiled.sections[site.target_section].sh_offset + site.location)
        if value >= section.sh_size:
            raise ValueError(f"{key}: pointer outside merged constants")
        key += f"+0x{value:x}"
    size = symbol.st_size or section.sh_size - value
    if mergeable and section.sh_flags & SHF_STRINGS:
        if section.sh_entsize != 1:
            raise ValueError(f"{symbol.name}: wide merged strings are unsupported")
        start = section.sh_offset + value
        size = compiled.data.index(b"\0", start, section.sh_offset + section.sh_size) + 1 - start
    elif mergeable:
        size = section.sh_entsize
    elif not symbol.st_size and value:
        raise ValueError(f"{symbol.name}: unsized symbol inside {section.name}")
    return Target(key, symbol.st_shndx, value, size,
                  symbol.st_bind == 0, symbol.is_func, mergeable, mergeable and is_section)


def sites_in(compiled, sites, extent):
    section = compiled.sections[extent.section]
    if section.is_nobits:
        return
    for site in sites.get(extent.section, ()):
        if extent.offset - 3 <= site.location < extent.offset + extent.size:
            where = f"{extent.label}+0x{site.location - extent.offset:x}"
            if site.type_id not in SUPPORTED:
                raise ValueError(f"{where}: ARM relocation type {site.type_id} is unsupported")
            if site.addend is not None:
                raise ValueError(f"{where}: explicit addends are unsupported")
            if site.type_id == ABS32 and section.is_exec:
                raise ValueError(f"{where}: absolute address in code; compile with -fPIC")
            if site.location < extent.offset or site.location + 4 > extent.offset + extent.size:
                raise ValueError(f"{where}: relocation crosses the symbol boundary")
            yield site


def branch(word, place, destination, where):
    """Encode an ARM branch; retail has no direct branch from ARM to Thumb code."""
    if destination & 1:
        raise ValueError(f"{where}: branches to Thumb code are unsupported")
    offset = destination + (signed(word, 24) << 2) - place
    if not -(1 << 25) <= offset < 1 << 25:
        raise ValueError(f"{where}: branch target out of range")
    if offset & 3:
        raise ValueError(f"{where}: misaligned ARM branch target")
    return word & 0xFF000000 | offset >> 2 & 0xFFFFFF


def apply(kind, word, place, key, binding, got, where):
    """Return the relocated word and, in data, the dynamic relocation it needs."""
    def need(field):
        if field not in binding:
            raise ValueError(f"{where}: {key} has no retail {field}")
        return int(binding[field], 0)

    if kind == BASE_PREL:
        if key != GOT_SYMBOL:
            raise ValueError(f"{where}: unexpected GOT base symbol {key}")
        return (word + got - place) & 0xFFFFFFFF, None
    if key == GOT_SYMBOL:
        raise ValueError(f"{where}: unexpected reference to {key}")
    if kind in BRANCHES:
        return branch(word, place, need("plt" if binding["kind"] == "import" else "address"), where), None
    if kind == GOT_BREL:
        return (word + need("got") - got) & 0xFFFFFFFF, None
    if kind == GOT_PREL:
        return (word + need("got") - place) & 0xFFFFFFFF, None
    if kind == ABS32:
        if binding["kind"] == "import":
            return word, key
        return (word + need("address")) & 0xFFFFFFFF, "relative"
    return (word + need("address") - (place if kind == REL32 else got)) & 0xFFFFFFFF, None


def relocated(compiled, symbols, sites, extent, bindings, got):
    """Return an extent's bytes at its retail address and its dynamic relocations."""
    section = compiled.sections[extent.section]
    if section.is_nobits:
        return None, {}
    start = section.sh_offset + extent.offset
    data = bytearray(compiled.data[start:start + extent.size])
    dynamic = {}
    for site in sites_in(compiled, sites, extent):
        offset = site.location - extent.offset
        where = f"{extent.label}+0x{offset:x}"
        target = target_of(compiled, symbols, site)
        key = target.key
        if key != GOT_SYMBOL and key not in bindings:
            raise ValueError(f"{where}: no recorded binding for {key}")
        original = 0 if target.by_offset else word_at(data, offset)
        word, needed = apply(site.type_id, original, extent.address + offset,
                             key, bindings.get(key, {}), got, where)
        struct.pack_into("<I", data, offset, word)
        if needed:
            dynamic[str(offset)] = needed
    return bytes(data), dynamic


def contents_record(size, data, dynamic):
    record = {"size": size}
    if data is not None:
        record["sha256"] = digest(data)
    if dynamic:
        record["relocations"] = dynamic
    return record


def local_extent(target, value):
    return Extent(target.key, target.section, target.value, target.size,
                  value & ~1 if target.function else value)


def references(compiled, symbols, sites, extents, address_of):
    """Yield every reference made by the extents and the unnamed targets they reach."""
    queue, seen = list(extents), {}
    for extent in queue:
        for site in sites_in(compiled, sites, extent):
            target = target_of(compiled, symbols, site)
            if target.key == GOT_SYMBOL:
                continue
            new = target.key not in seen
            if seen.setdefault(target.key, target) != target:
                raise ValueError(f"{target.key}: ambiguous local symbol name")
            value = address_of(target, site, extent, new)
            if new and value is not None:
                queue.append(local_extent(target, value))


def solve(retail, site, extent, compiled_word):
    """Read the target a retail word refers to at the place of a relocation."""
    place = extent.address + site.location - extent.offset
    data = read_memory(retail.elf, place, 4)
    if data is None:
        raise ValueError(f"0x{place:x}: no retail bytes")
    word, kind = word_at(data, 0), site.type_id
    if kind in BRANCHES:
        return (place + (signed(word, 24) - signed(compiled_word, 24)) * 4) & 0xFFFFFFFF
    base = {REL32: place, GOT_PREL: place, GOTOFF32: retail.got, GOT_BREL: retail.got}.get(kind, 0)
    value = (word - compiled_word + base) & 0xFFFFFFFF
    if kind in GOT_SITES:
        if retail.dynamic.get(value, (0,))[0] != RELATIVE:
            raise ValueError(f"0x{place:x}: retail does not load a local GOT slot")
        return word_at(read_memory(retail.elf, value, 4), 0)
    return value


def resolve(retail, compiled, extents, declared, *, suggest=False):
    """Bind every referenced symbol to retail; return bindings and used local addresses."""
    symbols, sites = symbol_table(compiled), relocation_sites(compiled)
    bindings, used, missing, targets = {}, {}, [], {}

    def compiled_word(site):
        if target_of(compiled, symbols, site).by_offset:
            return 0
        return word_at(compiled.data, compiled.sections[site.target_section].sh_offset + site.location)

    def bind(target, site, extent, new):
        key = target.key
        if new:
            targets[key] = target
            bindings[key] = binding = {}
            named = retail.defined.get(key) if not target.local else None
            if named is not None:
                binding.update(kind="function" if named.is_func else "object", address=hex(named.st_value))
            elif not target.local and key in retail.imports:
                binding["kind"] = "import"
                if key in retail.plt:
                    binding["plt"] = hex(retail.plt[key])
            else:
                if key in declared:
                    used[key] = declared[key]
                elif suggest:
                    used[key] = hex(solve(retail, site, extent, compiled_word(site)))
                else:
                    missing.append(key)
                    used[key] = "0x0"
                binding.update(kind="local" if target.section else "declared", address=used[key])
        binding = bindings[key]
        if site.type_id in GOT_SITES and "got" not in binding:
            choices = (retail.import_slots.get(key, []) if binding["kind"] == "import"
                       else retail.slots.get(int(binding["address"], 0), []))
            if choices:
                # Aliases such as C1 and C2 constructors own equal slots.
                place = extent.address + site.location - extent.offset
                word = word_at(read_memory(retail.elf, place, 4), 0) - compiled_word(site)
                slot = (word + (place if site.type_id == GOT_PREL else retail.got)) & 0xFFFFFFFF
                binding["got"] = hex(slot if slot in choices else choices[0])
        if key in used and key not in missing and binding["kind"] == "local":
            return int(used[key], 0)
        return None

    references(compiled, symbols, sites, extents, bind)
    if missing:
        raise ValueError("undeclared local targets: " + ", ".join(sorted(missing))
                         + "; run python -m tools locals UNIT")
    unused = set(declared) - set(used)
    if unused:
        raise ValueError("unused locals: " + ", ".join(sorted(unused)))

    occupied = [(extent.address, extent.address + extent.size, extent.label) for extent in extents]
    for key, value in used.items():
        target = targets[key]
        extent = local_extent(target, int(value, 0))
        size = extent.size or 1
        end = extent.address + size
        if retail.overlaps_named(extent.address, end):
            raise ValueError(f"{key}: 0x{extent.address:x} is inside a named retail symbol")
        expected = read_memory(retail.elf, extent.address, size)
        if bindings[key]["kind"] == "declared":
            continue
        source = compiled.sections[target.section]
        if source.is_nobits != (expected is None):
            raise ValueError(f"{key}: storage differs from retail at 0x{extent.address:x}")
        if source.is_exec != retail.elf.section_for_address(extent.address).is_exec:
            raise ValueError(f"{key}: 0x{extent.address:x} is in the wrong kind of section")
        if not target.mergeable:
            occupied.append((extent.address, end, key))
        data, dynamic = relocated(compiled, symbols, sites, extent, bindings, retail.got)
        actual = contents_record(extent.size, data, dynamic)
        wanted = contents_record(extent.size, expected, retail.dynamic_words(extent.address, size))
        if actual != wanted:
            raise ValueError(f"{key}: contents differ from retail at 0x{extent.address:x}")
        bindings[key].update(wanted)
    occupied.sort()
    for (_, end, first), (start, _, second) in zip(occupied, occupied[1:]):
        if start < end:
            raise ValueError(f"{first} and {second} overlap in retail")
    return dict(sorted(bindings.items())), dict(sorted(used.items()))


def check_locals(compiled, extents, bindings, got):
    """Recheck the contents of unnamed targets without the retail library."""
    symbols, sites = symbol_table(compiled), relocation_sites(compiled)
    seen = set()

    def visit(target, site, extent, new):
        binding = bindings.get(target.key)
        if binding is None:
            raise ValueError(f"{extent.label}: no recorded binding for {target.key}")
        seen.add(target.key)
        if binding["kind"] != "local":
            return None
        value = int(binding["address"], 0)
        if new:
            piece = local_extent(target, value)
            data, dynamic = relocated(compiled, symbols, sites, piece, bindings, got)
            expected = {k: v for k, v in binding.items() if k in ("size", "sha256", "relocations")}
            if contents_record(piece.size, data, dynamic) != expected:
                raise ValueError(f"{target.key}: compiled contents differ from the recorded retail contents")
        return value

    references(compiled, symbols, sites, extents, visit)
    if seen != set(bindings):
        raise ValueError("recorded bindings are not used: " + ", ".join(sorted(set(bindings) - seen)))


def resolved_view(compiled, extents, contents):
    """Copy an object with the resolved bytes in place, for objdiff only."""
    data = bytearray(compiled.data)
    for extent in extents:
        start = compiled.sections[extent.section].sh_offset + extent.offset
        data[start:start + extent.size] = contents[extent.label]
    for section in compiled.sections:
        if section.sh_type != 9:  # SHT_REL
            continue
        for offset in range(section.sh_offset, section.sh_offset + section.sh_size, 8):
            location, info = struct.unpack_from("<II", data, offset)
            if any(e.section == section.sh_info and e.offset <= location < e.offset + e.size for e in extents):
                struct.pack_into("<I", data, offset + 4, info & ~0xFF)  # R_ARM_NONE
    return bytes(data)


def binding_assembly(compiled, bindings):
    """Define referenced symbols that the object lacks, without any contents."""
    defined = {s.name for s in symbol_table(compiled) if not s.is_undefined}
    lines = [".syntax unified"]
    for name, binding in bindings.items():
        if name in defined or binding["kind"] == "local":
            continue
        value = int(binding.get("address") or binding.get("plt") or binding.get("got") or "0", 0)
        code = binding["kind"] == "function" or "plt" in binding
        lines.append(f".global {name}\n.type {name}, %{'function' if code else 'object'}")
        lines.append(f".set {name}, 0x{value:x}")
    return "\n".join(lines) + "\n"


def link_script(compiled, extents, bindings, got):
    """Place each bound section at its retail address and all others out of the way."""
    symbols, sites = symbol_table(compiled), relocation_sites(compiled)
    places = {}

    def place(section, value, label):
        if places.setdefault(section, value) != value:
            raise ValueError(f"{label}: section needs two retail addresses")

    for extent in extents:
        place(extent.section, extent.address - extent.offset, extent.label)

    def visit(target, site, extent, new):
        binding = bindings[target.key]
        if target.section and not target.mergeable and new:
            value = int(binding["address"], 0)
            place(target.section, (value & ~1 if target.function else value) - target.value, target.key)
        return int(binding["address"], 0) if binding["kind"] == "local" else None

    references(compiled, symbols, sites, extents, visit)
    names = [section.name for section in compiled.sections]
    lines = ["SECTIONS {"]
    for index, value in sorted(places.items(), key=lambda item: item[1]):
        if names.count(names[index]) != 1:
            raise ValueError(f"{names[index]}: section name is not unique")
        lines.append(f"  {names[index]} 0x{value:x} : {{ *({names[index]}) }}")
    lines.append(f"  .got 0x{got:x} : {{ *(.got.plt) *(.got) }}")
    lines.append("  . = 0x1100000;")  # beyond the retail image, within branch range
    placed = {names[index] for index in places}
    skip = (".ARM.exidx", ".ARM.extab", ".ARM.attributes", ".note")
    for name in dict.fromkeys(s.name for s in compiled.sections if s.is_alloc and s.sh_type in (1, 8, 14, 15)):
        if name not in placed and not name.startswith(skip):
            lines.append(f"  {name} : {{ *({name}) }}")
    lines.append("  /DISCARD/ : { *(.ARM.exidx*) *(.ARM.extab*) *(.comment) *(.note*) }")
    return "\n".join(lines) + "\n}\n"


def check_linked(linked, compiled, extents, contents, bindings, got):
    """Require GNU ld to agree with every computed word, apart from slot and string placement."""
    symbols, sites = symbol_table(compiled), relocation_sites(compiled)
    values = {}
    for symbol in symbol_table(linked):
        values.setdefault(symbol.name, set()).add(symbol.st_value)

    def linked_value(target):
        found = values.get(target.key, set())
        if len(found) == 1:
            return next(iter(found))
        section = linked.section(target.key)
        if section is None:
            raise ValueError(f"{target.key}: not found in the linked image")
        return section.sh_addr

    for extent in extents:
        actual = bytearray(read_memory(linked, extent.address, extent.size))
        expected = contents[extent.label]
        for site in sites_in(compiled, sites, extent):
            offset = site.location - extent.offset
            place = extent.address + offset
            word, wanted = word_at(actual, offset), word_at(expected, offset)
            target = target_of(compiled, symbols, site)
            if site.type_id in GOT_SITES:
                addend = word_at(compiled.data, compiled.sections[extent.section].sh_offset + site.location)
                slot = (word - addend + (place if site.type_id == GOT_PREL else got)) & 0xFFFFFFFF
                same = word_at(read_memory(linked, slot, 4), 0) == linked_value(target)
            elif target.by_offset:
                start = compiled.sections[target.section].sh_offset + target.value
                same = read_memory(linked, word, target.size) == compiled.data[start:start + target.size]
            elif site.type_id in BRANCHES or site.type_id == BASE_PREL:
                same = word == wanted
            else:
                binding = bindings[target.key]
                value = 0 if binding["kind"] == "import" else int(binding["address"], 0)
                same = (word - linked_value(target) - wanted + value) & 0xFFFFFFFF == 0
            if not same:
                raise ValueError(f"{extent.label}+0x{offset:x}: GNU ld resolves {target.key} differently")
            actual[offset:offset + 4] = expected[offset:offset + 4]
        if bytes(actual) != expected:
            raise ValueError(f"{extent.label}: linked bytes differ from the relocated bytes")
