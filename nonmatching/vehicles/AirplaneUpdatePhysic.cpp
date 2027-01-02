// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=2160
// NONMATCHING: 8,472 of 8,472 bytes, 7 of 2,118 words differ, with one fitted test (see `turning`). The order of all blocks is as in
// retail. Open: overY stands in s17 where retail has s16 (0xa1c, 0xa24, 0xa28, 0x1ba0, 0x1bb8), and the compare of the loop over the
// trails has its operands exchanged (0x140c, 0x1410). The notes of rounds 12 to 43 speak of older code, in which two pairs of blocks
// (0x1e00 and 0x1f14, 0x1fec and 0x1ff8) stood exchanged. The notes of rounds 12 to 27 speak of code with getDriver() in every test.
//
// The limits and the explicit instances reproduce which small functions stay calls; the set of calls equals
// retail's. Retail holds copies of vector3d's operator+, operator/ and operator*(float), so they are instantiated
// here too. With them the tests of the drag and of the stop are plain conditions; an earlier draft needed
// a comparison helper in both to get the frequencies that they have in retail.
//
// Why the accessor getType(): a call in a condition makes the front end keep the result of the whole condition in a
// bool, even if the call is expanded at once. That moves the test of the vehicle type out of line, as in retail.
// The open test in the same condition (!open && ...) merges the ends of both paths, so the wall is an else branch.
// GCC enters a block behind a branch in the third round of its layout only if the edge has a frequency of 45 or more.
//
// The operand orders follow the numbers of GCC's temporaries, which shift with each change of the source: the accessor
// alone corrected the loop at 0xfec, and a const copy of the cap turns the second fmacs at 0x9ac. They should be judged
// after the structure is complete.
//
// Attempts before round 12: six or more for 0x1680-0x2117, among them 13 forms of a helper for the vehicle type. Round 12:
// - wall and vehicle type 2: a helper with two returns (expanded early or late), and the accessor with the test of open
//   in the same condition or as an else branch.
// - drag and water height 1: a named scale, by member or by operator (no change).
// - limits of the wheel speed 2: direct arguments or a reference to the wheel (two compares turn round), and a helper
//   that takes its values by copy (other registers, but one more move in the loop).
// - loop over the trails 1: a reference to the wheel (no change there, 0xfec turns back).
// Round 13, only the wall, six attempts (the limit), each a search of 24 to 48 forms:
// - a helper for the two products that returns early. Expanded early, it puts the second product behind a branch as in
//   retail (8,476 bytes), but then the end of the section stands behind ApplyForce() instead of the stop. Expanded
//   late: 8,468 bytes and more different lines.
// - that helper together with helpers for the vehicle type, and helpers for the vehicle type with one for the test of
//   open (8,460 to 8,476 bytes).
// - eleven forms of the condition. The two named products used here leave 299 different lines after alignment, not 324.
// - b2Body::SetAwake(bool) with its real body instead of WakeUp(): GCC makes the unnamed copy for the constant true
//   (0x51ce48), and with large-unit-insns=2170 or 2180 the code is the same as now. So the helper's name is explained, but
//   it is not the cause of a difference here. Combined with the forms above: no change either.
// Loop over the trails 1: four forms with unsigned or exchanged operands do not turn the compare at 0x140c.
// Round 16, six attempts (the limit), each a search of 46 to 49 forms: single changes of 46 statements; the drift, speed
//   and drag conditions; forms of the driver test before the drift; the single changes again on top of it; the same driver
//   test with the drift and steering conditions; and hasDriver() in place of getDriver() in each test.
// - The three nested ifs before the drift correct the size and the compare at 0x140c. With both tests in one condition
//   the function has 8,468 bytes, but the drift test has retail's 113.
// - hasDriver() in the test of the side forces, with the drift test in one condition, gives retail's order from 0x1680 to
//   0x1c5c apart from the block of 0x14cc, which moves behind 0x194c (8,468 bytes, 224 lines). So the estimates around
//   this test decide the order among equals. Not tried: other forms of the side forces that keep 0x14cc in its place.
// Round 17, twelve attempts (the limit: six for the order, six for the registers), each a search of 36 to 48 forms:
// - order: 16 forms of the test before the side forces; accessors in Airplane; helpers with early returns; SetAwake() with
//   its real body; forms of the first driver test; copies of the accessors kept with an attribute. None completed it.
// - registers: zeros assigned in a chain and explicit instances (no change); forms of the speed limits; a helper for the
//   limits that takes its values by copy (corrects s14 and s15 in 0x0bbc-0x0c60); the scaling of the drag moved behind the
//   block of its products (corrects s19 and s20, and nearly the whole order from 0x1680); then the side forces and the
//   steering angle again on top of these.
// - side forces: the block of isCurrentPlayer() needs the frequency 629 to 656, that is 900 with two pointer tests of 85 %.
//   The second test of the pointer below is fitted to give that; it leaves no instruction, and retail's real form of it is
//   unknown. getDriver() && !(getDriver() && getDriver()->isCurrentPlayer()) gives the same code.
// Round 18: getDriver() in Airplane itself and a clamp() that takes its values by copy. Operands, six attempts (the limit):
// the forms of the matched Car::UpdatePhysic, of which degToRad() corrects the factor at 0xad0; the nested test of the
// fall with a named speed in the wheel loop (0xc68, 0xfec, 0x140c); the car's forms again for the cold blocks, without
// effect; the steering limit as a plain product (0x1b00); a named velocity before "motion" (0x2024, with the nesting of
// the fall as it is now). The scaling of the drag stays exchanged in all of them: its factor has a low number from the
// gimplifier, while the parts of the vector get high ones from the scalar replacement (esra).
// Order, six attempts (the limit) of 35 to 50 forms: speed ratio, drag, fall and edge of the world; 15 other parts of the
// function; the engine and the first driver test; clamp and speed ratio again; helpers with early returns; the same as
// static functions. None moves the two blocks. The replay of GCC's heap is exact for this draft. It gives retail's order
// if one of three estimates changes: the fall to 260 or a little less in place of 261, the edge to 262 or a little more
// in place of 261, or the block that reads the velocity for the drag to 217 to 224 in place of 225 (the entry has 900).
//
// Round 19. Operands, two attempts: a const b2Vec2 for the velocity, assigned to the drag afterwards as in Boat::UpdatePhysic,
// corrects all three multiplications. A factor from a helper that is expanded late corrects only the first two.
// Order, six attempts (the limit) of 11 to 38 forms. None gives retail's order:
// - constant loops inside the loops over the wheels, for vectors or empty: another scale of the estimates always changes
//   registers in other places, so the scale is right as it is;
// - repeated tests of a value in its own branch, in the fall, the drag, the speed ratio, the wrap of the angles and the
//   direction;
// - a null test of the body at the same places: it stays in the code, because sqrtf() forces a new read;
// - helpers for the fall and for the edge of the world that are expanded late;
// - the type of the flag in front of the drag, with a helper for the point of the axle: no influence;
// - the null test on a local pointer to the body, which GCC removes. In front of the drag it corrects the pair at 0x19d0
//   (322 different words, not 488), but moves the scaling of the drag from 0x1680 to 0x1918, so the estimate of the drag
//   block (225) is right and must stay. In front of the fall it corrects the pair too, but the size becomes 8,468 bytes.
//   Neither corrects the other two pairs, so the form is not used here.
// The edge may have 262 to 351, or the fall 207 to 260. That alone leaves the other two pairs exchanged.
//
// Round 20. In the replay of the heap no single estimate, no added block and no moved edge corrects all three pairs without
// moving other blocks. Order, six attempts (the limit) of 15 to 49 forms. None gives retail's order:
// - pushFromSlope() as a member that is expanded late, as in Car and Boat (large-unit-insns=2190): the pair at 0x19d0 is
//   right, and 334 words differ, not 488 (round 21: because the block of the push gets 570, not 472). But five groups of blocks with the estimate 225 between
//   0x1680 and 0x1990 change places, and the multiplications at 0x4d4, 0xf28 and 0x2024 turn round. The return for a count
//   of 0 or less keeps the size, the test for 0 gives 8,468 bytes. restartAllTrails() expanded late adds 8 bytes more.
// - the factor of the propeller as a member with a switch or with returns: the same code, or a longer one.
// - each explicit instance left out, the sets of Car and of Boat, and the kept copies of b2Body's members left out: the
//   order stays, or registers change. Only operator*(float) has no influence here.
// - -fstack-protector and -fno-unit-at-a-time: no influence.
// - a member isDrivenByPlayer() for the tests of the driver. In front of the side forces it replaces the fitted second test
//   below and gives the same order, but three compares turn round (0xc68, 0xfec, 0x140c).
// - twelve other parts as members that are expanded late. The stop at 0x1bdc together with pushFromSlope() (2220) corrects
//   the pair at 0x1c28 too (307 words), but Stop() then has the estimate 175 in place of 131, so it stays in front, and the
//   groups of 225 stay exchanged. The wrong estimate is what corrects 0x1c28, not the order of expansion.
//
// Round 21. The replay was extended: a changed branch now scales every block behind it. It repeats the dump with the late
// pushFromSlope() exactly. Results of the replay, for the draft as it is:
// - The late stop gets 39 % because its test is the last one of the helper: a call (29 %) combined with an early return
//   (61 %). With the test in the caller it gets 29 % again, and then the pair at 0x1c28 is exchanged again.
// - Blocks of exactly 112.5 and 130.5 are rounded up or down, depending on small errors of earlier sums. With 112 for the
//   second test of the speed ratio and for the speed of a healthy airplane, and 130 for Stop(), two pairs are right (0x1bdc
//   and 0x1c28). The pair at 0x19d0 then still needs 260 in place of 261 for the fall, or 262 for the edge.
// - No pair of changed branches with usual probabilities gives retail's order, if one of them alone keeps at most three
//   exchanges.
// Order, six attempts (the limit) of 28 to 50 forms. None gives retail's order:
// - the stop with its test in the caller: the calls in a late helper (8,456 bytes), or the test or its sum in one;
// - the conditions of the fall, the speed ratio, the edge, the stop and the end of the turning in a named bool;
// - the turn at the edge as one late helper or as one for each side: another frame and about 150 other instructions;
// - the speed of a damaged airplane as a helper: expanded early the same code, expanded late other registers;
// - the test of the driver before the side forces, the drift and the first branch, without the fitted test. hasDriver() in
//   front of the side forces corrects the pair at 0x19d0 (425 words, one compare at 0xfec turns round), but moves the block
//   of 0x14cc to 0x1970, because it gets 225 and needs 309 or more;
// - combinations of the forms that keep size and registers. The least is 332 words, with pushFromSlope() as
//   if (count > 0) { ... }, but with the exchanged groups of 225 and three turned multiplications.
//
// Round 22, calculation only, no new form. Each block was made a little colder (by 0.01 to 1), with everything behind it. Many
// early blocks give 112, 112 and 130 in this way, so those three values can have one cause. None of them corrects 0x19d0: the
// fall and the edge are both exactly 261.0 and stay equal, as 261 or as 260. Only the block of the fall itself separates them
// (260 and 261), and then the other three values stay as they are. So 0x19d0 has a cause of its own. The function rests.
//
// Round 25 of w12, six attempts, with a recalculation of GCC's profile pass in its own arithmetic (32-bit sreal numbers). It gives all
// 314 estimates of the draft; the five that differ by 1 to 3 come from the dump, which rounds the ratios to a tenth of a percent.
// - Why blocks of x.5 go up or down: every join loses about one unit of 2^-32, and all estimates are divided by that of the hottest
//   block. This is the head of the loop over the steep ground (`while (i < wheelCount)`), which multiplies an error of its body by
//   eleven. Blocks in front of a certain line go up, those behind it down. In the draft the line is near 0x1bdc, at the end of the
//   block that calls Stop().
// - The grouping of that loop's four tests moves the line and nothing else: the slope and the contact in one `if`, both materials
//   in a nested one (or the first two with `continue`) give Stop() 130 in place of 131 with the right size, and 460 words. The
//   four groupings give 228, 182, 139 and 91 units for the blocks in front; no order of the joins and no usual ratio gives less.
//   So this loop can correct 0x1bdc, but not 0x1c28.
// - With Stop() at 130 the replay gives retail's order if two more ratios change: the last test of the speed flag, `unknown_524 !=
//   0.0f`, 0.33 or 0.39 in place of 0.50, which corrects 0x1c28; and the test in front of isAirborne() 0.27 in place of 0.29, or
//   the first test of the edge in X 0.33 in place of 0.29, which corrects 0x19d0. 0.39 is an early return in a late helper.
// Forms:
// - the two tests of the edge in late helpers: the one for Y stays a call (8,416 bytes). The estimate of the edge stays 261.
// - 38 forms of the test in front of the side forces. None changes an x.5 block. hasDriver() && !getDriver()->isCurrentPlayer() needs
//   no fitted test and gives 382 words with the right size, but the compare at 0xfec turns round and the block of 0x14cc
//   gets 225 and moves.
// - the speed flag in a late helper: its first test gets 0.37 as well (8,428 bytes).
// - a wrap of the angles in a late helper with an early return: the same code and the same estimates.
// - 34 forms of the loop over the steep ground, see above.
// - that grouping together with a late helper for the two tests of the speed flag, `if (a != 0) return true; return b != 0;`: 8,468
//   bytes. What is missing is a nop in front of a literal pool, but the compare at 0xfec turns round as well. Its variants
//   were not searched. This is the place to continue.
//
// Round 26 of w12. Seven probes, no search, because none had a better size or order. The replays below are for the older code.
// - The grouped loop and hasDriver() combine: 371 words, and 0x19d0 and 0x1bdc are right. The code below has this form. With the late
//   helper for the speed flag on top it has 8,468 bytes, and 0x19d0 is wrong again.
// - 0x1c28: the late helper for the two tests of the speed flag (round 25) corrects it, but exchanges the blocks at 0x1e00 and 0x1f14
//   (both 65). In the replay no change of one block by up to a fifth corrects that. A late helper that returns nothing and stores the
//   flag itself gives the store 61 percent, not 39 (8,468 bytes). `a ? true : b` in place of `a || b`: the same code as before.
// - The replay with Stop() at 130 puts 0x1c28 right as well if the block that reads the driver for the steering (0xa54) has 383 to
//   395 in place of 328. hasDriver() in that test gives 8,468 bytes.
// - 0x19d0: the test in front of isAirborne() cannot have 27 or 28 percent alone, because the call behind it always adds its 29. A
//   state compared with 1 gives 13.7 percent (62, 8,484 bytes). Retail compares the pitch itself with 0 (0x638) and keeps the result
//   as 0 or 1, so nothing there speaks for a state. Of all combinations of up to three of GCC's usual estimates that contain the
//   call, only .29 with .27 and .72 falls into the range of the fall, and .29 with .72 and .33 or with .73 and .28 into that of the edge.
// - The edge written as in Car and Boat, with a named Y and a second `if` in the `else`: the same code as before.
// - In the replay with 0x1bdc and 0x1c28 right, no other single branch corrects 0x19d0, and none of 57,000 pairs of two others.
// - Car and Boat have a hasDriver() that tests only the count. That test in front of the side forces gives 329, which the replay accepts
//   if the block at 0xa54 has 329 or more too; compiled, it has 8,464 bytes.
//
// Round 27 of w12. The code went from 371 to 116 words, with the fitted test in front of the side forces again.
// - The count-only hasDriver() of Car and Boat in front of the side forces is refuted: retail tests the pointer as well (0x3f4), and
//   without that test the code is 8 bytes shorter. The block at 0xa54 has 328 (450 times 0.73, rounded down), not about 240.
// - 0x19d0 depends on the block that clears the controls (0x580): it needs 351 or more, and the plain test gives 207, because GCC
//   subtracts a path when it threads a jump. Three other plain forms have 8,424 to 8,508 bytes. A late helper for "has a driver and
//   health" gives 415 and corrects 0x19d0 (33 forms, then 48 orders of the assignments: unknown_094 has to come before the last one).
// - With that helper the block is a copy behind the function until the blocks are ordered. Reload hands out its registers in turn, so the
//   values of 0x580 and 0x1628 are each one register further. In retail the block stands directly in front of the scaling.
// - The opposite helper (`!hasDriver() || unknown_5dc <= 0`) leaves the block in place, and its registers are as in retail, but the
//   estimate is 342, nine too few (550 words). hasDriver() in a late helper of its own gives 385, but then the edge to the test of
//   engineState falls below 450, half of the function's own, and the layout changes (8,420 bytes). Both must hold: 351 or more for the
//   block, and 85 percent for the pointer. Four searches for this block (28, 40, 40 and 44 forms), none has both.
// - The scaling of the controls with a helper for the factor, or in a helper: 8,492 and 8,356 bytes; the whole section: 8,284 bytes.
// - 0x1c28: the late helper for the speed flag corrects it here too, but the blocks at 0x1e00 and 0x1f14 change places (8,468 bytes).
// - With this code the side forces give 536 words for Car's form and 8,468 bytes for hasDriver(). The loop over the steep ground in one
//   condition gives 127 words: 0x1ffc is right then, and 0x1bdc is wrong.
//
// Round 28 of w12. One getter corrects all blocks that the rounds before had as separate differences.
// - getDriverOf() tests for "no seats" first, like the helper of that name in the matching CharacterCollisionWithVehicle.cpp. It gives
//   the last test the two successors in the other order, and blocks of equal estimate change places. With it in all tests, 0x19d0, 0x1bdc
//   and the clearing of the controls (0x580, 0x1628, 0x1730) are right with the plain conditions of Car and Boat. The fitted second test and the
//   helper isOperated() are gone. Of the six places only the test of the steering needs it (32 combinations).
// - So the estimate of 351 for the clearing, which the replay of round 27 asked for, was one way to turn a tie and not retail's value.
// - 0x1c28: isAccelerating(), expanded early, as one `return` with both tests (48 forms with the loop and the driver). The form with an early
//   return corrects it too, but then 0x19d0 is wrong.
// - 0x1ffc (the pair 0x1fec and 0x1ff8) is still open, one search: 14 forms of the loop over the steep ground, and the one with slope
//   and contact in one condition stays. A nested `if` for getVehicle() corrects the pair, but it turns the compares at 0xfec and 0x140c.
// - 0x1e00 and 0x1f14, four searches (the limit). In the replay 64 for the second or 66 for the first is enough. 34 forms of the open test
//   (any getter moves the wall), 41 of the speed ratio, 33 of the getter's places, and 37 of the two conditions themselves: none.
// - A helper that is called once and not marked as used is expanded in a pass of its own, which the limit for the unit does not cover.
//
//
// Round 29 of w12: no byte changed. Three attempts at 0x1e00/0x1f14 and three at 0x1ffc are used up.
// - The replay of bbro wants 45 to 64 for the block at 0x1f14 (IsCurrentMaterialID(6), now 65) or 66 to 69 for the one at 0x1e00.
//   Both blocks get 29 percent of 225, so rounding cannot separate them.
// - 1. sinkInWater(): the whole body in a helper, 24 forms. 2. The same with the new maximum as its result, one form. GCC expands
//   both early, and the 29 percent stay; the kept copies give 8,336 or 8,344 bytes.
// - 3. `bool getHeightOnWater(airplane, float &height)` that sets the height and returns true, or sets 0 and returns false: the
//   profile dump of the helper shows 20.7 percent (call 29 with early return 39), and expanded late the block gets 47, as the
//   replay wants. But with one caller GCC expands it early, which gives 29 percent again. A kept copy is queued at priority 4,800
//   (growth 12, frequency 0.25), behind the first SetLinearVelocity() that retail calls (2,758), so it stays a call. Only a growth
//   of 6 or less would pass, and the helper has 16 instructions.
// - 0x1ffc: the nested `if` was combined with 11 forms of getDriverOf(), 19 forms of the loop counters, and 18 forms of a helper
//   for the chase. None keeps both 0x1ffc and the compares at 0xfec and 0x140c. In the replay, the changes of frequency that
//   correct 0x1e00 leave 0x1ffc wrong in the plain and in the nested form, so 0x1ffc can only be settled after 0x1e00.
//
// Round 42 of w06, six attempts: 231 words to 229. Both pairs of blocks are still open.
// - Both pairs are ties (65 and 65, 80 and 80), so the heap of bb-reorder decides them and not the blocks' own estimates. With
//   tracesim.py and a model of the join of the traces (build/workers/w06/r42/join.py) the replay repeats the whole order exactly.
// - Alone, the block at 0x1f14 needs 59 to 64, or the one at 0x1e00 66 or more. The WakeUp() at 0x1fec needs 81 to 97, or the type
//   test at 0x1ff8 53 to 79. But one change elsewhere can turn both pairs and leave all other blocks in place:
//   - the blocks of `driftAmount += elapsed`, of the skid test and of the second test in isAccelerating() get 112 and not 113. All
//     three are exactly 112.5. Their error is only 16 to 20 units of 2^-32 above that of the next blocks, which may have to stay up;
//   - the test of isAirborne() in the fall gets 25 to 36 or 69 to 71 percent, not 50;
//   - the second test of the edge in X gets 25 to 36 percent, not 50;
//   - a few tests of the wheels at the start and behind the wheel loop, which hold no call and so keep 50 percent.
// - The edge in X as a nested `if`, with a flag that skips Y, gives those 29 percent and turns both pairs right, as calculated. But the
//   block for X then runs 0.084 times and operator-() stays a call there, and the block for Y moves. 48 forms, at best 475 words.
// - A function that GCC expands late should round 112.5 down. The drift as such a helper stays a call or adds 32 bytes (26 limits).
//   isAccelerating() expanded late gets 29 percent for its call, so its tests are no longer 112.5 (8,460 bytes).
// - 40 forms of the fall, among them six helpers: none has retail's order.
// - The wall: a reference to the velocity loads Y before X as retail does at 0x1d04, but exchanges the operands at 0x2024. A copy does
//   the opposite. wall.dotProduct(motion) changes nothing. Car's form corrects 0x1d04 too, but turns the compare at 0xfec.
// - Each instance and flag left out alone: only operator*(float) and -fsigned-char have no influence here.
//
// Round 43 of w06, five searches, each with its probe: the code is unchanged, 229 words.
// - Rounding errors cannot be the cause. In GCC's own arithmetic each join of two paths loses about one unit of 2^-32 and none gains,
//   so the blocks of the drift and of isAccelerating() cannot fall to 112 while the later block for the
//   health ratio stays at 113. Only other estimates, or a function expanded late around all three blocks, are left.
// - isAirborne() is a real call and retail compares its result with 0, and the edge compares floats with 0. Neither can be a test of
//   flags or an equality of integers, which GCC would estimate at 28 percent.
// - startDrift() as in the matched Moto, `used` and with the constant amount as a parameter (limit 2190): both open pairs are right,
//   and with the condition in a named bool all operands but the one at 0x2024 too. But the blocks of the skid test move (0x1c38 and
//   0x200c), 349 words. With those blocks in place the pairs are wrong again, so they were right by accident. 62 forms.
//   In the replay retail's order needs 50 percent in each test of the skid, as the plain code has, and again the three blocks at 112.
// - The whole drift in a late helper: its call gives the block around it 29 percent (131 in place of 225).
// - The first test of the wheels in a late helper (the replay accepts 61 percent for one test of its last group): 90 forms, at best
//   1,893 words, because the blocks behind it move.
// - A `used` helper waits behind all smaller calls, so a limit that admits it admits others too. With a constant as a parameter GCC
//   makes a copy that is called once, and the limit for the unit does not stop that copy.
// - 0x2024: 40 forms of the velocity in front of the wall, without success (solved in round 53).
//
// Round 53 of w09, six attempts: from 229 words (8,468 bytes) to 7 (8,472 bytes).
// - 0x1d04 and 0x2024 do not exclude each other. The products follow the numbers that the early scalar replacement gives to the parts
//   of the vectors, and it takes them from a list of freed numbers. A copy of the velocity with motion.Y set before motion.X gives the
//   load order; drag.Set() in place of the constructor moves the list by one place, which corrects 0x2024; a motion that starts as
//   (0, 0, 0) takes two numbers more, which corrects 0x83c behind it.
// - Both pairs of blocks: the second test of the edge in X has 29 percent. That needs a call directly behind it, while "X is handled"
//   stays one test of 29 percent, or the edge in Y gets 239 in place of 185. So only GetPosition() stands in the nested test, and the
//   rest follows under a flag. With more inside, operator-() runs 0.084 times and stays a call (w06's 48 forms, and 12 here).
//   The four missing bytes were the padding of the literal pool behind the first pair, as round 25 supposed.
// - The fall: 19 forms of a helper behind isAirborne(). GCC expands each early, so the test keeps its 50 percent.
// - The drift: 21 forms. With the skid in front of the drift both pairs are right too, but these two parts then stand exchanged.
// - In the replay, no exchange of the successors of one or two blocks gives retail's order, no exchange together with a usual ratio,
//   and no common ratio for the four groups of wheel tests at the start.
// - The seven words: 48 spellings of the edge in X (order of the lines, bool or int, else if, else or a second if, push.Set()): none.
#define AIRPLANE_KEEP_COPY __attribute__((used))
#include "../../src/game/vehicles/Airplane.h"

