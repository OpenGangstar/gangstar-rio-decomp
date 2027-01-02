"""Compile one source file and compare every game function it defines with retail.

Usage: python -m tools.trial SOURCE [--symbol NAME] [--flags "..."] [--quiet]

Nothing shared is written, so many trials can run at once. A source may change
the default compiler flags with a line such as "// FLAGS: -O3 -frtti".
"""

import argparse
import csv
import difflib
import re
import shutil
from functools import lru_cache
from pathlib import Path

from .build import SYMBOL_NAME, checked_elf, tool
from .bytematch import game_objects
from .elf import ET_REL
from .project import BUILD, CONFIG, ROOT, address, load_retail, relocation_sites, run_piped, symbol_bytes, symbol_table
from .relocate import Extent, Retail, relocated, resolve

FLAG_LINE = re.compile(r"^// FLAGS:(.*)$", re.M)


def source_flags(source, extra=""):
    text = source.read_text(encoding="utf-8")
    return CONFIG["default_flags"] + " ".join(FLAG_LINE.findall(text) + [extra]).split()


@lru_cache(maxsize=1)
def game_symbols():
    """Map each game symbol name to its area and status."""
    def rows(name):
        with (ROOT / "config" / name).open(encoding="utf-8", newline="") as stream:
            return list(csv.DictReader(stream, delimiter="\t"))
    names = {row["index"]: row["name"] for row in rows("symbols.tsv")}
    return {names[index]: row for row in rows("functions.tsv") if row["origin"] == "game"
            for index in row["symbol_indices"].split(",")}


@lru_cache(maxsize=1)
def game_data():
    """Name the stored game objects that count as data."""
    with (ROOT / "config/symbols.tsv").open(encoding="utf-8", newline="") as stream:
        return {row["name"] for row in game_objects(list(csv.DictReader(stream, delimiter="\t")))}


def listing(path, start, size, extra=()):
    """Disassemble a range to lines without addresses, for comparison only."""
    output = tool("objdump", "-d", "-r", "-z", *extra, f"--start-address={start}", f"--stop-address={start + size}",
                  path, capture_output=True, text=True).stdout
    # Retail has no mapping symbols, so objdump decodes its literal pools as code: find them by the loads.
    pool = set()
    for at, load, offset in re.findall(r"^\s*([0-9a-f]+):\t[0-9a-f ]+\t(\S+).*\[pc, #(-?\d+)\]", output, re.M):
        literal = int(at, 16) + 8 + int(offset)
        pool.update((literal, literal + 4) if load.startswith(("fldd", "vldrd", "ldrd")) else (literal,))
    lines = []
    for line in output.splitlines():
        match = re.match(r"\s*([0-9a-f]+):\t([0-9a-f ]+)\t(.*)", line)
        if match and int(match[1], 16) in pool:
            lines.append(f".word 0x{match[2].strip()}")
        elif match:
            text = re.sub(r"\s*;.*", "", match[3]).replace("\t", " ")
            branch = re.match(r"(bl?[a-z]*) ([0-9a-f]+) <(.*?)(?:@plt)?>$", text)
            if branch:
                target = int(branch[2], 16) - start
                text = f"{branch[1]} " + (f"+0x{target:x}" if 0 <= target < size else branch[3])
            lines.append(text)
        call = re.match(r"\s*[0-9a-f]+: R_ARM_(?:CALL|JUMP24|PLT32)\s+(\S+)", line)
        if call and lines:
            # An object file does not hold the target of the call, so take it from the relocation.
            lines[-1] = f"{lines[-1].split()[0]} {call[1]}"
    return lines


def compare(retail, compiled, symbol, section):
    """Return the locals a matching function needs, or raise ValueError."""
    named = retail.defined[symbol.name]
    if symbol.st_size != named.st_size:
        raise ValueError(f"size {symbol.st_size}, retail {named.st_size}")
    extent = Extent(symbol.name, symbol.st_shndx, address(symbol), symbol.st_size, address(named))
    if not SYMBOL_NAME.fullmatch(section):
        raise ValueError(f"unsupported section name {section}")
    try:
        bindings, used = resolve(retail, compiled, [extent], {}, suggest=True)
    except ValueError as error:
        # The wrong code order makes relocations point anywhere, so say how close the code is.
        ours, expected = symbol_bytes(compiled, symbol), symbol_bytes(retail.elf, named)
        sites = {site.location - extent.offset for site in relocation_sites(compiled).get(extent.section, ())}
        wrong = [i for i in range(0, len(ours), 4) if i not in sites and ours[i:i + 4] != expected[i:i + 4]]
        raise ValueError(f"{len(wrong)} words without relocations differ"
                         + (f", first at +0x{wrong[0]:x}; may only follow from them: {error}" if wrong
                            else f"; {error}")) from error
    data, _ = relocated(compiled, symbol_table(compiled), relocation_sites(compiled), extent, bindings, retail.got)
    expected = symbol_bytes(retail.elf, named)
    if data != expected:
        wrong = [i for i in range(0, len(data), 4) if data[i:i + 4] != expected[i:i + 4]]
        raise ValueError(f"{len(wrong)} of {len(data) // 4} words differ, first at +0x{wrong[0]:x}")
    return used


