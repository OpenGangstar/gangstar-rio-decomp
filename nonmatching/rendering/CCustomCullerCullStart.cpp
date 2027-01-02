// FLAGS: -O3 -fno-strict-aliasing
// Not matching yet: 3100 bytes as in retail, 41 words differ. The state and the open differences are under "Round 47
// (w08)"; the notes before "Round 29" describe an older base, where the vectors had the members X, Y and Z.
// No fitted flag is left.
// What is known about retail (round 12):
//   - The table of planes is named SViewFrustum::intersectsExWithoutBoxTest3()::planes in .dynsym, which gives the name
//     of the inlined function. Retail also has SViewFrustum::intersectsEx() (0x6b09f0) and
//     aabbox3d::intersectsWithBoxEx() (0x6e2b3c) as functions of their own; the bodies here follow them.
//   - A group has 10 levels: they start at 0x30 and DestructibleInfo.cpp shows that the next member is at 0xd0. With an
//     array of one GCC expects the loop over the levels to end at once, and the outer loops become too cold.
//   - Retail's file also holds the destructor of the bit set. It calls m_highest_block() a second time, so that GCC
//     does not inline it early, and the block that clears the unused bits moves to the end as in retail.
//   These replace -fno-early-inlining, which rounds 10 and 11 needed.
// Open before round 26 (the first point is solved):
//   - Three instructions, one for each plane: retail reads Normal.X and Normal.Y at +12 and +16 from "frustum + 16 *
//     index", ours adds 8 first. The cause is the first if-conversion: it turns the choice of nearest.X into a
//     conditional move, which puts both reads into one block, and the second CSE pass then shares "+ 8". With -fno-if-
//     conversion two of the three additions go away, but the function grows to 3156 bytes. In retail the two arms
//     cannot have been single moves at that time. Round 18, what the dumps show: the three choices are alike in the
//     source, but at the first if-conversion each arm of Y and Z is a copy made by GCSE. MinEdge.X is read on every way
//     to the planes, and partial-partial PRE then merges MaxEdge.X in front of the first plane, so both arms of X are
//     plain copies already. Retail's address form also appears in our standalone intersectsEx(), where "farthest" is
//     still used. So "farthest" was probably alive in retail until after that pass: the test of the result was not
//     folded on the trees. Which form of the test does that is not known.
//   - The order of three pairs of cold blocks.
// Attempts in round 12: 12 (two sections of 2,000 bytes). Index types, result forms of the three-plane test, lengths of
// the levels, 13 + 10 + 48 small tests of the plane address, the vector of the real headers, the block count, the
// members of the bit set, its destructor, a shared member for the levels (worse: 711 words), forms of the corners.
// Round 15, three attempts: -finline-limit=300 and -fno-toplevel-reorder change nothing; 48 further forms of the
// result, and 36 of the access to the plane and of the corners. The additions go away only when "result & 3" or the
// like tests a counted result (3,132 bytes, 726 words); then each plane has one shift more, and the address of the
// table is loaded again. Round 18, seven attempts: the call of intersectsEx() with "> EI_NONE" and a bool for the
// clipped planes give retail's register for the counter of the levels and one pair of cold blocks. No effect on the
// additions: the constructor form X = Y = Z = 0, 39 sets of explicit instances or "used" on the box and vector members,
// arguments by value, 32 forms of the loop over the planes, 36 and 45 forms of the result and its test, 24 forms of the
// first loop and the bit set.
// Round 19, five attempts:
//   - A copy of the box in the three-plane test saves two instructions. The copy is inferred; the name of the table of
//     planes shows that the function takes the box by reference.
//   - Where the 8 comes from: "planes" lies at offset 12, which GCC keeps as 8 bytes plus 32 bits. So the address of
//     Normal.X is (index * 2 + 1) * 8 + 4 and that of Normal.Y the same plus 8. The combine pass folds both into +12
//     and +16 only while each has its own base. So X and Y must still be in different blocks at the second CSE pass.
//   - For the third plane retail compares Normal.X with the quiet fcmpzs. The if-conversion writes that when it
//     reverses a condition, so there it saw an arm without "else" for X.
//   - No effect on the additions: planes in a base class, as Normal and D, by value, or as a class derived from the
//     vector; copies of the boxes at each level; the order and direction of the two corners; one increment of
//     unknown_0c between the call and the test of its result; members defined outside the class (without "inline" they
//     stay calls); the instance of size() left out (worse: 709) or extern.
// Round 26, nine searches of 1 to 48 forms:
//   - Solved: with the coordinates of vector3d in an array, which all members index, the three additions of 8 go away.
//     Of the three-plane test only float registers are left to differ.
//   - For the third plane retail compares Normal.X with the quiet fcmpzs, Y and Z with fcmpezs. That comes out when X
//     starts with the opposite corner and has no "else", while Y and Z have one. The mixed form is fitted; with all
//     three alike either X (all with "else") or Y and Z (none with "else") differ. Round 27 replaced it.
//   - Open: "mvn r1, #0" before the address of the lock in both sections; the registers that hold the bucket over the
//     division, and the levels (retail advances the pointer to the state itself); the compare of the level counter in
//     the second section; the place of the cold block that reads the end of the table in the first section; which
//     texts of the two assertions are loaded ahead of the loops.
//   - Reading "group" after the lock is taken gives 3,100 bytes and 547 equal words instead of 422, but the read then
//     comes after the call, where retail has it before: wrong.
//   - The part for the levels as a member of CLODStreaming: used in both sections, the size() calls of resize() are
//     inlined (2,992 bytes), which retail does not do. So at least one section has the code in place. Used in the
//     second section only, the compare of the level counter comes out right and nothing else changes.
//   - No effect or worse: a copy constructor of the vector, the box by reference, a switch on the relation, an object
//     that holds the lock, readLockImpl() called directly, seven forms of the loop over the levels, four of the
//     iterator's "!=" and five of read(), find() in the structure of Boost's find_iterator() (3,004 bytes, 250 equal
//     words), guards with "continue" in the first section.
// Round 27, seven searches of 14 to 48 forms, 19 differences apart from registers, slots and pools, 477 of 755 words equal:
//   - Solved: the fitted mix of the corners. Retail has SViewFrustum::intersects() (0x3897b8) as a function of its own. It
//     has the same quiet compare for the last plane, and this class gives all its 169 words when the three coordinates of
//     "nearest" are chosen with ?: before those of "farthest". Here the box must then be used by reference, without a copy.
//   - Solved: the registers that hold the bucket over the division, by get_bucket(), which gives the address of the bucket.
//   - Our surplus instruction is the copy of the pointer to the state for the loop over the levels in the second section.
//     Retail advances that register itself.
//   - Open at the lock: "mov r0, r2" and "mvn r1, #0" have equal priority for the scheduler, and the count of dependent
//     instructions prefers r0. Retail must have another priority there. lockBatch() in retail replaces a timeout of 0
//     by -1, but eight forms of readLock() with such an argument change nothing.
//   - Also open: the compare of the level counter, one cold block and the texts of the assertions, as in round 26.
//   - No effect or worse: the result of the three-plane test as E_INTERSECTION that starts with EI_INSIDE, which the
//     stand-alone intersectsEx() (0x6b09f0) has (two instructions less here); forms of the key, the hash and the access to
//     "groups"; the loop over the levels again.
// Round 28, 3,100 bytes and 755 instructions as in retail, 552 of 755 words equal, 37 differences apart from registers,
// slots and pools (19 before, but with one instruction too many; the 37 are mostly blocks that moved as a whole):
//   - Solved: the surplus copy of the pointer to the state, the compare of the level counter, and retail's registers for
//     the node and the state in the second section. The loop of find() must weigh less for the register allocator, so that
//     the position in the cell comes first. That follows from a loop that goes on with "key != get_key(it)", where
//     get_key() has no assertion. Round 29 replaced this by another form.
//   - The timeout of readLock() as a parameter with 0 for "no limit" (inferred from lockBatch()) delays the constant until
//     after the inlining. With it the two tests of a segment in the first section must be nested, as in the second
//     section, or the size() calls of resize() are no longer inlined.
//   - Ten levels are right: 9 or 11 entries give fewer equal words.
//   - Retail has copies of Boost's find() (0x40c898, 0x40e418; 28 instructions each) as functions of their own. Boost's
//     source with an iterator of two members gives all 28 with r4 and r5 exchanged, but here GCC then removes the test for
//     an empty bucket (2,940 bytes), which retail keeps. So the iterator has one member here.
//   - Open: the register of "group" in the second section (retail: group in sl, the bucket count on the stack; ours the
//     reverse); the block that reads the end of the table in the first section, and the block of the assertion at line 321.
//     Retail's loop of find() probably weighs between ours and the "==" form, which gives 20 and 54 for the end block.
//   - Open at the lock: "mvn r1, #0" comes before "mov r0, r2" if it has one dependent instruction more. The rest of the
//     order there then follows from the rules of the scheduler.
//   - Open: retail keeps the addresses of the file and function of line 895 and of the file and "p" of line 321 in the
//     stack; ours keeps all three texts of line 895 and the file of line 321.
//   - No effect or worse: 36 forms of the null tests and of the loop, 30 of the access to the key, 24 of the compare with
//     end() and of the levels, the guards for camera and grid, 40 of the guards in the second section, 18 inverted loops,
//     11 further loops, 44 forms of the key, the bucket index and end(), the assertion as a conditional expression. A member of CLODStreaming for the levels in the second
//     section alone gives 563 equal words; it is not used, as the first section would need the same one.
// Round 29, 3,100 bytes, 63 words differ, 691 of 755 equal, 16 differences apart from registers, slots and pools:
//   - Solved: all registers of the second section ("group" too) and the block of the assertion at line 321. The lookup is
//     the "==" loop with the assertion again, and the two null tests stand in one condition that also reads "node".
//   - Solved: the compare of the level counter. The loop over the levels is a member of SLODState; the inlined copy gives
//     the counter an older SSA name than the count. Used in the first section too, all else stays equal, but GCC then
//     inlines the two size() calls of resize() (2,988 bytes), so the first section keeps its loop in place for now.
//   - Open, the block that reads the end of the table in the first section: it must stand between the two blocks that read
//     a long distance. It has the frequency 54, and the second of those blocks 77, or 57 if read() ends in one "return
//     value" for both long forms (same bytes). So 5 percent are missing. With "!visited.test(id) && getSegment(id)" the
//     values are 54 and 54 and the order is retail's, but size() and the registers of the second section are then wrong.
//     Six attempts: 6 + 7 forms of read(), 15 of the null tests, 22 of the lookup, 8 of the tests before them, 9
//     combinations of "&&" with the lock and the member.
//   - Open, the texts kept in the stack. Both builds keep as many, but not the same. In the first section retail has
//     "pos < m_num_bits" where ours has the name of set(), and the file of line 321 where ours has the name of get_node().
//     In the second it has the file and "p" of line 321 where ours has "pos < m_num_bits" and that file. Each assertion
//     stands once in each loop in both builds. No effect: Boost's assertion_failed(), eleven older forms of the source,
//     38 compiler options (a diagnosis only).
//   - Open, "mvn r1, #0" before "mov r0, r2": ten forms of the lock's address and of the timeout change nothing.
// Round 30, 3,100 bytes, 62 words differ, 692 of 755 equal, the same 16 differences apart from registers, slots and pools:
//   - Solved: the compare before the first loop over a cell (+0x250), by the order of the operands of "!=". The same compare
//     at five other places (+0x26c, +0x450, +0x5f8, +0x61c, +0x9d8) has the iterator first, where retail has "last" first.
//     GCC puts the older SSA name first. In the four loop compares "last" has a name that PRE made, here younger than the
//     iterator; so more names were probably free in retail before PRE. 32 forms of "!=" and of the loop change only +0x250.
//   - Boost's test() has an assertion that retail lacks, so the source may be "visited[id]" with Boost's proxy "reference".
//     The proxy gives the same bytes. With the assertion of its constructor +0x5f8 is right too, but two stack slots are
//     then exchanged (4 words). 10 forms of the proxy; functors for the hash and the compare of the keys change nothing.
//   - Why size() stays a call in resize(): GCC does not inline a call in a block that is rare beside the deepest loop of
//     the function itself. That holds only while the loop over the levels stands in cullStart before the inlining pass.
//   - Open, the end of the table, six attempts. The block needs 6 percent more than the reader (57 to 54), so one null test at
//     90 instead of 85 would do. That estimate needs an early return in a member that is inlined late, and a member for the
//     first section fails: in both sections size() is inlined (2,984 bytes), in the first alone the blocks move (69 to 54).
//     "node = lod ? batch_node : 0" with one return in read() gives 48 to 54 and retail's order, but every weight drops by
//     15 percent and the registers of the second section change (501 equal). A member with test() and getSegment(): 2,836
//     to 3,060 bytes. A guard before the loop of find(): 83, but 3,000 bytes.
//   - Open, the texts kept in the stack, no new attempt: equal texts share one label in GCC, also over several assertions,
//     so they cannot be told apart by how the assertion is written. All have the same cost, and the first in the order of
//     the instructions wins. Retail's choice therefore asks for the expression before the function name at line 895 in the
//     first section, and after it in the second.
// Round 31, 3,100 bytes, 60 words differ, 694 of 755 equal, the same 16 differences apart from registers, slots and pools:
//   - The test for visited segments is "visited[id]" with Boost's proxy "reference", because Boost's test() has an assertion
//     that retail lacks. Same bytes as before.
//   - Solved: the compares at +0x5f8, +0x61c and +0x9d8 (second section). operator*() reads from a copy of the whole
//     iterator, with a written copy constructor (inferred), which frees more SSA names; operator++ adds in two steps. The
//     compare at +0x250 is exchanged again. Boost's assertion in the constructor of "reference" corrects +0x26c and +0x450
//     (first section) instead and turns the two of the second section back (693 equal), so the count of free names is near.
//     Two attempts, 30 + 48 forms of the iterator's members.
//   - Open, the end of the table, two attempts: 16 forms of the second section beside "lod ? batch_node : 0" (at most 501
//     equal). "if (!lod) { visited.set(id); continue; }" gives 54 to 52 and retail's order, but a second copy of set() that
//     retail lacks (3,112 bytes); "break" out of a block changes nothing.
// Round 32, code unchanged (60 words):
//   - End of the table: "if (!lod) { visited.set(id); continue; }" gives retail's first section up to +0x528, apart from the
//     order at the lock and one compare. The second copy of set() stands in the trees already, so it does not come from the
//     block order. It stays because its block is cold: the loop pass leaves its three texts in the pool, while the first copy
//     has them on the stack, so cross jumping sees different code. The estimate that helps (93 instead of 85 percent) comes
//     from a call on the side of the null pointer. Retail has no call left there. "++it" as that call, written out behind the
//     guards (12 forms), is copied too: 3,164 to 3,304 bytes.
//   - Compares: with the assertion in "reference", 18 further copies of the iterator in either section change none of the six
//     or spoil the code; without it none is better than now.
//   - "mvn r1, #0" and "mov r0, r2" have the priority 40 in the second scheduling. The move has four dependents, the constant
//     three: the move also reads r2, which is written again behind the call. Retail's code behind the call is the same, so
//     the cause is not visible there. The slot order of "str r2" follows from this one choice.
//   - Texts: a question of the order of the constants only, no register and no code. In the first section all five are kept
//     in both builds, at different loop levels.
// Round 48 (w11), code unchanged (60 words), about 175 builds:
//   - End of the table, seven searches, cause found. The blocks of read() and this block must have equal weights, or this one must lie between 1 percent
//     less and 1 percent more. Here that is 54 to 77. "if (!visited[id] && batch_mesh->getSegment(id))" in the first section gives 54 to 53: the second test
//     is then estimated without the call behind it (85 and not 70 percent). That alone is 3,116 bytes, because the code in front of the loops falls to the weight 0.49
//     of 10,000, is rounded to 0, and GCC no longer inlines size() and calc_num_blocks() there. So the way from the lock to the innermost loop must be
//     rarer in retail, and the only estimate on it that is free is the compare with end() (85 percent here).
//   - With that compare in an iterator operator== with two returns (50 percent) the first section has retail's blocks, 3,100 bytes, 161 words: the
//     weight in front is 0.83, which moves the block that unlocks the grid forward (about 30 words) and exchanges stack slots. With "if (found == end())
//     readUnlock(); else { ...; readUnlock(); }" as well (71 percent) it is 0.59: all blocks of the first section are right, but the loop of the
//     second section is turned (322 words). The weight must lie between, so the compare at about 60 to 70 percent. No form for that is known;
//     a late get_node() gives 70 percent but changes the lookup (410 words).
//   - No estimate: goto and continue are not predicted by this compiler, 32 forms give the same code. So 85 with 70 percent does not come from a goto.
//     32 forms of read() give its rare block 10.6 or 7.8 percent of the loop, never the 7.4 percent that fits the nested tests.
//   - Compares, two searches: 19 forms that move a test into a function with two returns, without and with the assertion in "reference". None
//     turns the three compares of the first section alone; most turn those of the second section as well.
//   - "mvn r1, #0", no build, the scheduler's table read: the move has the dependents {next write of r0, next write or clobber of r2, the call, the jump}, the constant
//     {next write of r1, the call, the jump}. Whether r2 dies in the move is not asked after register allocation, so that pattern does not apply.
// Round 49 (w11), 3,100 bytes, 50 words differ, about 190 builds:
//   - Solved: the block that reads the end of the table in the first section. The two null tests, the lock and the lookup stand in an inlined
//     function that returns bool (findState(), name inferred). The caller's test of that result has no estimate (50 percent), which takes the place
//     of the two null tests (72 percent) on the way to the loops. The code in front of the loops so keeps its weight of about 0.7 with "!visited[id] &&
//     getSegment(id)", and the second section keeps its registers. Inside findState() the lock has 72 percent of the calls, and the block has
//     78 beside 77 for the reader. The timeout must be passed on from the caller: if it is folded inside findState(), the lock call stands directly
//     behind the null test, that test falls from 85 to 70 percent, and the block to 64.
//   - Other ways, calculated and built: a bool lookup without the null tests is expanded early and gives 50 percent, 3,116 bytes. An accessor
//     of the value that is expanded late gives 70 percent and retail's first blocks, but the weight in front is then 0.60 and the second section
//     loses its registers (3,108 bytes). If it is used only once, GCC expands it early and nothing changes.
//   - Solved: the three compares with "last" of the first section, and all six together, in three searches (36 + 33 + 48 forms). "it" is declared first and assigned
//     afterwards in both sections, "reference" has Boost's assertion, and operator++ adds the distance and 1 in one step. Each alone is not enough.
//   - Open: "mvn r1, #0" and "mov r0, r2" in both sections, unchanged by the new base. The slots at +28 and +32 are exchanged as well.
//   - Open: which texts of the assertions are kept in the stack, and in which slots.
// Round 50 (w11), 3,100 bytes, 46 words differ, five attempts, about 85 builds:
//   - Solved: "mvn r1, #0" before "mov r0, r2" in both sections. readLockImpl() returns a bool; retail's own code (0x9045c8) returns 1, or 0 after
//     the timeout. The call then writes r0 itself, so the move has one dependent instruction less for the scheduler.
//   - Open, the slots at +28 and +32: GCC sorts the slots by the sums of their references. The address of the lock has 40 here (15 + 15 + 10), the column
//     30. Retail needs the lock below 30, for example a second register value for the unlock (25). Eight forms of that address change nothing,
//     because the dominator pass merges both.
//   - Open, the slots at +60 to +72, calculated: retail's order needs the block of the assertion at line 895 in the first section at a weight of 20 to 49.
//     Here it has 61 (29 percent of 212). The nested tests give 42 or 36 and then retail's order of these slots, but a findState() that
//     returns the pointer makes the loops too light (3,108 bytes), and with bool the code in front of them too heavy (3,124 bytes). 48 forms.
//   - Open, which texts are kept, a cause of its own, as it stays wrong with the right weight. The loop pass hoists as many as its
//     register budget allows, in the order of the instructions if the gain is equal. Retail's choice means file, expression, function at line 895 and function, file at
//     line 321 in the first section, but file, function and file, "p" in the second. No single order of the arguments gives both. Eleven forms
//     of the assertion and fifteen sets of return types change nothing there.
// Round 51 (w11), 3,100 bytes, 45 words differ, six attempts, about 62 builds:
//   - Solved: the slots at +60 to +72. The segment test is nested in the test of "visited" (70 percent in place of 29 on the way), and findState()
//     returns the node. The block of the assertion at line 895 then has a weight of 42. The loops keep their weight because findState()
//     is expanded late: its own null test has 90 percent as the return value depends on it, which also keeps the block that reads the end of the
//     table at 57 beside 57 for the reader. Expanded early, that test has 85 percent and the block 54, and it moves behind the reader.
//     read() has one return again.
//   - Both loops over a cell are plain "for" loops with the iterator in their head again; the older form with a separate assignment gives 49 words
//     on this base. 48 forms. Four of the compares are still exchanged.
//   - Open, the slots at +28 and +32: the lock has 32 here (11 + 11 + 10) beside 30 for the column. A lock object in cullStart (constructor locks,
//     destructor unlocks) gives retail's slots, but only because the block has 106 then, so that both sums are 30 and the register number
//     decides. The end block is at 54 in that case (60 words). The address never gets a second register value: integer
//     reads, a handle passed out of findState() and a derived lock class are all merged.
//   - Open, the choice of the texts: unchanged with the right weight.
// Round 41 of w08, 3,100 bytes, 41 words differ, six attempts, 134 variants:
//   - Solved: the four exchanged compares, by the parameter types of findState(). The id by reference gives the one at
//     +0x250, the timeout by value the two at +0x61c and +0x9d8 (47 forms of parameter types). Without the assertion
//     in "reference" the one at +0x5f8 is right as well. That assertion is gone; it had been needed in round 49.
//   - Each older form taken out alone, on the base of round 51. Needed: the written copy constructor of the iterator,
//     the explicit size() and destructor, "used", the timeout as a parameter, "> EI_NONE", -fno-strict-aliasing and
//     the named node of the second section. Without effect: the order in operator!=, base() in both tests of the end
//     of the table, "bounds", the assertion at line 700, the copy in fill(), -fsigned-char, the bool of
//     readLockImpl(). Taken out together with the assertion in "reference" they give 45 words and not 44, so they
//     still stand here. Not tested on the new base.
//   - No effect on the slots or the compares: 40 forms of the head of the loop over the columns and of the position,
//     12 forms with locals or by-value operators.
//   - The slots at +28 and +32, calculated: the sums follow the weight of the first section. The column has 2 + 4 *
//     (weight of its block / 10), the lock two references in its block and one in the unlock block. As a diagnosis
//     only, 12 levels in place of 10 give 26 and 26 as calculated, and 11, 13, 14 and 9 give 26/29, 22/24, 22/23 and
//     34/35. The slots do not change at 26 and 26: the lock has the lower register number here (240 beside 291) and
//     wins the tie. So retail needs a sum for the lock that is really lower, or a register number above that of the
//     column. An equal sum alone, as round 51 expected, is not enough.
//   - A reference to the level or to its vector changes nothing. The 10 levels are proven by the layout and stay.
//   - Open: these slots (7 words) and the choice of the texts.
// Round 42 (w08), 3,100 bytes, 41 words differ here, 7 with the label counter of retail, six attempts, 23 variants:
//   - Explained: the 34 words of the texts do not depend on this function. Each address of a text contains the number
//     of its label (pic_add_dot_plus_eight), and GCC counts these labels through the whole file. The cost of the
//     address includes the cost of that number: on ARM a constant above 255 is cheap only if it can be encoded, so
//     from 256 to 1,023 only a multiple of 4. The loop pass moves dearer addresses first. Here the numbers are 14 to
//     26 and all cost the same, so it takes the texts in their order.
//   - Retail leaves the texts 14, 18, 22 and 26 behind, every fourth one. So its file had expanded 242 + 4 * n
//     addresses before cullStart, at most 998. Proof, as a diagnosis only: an invented function with 242, 246, 250,
//     994 or 998 addresses in front gives all 34 words and all pool words, and 7 of 775 words are left. With 238, 244
//     and 1,002 it is 9, 18 and 42 words. The function is not in this draft. Real functions of the original file must
//     take its place; the members of the class in front of cullStart are far too few, so most were library templates.
//   - Why retail's own twins CStreamedBatchMesh::clear() (0x40010c) and clearFlush() (0x4009c0) keep different texts
//     at the same place fits this as well (not tested).
//   - The assertion in "reference": retail's Boost has it as the member "int reference::local_assert(bool)" (name at
//     0xd3a2b8, in another file). In that form it is folded away as well, but turns the compares at +0x250, +0x5f8,
//     +0x61c and +0x9d8 (16 words of 775). So it stays out; no text in cullStart shows it.
//   - The older forms, each taken out alone with the right label counter: only the order in operator!= is needed (9
//     words without it). Removed: base() in both tests of the end of the table, and "bounds". The assertion at line
//     700, the copy in fill() and -fsigned-char are without effect.
//   - The slots at +28 and +32, calculated: retail needs the column at least equal to the lock. An equal sum of 30
//     needs a weight below 110 for the block of the lock and at least 704 for the loop over the cell, and the end of
//     the table must not become lighter than the reader (so at least about 108 for the lock). Only a scale of 0.973 to
//     0.982 for the whole section gives that, and the lock must have a higher number than the column as well. A
//     reference to the level gives 0.989. The other way is a second register value for the unlock, which makes the sum
//     21. Small tests with a guard, a guard with a null pointer, a wrapper, an array and a base class all give one
//     value.
// Round 43 (w08), 3,100 bytes, 41 words differ here, 7 with the label counter of retail, three attempts:
//   - The label counter, item by item. GCC writes the members behind cullStart in the source first, so
//     notifyCameraChanged(), notifyHierarchyChanged() and both constructors stand in front of it, and start(),
//     the destructors and the explicit bit set destructor behind it. With all members joined in one file the
//     first label of cullStart is 22: 10 from these members, 4 from the base destructors and 8 from
//     findState().
//   - All weak functions that the members of the class reach in retail hold 32 more addresses
//     (getIteratorsForGridCell 18, flushSubData 9, getSegment 3, _M_fill_insert 1,
//     calculateConvexHull2DRecursive 1). Even with start(), every copy of the destructors and the traversal of
//     the base class in front as well, the sum is about 110. Retail needs 242 + 4 * n. So the class and its
//     templates cannot explain the counter; at least 130 addresses come from code that retail does not show at
//     this place. No instances were added here for the sum.
//   - The slots: an unlock through another pointer type does give a second value, up to the first global pass,
//     which merges both into one new register. The sum stays 32, but the number of that register is above the
//     column, so an equal sum would now be enough. That form is a diagnosis and is not in this draft.
//   - Calculated: an equal sum needs a scale of 0.967 to 0.979, 0.829 to 0.848 or 0.691 to 0.712 for the
//     section. Of all pairs of known estimates for the two tests behind the lock only forms without a source
//     reason reach one of them (an early return inside the loop, a signed compare of a pointer). Rarer tests in
//     front of the lock turn the slots as well (column 34), but make the reader heavier than the end of the
//     table (63 to 57).
//   - Removed without effect, all four together: -fsigned-char, the assertion at line 700, the copy in fill(),
//     and the bool of readLockImpl().
// Round 44 (w08), code unchanged (41 words, 7 with the label counter of retail), four attempts:
//   - Retail's two sections do the same step: the test of the lod object, the test of batch_node, the group,
//     the lock, the lookup, the compare with the end, the assertion, the loops and the unlock, in the same
//     order. Only registers and the operands of some compares differ. No symbol or text of retail names a
//     common member.
//   - One member of CLODStreaming or CCustomCuller for this step at both places, 38 variants (owner, form of
//     the null tests, of the end test and of the loops, an accessor for the node, "!visited[id] &&
//     getSegment(id)"): 3,064, 3,068 or 3,088 bytes, 513 to 648 words as in retail beside 748 here. The form
//     that stands in CLODStreaming with nested tests does give retail's slots at +28 and +32 in the first
//     section, as the loop over the cell weighs 834 there and the lock 106.
//   - Why it does not fit: GCC expands such a member late. While it decides what to expand, the hottest loop is
//     then not in cullStart, the code in front of the loops weighs more, and both calls of size() that retail
//     has there are expanded, in every variant. The block that reads the end of the table also becomes lighter
//     than the reader (54 to 65) in that form.
//   - The weights (lock, loop over the cell): 106 and 834, 106 and 648, 94 and 741, 94 and 575, 94 and 517.
//     Retail's slots and blocks together need about 109 and 700 to 709, or with two unlocks 93 to 97 and 600 to
//     631.
//   - A lock with a base class, or a guard that holds the base, was calculated and not built: it changes only
//     the number of the register, and the sums here are 32 and 30, so it decides nothing.
// Round 45 (w08), code unchanged (41 words, 7 with the label counter of retail), five attempts:
//   - Explained: the two calls of size() that retail keeps. With a common member for the step of both sections
//     they are ordinary candidates that come last in the queue. The growth limit of the unit keeps exactly
//     these two and expands all that retail expands: inline-unit-growth=0 and a large-unit-insns between the
//     last expansion and the next one (the value depends on the rest of the file). The function limit plays no
//     part (at most 817 of 2,700 insns). In the draft below they stay calls for another reason, their weight is
//     rounded to 0.
//   - Best form with a common member, not in this draft because it has 3,096 bytes:
//     CLODStreaming::showGroup(id, node) (name inferred) returns early for a null node, and releases the lock
//     and returns at the end of the table. The first section calls it behind "if (lod_streaming)", the second
//     behind "if (lod_streaming && batch_node)". All stack slots at +24 to +32 are then right in both sections,
//     703 of 775 words stand as in retail with the label counter. Lock 94, unlock 90, loop over the cell 741:
//     sum 27 beside 30 for the column.
//   - Still wrong in that form: the order of the block that reads the end of the table and the reader (48
//     beside 58), six compares, two exchanged registers in the second section (r6 and r8, which costs the 4
//     bytes), and the arguments of three assertions.
//   - With "!visited[id] && getSegment(id)" and both null tests in the caller the loop weighs 609, and the
//     first section has retail's blocks. But the column then has 26 beside 27, and the loop of the second
//     section is turned. Parameter types (27 forms) move only the compare at +0x61c; a timeout by value gives
//     3,104 bytes.
//   - findState() at both places with the same loops behind it: 3,104 bytes, 696 words. "used" is not needed
//     then, as GCC no longer expands the only call early. The second section gets one more register copy, and
//     the first keeps its wrong slots.
// Round 46 (w08), code unchanged (41 words, 7 with the label counter of retail), two attempts, 11 variants:
//   - The common member of round 45 (showGroup) cannot become the base with the estimates known so far. In the
//     first section two conditions must hold together: the column's sum must not be below the lock's, and the
//     block that reads the end of the table (0.512 of the lock) must weigh as much as the reader (0.078 of the
//     loop). Calculated for all combinations of the null tests, the end test, the form of the segment test and
//     a second test of the node, findState() included: with 10/11 for the loop over the levels there is none
//     within 2 percent, the nearest is 4 percent off. With 91 percent there are 12.
//   - Refuted in round 47: "Retail rules out the 91 percent."
//     They need an access to the level without the array bound. An accessor
//     "*(&levels[0] + i)" does give the weights (lock 93, unlock 89, loop 602, sums 26 and 26), but GCC then
//     computes the address of the level anew each time, and the stack frame is 8 bytes smaller (523 words).
//     Retail walks a pointer with the offset 52 folded in. A pointer walked in the source costs 40 bytes. Four
//     other forms of the access keep 10/11.
//   - The 4 missing bytes of that form: in the second section the two bucket values are saved at +4 and +8 the
//     other way round, so GCC joins them to stmib and ldmib (8 bytes less), and the lod object and the state
//     are in r6 with the iterator in r8, which needs "mov r8, r6" (4 bytes more). The timeout by value cures
//     the first (3,104 bytes, 706 words, large-unit-insns=1663). Six forms of the second call do not turn the
//     registers.
//   - So either an estimate in front of the loops is one that is not known here, or the two sections do not
//     share the loops. This draft stays the base.
//   - Open: these slots (7 words), and the code in front (34 words). No stand-in for the label counter was
//     tried.
// Round 47 (w08), code unchanged (41 words, 7 with the label counter of retail), six attempts, 27 variants:
//   - The member as a whole stands nowhere else in retail. Parts: the walk over the levels with the offset 52 and the
//     step 16 in clear() (0x415c3c) and segmentRemoved() (0x4161d8), both up to level_count - 1; the loop over one
//     level's items four times in process() (0x41482c), for two levels; the locked lookup in lockBatch() (0x3fbc98)
//     and lockSegment() (0x3fbe9c), which call Boost's find(). The sibling projects have none of these classes.
//   - process() suggests a function for one level (inferred). Kept out of the early inliner it gives the loop over the
//     levels 91 percent, and GCC still walks the pointer as retail does. So 91 percent is possible.
//   - Problem: with two callers GCC expands that function early (eight forms), and the 10/11 come back. Only "used"
//     kept it, as a diagnosis. In this draft it leaves the 7 slot words as they are.
//   - The common member showGroup(id, node, timeout by value), with the unlock in both arms of the end test and "&&"
//     in the segment test, has the weights calculated in round 46 (lock 95, unlock 89, loop 617). But it has 3,104
//     bytes and 672 equal words, and the column stays at +32, the lock at +28: the sums tie at 26 and the lock loses.
//     The second section has r6, r8 and sl in other places, and the block of line 895 moves because of the "&&".
//   - The nested segment test needs one null test without a call behind it and without an early return. The timeout as
//     a parameter removes the call, but a member of the culler with both null tests still gives 584 (needed: 604).
//   - For the next worker: 1. a natural reason why the function for one level is expanded late (a third caller, or a
//     larger body); 2. the lock's address under a higher register number than the column, which decides the tie (see
//     round 46); 3. then the registers of the second section; 4. the label counter last (34 words).
// Round 57 (w16), code unchanged (41 words, 7 with the label counter of retail), four attempts, one build each (and the draft again):
//   - Correction to round 47: the sums of showGroup with two unlocks do not tie. They are 27 for the lock and 26 for the column, as a
//     block with a weight below 10 counts 1, and the unlock behind "end of the table" has 6. A higher register number does not help there.
//   - process() is no second caller of a function for one level: its loops call the mesh, not addVisibleSegment() of the node. In
//     showGroup the function for one level has a single caller and 12 insns, so GCC always expands it early.
//   - Two real callers can be enough: with both sections written out alike and the unlock in both arms, GCC keeps
//     SLODState::addVisibleSegments() for the late inliner without "used". The column (38) is then above the lock (36, calculated), but
//     the loop weighs 951, so the reader (75) is heavier than the end of the table (49): 3,112 bytes, 507 equal words.
//   - In this draft the same call in the first section changes no weight (112, 106, 724) and gives 3,068 bytes, 694 equal words.
//   - Calculated: if the end of the table weighs at least as much as the reader, two unlocks always lose at this scale (27 to 26, 31 to
//     30). One unlock gives at best 30 to 30, with the loop at 704 or more and the lock below 110. So the shape of this draft stays,
//     and it needs 2 to 3 percent less weight and a higher register number for the lock, as round 43 says.
//   - Calculated, a cooler section could do as well (0.49 to 0.52, 0.33 or below 0.21 of showGroup's weights). Two diagnoses near that
//     speak against it: 21 levels (0.48, just outside, sums 13 to 10) give 379 equal words, a one-pass inner loop (0.1) 248.
//   - Open: these slots (7 words), and the code in front (34 words). Scratch: build/workers/w16/r57.
typedef __SIZE_TYPE__ size_t;

