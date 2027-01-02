# Character::canSeeTarget, open

The draft is in `Character.cpp`: 1,688 of 1,664 bytes. Round 25 (w16), one attempt with 20 variants:

- Retail calls the first `FactionsManager::getInstance()`. The draft expands it, which costs about 12 instructions. The draft is only
  6 instructions too long, so about 6 others are missing elsewhere.
- The group search in a late helper (an inline template with an extern template), together with `isInAVehicle()` in place of `isRiding()`,
  gives 1,664 bytes. The size is a coincidence: 398 words differ and `getInstance()` is still expanded.
- At most 225 of 416 instructions agreed in any variant (`getInstance()` marked as used, `isInAVehicle()`, no helper, 1,668 bytes).

Round 37 (w13), six attempts, about 150 variants, no match. The newer draft is `CharacterCanSeeTarget.cpp` (1,688 bytes); the older one in
`Character.cpp` was left unchanged, because that file belongs to w02. Solved:

- The first `getInstance()` stays a call because the retail file reached its growth limit. `--param large-unit-insns=365` with
  `inline-unit-growth=0` and `getInstance()` marked as used (for its other callers) give the order of retail: both vehicle tests and the
  `getInstance()` in the loop are expanded (351, 353, 366 instructions), then GCC stops. Without "used" on it the second vehicle test
  has the priority 1769 against 1500 and stays a call.
- The distances 4,000,000, 2,000,000 and 1,000,000 are `range * range`, where an inline getter gives 2000 in a vehicle and 1000 otherwise.
  The vehicle state is then tested twice, as in retail. This took the comparison from 170 to 125 missing lines (1,652 bytes, with the
  older order of the arms and without "used" on `getInstance()`).
- The stack slots show the order of the arms: the head node before the vehicle for the eye, the own `TestRay()` before that of the
  vehicle, and a target that is not human before one in a vehicle and one on foot.

Open:

- The blocks. Retail keeps the target that is not human in the main path and puts the human one behind the function. `!isHuman()` gives the
  right slots but moves the human side into the main path; `isHuman()` also has it there with the limit above. The combination of the
  older order of the arms with "used" on `getInstance()` was not compiled.
- The color of the line: retail builds white and red in one piece each, here every byte is chosen on its own.
- The flag at +0xb6f: retail has a branch, here the block becomes conditional instructions.
- The compare of the distance has its operands exchanged since the getter (12 forms of the condition and the target do not change it).
- `setTargetLastKnowPosition()`: retail passes `object` as the object and reads the table of functions through the other register.
