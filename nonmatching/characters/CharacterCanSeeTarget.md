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

Round 38 (w13), no match; the code is unchanged (1,688 bytes, 143 missing lines without branch targets and stack offsets).

- The older order of the arms with "used" on `getInstance()`: also 1,688 bytes, 149 missing lines. The limits 355 and 357 give the same.
  All 16 mixtures of the older and the newer order in the loop, the eye, the target and the ray lie between 143 and 164.
- `-fno-early-inlining` (without the two parameters): 1,736 and 1,744 bytes, 235 to 239 missing lines. It is no new base here.
- The flag at +0xb6f: 12 forms (`visible` stored before or after the flag, as an expression, `else if`, a local player) still become
  conditional instructions. Two give 1,684 bytes with the same 149 missing lines; `else if` gives 147.
- The color of the line: two calls give 1,564 bytes, a local color is worse (161). A helper that chooses the color, expanded early or
  late, changes nothing for the line. Used for the circle as well it gives 1,672 bytes and 154 missing lines. The circle takes its color
  by reference, and there GCC already builds white and red in one piece as in retail; the line takes it by value.
- With a late helper the growth limit must rise (369 to 377 for two returns, 361 to 369 for one expression) for the same result.

Round 39 (w13), six attempts, no match; the code is unchanged (1,688 bytes, 143 missing lines).

- The color of the line. The symbol of `GS3DStuff::drawLine()` takes `SColor` by value, so only a layer in front of it can take a
  reference. Such a layer expanded early, a local reference, a pointer and two named colors: 159 to 164 lines, still byte by byte. A
  late layer needs a growth limit of 391 to 399 and then gives the same 164. `SColor::set()` in both arms, as in
  `CharacterDebugFollowPath.cpp`: 160 to 174 lines.
- The compare of the distance: 13 forms (range in a local before or after the distance, negated and strict compares, helpers) keep the
  exchanged operands. The distance from a late helper gives 195 to 204 lines, or 143 with the operands unchanged.
- The flag at +0xb6f: `switch` (three forms), a branch hint both ways and an empty first arm still become conditional instructions.

Round 37 of w07, six attempts (10, 8, 8, 7, 17 and 14 variants), no match. The draft is now 1,676 bytes and has all 19 calls of retail. With
the color below it is 1,664 bytes, and 310 instead of 247 of its instructions equal retail when stack offsets and branch targets are ignored.

- The surplus was a copied block. GCC copied the block with the second `isCurrentPlayer()` behind the vehicle arm of the target, because it
  copies a small block when the jump into it has a frequency of 1,000 or more. The arm had 1,657, since a pointer test counts as 85 percent.
  `hasVehicle()`, expanded late, returns bool: 50 percent, 974, no copy. It needs a growth limit of 369 to 377.
- The register of the object: the vehicle in a variable of its own puts `object` in r6, as in retail.
- The color of the line: a union of the four bit fields and one `unsigned int` in `SColor`, filled in the body of the constructor, gives
  white and red in one piece as in retail, and 12 bytes less. Plain bytes, an array or only the body do not. The change belongs in
  `CharacterInternal.h`, so the draft does not have it. The five files in src/game/characters that use both the header and `SColor`
  compile to the same code with it; `nonmatching/rendering/GS3DStuffDraw.cpp` was not checked.

Still open, with the union:

- The order of the late blocks. Retail: vehicle for the eye, vehicle for the ray, human target, group search. Here the human target comes
  first, then the group search, and the ray's vehicle after the constants. `isInAVehicle()` in place of `isRiding()` for the eye, the ray or both, the arms
  in the other order, `!isHuman()`, `isPerson()` and a branch hint do not give it.
- The flag at +0xb6f (four more forms), the compare of the distance, and the last `GetPosition()`. Passing `object` there exchanges
  registers in the rest of the function.
- Two constant loads in the block that draws the circle stand in another order.

Round 38 of w07, on the base of 1,664 bytes (219 words). The draft now has 1,664 bytes and 202 words. In lines of the disassembly it went from
276 to 258 that differ at the same address, and from 26 to 10 before +0x294. The blocks behind +0x50c
stand one instruction too early, so most of the lines there differ only for that reason.

Solved:

- The order of the components x, y, z, one pair of float registers and the two constant loads of the circle had one cause: retail stores each
  component before it computes the next one. `difference()` in `CharacterInternal.h` has that form; the operators of `Character.h` do not.
- The vehicle for the eye, the vehicle for the ray and the human target now stand in retail's order. `const bool human` with
  `if (human && getVehicle()) ... else if (!human) ...` gives the human arm 29 percent: only this arm is guarded by the test, so only it gets
  the estimate for a call. `hasVehicle()` and its mark are no longer needed.

Open, in the order of the words that hang on them:

- The group search (+0x42c; with the blocks that it moves, +0x294 to +0x50c, 158 of the 258 lines). Retail has it behind the human target, here it comes first of the late
  blocks. GCC puts a block first if it waited one round and its predecessor ends a trace. Six attempts (9, 7, 21, 5, 12 and 11 variants: tests of
  the entry, one return at the end, a shared helper for player and vehicle, helpers for the aim and for the cover test).
  A lower frequency of the main path puts it behind the vehicle for the eye, but then the entry no longer agrees.
- The registers of position.X and position.Z (s18 and s16 in retail, exchanged here) and the slots of the positions of the target that is not human
  and of the one in a vehicle. The three components have equal sums, so their numbers decide. Three attempts (7, 12 and 7 variants).
- The flag at +0xb6f (5 words). The RTL has retail's blocks until the third if-conversion, which makes the store conditional (IF-CASE-1). Two
  attempts (4 and 6 variants: type of `visible`, setters, helpers, `|=`, a volatile store as a diagnosis) change nothing.
- The compare of the distance (2 words): one attempt with 6 variants (late helpers, a square helper, `continue`). The range comes
  from an expanded function, so its SSA name is newer and GCC exchanges the operands.

- The last `GetPosition()` (about 5 words): one attempt with 3 variants. `object->GetPosition()` passes `object` as retail does, but then the
  new FactionsManager goes through the stack instead of r8 and the draft has 215 words, so `seen` stays.

Without limits: `if (!object) return visible;`, then the body inside `if (!(isPerson(object) && ...))`, and one helper that tests
`isCurrentPlayer()` and then `isRiding()` give 1,664 bytes and all 19 calls with -O3 and neither parameter. GCC then keeps the first
`getInstance()` as a call because its frequency is below 0.100. But the test at +0x274 is then in line, where retail has it behind the
return, and 370 lines differ at the same address. So the draft keeps the two limits (373 to 381 give the same result).