namespace __gnu_cxx {

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    __normal_iterator() : current(0) {}
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    const Iterator &base() const { return current; }
    __typeof__(*Iterator()) &operator*() const { return *current; }
    Iterator operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator-(const int &count) const { return __normal_iterator(current - count); }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

template <typename Iterator, typename Container>
inline int operator-(const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}

}

namespace std {

template <typename T>
class allocator {
public:
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};

template <typename Iterator, typename T>
inline void fill(Iterator first, Iterator last, const T &value)
{
    for (; first != last; ++first)
        *first = value;
}

// The parts of the libstdc++ vector that this file uses.
template <typename T, typename Alloc = allocator<T> >
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    ~vector()
    {
        if (_M_start)
            Alloc().deallocate(_M_start, size_t(_M_end_of_storage - _M_start));
    }
    iterator begin() { return iterator(_M_start); }
    iterator end() { return iterator(_M_finish); }
    const_iterator begin() const { return const_iterator(_M_start); }
    const_iterator end() const { return const_iterator(_M_finish); }
    size_t size() const { return size_t(end() - begin()); }
    size_t capacity() const { return size_t(const_iterator(_M_end_of_storage) - begin()); }
    T &operator[](size_t index) { return *(_M_start + index); }
    const T &operator[](size_t index) const { return *(_M_start + index); }
    const T &back() const { return *(end() - 1); }
    void clear() { _M_erase_at_end(_M_start); }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            _M_finish = _M_start + count;
        else
            insert(end(), count - size(), value);
    }
    void insert(iterator position, size_t count, const T &value) { _M_fill_insert(position, count, value); }

