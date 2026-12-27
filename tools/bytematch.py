"""Export the byte-verified coverage in objdiff report version 2.

Every classified game function and data object appears in one unit, so the
unit totals add up to the game totals. See "Progress and ByteMatch" in
docs/BUILDING.md for how units are named.
"""

import csv
import os
import shutil
import subprocess
from pathlib import PurePosixPath

from .attribution import outer_scope
from .project import BUILD, CONFIG, ROOT, write_json

NO_CLASS = "<no-class>"
COUNTS = ("total_code", "matched_code", "total_data", "matched_data",
          "total_functions", "matched_functions", "total_units", "complete_units",
          "complete_code", "complete_data")


def read_table(name):
    with (ROOT / "config" / name).open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream, delimiter="\t"))


def is_game(area):
    return area not in ("", "libraries", "unassigned")


def game_functions(functions, symbols):
    """Describe each game function extent by its first retail symbol."""
    named = {row["index"]: row for row in symbols}
    return [{"address": int(row["address"], 0), "size": int(row["size"]), "area": row["area"],
             "name": named[row["symbol_indices"].split(",")[0]]["name"],
             "source": named[row["symbol_indices"].split(",")[0]]["source_file"]}
            for row in functions if row["origin"] == "game"]


def game_objects(symbols):
    """List stored game data, counting bytes shared by overlapping objects once."""
    extents = {}
    for row in symbols:
        if row["type"] == "1" and int(row["size"]) and row["section"] in CONFIG["stored_data_sections"]:
            extents.setdefault((int(row["value"], 0), int(row["size"])), []).append(row)
    result, end = [], 0
    for (start, size), rows in sorted(extents.items()):
        if not all(is_game(row["area"]) for row in rows):
            continue
        fresh = max(0, start + size - max(start, end))
        end = max(end, start + size)
        if fresh:
            result.append({"address": start, "size": fresh, "extent": size, "area": rows[0]["area"],
                           "name": rows[0]["name"], "source": rows[0]["source_file"],
                           "section": rows[0]["section"]})
    return result


def verified_symbols(records):
    """Map verified game extents to their configured symbol and source; count probes."""
    verified, probes = {"code": {}, "data": {}}, 0
    for unit, spec in CONFIG["units"].items():
        for name, entry in spec["symbols"].items():
            record = records[unit][name]
            if record["origin"] != "game":
                probes += entry["kind"] == "code"
                continue
            start = int(entry["address"], 0) & (~1 if entry["kind"] == "code" else ~0)
            if verified[entry["kind"]].setdefault((start, record["size"]), (name, spec["source"])) != (
                    name, spec["source"]):
                raise ValueError(f"{name}: extent is verified twice")
    for kind, extents in verified.items():
        end = 0
        for start, size in sorted(extents):
            if start < end:
                raise ValueError(f"overlapping verified {kind} ranges")
            end = start + size
    return verified, probes


def group_units(functions, objects, verified):
    """Place verified symbols in their source file and the rest in their class or retail file."""
    units = {}
    used = {"code": set(), "data": set()}

    def pending_name(item):
        return f"{item['area']}/{item['source'] or outer_scope(item['name']) or NO_CLASS}"

    def unit(name, area):
        return units.setdefault(name, {"area": area, "source_path": None, "functions": [], "data": []})

    pending = []
    for kind, items in (("code", functions), ("data", objects)):
        for item in items:
            key = (item["address"], item.get("extent", item["size"]))
            if key not in verified[kind]:
                pending.append((kind, item))
                continue
            used[kind].add(key)
            name, source = verified[kind][key]
            path = PurePosixPath(source).relative_to("src/game")
            # A source that spans several areas reports each area separately.
            owner = unit(f"{item['area']}/{path.name if path.parts[0] != item['area'] else '/'.join(path.parts[1:])}",
                         item["area"])
            if owner["source_path"] not in (None, source):
                raise ValueError(f"{source}: report unit name is already used by {owner['source_path']}")
            owner["source_path"] = source
            owner["functions" if kind == "code" else "data"].append(({**item, "name": name}, True))
    for kind in used:
        if used[kind] != set(verified[kind]):
            raise ValueError(f"verified {kind} symbols are missing from the game catalogue")
    # Open functions of a class join the unit of its reconstructed source.
    sources = {}
    for name in units:
        sources.setdefault(name.rsplit(".", 1)[0], []).append(name)
    for kind, item in pending:
        name = pending_name(item)
        stem = name if name.endswith(NO_CLASS) else name.rsplit(".", 1)[0]
        match = sources.get(stem, ())
        owner = unit(match[0] if len(match) == 1 else name, item["area"])
        owner["functions" if kind == "code" else "data"].append((item, False))
    return dict(sorted(units.items()))


