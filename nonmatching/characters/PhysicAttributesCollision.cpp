// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 2980 bytes, as retail; 174 words differ (169 in tools.trial) (round 49 of w06, near the end of this list). Sections, by retail offset, with the
// instructions that differ when registers and stack offsets are ignored (the table is from round 10, with 57):
//   0x000 corners and edge lengths                        2 of 128, one load at another place
//   0x200 short edge, corner that faces the longest edge  2 of 114, two register copies
//   0x3c8 point on the longest edge                       12 of 68
//   0x4d8 walls when the point is the higher one          21 of 81
//   0x61c entry in the map of the bodies                  4 of 86, two are only names of callees
//   0x774 wall for a triangle with a short edge           7 of 63
//   0x870 walls when the corner is the higher one         7 of 97
//   0x9f4 the rest of the wall for a short edge           2 of 30
//   0xa6c calls of the walls                              exact apart from registers
// What is left has one cause: retail forms the address of the Y of some corners a second time, next to that of X and Z,
// and so needs two stack slots more. The source of that is not found.
// Attempts of round 10: 6 on the whole function (searches of 7, 7, 32, 24, 18 and 48 forms), then 1 on the map section
// (16 forms) and 3 on the sections from 0x3c8 on (32, 38 and 3 forms).
// Round 15, four attempts (36, 48, 48 and 48 forms; 8 of the third search did not compile): a corner copied whole and
// then given another Z takes nine differences away. Without effect: CreateFixtureForTri or a new expression in front,
// references to the corners. Worse: helpers for the length tests or for a wall, the corners through a pointer, a named
// height, the longest edge as an index, the ratio kept in a variable.
// Round 19, no search: retail has 745 instructions, this has 728. By kind the 17 missing ones are 5 add, 5 mov, 4 str,
// 2 fcpys and 1 ldmib, which fits addresses that are formed and stored twice. -fno-tree-vrp gives 2,848 bytes; -fno-
// unit-at-a-time changes nothing.
// Round 20, five attempts (48 forms each), none better in size and order together. In retail it is the Y of a corner
// whose address is formed again, next to the address shared by X and Z: as an add in another block (+0x7c0, +0x9fc), as
// a copy that nothing uses in the same block (+0x510, +0x5b0), and as a stored address that is not read (+0x4fc). Y
// read through the address of X gives such second addresses, but from the start of the array and not from retail's base
// (2,932 to 3,056 bytes). Without effect: copies by member through a helper, the corner of the ratio by value, 28 of 48
// compiler flags; the other flags are worse. The source of the second address is not found.
// Round 32, six attempts (82 builds). The source of the second address is probably found: if vector3d keeps its components in an
// array (T v[3]) and every member and this function index it, GCC forms the address of v[1] on its own, as retail does. The
// function then has 2,964 bytes and the stack frame of retail, and the instructions without a partner fall from 873 to 523 (155
// to 103 without register numbers). Two stores more and four copies fewer are still to be explained: retail has no second
// address for the other corner in some walls. Since round 33 this file selects that form
// of PhysicAttributes.h with PHYSIC_VECTOR_ARRAY. (Since round 49 it is the only form of the header.)
//   1. 6 forms of reading Y, of the loops over the corners and lengths, and of the indices: only Y read as the element behind X
//      changes the number of instructions.
//   2. 13 forms of the copies of vector3d, through an array beside the names, a pointer or a loop: as before or clearly worse.
//   3. 29 orders of the four corners of a wall, with and without c = a: always 2,908 bytes, so the order is not the cause.
//   4. 5 declarations of the components: v[3], or v[2] and Z, as above; the others as before or 2,940 bytes.
//   5. 12 texts of this function with v[3]: none better in all counts. 6. 16 forms of the members with v[3], some of them naming the
//      components through a union: worse as soon as names and indices are mixed, so the whole class must index.
// Round 33, seven attempts (the limit was six). Counts are instructions without a partner, with / without register numbers; the
// array form starts at 523 / 103, this text has 495 / 99. Of each kind, 3 str, 2 add and 1 ldr are still missing, 4 mov and 1
// stmib are too many.
//   1. 4 forms of the choice of the corners: start and end per branch, or one from the other: 2,872 bytes or 542 / 118 and more.
//   2. Order of the flat points: flatMiddle declared before flatStart gives retail's stack slots and two copies more. Kept.
//   3. 14 forms of the test that compares the heights, in both orders of the branches: no change, or the opposite branch.
//   4. 11 ways to compute the corners. end = (start + 1) % 3 gives retail's registers (start r6, end r7, middle r8; 478 / 118),
//      but retail computes both from middle.
//   5. 6 forms of the test for a flat triangle: the same code or worse.
//   6. 12 forms with one exit, or with helper functions for the walls or for the flat test: 595 / 127 at best.
//   7. 8 ways to write the indices: start and end written out at each use give 471 / 99, with middle still in r6.
// The cause from the dump of the register allocation: start and end cost 5200 each and middle 5290, and the one with the least
// priority gets r8. Retail has middle there, so its source probably uses middle once less.
// Round 34, four attempts (28 builds, 3 more did not compile), none better; the text is unchanged. The stmib at +0x430 stores two addresses
// that are spilled, not components of a vector, so assignments in place of constructions are not the cause.
// From the dumps: middle has the same uses in retail, but the block behind the two flat tests counts once more for it than for start
// and end. With "||" that block has 374 (29% of the block of the tests), and middle gets r6. Below about 260 it gets r8 as in retail.
// With two separate tests it has 120 of 2500, and blocks move. Retail should lie between, for example 29% for the first and 50% for the second test.
// All forms below have two separate tests, unless "||" is named:
//   1. 7 forms of the tests in front: a flag for the three zero lengths keeps retail's stack frame (819 / 557), the others 977 / 567 or worse.
//   2. 8 forms of the loop over the short edges: 977 / 567 or worse.
//   3. 6 forms with the walls in a function that returns out of the loop, so that the flag is not needed: middle in r8 and both missing
//      add are there (648 / 190 with the lengths inside), but the temporaries have another order on the stack than in retail.
//   4. 7 ways to do without the flag here: an int that is tested with "> 0" 539 / 323, a goto 587 / 323 (588 / 238 with "||"), both only as
//      a test; the index in place of the flag 931 / 473; the insertion written twice 1013 / 639.
// Round 35, six attempts (64 builds), none better; the text is unchanged.
//   1. Both flat tests in an inline function with an early return: 620 / 178, middle in r8, but start and end exchanged. The block
//      behind the tests keeps 374.
//   2. 21 forms with isZero(vector), three ways to write it, and the two tests joined, as a flag, with "?:" or apart. Joined: 495 / 99 as
//      here, middle in r6. Flag or "?:": 556 / 164, middle in r8, block still 374. So the register does not follow from the block alone.
//   3. end declared before start, in 8 of these forms. With two separate tests and isZero() that returns early, start, end and middle have
//      retail's r6, r7 and r8, with retail's frame and 2980 bytes, and no stmib; but the block has 120 of 2500 and the
//      cold blocks move (601 / 367). With "||": 471 / 103, middle in r6.
//   4. to 6. Three ways to hide the call behind the second test from the estimate, which would give 206: the subtraction
//      inside the helper, point declared before direction (frame 372), and an accessor for the corners in all 31 sets of places.
//      GCC joins the blocks again before it estimates, so the block keeps 120 in the three that were dumped.
// Wanted: the text of 3 with at least 5% of the entry (125 of 2500) for the block behind the tests.
// Round 36, six attempts (28 builds). New text: 2980 bytes as in retail (trial), 408 words differ, 739 of 740 instructions, 434 / 284 (495 / 99 before). The frame, the stack slots and
// the registers of the corners are now retail's. What is left is one block that stands elsewhere, which the count of lines
// rates too high, some float registers in front of the flat tests and the order of two constants.
//   1. point constructed before direction: the block behind the flat tests keeps 120 of 2500. GCC removes the zeros and then the empty block.
//   2. The corners named as references in front of point: calculated 1422 * 0.29 * 0.50 = 206, measured 206. An inlined constructor ends with
//      a label that keeps the blocks apart, so the call behind it is not seen by the estimate of the test. 2980 bytes, 461 / 307.
//   3. The flat tests nested, with one "return false" behind them: both tests then share the cleanup as in retail (480 / 284).
//   4. 7 forms with both tests joined in front of one exit: calculated and measured 290, too much, middle in r6 again.
//   5. That exit inside "if (!hasWalls)": this text. The edge tests of the walls in a helper hasLength(): it stays a call, 2852 bytes.
//   6. 13 places and spellings of the flag: the same code, or 524 / 310. This text has the fewest names.
// Left at +0x61c: the block that builds the wall of a short edge comes before the insertion into the map. GCC's heap compares 52 (181 * 0.29)
// for the short edge with 51 (72 * 0.71) for the walls. A replay gives retail's order if the short edge has one less. Wanted: 2% more
// for the walls, or 2% less for the short edge.
// A late helper for the flat tests was only calculated: 1422 * 0.29 = 412, because the test of its result has the call behind it.
// Round 37, four attempts of one build each for the block order; the text is unchanged. Shares of the entry here:
// short edge 0.875 * 3.084 * 0.75 * 0.045 = 10.4%, its wall 0.29 of that, 3.02%; walls 0.801 * 0.71 * 0.29 * 0.5 = 8.2%, half of that * 0.71,
// 2.93%. Rounding makes the last two equal only for an entry of 1205 or less (1742 here).
//   1. A single exit behind, with point declared behind the first flat test and direction assigned behind the second: calculated and
//      measured 250, but direction then has a vector of its own (frame 388).
//   2. to 4. Branch hints, one at a time, only to find the cause; none is kept. On "!hasWalls": both halves of the walls pass 5% of
//      the entry and move (448 / 164). On the edge test of the first wall: +0x61c is retail's, but the short edge stands too early (381 / 249).
//      On the test for 25: the short edge gets 2 and is built for size (3004 bytes, 403 / 239).
// What follows: retail has the code of the short edge behind the insertion and the second point, so it has less than 5% of the entry. It
// stands in front of the walls below the point (72 here) and is not built for size. So it has about 73 to 82 in place of 181, that is
// 1.8% to 2.1% for each pass in place of 4.5%. GCC gives 9% divided by the number of exits of the loop; five exits would fit.
// Round 38, one build for diagnosis; the text is unchanged. Ways out of the loop in retail: the test for 25 (+0x244, +0x258 and +0x264 are its
// three copies after unrolling) and the end of the loop. That is two for each pass. The comparison of Z (+0x7b4), the test of x * x + y * y
// (+0x840) and the jump to the insertion (+0x86c) are already outside, because every path behind the test for 25 leaves the loop.
//   1. Three more exits on shortEdge, which disappear after unrolling (scratch file only, such tests have no place in the source): calculated
//      about 74, measured 39 of 1627. Each exit has GCC's minimum of 2%, but GCC gives the tests of the counter 12% to 17%, so the loop has
//      1.4 passes in place of 3.1. 2980 bytes, 367 / 183 in place of 434 / 284, and the short edge stands in front of the call of insertNode.
//      So the block is now too cold, and a colder short edge is the right direction.
// Calculated only, for an entry of 1742: three exits 109 to 113; four 96, or 82 if the two others also take their share of each pass; five 86,
// or 74 in the same way. Retail has one float comparison for each pass and GCC cannot remove float tests, so further exits would be
// tests of the counter. No natural source for them was found; "!hasWalls" in the loop's condition is always true there.
// Round 39, calculated only: three tests in the source in place of a loop. Retail tests three lengths that have their own stack slots and
// sets 0, 1 or 2 in r1; one shared part behind them calculates (index + 1) % 3, (index + 2) % 3 and the addresses anew. So the source has
// an index, but the code does not show whether a loop or three tests set it; no counter remains, and none would after unrolling.
// Without a loop the part has, of 1,524 behind the test for zero lengths: with one bool 29% (442; 762 at 50%); with a helper that returns
// early 39% or 61% for each test, 594 at least. The wanted 73 to 82 need about 5%, and no plain test goes below 28%. The function rests.
// Round 41, on paper only: a loop that is hotter than the others does not help here. It lowers the entry and all blocks by the same factor,
// and the limit of 5% is a share of the entry. Retail's frame has only the arrays of this text: three corners and three lengths.
// The float registers and the two constants were not tried, because they depend on this block.
// Round 45, six attempts (w16), none better without invented tests; the text is unchanged (2980 bytes, 408 words). Counted here are equal
// instructions of 745, with / without register numbers: 522 / 598.
// - The cause is now shown by a test, in a scratch file only. Exits of the loop on a comparison that FRE removes after the estimate keep
//   GCC's small share. One gives 622 without registers, two 679 (572 with them), three 628. With two, the short edge weighs 78, inside the
//   73 to 82 calculated in round 37, and stands in retail's place. So retail's loop behaves as if it had four exits.
// - What is left then: the second length test and its call for two walls (retail +0xa6c, +0xad4) stand too early. The block
//   behind them (+0x580, +0x8fc) has one instruction here, so GCC plans to copy it and ends the trace in front of it; its other
//   successor then comes early. In retail the trace went on there. Not explained.
//   1. The list tested in the loop's condition (11 more forms, also in place of the flag): 424 at most, or 3,008 bytes and more.
//   2. A second condition joined to the test for 25 (8 forms): the test then no longer leaves the loop and gets 50%; 598 at most.
//   3. On top of the two exits, 8 ways to write the two length tests of a wall: 679 at most, so they do not move those blocks.
//   4. Tests at the head of the loop's body (14 forms): "if (hasWalls) break;" goes before the estimate, one test of the list gives 622.
//      Only two tests of the same list together give 679 (2 forms). That is no source, so it is not kept.
//   5. 20 orders of end, start, their references and the flat points: 598 at most.
//   6. 13 forms of the points in the flat tests: the same code
//      or worse. Retail sets end before start at +0x358 and +0x36c and has the base of the corners in sl later, at +0x2a4.
// Round 46, six attempts (w16). New text: the lengths are calculated in a loop. 2980 bytes, 397 words (408 before), 530 / 597 of 745. The
// subtraction at +0x14c then stands in front of the load, as in retail. But the comparison at +0x274 has turned operands now.
// - Returns or breaks give no further exits: every path behind the test for 25 leaves the loop, so it is one edge out of it, and the loop
//   has only two conditions in retail. The source of the other two exits is still not known.
// - The blocks at +0xa6c and +0xad4, by build/shared/tracesim.py: if GCC could not copy the two blocks that only hold "add sl, sp, #344"
//   (the address of bodies, +0x580 and +0x8fc), retail's order would follow except for a tie of two equally cold blocks.
//   1. 9 forms of the test for zero lengths. With a bool or a helper the entry has 2500 in place of 1742 and the short edge 6.4%, but then
//      the third comparison is not out of line (+0x3a0) as in retail. So the plain "&&" is right.
//   2. 9 forms that look for the edge first and build the wall behind the loop: 598 at most. Each exit keeps 4.5% and the wall gets 50%.
//   3. 5 other return and parameter types of push_back() and CreateFixtureForTri(), with the two exits of round 45: the same or worse.
//   4. 16 orders and loops for the corners and lengths: only the loop over the lengths is better.
//   5. 11 spellings of the comparisons that choose the middle corner: the same code, one is worse.
//   6. 15 ways to write the loop over the lengths: the same code or worse. The turned comparison stays in each.
// Round 49 (w01), five attempts, none better; the text is unchanged (2980 bytes, 397 words, 530 / 597 of 745 equal instructions).
//   1. The corners through the helper of TriangleUID.h (an array of three pointers and a loop), 4 forms, each with both declarations of
//      vector3d: 236 / 481 as in the header, 234 / 514 at best. The array of pointers stays on the stack (frame 388 in place of 380), and
//      retail stores no such pointers. Retail also loads the layers and the vertices again for each corner, as cornerPosition() does.
//      Without PHYSIC_VECTOR_ARRAY this text has 308 / 571, so the array form stays.
//   2. The choice of the wall for a short edge in a function, 3 forms: 531 / 599 at best, but of another size. The estimate of the test for 25
//      does not change: GCC's rule for the exits of a loop goes before the one for calls.
//   3. Diagnosis only, an unused array set in nested loops: does one hot loop explain both the short edge and the two blocks at +0xa6c and +0xad4?
//      Calculated with tracesim.py on this text, without further exits: an entry of 19 leaves 5 wrong pairs of 173. Built, it is wrong:
//      546 to 563 without registers, because blocks below 10 are built for size, which retail's walls are not. So that is no cause.
//   4. The lengths in 7 layouts with 6 bodies of flatDistanceSQ(), 42 builds: the body changes nothing. Three statements, an initializer or a helper
//      with three references give retail's comparison at +0x274 and retail's registers at +0x14c, but there the subtraction stands one load too
//      late; the loop is the reverse. A helper with a loop is worse (270 / 502), one with three pointers as well (226 / 492).
//   5. The first length between the corners, 5 forms: 515 / 588 at best.
// Round 44 of w06, six attempts (110 builds). New text: 2980 bytes, 361 words (397 before), 565 / 691 of 745 equal instructions
// (530 / 597 before). The comparisons at +0x274 and +0x680 are now retail's as well. A replay of the block order that includes the
// join of the traces repeats GCC's order here exactly. It corrects rounds 37 to 45: with normal copying of blocks the short edge is
// not too hot. The loop has its two exits in retail too (the test for 25 and the end of the loop), each with 4.5%. The blocks at
// +0xa6c and +0xad4 came early because the walls behind the loop were too cold.
//   1. Cause, shown by builds: the destructor of the list. The library's goes over the elements first. GCC removes that loop, but
//      only after the estimate, where the destructor still counts as a call. The block with it then ends in the return, so GCC
//      takes the jumps to it for early returns (39%). With the old text, which has the flag in front of the walls, this alone is
//      worse.
//   2. No flag is tested between the loop and the walls: a goto behind the wall of a short edge (594 alone, 687 with 1, without
//      registers).
//   3. 32 forms of the flat tests, with the flag and with the goto: nested tests with one "if (!hasWalls) return false" behind them
//      are the best. Two returns lose retail's common exit at +0x328, because GCC knows there that the list is empty. "||" gives
//      another frame.
//   4. 3 other texts of the destructor: without the loop it is expanded early and nothing changes (598 / 624).
//   5. 48 spellings of the two flat tests (named vectors, helpers, returns): none better.
//   6. 6 ways to write the lengths, with both orders of start and end: three statements are better than the loop now. start before
//      end: worse.
// Left: +0x14c, where the subtraction stands one load too late; end before start at +0x358 and +0x36c; and the block order: the two
// calculations of the point (+0x460 and +0x6fc) are exchanged, and so are the cold length tests at +0xa6c and +0xb3c. Calculated:
// the block behind the flat tests (+0x3fc) has 104 of 900 and needs at least 180, 20% of the entry. That is 26% of the block of the
// first test in place of 14.5%. With 37% to 39% the frame changes. The goto is not proved to be the source.
// Round 45 of w06, six attempts (101 builds). New text: 2984 bytes, 308 words (361 before), 597 / 722 equal instructions (565 /
// 691 before). The blocks now stand in retail's order, except for a tie of two equally cold length tests (+0xa6c and +0xb3c).
//   1. Cause, calculated with the replay and then built: the block behind the flat tests is not what is too cold, as round 44
//      says. The default case of the middle corner (+0x368) had 179 of 900, one below the limit of 180. With the test for zero
//      lengths around the rest and "return false" behind the scope of the list, the exit for zero lengths has 20.7% in place of
//      39%, and that block 198 of 949, above its limit of 189. This form is not proved to be the source.
//   2. Without that scope: 26 forms of the flat tests with the references in front of them (328 words at best), both tests joined
//      to one (647), and 26 forms of the test for zero lengths (328 at best).
//   3. 8 choices of the returns that lie behind the scope, with the references in front: 402 at best. With this text, 3 further
//      choices: 621 at best.
//   4. 36 orders and declarations of end, start, flatMiddle and flatStart: the same code or worse.
//   5. "if (bodies.empty()) return false;" in place of the flag was not built: retail does not read the list behind push_back().
// Left: +0x14c; end before start at +0x358 and +0x36c; the base of the corners (here +0x280, retail +0x2a4) and the load at
// +0x2b0; the address at +0x7c0, where two instructions are too many; two loads of constants or addresses at another place; the
// tie of +0xa6c and +0xb3c with its stack slots.
// Round 46 of w06, six attempts (141 builds). New text: two lengths in a loop and the third behind it. 2984 bytes, 304 words (308
// before), 600 / 720 of 746 equal instructions (597 / 722 before).
//   1. +0x14c is solved. Retail reads the second length from memory in the loop over the short edges and compares that value
//      again at +0x268 and +0x274. GCC does so only if it cannot follow the stores of the lengths, as with a loop that writes
//      them. The constants and the values from +0x200 to +0x264 then have retail's registers too. Of 24 loops this one is the
//      best, because it also keeps the operands at +0x274. In exchange the comparison of the keys at +0x67c is turned now.
//   2. The first length is in s6 and retail has it in s12, in front of the coordinates of the first two corners (s8 to s11). GCC
//      ranks it behind them by its weight, so retail probably has one more use of it, which leaves no instruction.
//   3. +0x7c0: two registers for the address of the corners (r8 and sl) in place of one. Both come from reload. The text before
//      round 45 has one register there, with the same expressions, so no expression of this part is the cause. Probably the scope
//      of round 45 does it: it changes the numbers of GCC's temporaries, and ties between registers go by them.
//   4. 5 other ways to leave the scope for zero lengths: the same code. A variable for the result: 619. The list behind the
//      corners, behind the lengths or inside the test: 601 or worse. 8 bodies of the destructor and 15 library forms of the tree,
//      each with two or three texts: the same code.
//   5. 30 forms with the flag or the goto, with or without the scope, with other references and with start in front of end: 315
//      at best.
//   6. 17 ways to write end and start. Only "start = (middle + 1) % 3; end = (start + 1) % 3" sets end before start at +0x358 and
//      +0x36c, with retail's registers, but it chains the two divisions (624 words); retail calculates both from middle. Set in
//      each branch: 2920 bytes.
// Calculated for the tie of +0xa6c and +0xb3c: the three equally cold tests need weights that fall by one each, for example 18,
// 17 and 16 (17 each now): first the test at +0xa6c, then the first of the other branch, then its second. Left besides: +0x280,
// +0x2b0, +0x828.
// Round 47 of w06, six attempts (60 builds), none better; the text is unchanged (2984 bytes, 304 words, 600 / 720 of 746).
// Several of the differences that are left follow the block weights, not single expressions.
//   1. +0x7c0, cause calculated from the allocator dump: the index of the third corner (r2 in retail, r3 here) ties with the offsets
//      of the other two, because the block of the short edge weighs 10 and each of its branches 5. With an odd weight, such as 11
//      and 5, the offsets win by rounding, and one register for the address is enough. Here that block has 107 of 949; 90 to 99 or
//      110 to 119 do it. The heaviest loop, the one in the destructor of the list, sets the scale: the entry gets 900 divided by
//      the share of the paths that reach it.
//   2. Built: a wall that is too short leaves the function behind the scope of the list ("goto noWalls"). The entry has 995, the
//      block 112, and +0x2b4, +0x67c and +0x7c0 are right. The frame is then 8 bytes too small (658 words). 8 more exits: no better.
//   3. Diagnosis only, an empty loop that sets the scale, 19 values: +0x67c and +0xa6c turned in many of them too.
//   4. The first length goes to s12 if the walls behind the loop are colder, for example with "if (!hasWalls)" around them in place
//      of the goto. No further use of that length is needed. Found with "return hasWalls" (519 words), 4 forms. 4 more, where a wall
//      may fail and a flag or the index of the loop tells of the short edge: 639 or worse.
//   5. 24 forms with "if (!hasWalls)" around the walls: the exit for zero lengths inside or behind the scope, three places of the
//      last test, references in front of the flat tests or not, and the exit of a wall that is too short. Two to go on with, both
//      with the exit inside and the references in front:
//      - last test behind the block of the walls: 389 words, 2976 bytes, 581 / 607. Right are +0x14c, +0x238, +0x2a4, +0x2b4,
//        +0x350, +0x67c, +0x7c0, +0xa6c and +0xad4. The two calculations of the point are exchanged (+0x61c, +0x6fc to +0x868),
//        and parts of +0x45c to +0x4b8 differ. The first block of the walls has 377 of 900.
//      - last test inside that block: 315 words, 2980 bytes, 584 / 681. Right are +0x2a4, +0x2b4, +0x61c, +0x67c, +0x7c0, +0xa6c
//        and +0xb3c, but not the first length. The first block of the walls has 535 of 900.
// Next: a form like these two whose first block of the walls has a weight between 377 and 535 of 900.
// Round 48 of w06, six attempts (53 builds). New text: 2980 bytes, 176 words (304 before), 627 / 718 of 745 equal instructions
// (600 / 720 of 746 before). Most of what is left is a choice of registers.
//   1. The first block of the walls. A plain "if (!hasWalls)" gives 50% and with it 377 of 900. 61% would give 459, which is too
//      much: the first length keeps s12 up to about 416, calculated from the allocator's costs of both bases of round 47.
//   2. Behind it, the block of the walls needs 105 to 179 of 900 (calculated). Below that, GCC puts the map in front of the rest of
//      the walls or exchanges the two calculations of the point. From 180 on, it copies the block behind them (3004 bytes).
//   3. What gives it: both flat tests in one named value, "noLength", with one test of it. Without a further rule that test has 50%
//      (363 words). With "direction" in front of "point", its block starts with a call and it has 29%: 109 of 900 (176 words). The
//      exit for walls without length stays common, as in retail, because both tests still leave through "if (!hasWalls)".
//   4. Worse: a return behind one or both flat tests (440 to 598 words), because GCC then knows there that the list is empty and
//      retail reads it at +0x328. "||" or "&&" in the test itself (575 and 604), "if (noLength) return false" (521 and 571), and a
//      short wall that fails by a goto to the last test: +0x67c is right, but the registers from +0x10 to +0x18c are not (476).
//   5. The exchanged calculations of the point are a matter of weight, not of the order of creation. With the two branches
//      exchanged in the text, +0x45c is right but the temporary vectors get each other's places on the stack.
//   6. start in front of end, flatStart in front of flatMiddle, and both references exchanged, 15 forms: no better. start first
//      has 299 words. Other ways to keep the two divisions apart were not built with this text.
// Left: end and middle have each other's registers (r8 and r6 here, r6 and r8 in retail), with the order of end and start at
// +0x358 and +0x36c; the operands at +0x410 to +0x42c; r3 and ip at +0x4bc to +0x530; the turned comparison of the keys at +0x67c;
// the float registers of the short edge (+0x790 to +0x834, +0xa1c to +0xa64); and the tie of +0xa6c and +0xb3c.
// Round 49 of w06, six attempts, 176 to 174 words. PHYSIC_VECTOR_ARRAY is gone: the header has only the array form, same code.
// - "middle" and the other two indexes are no tie. "middle" has the higher weight (1480 against 1460 each), so it gets r6 first.
//   With w = block weight / 10, cut off, the difference is w(branch that sets it) + 2 w(test of the direction) - 4 w(each way to
//   the point) - w(block behind both ways) = 18 + 10 - 20 - 10 = -2. Retail needs more than 0. Of the differing words 21 vanish by
//   the exchange alone.
// - The ratios of this text fit if the function entry weighs 476 to 485 (or 285 to 321) in place of 900. Tested with an empty loop
//   that is no text for the draft: entry 476 gives 137 words (661 / 727 equal), with r6 / r8 and the comparison at +0x67c right.
//   Entry 769 to 667 gives +0x410 to +0x42c and +0x67c. So retail probably has a hotter loop, about 21 passes for each call against
//   11 here. Not found.
// - 1. 14 forms of the two indexes: "(middle + 3 - 1) % 3" and other declarations give the same code, all others 299 words or more.
// - 2. 10 forms of the flat tests. "point" in front of "direction" has r6 / r8 right (503 words, 2972 bytes), but there the test of
//   the direction is a block of its own (109), and the way to the point that is not taken next moves to the end.
// - 3. 14 forms of the two ways to the point on that text: none brings the block back (363 at best, 3004 bytes).
// - 4. 10 forms with an early return. "if (A || B) return false;" for the flat tests, with the last test kept: 257 words, 2980
//   bytes. It has +0x410, +0x41c, +0x42c, +0x4c4, +0x508 to +0x530 and +0x67c right, but the block at +0x75c stands behind the
//   walls (weight 70 against 73), which shifts 163 words. Worth another look if the scale is found.
// - 5. The scale, 30 builds. 6. Five loops over the corners, the lengths and the test for zero: the entry stays at 900 in all of
//   them. One loop over three lengths is shorter and 2 words better, so it stays.
// Round 50 of w06, two attempts, no change of the code. The loop that round 49 looked for is probably not there.
// - After inlining, GCC sets the entry to 10000 / (visits of the busiest block in one call). Here that is the loop of the
//   destructor of the list, 1 / 0.09 = 11.1 visits, so 900. 476 to 487 needs 20.5 to 21 visits.
// - Table of products: only "3 passes around 6", and "3 passes with an exit of 15% around an unknown loop, behind the test for
//   zero" (481) come near. Retail has one lookup in the map, outside of any loop, with the key read in front of it, and push_back()
//   is a call. The list is set up and destroyed once. So neither form has a place here.
// - The fit of round 49 is an effect of cut-off digits. With the ratios of this text, start and end minus "middle" is 0.209 - 0.121
//   - 0.121 of the entry, which is negative. Above 330 it is positive only from 476 to 487.
// - What would hold at 900, calculated: a block with the test of the direction (+0x3fc to +0x45c) of weight 70 to 89, with 45 to 59
//   for each way to the point. It has 55 here, half of the 109 behind it. With 109 it is a block of its own (503 words).
// - 1. Diagnosis: a loop over the axes inside the loop over the lengths leaves the entry at 900. 2. 16 forms, five bodies of
//   isZero() with five shapes of the two flat tests: the block has 55 or 109 in all of them, and none has fewer words than this
//   text.
// Checked and not the cause of the blocks at +0xa6c and +0xad4: moves of a register to itself, which GCC would delete after the block order.
// None is left at that point in this function.
// What decided: the wall of a short edge is built inside the loop that looks for the edge, which makes that path
// unlikely; the index of the third corner is written out in both branches; the test of the short edge has no zero for
// Z; the map is searched through node pointers and an iterator, as in the library.
#define PHYSIC_VECTOR_OPERATORS_CALLED
#define PHYSIC_LIBRARY_VECTOR
#include "../../src/game/characters/PhysicAttributes.h"