private:
    void _M_fill_insert(iterator position, size_t count, const T &value);
    void _M_erase_at_end(T *position) { _M_finish = position; }

    T *_M_start;
    T *_M_finish;
    T *_M_end_of_storage;
};

// Retail calls the shared copy of this function, which the linker took from another file.
template size_t vector<unsigned int>::size() const;

}

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

#define BOOST_ASSERT_AT(condition, file, line)                              \
    if (!(condition))                                                       \
    __assert2("../../lib/glitch/include/boost/" file, line, __PRETTY_FUNCTION__, #condition)

namespace glf {

class Mutex {
public:
    void Lock();
    void Unlock();
};

class ReadWriteSpinLock {
public:
    // A timeout of 0 means no limit, as in lockBatch().
    void readLock(const unsigned int &timeout = 0) { readLockImpl(timeout ? timeout : 0xffffffffu); }
    int readLockImpl(unsigned int spins); // retail returns 1, or 0 after the timeout
    void readUnlock();
};

}

namespace glitch {

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {

template <typename T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT>
class SAllocator;

template <typename T>
struct vector2d {
    T X, Y;
};

template <typename T>
class vector3d {
public:
    vector3d() { v[0] = 0; v[1] = 0; v[2] = 0; }
    vector3d(T x, T y, T z) { v[0] = x; v[1] = y; v[2] = z; }
    void set(T x, T y, T z)
    {
        v[0] = x;
        v[1] = y;
        v[2] = z;
    }
    T dotProduct(const vector3d &other) const { return v[0] * other.v[0] + v[1] * other.v[1] + v[2] * other.v[2]; }
    bool operator<=(const vector3d &other) const { return v[0] <= other.v[0] && v[1] <= other.v[1] && v[2] <= other.v[2]; }
    bool operator>=(const vector3d &other) const { return v[0] >= other.v[0] && v[1] >= other.v[1] && v[2] >= other.v[2]; }

    T v[3];
};

enum EIntersectionRelation3D { ISREL3D_FRONT = 0, ISREL3D_BACK, ISREL3D_PLANAR, ISREL3D_SPANNING, ISREL3D_CLIPPED };
enum E_INTERSECTION { EI_NONE = 0, EI_INSIDE = 1, EI_PARTIAL = 2 };

template <typename T>
class plane3d;

template <typename T>
class aabbox3d {
public:
    bool isFullInside(const aabbox3d &other) const { return MinEdge >= other.MinEdge && MaxEdge <= other.MaxEdge; }
    bool intersectsWithBox(const aabbox3d &other) const
    {
        return MinEdge.v[0] <= other.MaxEdge.v[0] && MinEdge.v[1] <= other.MaxEdge.v[1] && MinEdge.v[2] <= other.MaxEdge.v[2]
            && MaxEdge.v[0] >= other.MinEdge.v[0] && MaxEdge.v[1] >= other.MinEdge.v[1] && MaxEdge.v[2] >= other.MinEdge.v[2];
    }

    E_INTERSECTION intersectsWithBoxEx(const aabbox3d &other) const
    {
        if (isFullInside(other))
            return EI_INSIDE;
        return intersectsWithBox(other) ? EI_PARTIAL : EI_NONE;
    }
    EIntersectionRelation3D classifyPlaneRelation(const plane3d<T> &plane) const;

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <typename T>
class plane3d {
public:
    vector3d<T> Normal;
    T D;
};

template <typename T>
inline EIntersectionRelation3D aabbox3d<T>::classifyPlaneRelation(const plane3d<T> &plane) const
{
    vector3d<T> nearest;
    vector3d<T> farthest;
    nearest.v[0] = plane.Normal.v[0] >= 0 ? MinEdge.v[0] : MaxEdge.v[0];
    nearest.v[1] = plane.Normal.v[1] >= 0 ? MinEdge.v[1] : MaxEdge.v[1];
    nearest.v[2] = plane.Normal.v[2] >= 0 ? MinEdge.v[2] : MaxEdge.v[2];
    farthest.v[0] = plane.Normal.v[0] >= 0 ? MaxEdge.v[0] : MinEdge.v[0];
    farthest.v[1] = plane.Normal.v[1] >= 0 ? MaxEdge.v[1] : MinEdge.v[1];
    farthest.v[2] = plane.Normal.v[2] >= 0 ? MaxEdge.v[2] : MinEdge.v[2];
    if (plane.Normal.dotProduct(nearest) + plane.D > 0)
        return ISREL3D_FRONT;
    if (plane.Normal.dotProduct(farthest) + plane.D > 0)
        return ISREL3D_CLIPPED;
    return ISREL3D_BACK;
}

}

extern void atomicAdd(int *value, int amount);

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace util {

// A set of numbers. Each number is stored as the distance from the one before it.
template <typename T, typename Allocator>
class CRLEBitSet {
public:
    class CRLEBitSetIterator {
    public:
        CRLEBitSetIterator() : position(0), base(0) {}
        CRLEBitSetIterator(const CRLEBitSetIterator &other) : position(other.position), base(other.base) {}
        bool operator!=(const CRLEBitSetIterator &other) const { return other.position != position; }
        T operator*() const
        {
            CRLEBitSetIterator next = *this;
            return base + read(next.position);
        }
        CRLEBitSetIterator &operator++()
        {
            base += read(position) + 1;
            return *this;
        }

    private:
        // A distance takes one, three or seven bytes.
        static T read(const unsigned char *&data)
        {
            if (*data == 255) {
                T value;
                ++data;
                if (data[0] == 255 && data[1] == 255) {
                    data += 2;
                    value = data[0] << 24 | data[1] << 16 | data[2] << 8 | data[3];
                    data += 4;
                } else {
                    value = data[0] << 8 | data[1];
                    data += 2;
                }
                return value;
            }
            return *data++;
        }

        const unsigned char *position;
        T base;
    };
};

}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        BOOST_ASSERT_AT(px != 0, "smart_ptr/intrusive_ptr.hpp", 166);
        return px;
    }
    T *get() const { return px; }
    bool operator!() const { return px == 0; }

private:
    T *px;
};

// Partial copy of the retail version of boost::dynamic_bitset.
template <typename Block, typename Allocator>
class dynamic_bitset {
public:
    typedef size_t size_type;

    typedef size_type width_type;
    // Stands for one bit, as in Boost.
    class reference {
    public:
        // Boost takes the position and makes the mask itself.
        reference(Block &block, Block pos) : m_block(block), m_mask(Block(1) << pos)
        {
        }
        operator bool() const { return (m_block & m_mask) != 0; }

    private:
        Block &m_block;
        const Block m_mask;
    };
    reference operator[](size_type pos) { return reference(m_bits[block_index(pos)], bit_index(pos)); }
    dynamic_bitset &set(size_type pos, bool value = true)
    {
        BOOST_ASSERT_AT(pos < m_num_bits, "dynamic_bitset/dynamic_bitset.hpp", 895);
        if (value)
            m_bits[block_index(pos)] |= bit_mask(pos);
        else
            reset(pos);
        return *this;
    }
    dynamic_bitset &reset(size_type pos)
    {
        BOOST_ASSERT_AT(pos < m_num_bits, "dynamic_bitset/dynamic_bitset.hpp", 920);
        m_bits[block_index(pos)] &= ~bit_mask(pos);
        return *this;
    }
    dynamic_bitset &reset()
    {
        std::fill(m_bits.begin(), m_bits.end(), Block(0));
        return *this;
    }
    ~dynamic_bitset() { BOOST_ASSERT_AT(m_check_invariants(), "dynamic_bitset/dynamic_bitset.hpp", 617); }
    size_type size() const { return m_num_bits; }
    size_type num_blocks() const { return m_bits.size(); }
    void resize(size_type num_bits, bool value = false)
    {
        const size_type old_num_blocks = num_blocks();
        const size_type required_blocks = calc_num_blocks(num_bits);
        const Block v = value ? ~Block(0) : Block(0);
        if (required_blocks != old_num_blocks)
            m_bits.resize(required_blocks, v);
        if (value && num_bits > m_num_bits) {
            const width_type extra_bits = count_extra_bits();
            if (extra_bits != 0) {
                m_bits[old_num_blocks - 1] |= (v << extra_bits);
            }
        }
        m_num_bits = num_bits;
        m_zero_unused_bits();
    }

private:
    bool m_unchecked_test(size_type pos) const { return (m_bits[block_index(pos)] & bit_mask(pos)) != 0; }
    static size_type block_index(size_type pos) { return pos / 32; }
    static width_type bit_index(size_type pos) { return static_cast<width_type>(pos % 32); }
    static Block bit_mask(size_type pos) { return Block(1) << bit_index(pos); }
    static size_type calc_num_blocks(size_type num_bits) { return num_bits / 32 + static_cast<int>(num_bits % 32 != 0); }
    width_type count_extra_bits() const { return bit_index(size()); }
    Block &m_highest_block() { return const_cast<Block &>(static_cast<const dynamic_bitset *>(this)->m_highest_block()); }
    const Block &m_highest_block() const
    {
        BOOST_ASSERT_AT(size() > 0 && num_blocks() > 0, "dynamic_bitset/dynamic_bitset.hpp", 1725);
        return m_bits.back();
    }
    bool m_check_invariants() const
    {
        const size_type extra_bits = count_extra_bits();
        if (extra_bits > 0) {
            const Block mask = ~static_cast<Block>(0) << extra_bits;
            if ((m_highest_block() & mask) != 0)
                return false;
        }
        if (m_bits.size() > m_bits.capacity() || num_blocks() != calc_num_blocks(size()))
            return false;
        return true;
    }
    void m_zero_unused_bits()
    {
        BOOST_ASSERT_AT(num_blocks() == calc_num_blocks(m_num_bits), "dynamic_bitset/dynamic_bitset.hpp", 1738);
        const width_type extra_bits = count_extra_bits();
        if (extra_bits != 0)
            m_highest_block() &= ~(~static_cast<Block>(0) << extra_bits);
    }

    std::vector<Block, Allocator> m_bits;
    size_type m_num_bits;
};

namespace unordered_detail {

template <class Alloc, class T>
struct rebind_wrap {
    typedef typename Alloc::template rebind<T>::other type;
};

template <typename Alloc>
struct allocator_pointer {
    typedef typename Alloc::pointer type;
};

// Partial copy of the table that is behind boost::unordered_map.
template <typename Alloc>
class hash_table_data_unique_keys {
public:
    typedef typename Alloc::value_type value_type;
    typedef typename value_type::first_type key_type;

    struct bucket {
        bucket *next;
    };
    typedef bucket *link_ptr;
    struct value_base {
        value_type value;
    };
    struct node : value_base, bucket {};

    static node &get_node(typename allocator_pointer<typename rebind_wrap<Alloc, bucket>::type>::type p)
    {
        BOOST_ASSERT_AT(p, "unordered/detail/hash_table_impl.hpp", 321);
        return *static_cast<node *>(p);
    }

    class iterator {
    public:
        explicit iterator(link_ptr position) : node_(position) {}
        value_type &operator*() const { return get_node(node_).value; }
        value_type *operator->() const { return &get_node(node_).value; }
        bool operator==(const iterator &other) const { return node_ == other.node_; }
        bool operator!=(const iterator &other) const { return node_ != other.node_; }

    private:
        link_ptr node_;
    };

    iterator end() const { return iterator(buckets_[bucket_count_].next); }
    bucket *get_bucket(size_t hash) const { return buckets_ + hash % bucket_count_; }
    iterator find(const key_type &key) const
    {
        for (link_ptr it = get_bucket(key)->next; it; it = it->next) {
            if (key == get_node(it).value.first)
                return iterator(it);
        }
        return end();
    }

private:
    unsigned char unknown_00[8];
    bucket *buckets_;
    unsigned int bucket_count_;
};

}

}

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;
class GroupExtraDataHandlingPolicy;
class LodExtraDataHandlingPolicy;


