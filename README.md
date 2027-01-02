# Gangstar Rio: City of Saints — decompilation

[![CI](https://github.com/OpenGangstar/grio-decomp/actions/workflows/ci.yml/badge.svg)](https://github.com/OpenGangstar/grio-decomp/actions/workflows/ci.yml)
[![Code](https://bytematch.dev/OpenGangstar/grio-decomp.svg?mode=shield&label=Code&measure=matched_code_percent)](https://bytematch.dev/OpenGangstar/grio-decomp)
[![Functions](https://bytematch.dev/OpenGangstar/grio-decomp.svg?mode=shield&label=Functions&measure=matched_functions)](https://bytematch.dev/OpenGangstar/grio-decomp)

A reverse-engineering research and matching-decompilation project for the
Android native library of **Gangstar Rio: City of Saints** (Gameloft).

The project analyzes `libgl2jni.so` and verifies selected C/C++
implementations against its retail bytes. Only classified Gameloft game
code contributes to game progress.

## Progress

Counts and subsystem labels come from the pinned retail library and the
repository's attribution rules.

<!-- progress:start -->
| Area | Functions | Code bytes | Matched bytes |
| --- | ---: | ---: | ---: |
| ai | 177 | 49,672 | 49,672 |
| app | 310 | 108,108 | 108,108 |
| audio | 179 | 50,072 | 50,072 |
| characters | 859 | 294,472 | 286,324 |
| combat | 229 | 58,316 | 58,316 |
| core | 385 | 114,264 | 114,264 |
| hud | 532 | 117,968 | 117,968 |
| input | 283 | 36,368 | 36,368 |
| meta | 373 | 60,612 | 60,612 |
| missions | 352 | 59,372 | 59,372 |
| persistence | 566 | 96,356 | 96,356 |
| rendering | 559 | 233,720 | 228,256 |
| scripting | 2,648 | 242,544 | 242,544 |
| ui | 753 | 267,448 | 222,044 |
| vehicles | 680 | 275,244 | 266,772 |
| world | 887 | 307,384 | 296,336 |
| **total** | **9,772** | **2,371,920** | **2,293,384** |
<!-- progress:end -->

Classified file-backed game data covers 69,784 bytes. 55,984 of them, mostly
vtables, are verified the same way, as units of config/android-arm.json.
Another 1,444,931 stored bytes lie outside all named object extents in the
selected data sections, and their ownership is unresolved.

## What the retail library provides

| Evidence | Finding |
| --- | --- |
| Game version | 1.2.2b, `lib/armeabi-v7a/libgl2jni.so` in the APK |
| Architecture | ELF32, little-endian ARMv7-A, EABI5, VFPv3 |
| Instruction modes | 31,122 ARM and 58 Thumb function extents |
| Symbols | `.dynsym` only: names, addresses and sizes of exported functions |
| Source inventory | 280 source paths embedded in `.rodata` |
| Compiler records | 819 GCC 4.4.3 strings and one GCC 4.6 prerelease string |
| Debug evidence | None |

The library is stripped of its static symbol table. File markers, mapping
symbols and the names of file-local functions are gone, and 1,904,312 bytes
of `.text` lie outside every sized exported function. See the
[binary analysis](docs/ANALYSIS.md).

## Repository layout

```text
asm/
  functions.tsv          game-only listing index
  <area>/*.s             annotated game-function disassembly
config/
  android-arm.json       retail fingerprint and verification units
  android-arm-evidence.json
                         recorded retail hashes and inventory totals
  areas.json             explicit subsystem and component rules
  functions.tsv          full function catalogue with game-only statuses
  files.tsv              source paths embedded in the library
  symbols.tsv            section-backed defined symbol map
  toolchain/             checksum-pinned toolchain installer
docs/                    build, attribution and binary-analysis findings
nonmatching/             preserved research candidates and experiment notes
src/game/<area>/         matched C/C++ reconstructions
tests/                   tooling regression tests
tools/                   ELF analysis, disassembly, build and report tools
baselib/                 user-supplied retail library, Git-ignored
build/android-arm/       local catalogues, section slices, objects and reports
```

The sixteen areas follow the organization of the West Coast Hustle and Miami
Vindication projects.

## Getting started

Install Python 3.11 or newer; the tools use only the standard library.
Supply your own copy of the library:

```sh
git clone https://github.com/OpenGangstar/grio-decomp.git
cd grio-decomp
mkdir -p baselib
cp /path/to/libgl2jni.so baselib/libgl2jni.so
python -m tools configure
python -m tools catalogue
```

The required SHA-256 is:

```text
7ae2565ba667d79c638559cea45b3017c296a4c4f0c40041bdc3c1ce73c6a048
```

Alternatively, pass `--baselib /path/to/libgl2jni.so` or
`--baselib /path/to/game.apk` before the subcommand. Verification and
disassembly need the ARM toolchain, described in
[Build and verification](docs/BUILDING.md).

## Documentation

- [Build and verification](docs/BUILDING.md)
- [Retail-library analysis](docs/ANALYSIS.md)
- [Reproducible metadata snapshot](docs/BINARY-ANALYSIS.json)
- [Gameplay-area attribution](docs/ATTRIBUTION.md)
- [Data scope](docs/DATA.md)
- [Repository layout](docs/LAYOUT.md)
- [Research order](docs/WORK-ORDER.md)
- [Contribution workflow](CONTRIBUTING.md)
- [Research procedure](DECOMPILATION-AGENT.md)
- [Agent instructions](AGENTS.md)
- [Function registry](DECOMP_TASKS.md)

## Status

The catalogue, attribution rules, game listings, tooling and CI reporting are
in place. The GCC 4.4.3 toolchain reproduces a libpng calibration probe. No
game function is verified yet.

## Related work

- [Gangstar: West Coast Hustle decompilation](https://github.com/OpenGangstar/gangstar-wch-decomp)
- [Gangstar: Miami Vindication decompilation](https://github.com/OpenGangstar/gangstar-mv-decomp), the origin of these tools
- [objdiff](https://github.com/encounter/objdiff) provides object comparisons and the progress-report schema

## Legal

The original library, game packages, retail assets and downloaded toolchains
remain user-supplied local inputs. Project licensing is recorded in
[LICENSE](LICENSE).
