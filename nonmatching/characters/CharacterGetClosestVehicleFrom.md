# Character::getClosestVehicleFrom, open

The draft is in `Character.cpp`. The best copy of it has 34 of 220 different words. Only r1 and r2 of `begin` (group) and
`doorCount` are exchanged. Round 20 (w02), three attempts:

- The register allocator colours the heavier value first, and that one gets r2. `begin` weighs 1,580 and `doorCount` 820.
- Tried: 31 combinations of late templates, 35 forms with own variables for the two tests of this character's group,
  47 forms with iterator objects and other pointer types.
