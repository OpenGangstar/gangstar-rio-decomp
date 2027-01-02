# Character::canSeeTarget, open

The draft is in `CharacterCanSeeTarget.cpp`: 1,664 of 1,664 bytes, 19 words differ. An older draft (1,688 bytes) stood in `Character.cpp` until
round 62 of w13, when it was removed from there.

Rounds 11 to 15, on that older draft (what is still of use):

- The nested tests in front of `getInstance()` and the predicates that are expanded late because of "used" (it stands for callers elsewhere in the
  retail file) put the blocks of the vehicle tests behind the function, as in retail. They replace `-fno-early-inlining`.
- Retail really tests the vehicle state twice for the distance.
- GCC keeps a late `getInstance()` as a call only where it runs less than once in ten calls. In the older draft it was about 0.18.
- With `getInstance()` marked as used and the rest of the function nested in `if (object)`, the first `getInstance()` is a call and the second is
  expanded, as in retail. Vehicle tests that run less than once in ten calls then stay calls too, which retail does not have.
- The names of the helpers are inferred.

Round 25 (w16), on the older draft, one attempt with 20 variants:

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

### Round 39: the base without limits

The draft is unchanged. A variant beside it has 1,664 bytes, all 19 calls and 183 differing words, needs neither parameter
(FLAGS `-O3 -fno-strict-aliasing -fsigned-char`), and differs from the draft in three places:

```cpp
// Names inferred; "used" is a stand-in for other callers.
__attribute__((used)) inline bool isPassenger(const Character *c)
{
    if (c->isCurrentPlayer())
        return false;
    return isRiding(c);
}
__attribute__((used)) inline bool isDriver(LevelObject *object)
{
    if (!object->isHuman())
        return false;
    return static_cast<Character *>(object)->getVehicle() != 0;
}
__attribute__((used)) inline bool isOut(const LevelObject *object)
{
    if (!object->isHuman())
        return false;
    return static_cast<const Character *>(object)->unknown_6df;
}

// 1. Entry; the rest of the body stands inside the outer if.
if (object) {
    if (isOut(object))
        return visible;
// 2. Eye and ray: `!isPassenger(this)` for `isCurrentPlayer() || !isRiding(this)`.
// 3. Target:
const bool human = object->isHuman();
const bool driver = isDriver(object);
if (!human) { ... } else if (driver) { ... } else { ... }
```

`isDriver()` tests `isHuman()` a second time and the compiler removes that test, so it counts as one fitted form.

- Entry. The 370 lines came from the estimate of the entry: the main path had 0.2606 of the calls and its first block only 2,247, so the
  trace went to the test of `unknown_6df`, which then stood in line at +0x3c. With `if (object) { if (...) return visible; ... }` the main
  path has 0.3313 and its first block more than 6,000, so the test stands behind the return. The first `getInstance()` stays a call because its
  frequency is 0.096, below 0.100. This form alone gives 201 words; with the target form 190; with `isOut()` 183.
- Entry attempts: six (2, 7, 10, 9, 10 and 10 builds), used up. The last but one also changed the test of `unknown_734` in two builds, and the
  last one ran on two bases.
- Target and group search: four attempts (8, 6, 5 and 4 builds: one helper for the whole position, nested helpers, `isDriver()`, a helper for
  the group condition). The last makes the differences larger.
- The group search now stands behind the targets, but also behind the head node arm; retail has it before the test of `s_player`. By
  blockheap.py (exact replay) its frequency is 961 and has to be 1,280 to 1,292: above the test of `s_player` (1,279) and not above the eye, ray
  and human blocks (1,292). 1,293 puts it first. These three also stand in another order than in retail (ray, human, eye).
- The compare of the distance: two more attempts (6 and 5 builds: named range, square helper, early helpers, references, a helper for
  the distance). The operands stay exchanged.
- The flag at +0xb6f: one more attempt (5 builds: chained assignment, `visible` stored in both arms or after the flag). No change.
- The last `GetPosition()`: one more attempt (4 builds). `object` instead of `seen` still makes the result worse.

### Round 40: new draft, 136 words

The form of round 39 without limits is now the draft, with another entry: `if (!object) return visible;`, then the body inside
`if (!isOut(object))`, and `isOut()` returns true inside the test and false at its end. The notes up to round 38 belong to the older draft.