namespace std {

template <typename First, typename Second>
struct pair {
    typedef First first_type;
    First first;
    Second second;
};

}

namespace glitch {

namespace core {

template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    typedef T value_type;
    typedef T *pointer;
    template <typename Other>
    struct rebind {
        typedef SAllocator<Other, Hint> other;
    };
};

}

namespace scene {

enum E_CULLING_TYPE { ECT_BOX = 1, ECT_BOX_AND_PLANES = 2, ECT_BOX_AND_THREE_PLANES = 4 };

class SViewFrustum {
public:
    core::E_INTERSECTION intersectsEx(E_CULLING_TYPE type, const core::aabbox3d<float> &box) const
    {
        switch (type) {
        case ECT_BOX:
            return box.intersectsWithBoxEx(boundingBox);
        case ECT_BOX_AND_THREE_PLANES:
            if (box.intersectsWithBoxEx(boundingBox) == core::EI_NONE)
                return core::EI_NONE;
            return intersectsExWithoutBoxTest3(box);
        default:
            return core::EI_PARTIAL;
        }
    }

    core::E_INTERSECTION intersectsExWithoutBoxTest3(const core::aabbox3d<float> &box) const
    {
        static const int planes[3] = {0, 2, 3};
        bool clipped = false;
        for (int i = 0; i < 3; ++i) {
            const core::EIntersectionRelation3D relation = box.classifyPlaneRelation(this->planes[planes[i]]);
            if (relation == core::ISREL3D_FRONT)
                return core::EI_NONE;
            clipped |= relation == core::ISREL3D_CLIPPED;
        }
        return clipped ? core::EI_PARTIAL : core::EI_INSIDE;
    }

public:
    core::vector3d<float> cameraPosition;
    core::plane3d<float> planes[6];
    core::aabbox3d<float> boundingBox;
};

class ICameraSceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_000();
    virtual void unknown_001();
    virtual void unknown_002();
    virtual void unknown_003();
    virtual void unknown_004();
    virtual void unknown_005();
    virtual void unknown_006();
    virtual void unknown_007();
    virtual void unknown_008();
#define UNKNOWN(n) virtual void unknown_##n##0(); virtual void unknown_##n##1(); virtual void unknown_##n##2(); \
    virtual void unknown_##n##3(); virtual void unknown_##n##4(); virtual void unknown_##n##5();                \
    virtual void unknown_##n##6(); virtual void unknown_##n##7(); virtual void unknown_##n##8(); virtual void unknown_##n##9();
    UNKNOWN(1) UNKNOWN(2) UNKNOWN(3) UNKNOWN(4) UNKNOWN(5) UNKNOWN(6) UNKNOWN(7)
#undef UNKNOWN
    virtual const SViewFrustum *getViewFrustum() const;
};