extern "C" float fabsf(float value);
extern "C" double fabs(double value);
extern "C" double pow(double base, double exponent);

extern float g_planeZRollForce;
extern float g_planeXYFallForce;
extern float g_planeZFallForce;
extern float g_planeThrottleZForceScaler;
extern float g_planeMaxPosZVelocity;
extern float g_planeMaxNegZVelocity;
extern float g_planeRollCapScaler;
extern float g_planeSafeGroundLanding;
extern float g_planeFatalGroundLanding;
extern float g_planeSafeWaterLanding;
extern float g_planeFatalWaterLanding;

namespace glitch {
namespace core {
inline float reciprocal_squareroot(float value) { return 1.0f / sqrtf(value); }

template <class T> inline vector3d<T> &vector3d<T>::normalize()
{
    const T length = X * X + Y * Y + Z * Z;
    if (length == 0)
        return *this;
    return *this *= reciprocal_squareroot(length);
}
}
}

template vector3df vector3df::operator-(const vector3df &) const;
template vector3df &vector3df::normalize();

template <class T> inline T b2Min(T a, T b) { return a < b ? a : b; }
template <class T> inline T b2Max(T a, T b) { return a > b ? a : b; }
template <class T> inline T b2Clamp(T a, T low, T high) { return b2Max(low, b2Min(a, high)); }