- Entry: the main path has 0.2272 of the calls (0.3313 before). The branch in front of all late blocks is this one: eye, ray and human target
  now stand in retail's order. The lines that differ at the same address fall from 246 to 196, but r4 and r5 are exchanged (`this` and `visible`).
- Order that is still open: the group search stands behind the head node arm. Measured at a main path of 2,272: eye, ray and human 886 (0.39), test of
  `s_player` 877, block `visible = true` 810, group 659 (0.29), head node 807, vehicle 807.
- What retail's order needs by blockheap.py (exact replay, from the form with the group at 886): the group from 878 to 885 and the head node arm below 500.
- The group gets 886 (0.39) from a used helper `if (!c->isCurrentPlayer()) return true; return false;`. Then it ties with the ray and the human
  target and comes before both; the file has 1,660 bytes. The early return and the call in the other arm combine to
  0.39. Its `getInstance()` has 0.088 and stays a call. If `getInstance()` stands inside the same helper, GCC expands it there first (0.39).
- The head node arm has 807 only because of `isDriver()`: after the repeated test is threaded, both arms keep the frequency from before.
  A plain `if (!human) ... else if (getVehicle())` has no fitted test, but gives the human arm 1,136 (0.50), so it comes before the ray.
  Retail needs 0.39 for the human arm and honest halves below it (443). The human target as a pointer (`getCharacter()` returns 0) gives 0.50 too.
- Attempts for the block order, eight in all: group as one helper (3 builds), entry (48, and 30 that did not compile), group condition as a helper on the
  new entry (12), the original group on it (4), helper for the current player (7), forms of the target (12), target as a pointer (8),
  nested helpers for the target (15). Used up.
- The flag at +0xb6f: one more attempt (9 builds: `s_player` or `object` or a local player in the test and in the store). The code is the same.
- The last `GetPosition()`: one more attempt (2 builds). `object` gives 147 words, `character->target` four bytes more.
- The registers of position.X and position.Z and the slots were not tried, because the blocks do not agree yet.

### Round 41: the human arm at 0.39 without the repeated test

The draft is unchanged (136 words). All builds below use the helper for the current player of round 40 (group at 886) and no repeated test.

- `isHumanTarget()` with two returns, in both orders and with either arm first (4 builds): the human arm gets 0.50. The helper is no larger than its
  call, so GCC expands it before it estimates, and its early return is lost. `isPassenger()` keeps its estimate because it contains calls.
- A helper for the whole target (`getAim()`), whose human arm only calls a second helper and returns, gives the human arm 0.39 and repeats no test.
  GCC must then expand the second helper into `getAim()` before it expands `getAim()` into this function. Otherwise the call has the
  frequency 0.09 and stays. The order follows growth divided by frequency: 31 / 0.39 against 18 / 0.23 misses by a hair (7,948 against 7,928).
  Passing the character as one more argument makes the call larger and turns the order.
- Second attempt, 6 builds (what stands in the second helper). A second helper that returns the vector gives 0.39, but one slot for both
  positions, a frame of 236 instead of 252 bytes, and 1,640 bytes.
- Third attempt, 7 builds (the test of the vehicle): 0.78, 0.10 or 0.39 for the vehicle arm. Retail needs both arms below 500, which means close to 0.50,
  because the head node arm comes before the flag only if the trace of the human arm ends at the test.
- Fourth attempt, 12 builds (size of the second helper, by reference): human arm 0.39, but 1,652 bytes, because the addition of 50 has to stand outside the
  second helper. With the addition inside, it is too large and stays a call. The vehicle arm has 0.39 and the head node arm 0.61.
- Replay with both arms at 443: one change is enough for retail's whole order. Either the edge from the first `isCurrentPlayer()` to the
  group gives 877 to 885 (probability 0.386 to 0.3896), or the edge from the second `isCurrentPlayer()` to the ray with the vehicle gives 887 or more (up to
  1,772 was tried). Less frequency for the blocks in front of them (tried: the first block of the main path, the test of `unknown_6df`, the head node for the eye) does
  not change the tie.
- The compare of the distance: one more attempt (6 builds: bool functions with two returns, with the range inside or as an argument). With the range as
  an argument the code is the same; inside, the loop body changes and the file has 1,528 bytes.

