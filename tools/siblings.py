"""Find existing source for Rio functions in the two sibling decompilations.

Usage: python -m tools.siblings OWNER [--class NAME]
       python -m tools.siblings --symbol MANGLED_NAME [--symbol ...]

Reads ../gangstar-mv-decomp and ../gangstar-wch, and never writes to them. "match"
is source verified against that game, "nonmatching" is an unfinished candidate and
"signature" is a match whose class and method agree but whose parameters differ.
Every result still has to match Rio's own bytes.
"""

import argparse
import csv
import json
import re
from collections import defaultdict

from .integrate import LEASES
from .project import ROOT, run_piped

GAMES = ROOT.parent
PROJECTS = ("gangstar-mv-decomp", "gangstar-wch")


def method(name):
    """Return the class and method part of a mangled name, without parameters."""
    if not name.startswith(("_ZN", "_ZNK")):
        return None
    rest, parts = re.sub(r"^_ZNK?", "", name), []
    while match := re.match(r"\d+", rest):
        end = match.end() + int(match[0])
        parts.append(rest[match.end():end])
        rest = rest[end:]
    special = re.match(r"[CD]\d", rest)
    if special:
        parts.append(special[0])
    return tuple(parts) if len(parts) > 1 else None


def matched_sources():
    """Map each matched sibling symbol to its {project: source paths}."""
    found = defaultdict(lambda: defaultdict(set))
    config = json.loads((GAMES / PROJECTS[0] / "config/android-arm.json").read_text(encoding="utf-8"))
    for unit in config["units"].values():
        for name in unit["symbols"]:
            found[name][PROJECTS[0]].add(unit["source"])
    for path in (GAMES / PROJECTS[1] / "config/matches").rglob("*.json"):
        record = json.loads(path.read_text(encoding="utf-8"))
        text = json.dumps(record)
        source = record.get("source") if isinstance(record, dict) else None
        if source:
            for name in set(re.findall(r'"(_Z\w+|[A-Za-z]\w+)"', text)):
                if name.startswith("_Z"):
                    found[name][PROJECTS[1]].add(source)
    return found


def candidates(project):
    """Return the text of every unfinished source in a project."""
    return {path.relative_to(GAMES / project).as_posix(): path.read_text(encoding="utf-8", errors="replace")
            for path in (GAMES / project / "nonmatching").rglob("*")
            if path.suffix in {".cpp", ".c", ".h"}}


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("owner", nargs="?")
    parser.add_argument("--class", dest="group")
    parser.add_argument("--symbol", action="append", default=[])
    args = parser.parse_args()
    if not args.owner and not args.symbol:
        parser.error("give an owner or --symbol")
    with LEASES.open(encoding="utf-8", newline="") as stream:
        rows = [row for row in csv.DictReader(stream, delimiter="\t")
                if row["symbol"] in args.symbol or (args.owner == row["owner"]
                                                    and args.group in (None, row["group"]))]
    found = matched_sources()
    methods = defaultdict(set)
    for name in found:
        if key := method(name):
            methods[key].add(name)
    unfinished = {project: candidates(project) for project in PROJECTS}
    totals = defaultdict(int)
    groups = defaultdict(lambda: defaultdict(int))
    for row in rows:
        name, key = row["symbol"], method(row["symbol"])
        lines = [f"match {project}/{source}" for project, sources in found.get(name, {}).items()
                 for source in sorted(sources)]
        if not lines and key:
            lines = [f"signature {project}/{source} ({other})" for other in sorted(methods[key])
                     for project, sources in found[other].items() for source in sorted(sources)]
        if key:
            text = re.compile(rf"\b{re.escape(key[-2])}::~?{re.escape(key[-2] if key[-1][0] in 'CD' and key[-1][1:].isdigit() else key[-1])}\s*\(")
            lines += [f"nonmatching {project}/{path}" for project, files in unfinished.items()
                      for path, body in files.items() if text.search(body)]
        kind = lines[0].split()[0] if lines else "none"
        totals[kind] += 1
        groups[row["group"]][kind] += 1
        if args.symbol or args.group:
            print(f"{row['address']} {row['size']:>6} {name}")
            print("\n".join(f"    {line}" for line in lines) or "    none")
    if args.owner and not args.group:
        for group, counts in sorted(groups.items(), key=lambda item: -item[1]["match"]):
            print(f"{group}: " + ", ".join(f"{count} {kind}" for kind, count in sorted(counts.items())))
    print(f"{len(rows)} functions: " + ", ".join(f"{count} {kind}" for kind, count in sorted(totals.items())))
    return 0


if __name__ == "__main__":
    run_piped(main)
