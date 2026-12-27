# Android retail library analysis

A static audit of the supplied library. Function semantics and runtime
behavior are unverified. Reproduce it with `python -m tools analyze`, which
writes build/android-arm/analysis.json.
[BINARY-ANALYSIS.json](BINARY-ANALYSIS.json) is the committed snapshot.

## Identity and architecture

The file is libgl2jni.so, 15,331,160 bytes, SHA-256
`7ae2565ba667d79c638559cea45b3017c296a4c4f0c40041bdc3c1ce73c6a048`. The copy in
the examined version 1.2.2b APK, under lib/armeabi-v7a, is identical. That APK
is labeled as patched, so the library's agreement with an untouched store
release is unconfirmed.

It is a little-endian ELF32 ARM shared object, EABI5, with SONAME
`release/libandroid.so`. Its attributes identify ARMv7-A, VFPv3, four-byte
wchar_t, int-sized enums, eight-byte alignment and optimization for speed.
Tag_ABI_VFP_args is absent. Attributes describe the merged library and do not
establish the flags of each unit.

## Compiler evidence

The .comment section contains 819 `GCC: (GNU) 4.4.3` strings and one
`GCC: (GNU) 4.6 20120106 (prerelease)` string. The owner of the 4.6 record is
unknown. There is no DWARF information. GCC 4.4.3 from NDK r8e
reproduces small functions (see BUILDING.md), but the original NDK release and
most compiler flags are not established.

## Symbols

The library is stripped to `.dynsym`, which has 36,423 entries. They describe
31,180 distinct sized function extents: 31,122 ARM and 58 Thumb. Constructor
and destructor variants often share one extent.

Three kinds of evidence that Miami Vindication has are missing here:

- **File markers.** Source candidates come from 280 paths that assertions and
  logs left in .rodata, listed in config/files.tsv.
- **Mapping symbols.** The tools find ARM literal pools by following
  PC-relative loads (tools/literals.py). Other inline data is not detected, and
  Thumb literal pools are not marked.
- **Local names.** Sized functions cover 7,656,368 of the 9,560,680 .text
  bytes. The remaining 1,904,312 bytes hold file-local functions, padding or
  data, without names or sizes.

## Linkage

All 74,951 relocations are REL entries: 6,454 ABS32, 19 GLOB_DAT,
357 JUMP_SLOT and 68,121 RELATIVE. None targets an executable section. The 67
.init_array entries point to ARM code.

The library needs libOpenSLES, libGLESv2, libdl, liblog, libm, libc, libz and
libstdc++.

## Components

Version strings identify OpenSSL 1.0.2f, libpng 1.5.26 and libcurl 7.21.7.
Symbol names also show glitch, gameswf, glf, vox, Box2D, FreeType, libjpeg,
Boost, TinyXML, JsonCpp, stb_vorbis, Musepack, Gameloft's web and billing
libraries, and GNU libstdc++.

Function counts by area and component are in `classified_code` of the snapshot.
Functions without a matching rule stay unassigned and outside game progress.

## Open questions

- Which flags reproduce larger game functions, and which NDK release was used.
- Which file-local functions occupy the unnamed .text ranges.
- Ownership of the 1,444,931 unnamed bytes in the stored data sections.