Files of these 25 builds (scratch, in `build/workers/w07/r41/`): `a2_p1`, `p1b`, `p2`, `p6`, `p7`, `p8`; `a3_ft`, `ft_z`, `tf`, `tf_z`, `ex`, `ex_z`, `loc`;
`a4_v`, `ex`, `exn`, `ft`, `tf`; `a5_ao`, `az`, `aon2`, `azn2`, `aon3`, `azn3`, `sep`. The best one is `a5_ao.cpp` (1,652 bytes; `aon2` and `sep` give
the same code). Its scripts are `a2.py` to `a5.py`.

### Round 40 of w15: new draft, 113 words

Six attempts (35, 29, 43, 11, 22 and 40 builds; 8 of the last 40 did not compile). `tools.trial` counts 113 words now and counted 136 before.

Solved:

- The registers of position.X and position.Z (s18 and s16). A local for the test of the cover, `const bool covered = hit && ...; if (covered)`,
  corrects them (123 words). The parts of `position` get SSA numbers that forwprop1 released from negated tests, so a test far away decides
  their order. The same test negated (`clear`) costs 4 bytes.
- `this` in r4, and the GOT pointer and `visible` in r5. The larger sum is coloured first. The GOT pointer has 4,000 from the first block
  alone, so `this` only wins if the main path is frequent enough. At 0.2606 and 0.2722 it depended on the form, at 0.3056 and 0.3313 it won.
- The group search stands behind the human target and in front of the test of `s_player`. It needs the entry with the early return inside the
  null test (`if (object) { if (isOut(object)) return visible; ...`, main path 0.3313), `isOut()` with its early return for an object that is not
  human, and `isNpc()` with `return true` inside the test. The group then has 1,292. The first `getInstance()` stays a call without any growth limit.

Open in the draft:

- The vehicle for the eye (+0x294) stands behind the ray and the human target. All four blocks have 1,292, so the order of the heap decides.
  The eye comes first if the block of the head node (half of the main path) starts a trace of its own: with 1,527 it does, with 1,657 not.
- The flag at +0xb6f. The third if-conversion makes the two instructions conditional. If the GCC source is remembered correctly, it refuses
  a block that falls through into the join, so the block `visible = true` may have to stand elsewhere before that pass. This is not proved.
- The compare of the distance. Its operands follow the SSA numbers; the number of the range comes from PRE (`prephitmp`) and is the newer one.
- The last `GetPosition()`. Retail loads the table of functions through the seen object (r8) and passes `object` (r6).
- The stack slots in the loop. The 8-byte slot of the state flags is at +32 in retail and at +48 here; the other slots follow from it.

Attempts:

1. Sign and storage of the tests (human, eye, ray, cover). Only the local for the cover helps. Exchanged arms of the eye or the ray cost words.
2. `isNpc()` on the entry of round 39, with two forms of `isOut()` and growth limits from 410 to 554. The limits change nothing; 373 is too low.
   With `isOut()` that returns true inside the test the main path has 0.2722 and the group comes directly behind the eye.
3. The seen object in the last call: `object`, `seen` or `character->target`, both orders of the compare, three forms of the tests, a local for the
   position, and `seen` as `Character *` or `Vehicle *`. None is better. `object` keeps the size but exchanges registers in the loop.
4. The entry with `isPerson(object) && unknown_6df` in 11 forms. The order is eye, ray, human as in retail, but the group comes first, because
   its predecessor ends a trace one round earlier.
5. The null test and `isOut()` in 22 forms. `if (!object) return visible; if (isOut(object)) return visible;` with the other `isOut()` gives
   0.3056, and with it the right registers and the eye first. But the group has 1,191 like the other three and comes directly behind the eye.
6. The form of `isNpc()` on four of these entries. With `if (c->isCurrentPlayer()) return false; return true;`, a result variable, a conditional
   expression or a nested helper the order is eye, ray, human, test of `s_player`, head node, group. So eye, ray and human are right and the
   group is too late. It has to lie between the test of `s_player` (1,179) and the three others (1,191); no form gave that.

The two bases for the next round are the draft and `build/workers/w15/r40/c6_two1_false_first.cpp`. In the second one only the place of the
group search, a few branches to it and the four open points above differ from retail.

### Round 41 of w15: new draft, 25 words

