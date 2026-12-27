"""Build configured ARM units and verify them against the selected retail ELF."""

import os
import re
import struct
import subprocess
from bisect import bisect_left
from concurrent.futures import ThreadPoolExecutor

from .attribution import attribute_symbols
from .elf import EM_ARM, ET_EXEC, ET_REL, ElfFile
from .literals import literal_words
from .project import (
    BUILD, CONFIG, ROOT, address, assert_relocation_free, digest, relocation_sites,
    select, symbol_bytes, symbol_table,
)
from .relocate import (
    Extent, Retail, binding_assembly, check_linked, check_locals, link_script, relocated,
    resolve, resolved_view,
)

SYMBOL_NAME = re.compile(r"[A-Za-z_.$][A-Za-z0-9_.$]*\Z")
MAPPING_NAME = re.compile(r"\$([adt])(?:\..*)?\Z")


def tool(name, *args, **kwargs):
    command = os.environ.get("ARM_PREFIX", "arm-linux-androideabi-") + name
    return subprocess.run([command, *map(str, args)], check=True, **kwargs)


def check_compiler():
    version = tool("gcc", "-dumpversion", capture_output=True, text=True).stdout.strip()
    if version != "4.4.3":
        raise ValueError(f"expected GCC 4.4.3, found {version!r}")


def checked_elf(path, file_type):
    elf = ElfFile.load(str(path))
    elf.cache = {}
    if elf.e_machine != EM_ARM or elf.e_type != file_type:
        raise ValueError(f"{path}: unexpected ELF machine or type")
    return elf


def asm_symbol(elf, symbol):
    """Emit a local reference slice with ARM/Thumb/data mapping symbols."""
    name = symbol.name
    if not SYMBOL_NAME.fullmatch(name):
        raise ValueError(f"{name}: unsupported assembler symbol name")
    data = symbol_bytes(elf, symbol)
    section = elf.sections[symbol.st_shndx]
    flags = "ax" if symbol.is_func else "aw" if section.sh_flags & 1 else "a"
    mode = "t" if symbol.is_thumb else "a" if symbol.is_func else "d"
    start = address(symbol)
    mappings = {0: mode}
    if symbol.is_func and not symbol.is_thumb:
        # Retail has no mapping symbols, so recover data regions from the loads.
        literals = {location - start for location in literal_words(data, start)}
        for offset in literals:
            mappings[offset] = "d"
            if offset + 4 < len(data) and offset + 4 not in literals:
                mappings[offset + 4] = "a"
    lines = [
        f'.section {section.name}.{name},"{flags}",%progbits',
        f".balign {4 if not symbol.is_thumb or start % 4 == 0 else 2}",
        f".global {name}",
        f".type {name},%{'function' if symbol.is_func else 'object'}",
    ]
    if symbol.is_thumb:
        lines.extend((".thumb", ".thumb_func"))
    lines.append(f"{name}:")
    edges = sorted(mappings) + [len(data)]
    for begin, end in zip(edges, edges[1:]):
        lines.append(f"${mappings[begin]}.{name}.{begin}:")
        for offset in range(begin, end, 16):
            lines.append(".byte " + ",".join(hex(b) for b in data[offset:min(end, offset + 16)]))
    lines.append(f".size {name}, .-{name}")
    return "\n".join(lines) + "\n"


def assemble_reference(asm, output, architecture):
    # GNU as 2.19 marks raw byte directives as data. Replace its mapping
    # symbols with the original modes recorded by asm_symbol().
    raw = output.with_suffix(".raw.o")
    tool("as", architecture, "-o", raw, asm)
    tool("objcopy", "--strip-symbol=$a", "--strip-symbol=$t", "--strip-symbol=$d", raw, output)
    output.write_bytes(shorten_mapping_names(checked_elf(output, ET_REL)))