extern "C" float fabsf(float value);

typedef std::vector<b2Body *, GameAllocator<b2Body *> > BodyList;

namespace std {
// The library's destructor goes over the elements and then releases the memory. GCC removes the loop, because pointers need no
// destruction, but the destructor is then too large to be expanded before the branches are estimated. See round 44 in the head comment.
template <class T> inline void destroyElement(T *element) { element->~T(); }
template <class Iterator> inline void _Destroy(Iterator first, Iterator last)
{
    for (; first != last; ++first)
        destroyElement(&*first);
}
template <> inline vector<b2Body *, GameAllocator<b2Body *> >::~vector()
{
    _Destroy(start, finish);
    if (start)
        CustomFree(start, 0);
}
} // namespace std

namespace std {
struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};
_Rb_tree_node_base *_Rb_tree_decrement(_Rb_tree_node_base *node);
} // namespace std

template <class First, class Second> struct BodyPair {
    BodyPair(const First &first, const Second &second) : first(first), second(second) {}
    BodyPair(const BodyPair &other) : first(other.first), second(other.second) {}
    template <class Key, class Value>
    BodyPair(const BodyPair<Key, Value> &other) : first(other.first), second(other.second)
    {
    }

    First first;
    Second second;
};
typedef BodyPair<const int, BodyList> BodyEntry;