Six attempts (36, 15, 30, 24, 1 and 47 builds). `tools.trial` counts 25 words now and counted 113 before. All blocks stand in retail's order.
The base was the form with `if (!object) return visible; if (isOut(object)) return visible;`, `isOut()` with `return true` inside its test, and
`isNpc()` with `return true` inside its test (main path 3,054). `tracesim.py` repeats it exactly with the copied blocks 50,57,59. There one
cause is enough for both places: the block of the ray with the vehicle at 1,192 or more, or the group search at 1,179 to 1,190. All four blocks had 1,191.

Solved:

- The order of eye, ray, human target, group search, test of `s_player` and head node. The eye uses `isPassenger()`, and the ray writes the
  same test out: `isCurrentPlayer() || !isInAVehicle()`. With both tests through one helper the order was never right.
- The three `continue`s of the loop are gone. The nested form gives the same code.

Open (all but the flag stand in the loop):

- The flag at +0xb6f (3 words). Neither it nor the slots had a probe of their own in this round.
- The compare of the distance (2 words). The distance has the SSA number 46 and the range gets 305 from PRE, so the distance comes first.
  Retail needs the smaller number for the range.
- The last `GetPosition()` (5 words) and the stack slots (15 words).

Attempts:

1. The group search as a helper, or only its condition. Marked `used`, with the early return, it gets 0.3898, but GCC expands the first `getInstance()`
   in it (1,708 bytes). Without the mark it is expanded early and gets 0.29.
2. The body of `isPassenger()` in 15 forms, the same for the eye and the ray. The ray or the eye then joins the main trace.
3. Different forms for the eye and the ray (30 builds). This solved the order. `isRiding(this)` in place of `isInAVehicle()` for the ray gives 1,628 bytes
   or 1,648 bytes.
4. The last `GetPosition()` in a late helper, by value, by reference or with the object as the parameter (24 builds). GCC does not expand the
   helper, because it is cold. Nothing is better. With the object by reference the operands of the compare are right, but the file has 1,656 bytes.
5. `operator+` that stores each component, in a scratch copy of the headers, in place of `addVector()`. The code is the same, so that
   change of `Character.h` would remove the stand-in. Its other users were not tested.
6. The statements of the loop: nested tests or `continue`, three forms of the compare, the distance with and without a local (47 builds). The code is the same or
   worse (69 words by position without the local).

The scripts and builds are in `build/workers/w15/r41/`.

### Round 42 of w15: still 25 words

Six attempts (36, 44, 36, 47, 19 and 15 builds). No form is better than the draft, which is unchanged.

The stack slots of the loop (15 words). The allocator gives a spilled value with a lower sum of block frequencies a higher address:

| Value | Sum | Address here | Address in retail |
| --- | --- | --- | --- |
| State flags, 8 bytes | 4 | +48 | +32 |
| Addresses of the two positions | 30 and 30 | +40, +44 | +48, +52 |
| Name of the source file | 39 | +36 | +44 |
| `object` | 127 | +32 | +40 |

The sums do not put the state flags last, so they probably had a register at first in retail and lost it in reload, which adds its slots at the end. The value left
without a register was then the mask 256, which needs no slot. Here the allocator decides the reverse inside the loop. By calculation, one more
value in a general register through the blocks of the view range would turn the decision. This is not proved, and no form gave such a value.

The compare of the distance (2 words). PRE takes the name of the range from the list of released names. The low name that is released
when the loop header is copied (`other_6` in the draft) is in that list, but PRE does not reach it: it takes 7 names and the range gets 303.
With a helper for the test of the seen object, PRE takes 11 names, the range gets 7, and the compare is as in retail. That form has 81 more wrong words
elsewhere (106), so it is no solution, but it shows the mechanism.

The last `GetPosition()` (5 words). If `seen` is a `Vehicle *` and the test compares a reference to its base, the argument and the compare share
a name. It is still not replaced by `object`, because the exit of the loop gives it a new name (a PHI) before the replacement.

The flag at +0xb6f (3 words). The third if-conversion joins the test of +0xb6e with the block that stores the flag (IF-CASE-1). Retail keeps that
block apart. The start value and the order of the two stores have no influence. The matched neighbours were only searched for the same flag; none writes it.

Attempts:

