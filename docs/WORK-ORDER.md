# Research order

1. Establish the matching toolchain with a calibration probe; see BUILDING.md.
2. Match small functions without calls or GOT references to establish flags.
3. Bring in relocation-aware verification before larger functions.
4. Prefer functions with a verified relative in the sibling projects.
5. Preserve useful near matches with exact differences, and revisit them when
   new evidence changes the next experiment.

Miami Vindication shares many class names with this library. A shared name is a
lead; layouts, compiler and instruction set differ.