// The library's tree, reduced to the members used here.
class TriangleBodyMap {
    typedef std::_Rb_tree_node_base Base;
    struct Node : Base {
        BodyEntry value;
    };

public:
    struct iterator {
        explicit iterator(Base *node) : node(node) {}
        bool operator==(const iterator &other) const { return node == other.node; }
        iterator &operator--()
        {
            node = std::_Rb_tree_decrement(node);
            return *this;
        }
        Base *node;
    };
    struct Inserted {
        Inserted(const iterator &position, const bool &isNew) : position(position), isNew(isNew) {}
        iterator position;
        bool isNew;
    };

    Inserted insert(const BodyEntry &value)
    {
        Node *node = begin_();
        Node *parent = end_();
        bool before = true;
        while (node != 0) {
            parent = node;
            before = less(value.first, key(node));
            node = before ? left(node) : right(node);
        }
        iterator previous = iterator(parent);
        if (before) {
            if (previous == begin())
                return Inserted(insertNode(0, parent, value), true);
            --previous;
        }
        if (less(key(previous.node), value.first))
            return Inserted(insertNode(0, parent, value), true);
        return Inserted(previous, false);
    }
    iterator begin() { return iterator(header.left); }

private:
    Node *begin_() { return static_cast<Node *>(header.parent); }
    Node *end_() { return static_cast<Node *>(&header); }
    static Node *left(Base *node) { return static_cast<Node *>(node->left); }
    static Node *right(Base *node) { return static_cast<Node *>(node->right); }
    static const int &key(const Base *node) { return static_cast<const Node *>(node)->value.first; }
    static bool less(const int &a, const int &b) { return a < b; }
    static iterator insertNode(Base *node, Base *parent, const BodyEntry &value);