1. The type of `seen`, the order of the compare, a second pointer name and a reference to the target (36 builds). 25 words or worse.
2. Eight bodies of `getViewRange()` with forms of the compare (44 builds). The body has no influence, except `isRiding()` with 1,592 bytes.
3. The compare through a reference, a base pointer or a helper, for three types of `seen` (36 builds). The helper is described above.
4. Twelve ways to write the flag in four forms of the cover branch (47 builds). 25 words, or 1,660 bytes if `visible` takes the negated test.
5. The cover test in 19 forms. 25 words or worse; a helper with separate returns gives 169.
6. The two positions of the distance as references, locals or parameters of an inlined function (15 builds). 25 words, or 91 to 95 if the
   helper takes an object.

Attempts 1 to 4 each combined two or more kinds of change in one search. The scripts and builds are in `build/workers/w15/r42/`.

### Round 49 of w03: new draft, 21 words

Six attempts (30, 16, 5, 43, 8 and 13 builds). `tools.trial` counts 21 words now and counted 25 before.

Solved: the last `GetPosition()`. Retail loads the table of functions through `seen` and passes `object`, although the source says
`seen->GetPosition()`. dom1 knows from `object == seen` that both are equal, and may replace `seen` by `object`. It refused, because the two
variables differ in the `no-tbaa` mark of the points-to analysis (this is inferred from the alias dumps and from the effect). The mark comes
from the expanded `operator new` in `getInstance()` and reaches the variable `object` through `object = vehicle`. With a variable of its own
for the object that the ray is aimed at (`aimed`), `object` has no mark and the code is retail's.

Open:

- The slots (15 words). The IRA dump confirms part of w15's table: the state flags (registers 210 and 214 there) and the mask 256 (211 and 215) have the
  same cost of 40, and IRA spills the flags. Slots are given out from the top, the lowest sum first. In retail the flags are below all the others,
  so they got their slot last, in reload. So IRA has to spill the masks instead. What decides between equal costs was not examined.
- The compare (2 words). PRE takes 28 names from the list of released ones, and the range gets the last of them. The list includes the names of
  virtual operands (`-fdump-tree-all-vops`). Behind the place of the range stand 304, 295, 286, 276 and then 5, the first name of `other`.
  The distance has 44, so the range needs 5: five released names fewer in front of it. One local for the cast to `Character *` saves one.
  `isPassenger()` with its whole condition in one `if`, together with that local, leaves three too many, the best so far. Each of the ten
  aggregates that live across the loop releases two names (ch and phicprop1).
- The flag at +0xb6f (3 words). No build in this round. In the last tree dump the block `visible = 1` stands between the store and
  the join, so the block of the store ends in a jump. If w15's memory of IF-CASE-1 is right, that block has to stand in front of the store.

Attempts:

1. Ways out of the loop: a flag in the loop condition, `other = 0`, a flag tested at the end of each nested block, a bool for the distance test.
   With the test in every pass the loop runs about half as often by GCC's estimate, and the second `getInstance()` stays a call (1,516 to 1,540
   bytes). On the rare path the code is the same.
2. The body of the loop as a bool helper with `break` behind it, four extents. The temporaries then get other slots: 92 words at best.
3. The variable of its own, on the draft and on four forms of attempt 1: 21 words each.
4. The casts of `object`, the local `driver` and the body of `getViewRange()`: 21 words, 226 or 228 without the local `driver`, 1,680 bytes if `isDriver()`
   takes a `Character *`.
5. The centre of the circle in a local, by components, or with parameters by value: no effect.
6. Nine bodies of `isPassenger()` and four of `isRiding()`: 21 words or worse.

The scripts are in `build/workers/w03/r49/`; `gap.py` prints the place of the range in the list and the names behind it.

### Round 50 of w03: draft unchanged, 21 words

Six attempts (37, 15, 37, 29, 24 and 36 builds) and a few diagnostic builds. No form has fewer than 21 words, so the draft stays.

The slots (15 words):

- The references do not decide. In the loop's first test the flags and the mask each have one definition and one use, in retail's instructions
  and in ours, and the same cost. Both are in the order of IRA's allocno numbers, and the mask has the lower one.
- IRA colours the outer region as retail needs it (the flags get r0, the mask is spilled). In the region of the loop it is the other way round. There the
  two are pushed as colourable, because after the pushes of the two position addresses and the file name their conflicts just fit the 14 registers.
  In the outer region they are pushed as potential spills, the mask first, and the mask is then spilled.