def shorten_mapping_names(elf):
    """Rename "$a.name.0" to "$a" by ending its string early; objcopy can rename only one per run."""
    data = bytearray(elf.data)
    table = elf.section(".symtab")
    strings = elf.sections[table.sh_link].sh_offset
    for entry in range(table.sh_offset, table.sh_offset + table.sh_size, 16):
        name = strings + struct.unpack_from("<I", data, entry)[0]
        index = struct.unpack_from("<H", data, entry + 14)[0]
        text = bytes(elf.data[name:elf.data.index(0, name)]).decode("ascii")
        if 0 < index < len(elf.sections) and elf.sections[index].is_exec and MAPPING_NAME.fullmatch(text):
            data[name + 2] = 0
    return bytes(data)


def link_object(obj, output, placements):
    script = output.with_suffix(".ld")
    script.write_text(
        "SECTIONS {\n" + "".join(
            f"  {section} 0x{location:x} : {{ *({section}) }}\n"
            for section, location in sorted(placements.items(), key=lambda item: item[1])
        ) + "}\n",
        encoding="ascii",
    )
    tool("ld", "-T", script, "-o", output, obj)
    return checked_elf(output, ET_EXEC)


def retail_records(elf):
    elf.cache = {}
    records = {}
    attribution = attribute_symbols(elf)
    indices = {id(symbol): index for index, symbol in enumerate(symbol_table(elf))}
    sites = sorted(relocation_sites(elf)[None], key=lambda site: site.location)
    locations = [site.location for site in sites]
    retail = Retail(elf)
    for unit, spec in CONFIG["units"].items():
        records[unit] = {}
        for name, entry in spec["symbols"].items():
            symbol = select(elf, name, int(entry["address"], 0), kind=entry["kind"])
            if entry["kind"] == "code":
                start = address(symbol)
                near = sites[bisect_left(locations, start - 3):bisect_left(locations, start + symbol.st_size)]
                assert_relocation_free(elf, symbol, {None: near})
            data = symbol_bytes(elf, symbol)
            section_name = elf.sections[symbol.st_shndx].name
            allowed = [".text"] if entry["kind"] == "code" else CONFIG["stored_data_sections"]
            if section_name not in allowed:
                raise ValueError(f"{name}: unexpected retail section {section_name}")
            assigned = attribution[indices[id(symbol)]]
            origin = "game" if assigned.area not in ("libraries", "unassigned") else assigned.area
            records[unit][name] = {
                "origin": origin,
                "section": section_name, "size": len(data), "sha256": digest(data),
            }
            if entry["kind"] == "data" and (words := retail.dynamic_words(address(symbol), len(data))):
                records[unit][name]["relocations"] = words
    return records


def prepare_targets(elf, out=BUILD):
    with ThreadPoolExecutor(12) as pool:
        list(pool.map(lambda unit: prepare_target(elf, unit, out), CONFIG["units"]))


def prepare_target(elf, unit, out):
    spec = CONFIG["units"][unit]
    target = out / "target" / f"{unit}.o"
    target.parent.mkdir(parents=True, exist_ok=True)
    asm = target.with_suffix(".s")
    asm.write_text(
        "".join(asm_symbol(elf, select(elf, name, int(entry["address"], 0), kind=entry["kind"]))
                for name, entry in spec["symbols"].items()),
        encoding="ascii",
    )
    architecture, = (flag for flag in spec["flags"] if flag.startswith("-march="))
    assemble_reference(asm, target, architecture)
    reference = checked_elf(target, ET_REL)
    for name, entry in spec["symbols"].items():
        original = select(elf, name, int(entry["address"], 0), kind=entry["kind"])
        copied = select(reference, name, kind=entry["kind"])
        if original.is_thumb != copied.is_thumb or symbol_bytes(elf, original) != symbol_bytes(reference, copied):
            raise ValueError(f"{name}: generated reference object differs")


