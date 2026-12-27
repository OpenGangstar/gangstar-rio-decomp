# Data verification scope

The game data denominator covers classified named objects in .rodata,
.init_array, .data.rel.ro and .data. Overlapping ranges count once. Unnamed
storage is excluded and reported as unattributed_stored_data_bytes. BSS is
outside this denominator.

Selected data may contain pointers, so vtables and pointer tables can be
verified: their words and dynamic relocations must equal retail's. Compiler
relocations of other types, such as those of .init_array, are rejected. See
Verification in BUILDING.md.