- So one more general register that lives across the tests in the loop should give retail's slots. It has to be a constant that reload can build
  again, because retail has no slot for it. This is inferred from the push order.
- A diagnostic form supports it. `getViewRange()` with `if (!c->vehicle || !c->hasState(...)) return 1000.0f;` (1,600 bytes) has one constant of the range less. The pass
  loop2_invariant moves at most nine registers out of this loop, and the free place goes to the offset 2232 of the flags. The flags then have
  +32 and the other four slots are retail's. The code of the tests is different there.
- The draft fills the nine places with the file name (2), the address of the singleton, the three constants of the range, the two addresses of the
  positions and the mask 2. Retail has all three constants, so the additional register must come from elsewhere. Its source is not known.

The flag at +0xb6f (3 words):

- Expand puts a new block for the edge from the test of +0xb6e in front of the join, and the block of the store then ends in a jump. The block of the
  store can only fall through if it stands directly before the join and not directly behind the test of +0xb6e.
- None of the 52 forms of attempts 2 and 3 changes that; the store is conditional in every build that was inspected.

The compare (2 words):

- The list of released names has three entries for each sum or difference of two vectors, because the zeros of the default constructor are
  dead stores. With the local `person`, `isPassenger()` with one condition, and `addVector()` as `return Vector3(left.X + right.X, ...)`,
  the range gets name 6 and the compare is retail's. The sum for the circle is then computed in another order (11 words), so the count is 30.
- Needed is a sum that computes and stores one component after the other and has no dead stores. Copying the left operand first does not
  save the names.

Attempts:

1. The form in which `getViewRange()` reads the flags and names the mask (helper with the mask by value or by reference, operands exchanged, a
   local for the flags). 21 words, or another size.
2. Where the value of `visible` comes from around the store. 21 words, 37 words or 1,660 bytes.
3. Helpers for the test of the player, the store and the result. 22 words or more.
4. The number of reads of `hit`, on four bases. 21 words; a helper for the cover gives 155. Eight builds did not compile (a name clash was not
   examined). A local for `hit` does not shorten the list.
5. The aggregates of the debug drawing. 21 words or worse, three names too many in every form.
6. The body of the sum and the difference. See above. The operators of `RETAIL_VECTOR_OPERATORS` give 1,696 bytes.

The scripts are in `build/workers/w03/r50/`; `a6_vp_ao1.cpp` has retail's compare, `a1_n_has.cpp` has retail's slots.

### Round 51 of w03: new draft, 19 words

Six attempts (18, 13, 8, 14, 7 and 9 builds), and about ten diagnostic builds with parameters or dumps.

Solved: the compare of the distance (2 words). PRE had three released names too many in front of the one the range needs. Each sum or difference that starts
with the default constructor releases three names, one for each zero that is removed. If the constructor computes X and clears only Y and Z, each
of the three vectors releases one name fewer, and the components are still computed in retail's order. That body is fitted. It needs the local `person` and
`isPassenger()` with its whole condition in one `if`. `isRiding()` has no user in the draft any more.

The slots (15 words), still open. Every constant and address of the loop, in retail and here:

| Value | Retail | Here |
| --- | --- | --- |
| Mask 2 of isHuman() | register pair, set in front of the loop | same |
| Offset of `s_factionsManager` | register, set in front of the loop | same |
| Address of the file name, both halves | one slot, set in front of the loop | same |
| Addresses of the two positions | two slots, set in front of the loop | same |
| Line 54 and the value 1 | built at the use | same |
| Offset 2232 of the state flags | built at both tests | same |
| Mask 256 | built at both tests, after the flags are stored | same |
| 1,000,000, 2,000,000 and 4,000,000 | loaded at the use | same |
| Offsets of the other members | folded into the load | same |

So no constant of retail's loop is missing or treated differently here, and the three guesses of the brief are not confirmed by the list.

- Correction of round 50: the offset 2232 is not the additional value. With the file name in a static array (attempt 5, 1,656 bytes) exactly that offset
  is moved out of the loop, and the flags do get their slots last. But there are two slots, the flags are in r2, and the address is `[r3, r4]`. Retail has
  one slot, r0 and `[r4, r3]`.
