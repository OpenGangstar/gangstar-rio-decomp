"""List the functions leased to one worker, or summarize every worker.

Usage: python -m tools.worklist [OWNER] [--class NAME] [--all]

Shows open functions, smallest class total first. A function counts as done
once the coordinator has verified it.
"""

import argparse
import csv
from collections import defaultdict

from .integrate import LEASES
from .project import ROOT, run_piped


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("owner", nargs="?")
    parser.add_argument("--class", dest="group")
    parser.add_argument("--all", action="store_true", help="include finished functions")
    args = parser.parse_args()

    def table(path):
        with path.open(encoding="utf-8", newline="") as stream:
            return list(csv.DictReader(stream, delimiter="\t"))

    # The coordinator verifies a frozen copy while workers run, and publishes its result here.
    verified = ROOT / "build/verified/functions.tsv"
    source = verified if verified.exists() else ROOT / "config/functions.tsv"
    done = {row["address"] for row in table(source) if row["status"] == "matched"}
    paths = {int(row["value"], 0) & ~1: row["path"] for row in table(ROOT / "asm/functions.tsv")}
    owners = defaultdict(lambda: defaultdict(list))
    for row in table(LEASES):
        owners[row["owner"]][row["group"]].append(row)
    if not args.owner:
        for owner, groups in sorted(owners.items()):
            rows = {row["address"]: int(row["size"]) for members in groups.values() for row in members}
            matched = rows.keys() & done
            print(f"{owner} {len(matched)}/{len(rows)} functions, "
                  f"{sum(rows[key] for key in matched)}/{sum(rows.values())} bytes")
        return
    groups = owners[args.owner]
    for group in sorted(groups, key=lambda name: sum(int(row["size"]) for row in groups[name])):
        if args.group and group != args.group:
            continue
        rows = [row for row in groups[group] if args.all or row["address"] not in done]
        if not rows:
            continue
        areas = sorted({row["area"] for row in groups[group]})
        print(f"\n{group} ({', '.join(areas)}): {len(rows)} open, {sum(int(row['size']) for row in rows)} bytes")
        if args.group:
            for row in rows:
                print(f"  {row['address']} {row['size']:>6} {row['symbol']}  asm/{paths[int(row['address'], 0)]}")


if __name__ == "__main__":
    run_piped(main)