// Partial layout.
class CSceneManager {
public:
    ICameraSceneNode *getActiveCamera() const { return camera; }

private:
    unsigned char unknown_00[0xd8];
    ICameraSceneNode *camera;
};

struct SGrid;

struct SBlockRange {
    int row, first, last;
};

void getFrustumBoxes(const SViewFrustum &frustum, const SGrid &grid, std::vector<core::vector2d<int> > &cells,
                     std::vector<SBlockRange> &ranges);

struct SGrid {
    unsigned char unknown_00[0x28];
};

template <typename T>
class CRegularGridStreaming {
public:
    typedef typename util::CRLEBitSet<unsigned int, core::SAllocator<unsigned int> >::CRLEBitSetIterator iterator;

    void lock();
    void unlock();
    void getIteratorsForGridCell(const core::vector3d<int> &cell, iterator &begin, iterator &end) const;
    const SGrid &getGrid() const { return grid; }
    unsigned int getSegmentCount() const { return segment_count; }

private:
    unsigned char unknown_00[0x14];
    SGrid grid;
    unsigned int segment_count;
};

class SProactiveMemoryAllocator;

struct SSegment {
    unsigned char unknown_00[8];
    const core::aabbox3d<float> *box;
};

template <typename Extra, typename Policy, typename Allocator>
class CStreamedBatchMesh {
public:
    void flushSubData();
    const SSegment *getSegment(unsigned int id) const;

