# Selected-function research procedure

Follow AGENTS.md, CONTRIBUTING.md and the user's research scope.

## Select and claim

Use config/functions.tsv with origin=game and status=pending as the research
queue. Consult docs/WORK-ORDER.md. Confirm the target's symbol, address,
size, instruction mode and attribution evidence before changing source.

## Analyze

Read the annotated assembly and related verified source in the sibling
projects. Separate observed field accesses from inferred types or layouts.
Calls to file-local functions show no name; record their addresses.

## Compile, compare and verify

Write readable C/C++ under src/game/<area>/ and configure the isolated unit in
config/android-arm.json and objdiff.json. Change source or flags only with a
testable hypothesis. Never patch compiler output or substitute inline
instruction sequences for the reconstruction.

Use python -m tools record only after reviewing the target and settings. It
compiles, verifies object bytes and linked placement, and records retail
hashes. Then regenerate catalogues and progress and run python -m tools build.

Record exact output and limitations in docs/matches/ for new experiments.

## Bound investigations

Use a default first pass of six candidate iterations. Stop earlier if three
materially different candidates produce identical unmatched bytes. Preserve
the best source, flags, exact differences and next hypothesis under
nonmatching/<area>/.

## Integrate

Review affected existing matches and run all repository gates. Update the
function registry and include exact verification output in the pull request.
Report failures and unverified metadata plainly.
