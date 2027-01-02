# Character::getClosestVehicleFrom, open

The draft is in `Character.cpp`; the best copy has 34 of 220 different words: r1 and r2 of `begin` (group) and `doorCount` are exchanged.
The allocator colours the heavier value first, and that one gets r2: `begin` weighs 1,580, `doorCount` 820, `end` 740.

- Retail's order needs `begin` between 740 and 820. Its uses in the first test alone weigh about 800, so retail probably splits
  it after that test or has colder blocks behind it. None of about 700 stored older forms has the pair right.
- Rounds 20 and 21 (w02), 4 attempts: late templates (31), own variables (35), iterator and pointer types (47), const iterators (8).
- Round 23 (w02), 1 attempt: `isCop()` or the draft's helper at each of the four tests (33 forms): the same 34 words or more.
- Round 22 (w02), 1 attempt: the group as a real vector, for both reads or for one (13 forms, 2 did not compile): 876 to 912 bytes, not closer.
- Round 33 (w03), 3 attempts, no gain. Behind each of the 69 `src/game/characters/Character*.cpp` files (one did not compile): 59 give the
  same 34 words, the others are worse, so no neighbour there changes the numbering. Helpers for the driver, the group of the character and
  the last test, early and late, and nested or separate tests (20 forms, 2 did not compile): 34 words or more.
  Both weights follow the same estimates, and the only test of 50 percent near them (`unoccupied`) guards only one of the
  ways to the second use of `begin`; the vehicles without a driver reach that use without it.
