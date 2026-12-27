# Repository workflow

This repository researches the pinned Android libgl2jni.so of Gangstar Rio
through individually selected functions and reproducible verification tools.
Follow the user's current task and stop condition. Project documentation
does not override the user's instructions.

## Before changing work

Read README.md, CONTRIBUTING.md, docs/BUILDING.md, docs/ANALYSIS.md,
docs/ATTRIBUTION.md and DECOMPILATION-AGENT.md. Inspect Git status and
preserve unrelated changes.

Use Python 3.11 or newer. The retail compiler is GCC 4.4.3; compiler settings
must be established per unit. West Coast Hustle and Miami Vindication code
provides references, with Rio addresses, layouts and behavior verified
separately.

## Evidence and scope

Count only compiler-produced game bytes verified against the pinned image.
Keep engine, framework, runtime and third-party components outside game
progress. Calibration probes and assembly fallbacks earn zero game credit.
Document inferred types, partial layouts and unverified metadata.

Commit asm/functions.tsv with its indexed listings. Keep retail binaries,
assets, objects and downloaded tools local.

The files under config/*.tsv are generated. Regenerate them with
python -m tools catalogue using the supported retail binary. Update statuses
and the README progress block with python -m tools progress. Neither file
deletion nor instruction similarity establishes a match.

## Coordination

When agents are used, allocate distinct functions through config/leases.tsv; see
DECOMP_TASKS.md and docs/WORKERS.md.
Each active target has one owner. Coordinate shared headers and tool changes
centrally.

## Gates and Git

Use topic branches and conventional commit subjects. Open a pull request
against main, include exact comparison output, and require passing checks
before a merge authorized by the user.

Before committing, run:

```sh
python -m unittest discover -s tests -v
python -m tools.check_repository
python -m tools progress --check
```

When source or verification settings change, also run the retail build.

## Push reports and ByteMatch

After every push, tell the user the verified code match percentage for the
pushed commit, `100 * matched_code / total_code`, with both byte counts. While
verification is pending, say so and follow up with the result.

After a merge or a push to main, confirm that CI succeeded and published the
`android-arm_report` artifact for that commit. Check that ByteMatch shows that
commit and that its measures agree with the artifact, and follow up on any
failed job, delayed import or discrepancy. Never present a pull request report
as main.
