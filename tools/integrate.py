"""Rebuild the game units in config/android-arm.json from the matches in src/game.

Usage: python -m tools.integrate [--check]

Only the coordinator runs this. Each source file is one unit. A function is
credited to the source leased to its owner (config/leases.tsv); copies that other
sources emit from inline code are ignored. Data is credited to the first unit
that defines the object with retail's contents, a strong definition first.
"""

import csv
import json
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

from . import build
from .project import BUILD, ROOT, address, load_retail, relocation_sites, symbol_bytes, symbol_table, write_json
from .relocate import Extent, Retail, relocated, resolve
from .build import checked_elf
from .elf import ET_REL
from .trial import source_flags, trial, trial_data

LEASES = ROOT / "config/leases.tsv"


def leases():
    with LEASES.open(encoding="utf-8", newline="") as stream:
        return {row["symbol"]: row for row in csv.DictReader(stream, delimiter="\t")}


def unit_name(source):
    return source.relative_to(ROOT / "src/game").with_suffix("").as_posix().replace("/", "-")


def build_unit(source, retail):
    out = BUILD / "integrate" / f"{unit_name(source)}.o"
    try:
        return source, trial(source, retail, source_flags(source), out), None
    except Exception as error:  # A worker's broken file must not stop the others.
        return source, {}, error


def together(retail, compiled, extents):
    """Keep the functions that match with one shared set of bindings; return the others by name."""
    split = []
    while True:
        bindings, used = resolve(retail, compiled, extents, {}, suggest=True)
        symbols, sites = symbol_table(compiled), relocation_sites(compiled)
        wrong = {e.label for e in extents
                 if relocated(compiled, symbols, sites, e, bindings, retail.got)[0]
                 != symbol_bytes(retail.elf, retail.defined[e.label])}
        if not wrong:
            return extents, used, split
        split += sorted(wrong)
        extents = [e for e in extents if e.label not in wrong]


def add_data(units, retail):
    """Add each game object to one unit whose source defines it as in retail; return how many were added."""
    def objects(unit):
        return unit, trial_data(retail, BUILD / "integrate" / f"{unit}.o")

    with ThreadPoolExecutor(12) as pool:
        found = [(symbol.st_bind == 2, unit, name, symbol) for unit, results in pool.map(objects, units)
                 for name, (equal, _, symbol) in results.items() if equal]
    chosen, places = {}, set()
    for _, unit, name, symbol in sorted(found, key=lambda row: row[:3]):
        named = retail.defined[name]
        place = (named.st_value, named.st_size)
        if place not in places:
            places.add(place)
            chosen.setdefault(unit, []).append((name, symbol))
    count = 0
    for unit, rows in chosen.items():
        compiled = checked_elf(BUILD / "integrate" / f"{unit}.o", ET_REL)
        symbols = {symbol.name: symbol for symbol in symbol_table(compiled) if not symbol.is_undefined}
        names = [*units[unit]["symbols"], *(name for name, _ in rows)]
        extents = [Extent(name, symbols[name].st_shndx, address(symbols[name]), symbols[name].st_size,
                          address(retail.defined[name])) for name in names]
        # An object that does not fit the unit's shared bindings stays out; it is no fault of the source.
        kept, used, split = together(retail, compiled, extents)
        lost = set(split) & set(units[unit]["symbols"])
        if lost:
            raise ValueError(f"{unit}: data removes matched functions: {', '.join(sorted(lost))}")
        for extent in kept:
            if extent.label not in units[unit]["symbols"]:
                units[unit]["symbols"][extent.label] = {
                    "address": hex(retail.defined[extent.label].st_value), "kind": "data"}
                count += 1
        if used:
            units[unit]["locals"] = used
    return count


def link_check(units, retail):
    """Return the units that fail the complete check, including the GNU ld link."""
    build.CONFIG["units"] = units
    records = build.retail_records(retail.elf)

    def check(unit):
        try:
            build.verify_unit(unit, records, BUILD / "integrate/linked", retail, retail.got, None)
        except (ValueError, subprocess.CalledProcessError) as error:
            return unit, error
        return unit, None

    with ThreadPoolExecutor(12) as pool:
        return {unit: error for unit, error in pool.map(check, units) if error}