def trial(source, retail, flags, out):
    """Compile a source and return {name: (matched, detail, symbol)} for its game functions."""
    out.parent.mkdir(parents=True, exist_ok=True)
    tool("gcc", *flags, "-c", source, "-o", out)
    compiled = checked_elf(out, ET_REL)
    results = {}
    for symbol in symbol_table(compiled):
        if (symbol.is_func and not symbol.is_undefined and symbol.st_bind
                and symbol.name in game_symbols() and symbol.name in retail.defined):
            try:
                results[symbol.name] = (True, compare(
                    retail, compiled, symbol, compiled.sections[symbol.st_shndx].name), symbol)
            except ValueError as error:
                results[symbol.name] = (False, str(error), symbol)
    return results


def compare_data(retail, compiled, symbol):
    """Raise ValueError unless an object has retail's contents and dynamic relocations."""
    named = retail.defined[symbol.name]
    if compiled.sections[symbol.st_shndx].is_nobits:
        raise ValueError("zero here, stored in retail")
    if symbol.st_size != named.st_size:
        raise ValueError(f"size {symbol.st_size}, retail {named.st_size}")
    extent = Extent(symbol.name, symbol.st_shndx, address(symbol), symbol.st_size, address(named))
    bindings, _ = resolve(retail, compiled, [extent], {}, suggest=True)
    data, dynamic = relocated(compiled, symbol_table(compiled), relocation_sites(compiled), extent, bindings, retail.got)
    if data != symbol_bytes(retail.elf, named) or dynamic != retail.dynamic_words(address(named), named.st_size):
        raise ValueError("other contents")


def trial_data(retail, out):
    """Return {name: (matched, detail, symbol)} for the game objects that a compiled source defines."""
    compiled, results = checked_elf(out, ET_REL), {}
    for symbol in symbol_table(compiled):
        if (symbol.is_object and not symbol.is_undefined and symbol.st_bind
                and symbol.name in game_data() and symbol.name in retail.defined):
            try:
                compare_data(retail, compiled, symbol)
                results[symbol.name] = (True, "", symbol)
            except ValueError as error:
                results[symbol.name] = (False, str(error), symbol)
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("source", type=Path)
    parser.add_argument("--symbol", action="append", help="show only this function; repeatable")
    parser.add_argument("--flags", default="", help="extra compiler flags for an experiment")
    parser.add_argument("--quiet", action="store_true", help="omit instruction differences")
    args = parser.parse_args()
    if not shutil.which("arm-linux-androideabi-gcc"):
        parser.error("arm-linux-androideabi-gcc is not on PATH; see docs/WORKERS.md")
    source = args.source.resolve()
    retail = Retail(load_retail())
    out = BUILD / "trial" / source.relative_to(ROOT).with_suffix(".o")
    results = trial(source, retail, source_flags(source, args.flags), out)
    selected = {name: row for name, row in results.items() if not args.symbol or name in args.symbol}
    missing = sorted(set(args.symbol or ()) - results.keys())
    if missing:
        parser.error(f"not a retail function in this file (use the full mangled name): {', '.join(missing)}")
    for name, (matched, detail, symbol) in sorted(selected.items(), key=lambda item: item[1][0]):
        print(f"{'MATCH' if matched else 'DIFF '} {name} {symbol.st_size} bytes" + ("" if matched else f": {detail}"))
        if not matched and not args.quiet:
            named = retail.defined[name]
            section = checked_elf(out, ET_REL).sections[symbol.st_shndx].name
            ours = listing(out, address(symbol), symbol.st_size, ("-j", section))
            theirs = listing(ROOT / "baselib/libgl2jni.so", address(named), named.st_size)
            print("\n".join(difflib.unified_diff(theirs, ours, "retail", "compiled", lineterm="", n=2)))
    for symbol in symbol_table(checked_elf(out, ET_REL)):
        if symbol.is_func and symbol.st_bind == 1 and not symbol.is_undefined and symbol.name not in retail.defined:
            print(f"WARN  {symbol.name} is not in retail: check its name and signature")
    if not args.symbol:
        for name, (equal, detail, symbol) in sorted(trial_data(retail, out).items()):
            print(f"DATA  {name} {symbol.st_size} bytes" + (" match" if equal else f" differ: {detail}"))
    matched = sum(row[0] for row in selected.values())
    print(f"{matched}/{len(selected)} game functions match")
    return 0 if matched == len(selected) else 1


if __name__ == "__main__":
    run_piped(main)