    unsigned char unknown_000[0x20c];
    glf::Mutex mutex;
};

class CStreamedBatchSceneNode {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void addVisibleSegment(unsigned int id);
};

template <typename Mesh, typename Segment, typename Group, typename GroupPolicy, typename LodPolicy>
class CLODStreaming {
public:
    struct SLODState {
        struct SItem {
            unsigned int segment;
            unsigned char unknown_04[48];
        };

        unsigned char unknown_00[0x2c];
        unsigned int level_count;
        struct SLevel {
            int unknown_00;
            std::vector<SItem> items;
        } levels[10];

        void addVisibleSegments(CStreamedBatchSceneNode *node) const
        {
            for (unsigned int i = 0; i < level_count; ++i) {
                typename std::vector<SItem>::const_iterator item = levels[i].items.begin();
                const typename std::vector<SItem>::const_iterator end = levels[i].items.end();
                for (; item != end; ++item)
                    node->addVisibleSegment(item->segment);
            }
        }
    };

    typedef typename SLODState::SItem Item;
    typedef boost::unordered_detail::hash_table_data_unique_keys<
        core::SAllocator<std::pair<const unsigned int, SLODState *> > >
        Table;

    unsigned char unknown_00[0x14];
    unsigned int *groups;
    unsigned char unknown_18[0x20];
    Table states;
    unsigned char unknown_48[0x68];
    glf::ReadWriteSpinLock lock;
};

