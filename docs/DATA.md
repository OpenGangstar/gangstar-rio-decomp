# Data verification scope

The game data denominator covers classified named objects in .rodata,
.init_array, .data.rel.ro and .data. Overlapping ranges count once. Unnamed
storage is excluded and reported as unattributed_stored_data_bytes. BSS is
outside this denominator.

The verifier requires compared symbols to be free of relocations. Vtables,
initializer arrays and other pointer data need additional verification work.