def fully_defined(built):
    """Return the matching functions that a source defines outright, not only as an inline copy."""
    return {name for _, results, _ in built
            for name, (matched, _, symbol) in results.items() if matched and symbol.st_bind != 2}


def main():
    config_path, objdiff_path = ROOT / "config/android-arm.json", ROOT / "objdiff.json"
    config = json.loads(config_path.read_text(encoding="utf-8"))
    retail, owners = Retail(load_retail()), leases()
    sources = sorted((ROOT / "src/game").rglob("*.cpp"))
    with ThreadPoolExecutor(12) as pool:
        built = list(pool.map(lambda source: build_unit(source, retail), sources))
    credited, problems, units, defined = {}, [], {}, fully_defined(built)
    for source, results, error in built:
        relative = source.relative_to(ROOT).as_posix()
        if error:
            problems.append(f"{relative}: does not build: {error}")
            continue
        chosen = {}
        for name, (matched, detail, symbol) in sorted(results.items()):
            weak = symbol.st_bind == 2
            if not matched:
                if not weak:
                    problems.append(f"{relative}: {name}: {detail}")
                continue
            if weak and name in defined:
                continue
            if name in credited:
                if not weak:
                    problems.append(f"{relative}: {name}: already matched in {credited[name]}")
                continue
            if name in owners and weak and owners[name]["group"] != source.stem:
                # Leave inline copies to the source of their own class when it exists.
                if any(other.stem == owners[name]["group"] and name in rows and rows[name][0]
                       for other, rows, _ in built):
                    continue
            chosen[name] = (retail.defined[name], symbol)
            credited[name] = relative
        # Aliases share one retail extent; keep the first name.
        extents, seen = [], set()
        for name, (named, symbol) in sorted(chosen.items()):
            key = (named.st_value, named.st_size)
            if key in seen:
                continue
            seen.add(key)
            extents.append(Extent(name, symbol.st_shndx, address(symbol), symbol.st_size, address(named)))
        if not extents:
            # A source that only defines data gets its objects from add_data().
            units[unit_name(source)] = {"source": relative, "flags": source_flags(source), "symbols": {}}
            continue
        compiled = checked_elf(BUILD / "integrate" / f"{unit_name(source)}.o", ET_REL)
        try:
            extents, used, split = together(retail, compiled, extents)
        except ValueError as error:
            problems.append(f"{relative}: functions match alone but not together: {error}")
            continue
        problems += [f"{relative}: {name}: matches alone, but retail compiled it in another source file"
                     for name in split]
        unit = {"source": relative, "flags": source_flags(source),
                "symbols": {e.label: {"address": hex(retail.defined[e.label].st_value), "kind": "code"}
                            for e in extents}}
        if used:
            unit["locals"] = used
        units[unit_name(source)] = unit
    add_data(units, retail)
    units = {name: unit for name, unit in units.items() if unit["symbols"]}
    probes = {name: spec for name, spec in config["units"].items() if spec["source"].startswith("tests/")}
    for name, error in link_check(units, retail).items():
        problems.append(f"{units[name]['source']}: {len(units[name]['symbols'])} symbols fail the link check: {error}")
        del units[name]
    config["units"] = {**probes, **units}
    count, objects = (sum(entry["kind"] == kind for unit in units.values() for entry in unit["symbols"].values())
                      for kind in ("code", "data"))
    print("\n".join(problems))
    print(f"{count} game functions and {objects} game objects in {len(units)} units, {len(problems)} problems")
    if "--check" not in sys.argv:
        write_json(config_path, config)
        objdiff = json.loads(objdiff_path.read_text(encoding="utf-8"))
        objdiff["units"] = [{"name": name, "target_path": f"build/android-arm/target/{name}.o",
                             "base_path": f"build/android-arm/resolved/{name}.o"} for name in config["units"]]
        write_json(objdiff_path, objdiff)
    return 0


if __name__ == "__main__":
    sys.exit(main())