class ICullerBase {
public:
    virtual ~ICullerBase();

protected:
    int references;
    int unknown_08;
    int unknown_0c;
    int unknown_counter_10;
};

}
}

typedef glitch::scene::CRegularGridStreaming<unsigned short> StreamingGrid;
typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator>
    StreamedBatchMesh;
typedef glitch::scene::CLODStreaming<StreamedBatchMesh, SSegmentExtPtr, SSegmentExtPtr, GroupExtraDataHandlingPolicy,
                                     LodExtraDataHandlingPolicy>
    LodStreaming;

StreamingGrid *getCurrentStreamingAlgo();
LodStreaming *getCurrentLodStreamingAlgo();
StreamedBatchMesh *getCurrentStreamedBatchMesh();

class CCustomCuller : public glitch::scene::ICullerBase {
public:
    void cullStart(glitch::scene::CSceneManager *manager);

private:
    // Inferred function, retail has it only as an inlined copy. It locks the table and looks up the group of a
    // segment. The timeout is passed on as in lockBatch().
    // Name inferred. "used" is a stand-in: the class is private to this file here, and only the first section calls the function. Without it GCC
    // expands the call too early and the tests lose the weights that retail has.
    __attribute__((used)) glitch::scene::CStreamedBatchSceneNode *findState(LodStreaming *lod, const unsigned int &id,
                                                                            LodStreaming::Table::iterator &found,
                                                                            unsigned int timeout = 0) const
    {
        glitch::scene::CStreamedBatchSceneNode *const target = batch_node;
        if (target) {
            const unsigned int group = lod->groups[id];
            lod->lock.readLock(timeout);
            found = lod->states.find(group);
        }
        return target;
    }

