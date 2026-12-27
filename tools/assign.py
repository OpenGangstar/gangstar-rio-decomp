"""Lease every pending game function to exactly one worker.

Usage: python -m tools.assign WORKERS

All functions of a class go to the same worker, so no two workers can edit the
same function or source file. Writes config/leases.tsv.
"""

import csv
import sys
from collections import defaultdict

from .attribution import outer_scope
from .catalogue import write_tsv
from .project import ROOT


def table(name):
    with (ROOT / "config" / name).open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream, delimiter="\t"))


def main():
    workers = int(sys.argv[1])
    names = {row["index"]: row["name"] for row in table("symbols.tsv")}
    groups = defaultdict(list)
    for row in table("functions.tsv"):
        if row["origin"] == "game":
            aliases = [names[index] for index in row["symbol_indices"].split(",")]
            groups[outer_scope(aliases[0]) or "globals"].append((row, aliases))
    load = {f"w{number:02d}": 0 for number in range(1, workers + 1)}

    def pending(members):
        # Small functions cost more effort per byte than large ones.
        return sum(int(row["size"]) + 60 for row, _ in members if row["status"] != "matched")

    result = []
    for group, members in sorted(groups.items(), key=lambda item: (-pending(item[1]), item[0])):
        owner = min(load, key=lambda worker: (load[worker], worker))
        load[owner] += pending(members)
        for row, aliases in members:
            result += [(name, row["address"], row["size"], row["area"], group, owner) for name in aliases]
    if len({row[0] for row in result}) != len(result):
        raise SystemExit("a symbol was leased twice")
    result.sort(key=lambda row: (row[5], row[4], int(row[1], 0)))
    write_tsv(ROOT / "config/leases.tsv", ("symbol", "address", "size", "area", "group", "owner"), result)
    for worker, size in load.items():
        rows = [row for row in result if row[5] == worker]
        print(worker, len(rows), "functions", len({row[4] for row in rows}), "classes", size)


if __name__ == "__main__":
    main()