- Retail has one slot for both loads. In the forms where reload took the register away, the two loads got a slot each, so retail's two loads are probably
  one pseudo register with two definitions. Its cost would then be twice that of each mask, and IRA would spill the masks. This is a
  calculation, not proved.
- One way to such a register was examined: PRE can join both loads in a PHI. It finds them equal, but does not insert the second load. With
  `--param hot-bb-frequency-fraction=1200` or more it does, so it seems to need an edge with a frequency above the limit. The edge from the first test
  has 8, and the limit is 10. The code with the parameter has 1,708 bytes, two slots and r2, so it does not confirm this way.

The flag at +0xb6f (3 words), by calculation only. Expand places blocks by the order of the tree's blocks and by the edges into the join. A statement behind the join
changes neither, and the drawing tests `visible` only after the test of +0x734. So neither another place for the assignment behind the test nor a
helper for the drawing should move the block. The tree needs another block between the test of +0xb6e and the store. No source for it is known.

Attempts:

1. Sum and difference with X, or X and Y, in the constructor. 19 words with X alone in all three vectors.
2. A local declared in front of the loop and used behind it. 19 words or worse.
3. `object`, `seen` or `character` assigned inside the loop or declared in front of it. 19 words or worse.
4. The type and the constants of `getViewRange()`. 19 or 21 words, 1,680 bytes with double.
5. The body of `getInstance()`. 19 or 21 words, 1,656 bytes with the static array.
6. The nesting of the tests in front of the range. 19 words or worse. In the two forms that were inspected the estimate of the range's blocks stays the same.

The scripts are in `build/workers/w03/r51/`.

### Round 52 of w03: 19 words, only the unused isRiding() removed

Six attempts (4, 8, 4, 6, 10 and 12 builds), and 7 builds only for a diagnosis.

The slots (15 words):

- A local for the flags that is assigned twice does not give one register. Without a PHI between them, the two values become two registers, even with
  `-fno-tree-ter`. The code is then that of the draft (19 words), or 1,592 to 1,616 bytes if the mask is compared in another way.
- One register comes only from a union, which is no SSA name. GCC then removes the second load (1,600 bytes). So one register with two definitions
  is not confirmed, and it is not needed either: the next point gives one slot with two registers.
- Two registers do share a slot if reload takes their hard registers away in the same pass. The form `p4_sc.cpp` (the flags copied as a structure,
  1,668 bytes) shows this in the dump of IRA, for the results of the two `and`: "Spilled regs 210 213", "213 slot 5 of 210". This corrects round 51.
- Calculated from that: in the region of the loop, retail's IRA gives each of the flags r0 and the result r2, and spills both masks. Reload then needs r0 and r1
  for the mask, and the flags lose r0 in both tests in one pass. That gives retail's instructions and one slot below the other four.
- The costs in the draft: flags 40 and mask 40, each with the frequency 4, so the lower allocno number decides, and that is the mask's. Retail
  needs the flags in front. That takes a higher frequency of the flags (the load in a block that runs more often than the `and`), a mask that
  is moved out of the loop, or one more register that lives across the tests. No natural source is known.
- The moved mask could not be tested in the right surroundings. It comes after the offset 2232 in the order of loop2_invariant. In the one form where it was moved
  (`p5_both.cpp`, 1,624 bytes), the mask 2 had been removed, and nothing was spilled at the tests.
- A mask in a union, inside or in front of the loop, is replaced by its number before expand. Helpers and classes for the test, expanded early or late, give
  19 words, 1,600 or 1,680 bytes.

The flag at +0xb6f (3 words):

- A setter that is expanded late leaves no block. The last tree dump (final_cleanup) is the same as the draft's here: the test, the store with `visible = 1`, then the
  other `visible = 1`.
- A setter that holds the test and the store stays a call (1,616 bytes), so that form was not seen expanded.
- An empty constructor that is expanded late leaves a label, but at the head of the block of the store, not in a block of its own. The code does not change.
- An empty destructor leaves nothing in the dump. A constructor that stores the flag leaves nothing either.

Attempts:

1. The setter for the store, the setter for the test and the store, a local object with an empty destructor (built again, because its first name was that of a game class).
2. One local for the flags, assigned twice, in the function or in one helper for both tests.
3. The same with a union or a structure for the flags.
4. The mask as a union, in front of the loop, in it, or in a helper.
5. An object with a written constructor or destructor at the store, expanded early and late.
6. Helpers and a class for the test of the flags, expanded early and late.