template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
static const float DEGTORAD = 3.14159265359f / 180.0f;
static const float PI = 3.14159265359f;
static const float KMH = 1.0f / 3.6f; // converts to metres per second

static inline float powf(float base, float exponent) { return pow(base, exponent); }

// The steering is less sensitive to small input.
static inline float steeringCurve(float amount)
{
    if (amount == 0.0f)
        return 0.0f;
    if (amount == 1.0f)
        return 1.0f;
    return powf(amount, 1.618034f);
}

template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator-() const;
template glitch::core::vector3d<float> &glitch::core::vector3d<float>::operator/=(float);

// The first entry of the ground belongs to the body, the others to the wheels.
static inline PhysicInfo &getMaterial(PhysicAttributes *attributes, int index) { return attributes->ground[index]; }

template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator+(const glitch::core::vector3d<float> &) const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator/(float) const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator*(float) const;

// The name is inferred. See the comment at the top.
static inline int getType(const Airplane *airplane) { return airplane->vehicleType; }
// Takes its values by copy, as the clamp in Boat.cpp does; the name is inferred.
static inline float limitSpeed(float value, float low, float high) { return value > high ? high : (value < low ? low : value); }

static inline float degToRad(float degrees) { return degrees * DEGTORAD; }

// The name is inferred. The order of the two returns decides the order of blocks, see round 28 above.
static inline Character *getDriverOf(const Airplane *airplane)
{
    if (airplane->driverCount <= 0)
        return 0;
    return airplane->drivers[0];
}