    int compare;
    Base header;
    size_t count;
};

static inline vector3df flat(const vector3df &a) { return vector3df(a.v[0], a.v[1], 0.0f); }
static inline float flatDistanceSQ(const vector3df &a, const vector3df &b)
{
    return vector3df(a.v[0] - b.v[0], a.v[1] - b.v[1], 0.0f).getLengthSQ();
}

static inline vector3df cornerPosition(const TriangleUID &triangle, int corner)
{
    const HeightmapVertex &vertex = triangle.getSegment().vertices[triangle.getTriangle().vertices[corner]];
    return vector3df(vertex.x * 4, vertex.y * 4, vertex.z);
}

// Inferred: the difference of two points in the plane of the map.
static inline vector3df flatDifference(const vector3df &a, const vector3df &b) { return vector3df(a.v[0] - b.v[0], a.v[1] - b.v[1], 0.0f); }
// Inferred. The early return gives retail's registers for the three corners.
static inline bool isZero(const vector3df &v)
{
    if (v.getLengthSQ() < 1.4210855e-14f)
        return true;
    return false;
}

// Builds the walls of a steep triangle and keeps them in the map of the bodies. A triangle with a short edge gives one
// wall. The others are split at the corner that faces the longest edge.
bool PhysicAttributes::CreateCollisionForTri(TriangleUID triangle)
{
    {
        // The function falls out of the scope of the list only when all lengths are zero. GCC then gives that way less weight; see
        // round 45 in the head comment.
        BodyList bodies;
        vector3df corners[3];
        corners[0] = cornerPosition(triangle, 0);
        corners[1] = cornerPosition(triangle, 1);
        corners[2] = cornerPosition(triangle, 2);
        float lengths[3];
        for (int i = 0; i < 3; ++i)
            lengths[i] = flatDistanceSQ(corners[i], corners[(i + 1) % 3]);
        if (lengths[0] == 0.0f && lengths[1] == 0.0f && lengths[2] == 0.0f)
            return false;
        {
            vector3df a, b, c, d;
            bool hasWalls = false;
            for (int shortEdge = 0; shortEdge < 3; ++shortEdge) {
                if (lengths[shortEdge] < 25.0f) {
                    const vector3df &first = corners[shortEdge];
                    const vector3df &second = corners[(shortEdge + 1) % 3];
                    if (first.v[2] > second.v[2]) {
                        a = first;
                        b = corners[(shortEdge + 2) % 3];
                        c = second;
                        d = corners[(shortEdge + 2) % 3];
                    } else {
                        a = corners[(shortEdge + 2) % 3];
                        b = second;
                        c = corners[(shortEdge + 2) % 3];
                        d = first;
                    }
                    const float x = a.v[0] - b.v[0];
                    const float y = a.v[1] - b.v[1];
                    if (!(x * x + y * y > 1.4210855e-14f))
                        return false;
                    bodies.push_back(CreateFixtureForTri(a, b, c, d));
                    hasWalls = true;
                    break;
                }
            }
            if (!hasWalls) {
                // The corner that faces the longest edge.
                int middle;
                if (lengths[1] < lengths[0]) {
                    if (lengths[2] < lengths[0])
                        middle = 2;
                    else
                        middle = 1;
                } else if (lengths[2] < lengths[1]) {
                    middle = 0;
                } else {
                    middle = 1;
                }
                const int end = (middle + 2) % 3;
                const int start = (middle + 1) % 3;
                const vector3df flatMiddle = flat(corners[middle]);
                const vector3df flatStart = flat(corners[start]);
                const bool noLength = isZero(flatDifference(corners[end], corners[middle])) || isZero(flatStart - flatMiddle);
                if (!noLength) {
                    // The point of the longest edge above or below the middle corner.
                    // "point" stands behind "direction" so that GCC estimates the test above at 29%; see round 48 in the head comment.
                    const vector3df &endCorner = corners[end];
                    const vector3df &startCorner = corners[start];
                    const vector3df direction = endCorner - startCorner;
                    vector3df point;
                    if (fabsf(direction.v[0]) > fabsf(direction.v[1]))
                        point = corners[start] + direction * ((corners[middle].v[0] - corners[start].v[0]) / direction.v[0]);
                    else
                        point = corners[start] + direction * ((corners[middle].v[1] - corners[start].v[1]) / direction.v[1]);
                    if (point.v[2] > corners[middle].v[2]) {
                        a = corners[end];
                        b = corners[middle];
                        b.v[2] = point.v[2];
                        c = corners[end];
                        d = corners[middle];
                        if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                            bodies.push_back(CreateFixtureForTri(a, b, c, d));
                        a = corners[middle];
                        a.v[2] = point.v[2];
                        b = corners[start];
                        c = corners[middle];
                        d = corners[start];
                        if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                            bodies.push_back(CreateFixtureForTri(a, b, c, d));
                    } else {
                        a = corners[start];
                        b = point;
                        b.v[2] = corners[middle].v[2];
                        c = corners[start];
                        d = point;
                        if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                            bodies.push_back(CreateFixtureForTri(a, b, c, d));
                        a = point;
                        a.v[2] = corners[middle].v[2];
                        b = corners[end];
                        c = point;
                        d = corners[end];
                        if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                            bodies.push_back(CreateFixtureForTri(a, b, c, d));
                    }
                    hasWalls = true;
                }
            }
            if (!hasWalls)
                return false;
            s_triCollisionMap.insert(BodyPair<int, BodyList>(triangle.getValue(), bodies));
            return true;
        }
    }
    return false;
}
