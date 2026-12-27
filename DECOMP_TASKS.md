# Function research registry

## Goal

Decompile Gangstar Rio completely: every classified game function rebuilt from
C++ and byte-matched, 9,520 of 9,520 functions and 2,303,808 of 2,303,808 code
bytes, as reported by `python -m tools build`. The goal is not met before that.

One coordinator manages sixteen workers, `w01` to `w16`, until the goal is met.
No two workers work on the same function at the same time. Workers use Ghidra's
MCP server and follow [docs/WORKERS.md](docs/WORKERS.md).

## Ownership

`config/leases.tsv` is the registry: one owner for every game function, assigned
by class with `python -m tools.assign`. `python -m tools.worklist` shows each
owner's verified progress. Reassign only while no worker is running.

Match credit comes only from verified evidence and generated progress.
