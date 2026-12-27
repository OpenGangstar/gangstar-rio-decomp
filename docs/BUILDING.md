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
| locals UNIT | Retail addresses of the unnamed targets a unit refers to |
| fallback NAME | Reassembled retail bytes, without match credit |

Use --address with the symbol value when a name is ambiguous. Library listings
are optional and stay local:

```sh
python -m tools disasm-all --include-vendored --asm-root build/full-disassembly
```

## Verification

A function counts after its compiled bytes equal the retail bytes at the retail
address. Calls, strings and GOT loads leave relocations in the object, and one
unit cannot reproduce the retail GOT by linking. `tools/relocate.py` therefore
computes the relocated bytes with the ARM ELF formulas. GNU ld then links the
unit, and every relocation must agree with its result: branches and the GOT base
exactly, GOT loads by the slot's contents, and other words after allowing for
where ld placed the target.

Each referenced symbol is bound by its identity:

| Reference | Bound to |
| --- | --- |
| Function or object in the retail .dynsym | Its retail address |
| Import | Its retail PLT entry, or its GLOB_DAT slot |
| GOT load | The retail slot holding that symbol's address |
| String, static object or static function | An address in the unit's `locals` |
| Hidden symbol without a retail name, such as `__dso_handle` | An address in the unit's `locals` |

To add a unit whose source refers to unnamed targets:

1. Add the unit to `config/android-arm.json` without `locals`.
2. Run `python -m tools locals UNIT` and copy the printed `locals` into the unit.
3. Run `python -m tools record`.

`locals` derives the addresses from the retail words, so check that they make
sense. The verifier compares the contents of every unnamed target the object
defines with retail, and rejects an address inside a named symbol or overlapping
another target. For zero-initialized statics it can check only the location and
size. For hidden symbols the object does not define, it can check only the location.

Bindings are stored in `config/android-arm-evidence.json`, so CI verifies
without the retail library. A bound target earns no credit unless it is itself
a selected symbol.

Selected data may contain pointers. Its dynamic relocations, including import
names, must equal retail's.

objdiff compares `build/android-arm/resolved/`, a copy of each object with the
computed bytes in place. That copy is for viewing only and is written even when
a function of equal size does not match yet.

### Limits

- Each selected symbol must start its own section (`-ffunction-sections`,
  `-fdata-sections`).
- Relocations from Thumb code, branches from ARM to Thumb code, absolute
  addresses in code, common symbols, wide merged strings and TLS are rejected.
- Exception tables are not compared.
- No retail function that refers to a static function has been verified yet.
  That case was only checked against GNU ld with a synthetic unit.

`tests/probes/relocations.cpp` exercises these paths on seven library functions
and one vtable, which earn no game progress. Its libpng function needs
`-fno-strict-aliasing`.

## Progress and ByteMatch

Progress is tracked at https://bytematch.dev/OpenGangstar/gangstar-rio-decomp. CI uploads
`build/android-arm/report.json` as the `android-arm_report` artifact, and
ByteMatch imports it from successful runs on main. No upload token is needed.
`python -m tools ci` writes the same report locally.

The report lists every classified game function and data object, grouped into
units under their gameplay area:

- A verified symbol belongs to its reconstructed source file, which the unit
  links to.
- An open symbol belongs to the retail source file named by an embedded path,
  such as `vehicles/Vehicle.cpp`, or otherwise to its class, such as
  `ui/CharacterTab`. It joins the reconstructed source of the same area and name
  when there is one.
- Symbols without either appear under `<no-class>`.

Class units are an organization for the viewer, not a claim about original
source files. For that reason no unit is reported as complete, and the fully
linked measures stay at zero. Open functions count as 0% matched, so the fuzzy
percentage equals the matched percentage.

The exporter fails unless the unit totals equal the retail inventory. Library
functions and calibration probes are not part of the report.