The scripts are in `build/workers/w03/r52/`.

### Round 56 of w09: 19 words, a plainer draft

Six attempts (1 diagnostic build, then 15, 28, 12, 17 and 10 forms). No difference is solved.

The slots (15 words):

- IRA walks the instructions backwards and the operands of a set from last to first. In `and result, flags, mask` the mask therefore gets the lower
  allocno number. With equal frequency and cost (40) the flags are pushed first, get their register last and are spilled. Retail needs the reverse.
- The load of the flags is substituted into the `and` at expand, and the constant stands second there whichever way the source writes it.
- The way through loop2_invariant is closed. In a diagnostic build with the three ranges as members (1,624 bytes), 2232 and 256 both leave the loop, and the address is then
  `[r1, r4]`. Retail has `[r4, r3]`, so 2232 stays in the loop, and 256 waits behind it with the same cost.
- Left are a mask that is the first operand of the `and`, or one more value that lives across the tests. No source for either is known.

The flag at +0xb6f (3 words):

- The pass ce3 (IF-CASE-1) makes the store conditional: its block has one predecessor and one successor, ends in a jump to the join and is short.
- The two edges without a store both carry `visible = 1`. The conversion out of SSA makes one common block for them, directly in front of the join, and so the
  store has to end in a jump. The calculation that a block for each edge would keep the branch is refuted in round 57.

Plainer forms that cost nothing are in the draft now: `!covered` with one assignment, `visible` declared at its use, `isHuman()` instead of `isPerson()`, `isInAVehicle()` in `isPassenger()`,
no extra block, `return false` at the early exits, two `used` fewer. These still cost words: vectors with the default constructor and `difference()` (21), no local `person` (21), no local `seen` (22),
no local `aimed` (25), `isNpc()` in one return (84), `isOut()` in one return (305), and the helper `isDriver()` without `used` (113).

Attempts:

1. The three ranges as members (diagnosis). 1,624 bytes.
2. The order and the nesting of the store and `visible`. 19 words at best.
3. Each unusual part in its plain form, alone. 19 words at best.
4. Nested tests of `hit` and the cover. 21 words at best.
5. The loop, the distance and the body of `getViewRange()`. 19 words at best.
6. The type and the place of `visible`, and a local for the player. 19 words at best.

The scripts and the calculations are in `build/workers/w09/r56/`.

### Round 57 of w09: what a later worker has to know (19 words, the function rests)

- No difference is solved. Counted again: 16 words are stack slots and 3 the flag at +0xb6f. There is no other difference; the "1 more" of earlier rounds is a slot too.
- Flag, retail's edges: every edge into the join brings a plain constant (+0x18c `movne r5, #0`, +0x50c and +0x544 `mov r5, #1`). No result of a call or a compare arrives there, and the result
  of `TestRay()` is not used.
- Flag, refuted: neither the values on the edges nor the order of the blocks keeps the branch. In a diagnostic build (`d6_dead.cpp`, a second variable that dies in combine, `-fno-tree-pre`)
  the store falls into the join before ce3, and ce3 converts it all the same, as IF-CASE-2. With the jump it is IF-CASE-1. So both layouts are closed.
- Flag, open: a block of the store that ce3 cannot make conditional. A volatile store does not stop it, and neither do 12 forms with a computed `visible`.
- Slots, needed: in the region of the loop IRA has to give the flags r0 and spill the masks. Flags and mask have the same cost (40), and the lower allocno number, the mask's, wins.
- Slots, closed: the order of the operands in the source. With `mask & stateFlags` in a helper, the RTL at expand still has the flags first (dump of `b2_06.cpp`). The helper for all three
  tests by value, by reference, as a template or with `used`, with the mask as `int`, or with the vehicle in it gives 19 or 21 words. A test without a bool helper gives 1,600 bytes.
- Slots, closed: moving 2232 or 256 out of the loop (round 56).
- Slots, open: one more value that lives across the two tests and can be built again without a slot. No source for it is known.

Attempts: 12 forms of `visible`; 25 forms of the mask; 4 diagnostic builds with a second variable; 3 with volatile; 3 and 2 diagnostic builds for the order of the blocks.
The scripts and the calculations are in `build/workers/w09/r57/`.
