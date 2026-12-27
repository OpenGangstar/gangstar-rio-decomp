# Build and verification

## Toolchain

The project uses GCC 4.4.3 and binutils 2.19 from Android NDK r8e. On Windows,
the installer downloads Google's archive (435 MB), checks its SHA-256, extracts
the ARM GCC 4.4.3 folder and prints its bin directory:

```sh
python config/toolchain/setup_windows.py toolchain
export PATH="$PWD/toolchain/android-ndk-r8e/toolchains/arm-linux-androideabi-4.4.3/prebuilt/windows/bin:$PATH"
```

These are native Windows programs and need no Cygwin. CI uses the same archive.
There is no Linux installer yet.

Commands use the `arm-linux-androideabi-` prefix. Set `ARM_PREFIX` to use
another prefix or an absolute path. The build requires compiler version 4.4.3;
the original game's exact NDK release is not established.

## Calibration

`tests/probes/libpng.c` holds five libpng functions that compile to the retail
bytes with these flags:

```text
-O2 -march=armv7-a -mfloat-abi=softfp -mfpu=vfpv3-d16 -fPIC
```

The probe earns no game progress, and it does not distinguish `-O2` from `-O3`
or `-Os`, or one VFP option from another. ARMv5TE flags do not match. An uncommitted
experiment also reproduced the four `MyMath::Clamp` and `MyMath::Overflow`
functions with `-O2` and `-O3`; `-Os` failed on the float versions and
`-mtune=xscale` failed on all four. Settle flags for each unit separately.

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