    void *culler;
    StreamingGrid *grid;
    LodStreaming *lod_streaming;
    StreamedBatchMesh *batch_mesh;
    glitch::scene::CStreamedBatchSceneNode *batch_node;
    bool changed;
    int visible_segments;
    std::vector<glitch::core::vector2d<int> > cells;
    std::vector<glitch::scene::SBlockRange> ranges;
    unsigned char unknown_48[12];
    boost::dynamic_bitset<unsigned int, std::allocator<unsigned int> > visited;
};

// Sends the segments of the streamed map that the camera can see to the scene node of the map.
void CCustomCuller::cullStart(glitch::scene::CSceneManager *manager)
{
    const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera(manager->getActiveCamera());
    if (!camera)
        return;
    getCurrentStreamingAlgo();
    const glitch::scene::SViewFrustum *const frustum = camera->getViewFrustum();
    grid = getCurrentStreamingAlgo();
    if (!grid)
        return;
    lod_streaming = getCurrentLodStreamingAlgo();
    batch_mesh = getCurrentStreamedBatchMesh();
    batch_mesh->mutex.Lock();
    batch_mesh->flushSubData();
    grid->lock();
    const StreamingGrid *const streaming = grid;
    const glitch::scene::SGrid &cell_grid = streaming->getGrid();
    visited.resize(streaming->getSegmentCount());
    visited.reset();
    cells.clear();
    ranges.clear();
    glitch::scene::getFrustumBoxes(*frustum, cell_grid, cells, ranges);

    StreamingGrid::iterator first;
    StreamingGrid::iterator last;
    glitch::core::vector3d<int> position;
    // The blocks that are completely in view.
    for (std::vector<glitch::scene::SBlockRange>::iterator range = ranges.begin(); range != ranges.end(); ++range) {
        for (int column = range->first; column <= range->last; ++column) {
            position.v[0] = column;
            position.v[1] = range->row;
            position.v[2] = 0;
            grid->getIteratorsForGridCell(position, first, last);
            for (StreamingGrid::iterator it = first; it != last; ++it) {
                const unsigned int id = *it;
                if (!visited[id]) {
                    if (batch_mesh->getSegment(id)) {
                        batch_node->addVisibleSegment(id);
                        ++visible_segments;
                        LodStreaming *const lod = lod_streaming;
                        if (lod) {
                            LodStreaming::Table::iterator found(0);
                            glitch::scene::CStreamedBatchSceneNode *const node = findState(lod, id, found);
                            if (node) {
                                if (found != lod->states.end()) {
                                    const LodStreaming::SLODState *const state = found->second;
                                    for (unsigned int i = 0; i < state->level_count; ++i) {
                                        std::vector<LodStreaming::Item>::const_iterator item = state->levels[i].items.begin();
                                        const std::vector<LodStreaming::Item>::const_iterator end = state->levels[i].items.end();
                                        for (; item != end; ++item)
                                            node->addVisibleSegment(item->segment);
                                    }
                                }
                                lod->lock.readUnlock();
                            }
                        }
                        visited.set(id);
                    }
                }
            }
        }
    }
    // The cells at the edge of the view, where each segment is tested.
    for (std::vector<glitch::core::vector2d<int> >::iterator cell = cells.begin(); cell != cells.end(); ++cell) {
        position.v[0] = cell->X;
        position.v[1] = cell->Y;
        position.v[2] = 0;
        grid->getIteratorsForGridCell(position, first, last);
        for (StreamingGrid::iterator it = first; it != last; ++it) {
            const unsigned int id = *it;
            if (!visited[id]) {
                const glitch::scene::SSegment *const segment = batch_mesh->getSegment(id);
                if (segment) {
                    if (frustum->intersectsEx(glitch::scene::ECT_BOX_AND_THREE_PLANES, *segment->box) > glitch::core::EI_NONE) {
                        ++unknown_0c;
                        ++visible_segments;
                        batch_node->addVisibleSegment(id);
                        LodStreaming *const lod = lod_streaming;
                        glitch::scene::CStreamedBatchSceneNode *node;
                        if (lod && (node = batch_node) != 0) {
                            const unsigned int group = lod->groups[id];
                            lod->lock.readLock();
                            const LodStreaming::Table::iterator found = lod->states.find(group);
                            if (found != lod->states.end())
                                found->second->addVisibleSegments(node);
                            lod->lock.readUnlock();
                        }
                    } else {
                        ++unknown_0c;
                    }
                    visited.set(id);
                }
            }
        }
    }
    grid->unlock();
    batch_mesh->mutex.Unlock();
}

// Retail's file also holds the destructor of the bit set.
template boost::dynamic_bitset<unsigned int, std::allocator<unsigned int> >::~dynamic_bitset();
