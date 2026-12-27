# Contributing

## The workflow

1. Select an individual game function and inspect its evidence.
2. Record ownership when coordinating work in DECOMP_TASKS.md.
3. Write readable C/C++ under src/game/<area>/.
4. Compile, compare and verify the linked bytes at the retail address.
5. Record exact output and limitations, regenerate metadata, and open a PR.

## Retail input and setup

Supply your own libgl2jni.so with the hash in config/android-arm.json. Keep
binaries, assets and downloaded tools local. See docs/BUILDING.md for the
ARM tools and the state of the matching toolchain.

## Finding and preserving work

Use config/functions.tsv with origin=game and status=pending. Join
symbol_indices to config/symbols.tsv, and consult asm/functions.tsv for the
listing path. Source-file candidates and subsystem labels are inferences
recorded with evidence.

Save useful unmatched candidates and exact differences under
nonmatching/<area>/. They earn zero match credit.

## Writing and verifying source

Use file names supported by config/files.tsv where one exists, and record any
uncertainty. Mangled names do not encode ordinary function return types.

Add the source, flags and retail symbol addresses to config/android-arm.json
and the comparison paths to objdiff.json. After a confirmed source change:

```sh
python -m tools record
python -m tools catalogue
python -m tools progress
python -m tools build
```

Review config/android-arm-evidence.json and the generated table changes with
the source.

## Repository gates

Before committing, run:

```sh
python -m unittest discover -s tests -v
python -m tools.check_repository
python -m tools progress --check
```

CI has no retail input, so local verification against it remains essential.

## Commits and pull requests

Use a topic branch and a conventional commit subject. Keep a change to one
function, a small research family, or a focused tooling improvement. Include
the exact comparison output, commands, compiler settings and unresolved
limitations. Keep source reconstruction and porting work separate.