// The name is inferred.
static inline bool isAccelerating(const Airplane *airplane)
{
    return airplane->unknown_094 != 0.0f || airplane->unknown_524 != 0.0f;
}

// Moves the airplane for one physics step, as Car::UpdatePhysic does for a car.
void Airplane::UpdatePhysic(float elapsed)
{
    unknown_81c = elapsed;
    if (!((wheels[0].unknown_24.Z < 0.0f && wheels[3].unknown_24.Z < 0.0f && wheels[1].unknown_24.Z > 0.0f && wheels[2].unknown_24.Z > 0.0f)
          || (wheels[1].unknown_24.Z < 0.0f && wheels[2].unknown_24.Z < 0.0f && wheels[0].unknown_24.Z > 0.0f && wheels[3].unknown_24.Z > 0.0f)
          || (wheels[0].unknown_24.Z < 0.0f && wheels[2].unknown_24.Z < 0.0f && wheels[3].unknown_24.Z > 0.0f && wheels[1].unknown_24.Z > 0.0f)
          || (wheels[1].unknown_24.Z < 0.0f && wheels[3].unknown_24.Z < 0.0f && wheels[2].unknown_24.Z > 0.0f && wheels[0].unknown_24.Z > 0.0f)
          || !(speed > 0.01f))
        || unknown_6d4 > 0.0f) {
        unknown_6d4 += elapsed * -1000.0f;
        if (unknown_6d4 < 0.0f)
            unknown_6d4 = 0.0f;
        for (int i = 0; i < wheelCount; ++i)
            sceneNode->getAbsoluteTransformation().transformVect(wheels[i].position, wheels[i].offset);
    }

    if (!getDriverOf(this) || unknown_5dc <= 0) {
        unknown_54e = true;
        unknown_524 = 0.0f;
        unknown_510 = 0.0f;
        unknown_52c = 0.0f;
        unknown_094 = 0.0f;
    } else {
        if (engineState == 1 || engineState == 3) {
            float scale;
            if (engineState != 1)
                scale = 0.0f;
            else
                scale = propellerSpeed / 0.03f;
            unknown_094 *= scale;
            unknown_510 *= scale;
            unknown_524 *= scale;
        }
    }

    // The wheels resist sideways movement.
    const b2Vec2 heading(cosf(steeringAngle), sinf(steeringAngle));
    b2Vec2 frontImpulse = b2Mul(body->GetRotation(), heading);
    b2Vec2 rearImpulse = body->GetRotation().col1;
    const b2Vec2 frontVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
               (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f));
    const b2Vec2 rearVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
               (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f));
    if (getDriverOf(this) && !getDriverOf(this)->isCurrentPlayer()) {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 1.5f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    } else {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.375f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    }

    if (getDriverOf(this) && !isAirborne()) {
        if (getDriverOf(this)->isCurrentPlayer()) {
            // The airplane drifts when the side force of the rear axle exceeds the threshold.
            const float weight = mass;
            const float rearGrip = driftRearGrip;
            const float threshold = skidThreshold;
            const float inverse = 1000.0f / weight;
            const float energy = inverse * b2Dot(rearImpulse, rearImpulse);
            const float measure = inverse * energy;
            if (driftAmount > 0.0f) {
                driftAmount += elapsed;
                if (driftAmount > 1.0f)
                    driftAmount = 1.0f;
                const float friction = weight * 0.3f / 1000.0f;
                const float frontSlip = driftAmount;
                frontImpulse *= 1.0f - frontSlip + friction * frontSlip;
                const float rearFriction = rearGrip * friction;
                const float rearSlip = driftAmount;
                rearImpulse *= 1.0f - rearSlip + rearFriction * rearSlip;
                const float stopLimit = threshold * 15000.0f;
                if (measure < stopLimit) {
                    driftAmount = 0.0f;
                    if (getDriverOf(this) == Player::s_player)
                        Player::s_player->driftFinished();
                }
            } else {
                const float skidLimit = threshold * 20000.0f;
                const float slideLimit = threshold * 5000.0f;
                if (measure > skidLimit || (measure > slideLimit && (soundFlags & 2)))
                    driftAmount = soundFlags & 2 ? 1.0f : 0.5f;
            }
        }
    }

    vector3df rotation(0.0f, 0.0f, 0.0f);
    sceneNode.get()->getRotation().toEulerDegree(rotation);
    rotation *= DEGTORAD;
    float pitch = rotation.X;
    float roll = rotation.Y;
    if (pitch > PI)
        pitch -= 2.0f * PI;
    if (roll > PI)
        roll -= 2.0f * PI;

    const float speedRatio = glitch::core::clamp(body->GetLinearVelocity().Length() / unknown_82c, 0.0f, 1.0f);
    if (speedRatio < 1.0f)
        unknown_960 = true;
    else if (speedRatio >= 1.0f && isAccelerating(this))
        unknown_960 = false;

    const float pitchRatio = fabsf(pitch) / (0.5f * PI);
    const float rollRatio = fabsf(roll) / (0.5f * PI);
    const float rollForce = rollRatio * g_planeZRollForce;

    b2Vec2 drag;
    drag.Set(0.0f, 0.0f);
    if (unknown_54e && speed > 0.5f) {
        const b2Vec2 current = body->GetLinearVelocityFromWorldPoint(
            b2Vec2((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
                   (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f));
        drag = current;
    }
    const float length = drag.Length();
    if (length != 0.0f) {
        drag *= dragFactor / length;
        if (!isAirborne())
            drag *= 2.0f;
    }

    const vector3df position = GetPosition();
    const float waterHeight = physicAttributes->GetWaterHeight(position);
    const bool inWater = waterHeight > position.Z;
    const bool diving = pitch > 0.0f;
    float forwardFall = 0.0f;
    float verticalFall = 0.0f;
    if (diving) {
        if (isAirborne() && !inWater) {
            forwardFall = pitchRatio * g_planeXYFallForce;
            verticalFall = pitchRatio * -g_planeZFallForce;
        }
    }
    driveForce = -body->GetRotation().col2;
    driveForce *= forwardFall + (1.0f - pitchRatio) * thrust;
    float direction = 0.0f;
    if (diving && thrust > 0.0f)
        direction = -1.0f;
    else if (thrust > 0.0f)
        direction = 1.0f;
    const float climb = direction * thrust * pitchRatio / g_planeThrottleZForceScaler;

    vector3df normal = (physicAttributes->ground[1].normal + physicAttributes->ground[2].normal
                        + physicAttributes->ground[3].normal + physicAttributes->ground[4].normal) / 4.0f;
    normal.normalize();

    if (!(unknown_0fc & 1)) {
        if (!(soundFlags & 0x20)) {
            const float healthRatio = static_cast<float>(unknown_5dc) / static_cast<float>(maximumHealth);
            float maximum;
            if (healthRatio > 0.3f)
                maximum = maxSpeed;
            else if (healthRatio < 0.15f)
                maximum = maxSpeed * 0.15f * 2.0f;
            else
                maximum = healthRatio * maxSpeed * 2.0f;
            if ((soundFlags & 0x10000000) && Player::s_player->getVehicle()) {
                maximum = static_cast<float>(static_cast<double>(maximum) * (static_cast<double>(unknown_510) * -0.7 + 1.0));
                const vector3df difference = Player::s_player->getVehicle()->GetPosition() - GetPosition();
                maximum += maximum * glitch::core::clamp(GetFront().dotProduct(difference) / 1500.0f, -1.0f, 1.0f) * 0.8f;
            }
            const b2Vec2 rearPoint((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
                                   (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f);
            const b2Vec2 frontPoint((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
                                    (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f);
            unknown_4f4 = false;
            if (physicAttributes->ground->IsCurrentMaterialID(6)) {
                const float height = GetPosition().Z;
                if (inWater && vehicleType == 286) {
                    // The deeper the airplane sinks, the stronger the drag and the weaker the engine.
                    const float depth = height - waterHeight;
                    const bool airborne = isAirborne();
                    float ratio;
                    if (depth < -150.0f || airborne) {
                        unknown_4f4 = true;
                        ratio = 1.0f;
                    } else {
                        ratio = depth / -150.0f;
                    }
                    drag = body->GetLinearVelocityFromWorldPoint(rearPoint);
                    const float length = drag.Length();
                    if (length > 0.0f)
                        drag *= ratio * dragFactor * 5.0f / length;
                    maximum *= 1.0f - ratio;
                }
            }
            const bool open = physicAttributes && !physicAttributes->blocked;
            if (open) {
                const float speedSQ = b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity());
                const float limitSQ = getTargetSpeed() * getTargetSpeed();
                if (speedSQ > limitSQ)
                    body->SetLinearVelocity(limitSQ / speedSQ * body->GetLinearVelocity());
                else if (speedSQ != limitSQ) {
                    b2Vec2 force;
                    if (speed < maximum)
                        force = driveForce;
                    else
                        force.Set(0.0f, 0.0f);
                    body->ApplyForce(force - drag, rearPoint);
                }
                body->ApplyLinearImpulse(rearImpulse, rearPoint);
                body->ApplyLinearImpulse(frontImpulse, frontPoint);
            } else if (!unknown_4f4 || getType(this) != 286) {
                // Against a wall: only a force that leads away from it is applied.
                vector3df wall = physicAttributes->ground->ceilingNormal;
                if (-wall.Z > physicAttributes->ground->normal.Z)
                    wall = physicAttributes->ground->normal;
                const vector3df force(driveForce.x, driveForce.y, 0.0f);
                const b2Vec2 velocity = body->GetLinearVelocity();
                // Zeroed first, and Y before X: this decides operand orders here and at 0x83c, see round 53 above.
                vector3df motion(0.0f, 0.0f, 0.0f);
                motion.Y = velocity.y;
                motion.X = velocity.x;
                wall.Z = 0.0f;
                wall.normalize();
                const float forceIntoWall = force.dotProduct(wall);
                const float motionIntoWall = motion.dotProduct(wall);
                if (forceIntoWall < 0.0f || motionIntoWall < 0.0f) {
                    body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
                    body->SetAngularVelocity(0.0f);
                    for (int i = 0; i < wheelCount; ++i)
                        wheels[i].speed = 0.0f;
                    linearVelocity = vector3df(0.0f, 0.0f, 0.0f);
                    previousVelocity = vector3df(0.0f, 0.0f, 0.0f);
                } else {
                    body->ApplyForce(b2Vec2(force.X, force.Y), rearPoint);
                }
                physicAttributes->blocked = false;
            }
        }
    }

    if (unknown_0fc & 1) {
        int contacts = 0;
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].onGround || wheels[i].unknown_24.X < 0.0f)
                ++contacts;
        }
        const float grip = contacts * 0.25f;
        const float linearFactor = b2Clamp(1.0f - elapsed * grip * 1.5f, 0.0f, 1.0f);
        const float angularFactor = b2Clamp(1.0f - elapsed * grip * 1.5f, 0.0f, 1.0f);
        const b2Vec2 current = body->GetLinearVelocity();
        body->SetLinearVelocity(linearFactor * current);
        body->SetAngularVelocity(body->GetAngularVelocity() * angularFactor);
        if (b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity()) + body->GetAngularVelocity() < 0.001f) {
            Stop();
            unknown_0fc = 0;
        }
    }

    // Steep ground pushes the airplane away.
    int steepWheels = 0;
    b2Vec2 push(0.0f, 0.0f);
    int i = 0;
    while (i < wheelCount) {
        ++i; // the first entry of the ground belongs to the body
        const float slope = physicAttributes->ground[i].normal.Z;
        if (slope < 0.766f && wheels[i - 1].onGround) {
            if (!physicAttributes->ground[i].IsCurrentMaterialID(7) && !physicAttributes->ground[i].IsCurrentMaterialID(0)) {
                const vector3df &surface = physicAttributes->ground[i].normal;
                push += (0.766f - slope) / (0.766f - 0.342f) * b2Vec2(surface.X, surface.Y);
                ++steepWheels;
            }
        }
    }
    if (steepWheels > 0) {
        const b2Vec2 motion = body->GetLinearVelocity();
        body->SetLinearVelocity(motion + 1.0f / steepWheels * push);
    }

    // The airplane turns back at the edge of the world.
    const float overX = fabsf(GetPosition().X) - 94000.0f;
    const float overY = fabsf(GetPosition().Y) - 94000.0f;
    // `turning` is a fitted test: GCC removes it, since the flag is set only in the nested `if`. It gives the blocks here the estimates
    // that retail's order needs, see round 53 above. The original form is unknown.
    vector3df place;
    bool turning = false;
    if (overX > 0.0f) {
        if (fabsf(GetPosition().X) - 98000.0 < 0.0) {
            place = GetPosition();
            turning = true;
        }
    }
    if (turning) {
        vector3df inward = -place;
        inward.normalize();
        const b2Vec2 push(overX * inward.X / 1000.0f, overX * inward.Y / 1000.0f);
        body->SetLinearVelocity(push + body->GetLinearVelocity());
    } else if (overY > 0.0f && fabsf(GetPosition().Y) - 98000.0 < 0.0) {
        vector3df inward = -GetPosition();
        inward.normalize();
        const b2Vec2 push(overY * inward.X / 1000.0f, overY * inward.Y / 1000.0f);
        body->SetLinearVelocity(push + body->GetLinearVelocity());
    }

    if (!(unknown_0fc & 1)) {
        const float steer = unknown_510;
        float angle;
        if (getDriverOf(this) && (getDriverOf(this)->isCurrentPlayer() || getDriverOf(this)->controlMode != 2)) {
            angle = steeringCurve(unknown_510) * degToRad(steeringLimit) * (unknown_50c ? 1.0f : -1.0f)
                * (1.0f - speed / maxSpeed * steeringSpeedFactor) * steeringScale;
        } else {
            const float limit = steeringLimit * DEGTORAD;
            angle = limit * steer * (unknown_50c ? 1.0f : -1.0f) * steeringScale;
        }
        steeringAngle = -angle;
    }

    const vector3df delta(linearVelocity.X - previousVelocity.X, linearVelocity.Y - previousVelocity.Y, linearVelocity.Z - previousVelocity.Z);
    float slope = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        if (physicAttributes) {
            const int index = i + 1; // the first entry of the ground belongs to the body
            slope = delta.dotProduct(-physicAttributes->ground[index].normal) * 100.0f * elapsed;
        }
        const float acceleration = elapsed * -1961.33f + slope;
        const float lift = climb - acceleration + verticalFall + rollForce;
        physicAttributes->GetWaterHeight(wheels[i].position);
        float cap = pitchRatio + rollRatio * g_planeRollCapScaler * 0.01f;
        cap = glitch::core::clamp(cap, 0.0f, 1.0f);
        const float slowest = g_planeMaxNegZVelocity * cap * KMH * 100.0f;
        const float fastest = pitchRatio * g_planeMaxPosZVelocity * KMH * 100.0f;
        const float speed = acceleration + wheels[i].speed + lift;
        wheels[i].speed = limitSpeed(speed, slowest, fastest);
    }
    if ((wheels[0].unknown_24.Y < 0.0f && wheels[3].unknown_24.Y < 0.0f && wheels[1].unknown_24.Y > 0.0f && wheels[2].unknown_24.Y > 0.0f)
        || (wheels[1].unknown_24.Y < 0.0f && wheels[2].unknown_24.Y < 0.0f && wheels[0].unknown_24.Y > 0.0f && wheels[3].unknown_24.Y > 0.0f)) {
        for (int i = 0; i < wheelCount; ++i)
            wheels[i].speed = 0.0f;
    }
    if (wheels[0].unknown_24.Y < 0.0f && wheels[2].unknown_24.Y < 0.0f && wheels[3].unknown_24.Y > 0.0f && wheels[1].unknown_24.Y > 0.0f)
        wheels[3].speed = wheels[1].speed = 0.0f;
    if (wheels[1].unknown_24.Y < 0.0f && wheels[3].unknown_24.Y < 0.0f && wheels[2].unknown_24.Y > 0.0f && wheels[0].unknown_24.Y > 0.0f)
        wheels[2].speed = wheels[0].speed = 0.0f;

    groundHeight = physicAttributes->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, 0.0f);
    bool damaged = false;
    float fall = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        VehicleWheel &wheel = wheels[i];
        wheel.unknown_24.X = wheel.onGround && getMaterial(physicAttributes, i + 1).triangle != -1
            ? physicAttributes->GetHeight(wheel.position, getBoundingBox().getExtent().Z, i + 1, 0.0f)
            : physicAttributes->GetHeightFrom(0, getBoundingBox().getExtent().Z, wheel.position, i + 1);
        wheel.unknown_24.Y = (wheel.unknown_24.X - wheel.position.Z) * getMaterial(physicAttributes, i + 1).normal.Z;
        wheel.unknown_24.Y = glitch::core::clamp(wheel.unknown_24.Y, -suspensionDown, suspensionUp);
        const bool moving = wheel.position.Z < 20000.0f || wheel.speed < 0.0f;
        if (moving) {
            wheel.position.Z += elapsed * wheel.speed;
        } else {
            wheel.position.Z = 20000.0f;
            wheel.speed = 0.0f;
        }
        const float water = physicAttributes->GetWaterHeight(wheels[i].position) + waterOffset;
        if (wheel.position.Z < water) {
            wheel.position.Z = water;
            if (physicAttributes)
                fall = (-physicAttributes->ground->normal).dotProduct(linearVelocity) * 100.0f;
            wheel.speed = fall;
            const vector3df surface = physicAttributes->ground->normal;
            const float impact = fabsf(surface.dotProduct((GetPosition() - previousPosition) * 1000.0f / static_cast<unsigned int>(GS3DStuff::s_dt)));
            if (!hasWaterSound && !damaged) {
                const float safe = g_planeSafeWaterLanding * KMH * 100.0f;
                if (safe <= impact) {
                    const float fatal = g_planeFatalWaterLanding * KMH * 100.0f;
                    applyDamage(glitch::core::clamp(static_cast<int>((impact - safe) / (fatal - safe) * 100.0f), 0, 100), 13, 0, -1);
                    damaged = true;
                }
            }
        } else if (wheel.position.Z < wheel.unknown_24.X) {
            wheel.position.Z = wheel.unknown_24.X;
            if (physicAttributes)
                fall = (-physicAttributes->ground->normal).dotProduct(linearVelocity) * 100.0f;
            wheel.speed = fall;
            const vector3df surface = physicAttributes->ground->normal;
            const float impact = fabsf(surface.dotProduct((GetPosition() - previousPosition) * 1000.0f / static_cast<unsigned int>(GS3DStuff::s_dt)));
            if (!damaged) {
                const float fatal = g_planeFatalGroundLanding * KMH * 100.0f;
                if (fatal <= impact) {
                    const float safe = g_planeSafeGroundLanding * KMH * 100.0f;
                    applyDamage(glitch::core::clamp(static_cast<int>((impact - safe) / (fatal - safe) * 100.0f), 0, 100), 13, 0, -1);
                    damaged = true;
                }
            }
        } else {
            if (wheel.position.Z + getBoundingBox().getExtent().Z > getMaterial(physicAttributes, i + 1).ceiling) {
                wheel.position.Z = getMaterial(physicAttributes, i + 1).ceiling - getBoundingBox().getExtent().Z;
                const float safe = g_planeSafeGroundLanding * KMH * 100.0f;
                const float fatal = g_planeFatalGroundLanding * KMH * 100.0f;
                applyDamage(glitch::core::clamp(static_cast<int>((-fabs(wheel.speed) - safe) / (fatal - safe) * 100.0), 0, 100), 13, 0, -1);
                damaged = true;
            }
        }
        wheel.onGround = false;
        if (wheel.position.Z <= wheel.unknown_24.X + 5.0f)
            wheel.onGround = true;
        wheel.unknown_24.Z = wheel.unknown_24.Y;
    }

    HandleLights(elapsed);
    if (!shouldLeaveWheelTrail()) {
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].unknown_44)
                wheels[i].unknown_44->restart = true;
        }
    }
    if (unknown_524 == 0.0f && unknown_52c == 0.0f && unknown_510 == 0.0f)
        body->SetAngularVelocity(_accelerateVelocity(body->GetAngularVelocity(), 0.0f, 0.2f, elapsed));
    noLandingSound = false;
}