def compile_unit(unit, out=BUILD):
    """Compile one unit and pair its selected symbols with their retail addresses."""
    spec = CONFIG["units"][unit]
    obj = out / "base" / f"{unit}.o"
    obj.parent.mkdir(parents=True, exist_ok=True)
    tool("gcc", *spec["flags"], "-c", ROOT / spec["source"], "-o", obj)
    compiled = checked_elf(obj, ET_REL)
    extents = []
    for name, entry in spec["symbols"].items():
        symbol = select(compiled, name, kind=entry["kind"])
        value = int(entry["address"], 0)
        if symbol.is_func and bool(value & 1) != symbol.is_thumb:
            raise ValueError(f"{name}: compiled instruction mode differs from retail")
        section = compiled.sections[symbol.st_shndx].name
        start = address(symbol)
        # A thunk shares its function's section; link_script() requires one retail base for both.
        if not SYMBOL_NAME.fullmatch(section) or any(
                e.section == symbol.st_shndx and start < e.offset + e.size and e.offset < start + symbol.st_size
                for e in extents):
            raise ValueError(f"{name}: expected a named input section with no overlapping symbol")
        symbol_bytes(compiled, symbol)
        extents.append(Extent(name, symbol.st_shndx, start, symbol.st_size,
                              value & ~1 if symbol.is_func else value))
    return obj, compiled, extents


def link_relocated(obj, compiled, extents, bindings, got):
    output = obj.with_suffix(".elf")
    assembly, externals = output.with_suffix(".externals.s"), output.with_suffix(".externals.o")
    assembly.write_text(binding_assembly(compiled, bindings), encoding="ascii")
    tool("as", "-meabi=5", "-o", externals, assembly)
    script = output.with_suffix(".ld")
    script.write_text(link_script(compiled, extents, bindings, got), encoding="ascii")
    # Unselected functions of the unit may use symbols that have no binding.
    tool("ld", "--no-check-sections", "--unresolved-symbols=ignore-all", "--discard-none",
         "-T", script, "-o", output, obj, externals)
    return checked_elf(output, ET_EXEC)


def verify_unit(unit, records, out, index, got, recorded):
    """Compare one unit with retail; return its bindings and report lines."""
    spec = CONFIG["units"][unit]
    obj, compiled, extents = compile_unit(unit, out)
    for extent in extents:
        if extent.size != records[unit][extent.label]["size"]:
            raise ValueError(f"{extent.label}: compiled size {extent.size} differs from retail size "
                             f"{records[unit][extent.label]['size']}")
    if index:
        bindings, _ = resolve(index, compiled, extents, spec.get("locals", {}))
    else:
        bindings = recorded[unit]
    check_locals(compiled, extents, bindings, got)
    symbols, sites = symbol_table(compiled), relocation_sites(compiled)
    results = {extent.label: relocated(compiled, symbols, sites, extent, bindings, got)
               for extent in extents}
    contents = {name: data for name, (data, _) in results.items()}
    view = out / "resolved" / f"{unit}.o"
    view.parent.mkdir(parents=True, exist_ok=True)
    view.write_bytes(resolved_view(compiled, extents, contents))
    for name, (data, dynamic) in results.items():
        record = records[unit][name]
        if digest(data) != record["sha256"] or dynamic != record.get("relocations", {}):
            raise ValueError(f"{name}: compiled bytes differ from retail")

    linked = link_relocated(obj, compiled, extents, bindings, got)
    check_linked(linked, compiled, extents, contents, bindings, got)
    lines = []
    for name, entry in spec["symbols"].items():
        symbol = select(linked, name, int(entry["address"], 0), kind=entry["kind"])
        if symbol.st_size != records[unit][name]["size"]:
            raise ValueError(f"{name}: linked size differs from retail")
        lines.append(f"OK {name}: {symbol.st_size} bytes at {entry['address']} (compiled and linked)")
    return bindings, lines


def verify(records, out=BUILD, *, retail=None, recorded=None):
    """Compare every unit with retail; resolve bindings live or use the recorded ones."""
    if not CONFIG["units"]:
        print("No verification units configured")
        return {}
    check_compiler()
    index = Retail(retail) if retail else None
    got = int(CONFIG["got_origin"], 0)
    if index and index.got != got:
        raise ValueError("configured got_origin differs from the retail .got address")
    bindings = {}
    with ThreadPoolExecutor(min(12, (os.cpu_count() or 2) + 2)) as pool:
        jobs = {unit: pool.submit(verify_unit, unit, records, out, index, got, recorded)
                for unit in CONFIG["units"]}
        for unit, job in jobs.items():
            bindings[unit], lines = job.result()
            print("\n".join(lines))
    return bindings
