# Build and verification

## ARM tools

`disasm`, `disasm-all`, `analyze` and `fallback` call GNU binutils. Commands
use the `arm-linux-androideabi-` prefix by default. Set `ARM_PREFIX` to another
prefix or absolute path. The committed listings and analysis snapshot were
generated with binutils 2.19 from NDK r4b:

```sh
export ARM_PREFIX=arm-eabi-
python -m tools analyze
python -m tools disasm-all
```

## Matching toolchain

Not established. The retail library was built with GCC 4.4.3, and the build
tools require exactly that version. Before the first unit:

1. Pin an NDK release that contains arm-linux-androideabi GCC 4.4.3, with its
   SHA-256, in an installer under config/toolchain/.
2. Add a calibration probe under tests/probes/ and verify it. The Miami project
   used the libpng version function, which is `png_access_version_number` at
   0x8633a0 here.
3. Install the toolchain in the CI report job.

Until then `python -m tools build` and `ci` have no units to verify and report
zero progress.

## Commands

| Command | Result |
| --- | --- |
| configure | Local catalogue, section slices and target objects |
| catalogue | config/files.tsv, symbols.tsv and functions.tsv |
| progress | Function statuses and the README table; --check only compares |
| disasm NAME | One function on standard output |
| disasm-all | Listings and index under asm/ |
| record | Verify units and update config/android-arm-evidence.json |
| build | Verify units against the recorded evidence and write the report |
| ci | Verify units without the retail library |
| fallback NAME | Reassembled retail bytes, without match credit |

Use --address with the symbol value when a name is ambiguous. Library listings
are optional and stay local:

```sh
python -m tools disasm-all --include-vendored --asm-root build/full-disassembly
```

## Verification limits

A function counts after its compiled and linked bytes equal the retail bytes at
the retail address. The verifier rejects symbols touched by relocations, so
functions that call others or read globals through the GOT need tooling that
Miami Vindication added later and this repository does not have yet.
