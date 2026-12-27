# Repository layout

| Path | Purpose |
| --- | --- |
| asm/functions.tsv | Game-only listing index |
| asm/<area>/*.s | Retail analysis listings |
| config/functions.tsv | All sized function extents, aliases, origin and status |
| config/files.tsv | Source paths embedded in .rodata, with their addresses |
| config/symbols.tsv | Section-backed defined symbols with attribution evidence |
| config/android-arm.json | Fingerprint, source units, flags and addresses |
| config/android-arm-evidence.json | Recorded hashes and inventory totals |
| config/areas.json | Explicit component and subsystem rules |
| config/toolchain/ | Checksum-pinned toolchain installer |
| src/game/ | Selected C/C++ reconstructions |
| nonmatching/ | Preserved candidates and experiment notes |
| docs/ | Analysis, build procedure and matching evidence |
| tools/ | Python analysis, verification, catalogue and progress commands |
| tests/ | Tooling regression tests and calibration probes |
| baselib/ | Ignored, user-supplied retail library |
| build/ | Ignored objects, section slices, linked images and reports |

The function table groups exact aliases by address, size, mode and section. Its
symbol_indices column joins to config/symbols.tsv, whose index is the entry
number in .dynsym. origin=game selects the research queue. Library and
unassigned entries have excluded status.