def demangled_names(names):
    names = sorted(set(names))
    command = (shutil.which(os.environ.get("ARM_PREFIX", "arm-linux-androideabi-") + "c++filt")
               or shutil.which("c++filt"))
    if not command or not names:
        return dict(zip(names, names))
    output = subprocess.run([command, "-n"], input="\n".join(names) + "\n",
                            capture_output=True, text=True, check=True).stdout.splitlines()
    if len(output) != len(names):
        raise ValueError("demangler returned an unexpected number of names")
    return dict(zip(names, output))


def with_percentages(counts):
    def percentage(done, total):
        if not 0 <= counts[done] <= counts[total]:
            raise ValueError(f"{done} exceeds {total}")
        return 100 * counts[done] / counts[total] if counts[total] else 0.0

    code = percentage("matched_code", "total_code")
    return {**counts, "matched_code_percent": code, "fuzzy_match_percent": code,
            "matched_data_percent": percentage("matched_data", "total_data"),
            "matched_functions_percent": percentage("matched_functions", "total_functions"),
            "complete_code_percent": percentage("complete_code", "total_code"),
            "complete_data_percent": percentage("complete_data", "total_data")}


def total_measures(units):
    return with_percentages({key: sum(unit["measures"][key] for unit in units) for key in COUNTS})


def unit_reports(groups):
    names = demangled_names(item["name"] for group in groups.values() for item, _ in group["functions"])

    def size(items, matched_only=False):
        return sum(item["size"] for item, matched in items if matched or not matched_only)

    units = []
    for name, group in groups.items():
        functions, data = group["functions"], group["data"]
        sections = {}
        for item, matched in data:
            sections.setdefault(item["section"], []).append((item, matched))
        # The original source files are unknown, so no unit is reported as complete.
        measures = with_percentages({
            "total_code": size(functions), "matched_code": size(functions, True),
            "total_data": size(data), "matched_data": size(data, True),
            "total_functions": len(functions), "matched_functions": sum(m for _, m in functions),
            "total_units": 1, "complete_units": 0, "complete_code": 0, "complete_data": 0,
        })
        metadata = {"complete": False, "progress_categories": [group["area"]]}
        if group["source_path"]:
            metadata["source_path"] = group["source_path"]
        units.append({
            "name": name, "measures": measures,
            "sections": [{"name": section, "size": size(items),
                          "fuzzy_match_percent": 100 * size(items, True) / size(items),
                          "metadata": {"virtual_address": min(item["address"] for item, _ in items)}}
                         for section, items in sorted(sections.items())],
            "functions": [{"name": item["name"], "size": item["size"],
                           "fuzzy_match_percent": 100.0 if matched else 0.0,
                           "metadata": {"virtual_address": item["address"],
                                        "demangled_name": names[item["name"]]}}
                          for item, matched in sorted(functions, key=lambda row: row[0]["address"])],
            "metadata": metadata,
        })
    return units


def export(summary, records, out=BUILD):
    verified, probes = verified_symbols(records)
    symbols = read_table("symbols.tsv")
    units = unit_reports(group_units(game_functions(read_table("functions.tsv"), symbols),
                                     game_objects(symbols), verified))
    measures = total_measures(units)
    game = summary["game"]
    expected = {key: game[key] for key in ("total_code", "total_data", "total_functions")}
    expected["matched_code"] = sum(size for _, size in verified["code"])
    expected["matched_functions"] = len(verified["code"])
    for key, value in expected.items():
        if measures[key] != value:
            raise ValueError(f"unit totals disagree with game coverage for {key}: "
                             f"{measures[key]} instead of {value}")
    areas = sorted({unit["metadata"]["progress_categories"][0] for unit in units})
    categories = [{"id": area, "name": area, "measures": total_measures(
        [unit for unit in units if unit["metadata"]["progress_categories"] == [area]])} for area in areas]
    write_json(out / "report.json", {"version": 2, "measures": measures, "units": units,
                                     "categories": categories})
    write_json(out / "progress.json", {
        **measures,
        "scope": "gameloft_game_only",
        "data_scope": game["data_scope"],
        "unattributed_stored_data_bytes": game["unattributed_stored_data_bytes"],
        "verified_probe_functions": probes,
        "linked_code_bytes": measures["matched_code"],
        "linked_data_bytes": measures["matched_data"],
    })
    print(f"Verified {measures['matched_functions']}/{measures['total_functions']} game functions, "
          f"{measures['matched_code']}/{measures['total_code']} code bytes, "
          f"{measures['matched_data']}/{measures['total_data']} data bytes")
