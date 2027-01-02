// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-ipa-cp --param inline-unit-growth=0 --param large-unit-insns=738 --param max-jump-thread-duplication-stmts=2
//
// World::UpdateStreaming() alone, because its views of the scene classes differ from those of World.cpp.
// Partial layouts; members named unknown_ have no confirmed use and most other member names are inferred.
//
// Not matching: 2,756 of 2,756 bytes and 49 of 49 calls, 9 of 689 words differ since round 51 of w01. 634 instructions equal and 646 with the same
// shape (12 words) since round 30 of w12 (629 and 643 in round 44, 571 and 643 in round 43, 515 and 621 in round 42, 486 and 609 before). "Equal" counts the longest common sequences of the instructions, constant pools included.
// The flags after -fsigned-char are fitted. Limits from 709 to 713 give this result.
// Since round 28: limits from 714 to 720, together with `used` on __deque_buf_size(). Round 42: limits from 724 to 730.
// Since round 43: 738, calculated from the sizes in the inliner dump and not searched.
// What the compiler decided:
// - Retail keeps the result of the position test in a register and tests it again, but threads the test of
//   isInVehicle(). --param max-jump-thread-duplication-stmts=2 gives both: two statements stand before the first test.
// - The camera's code stands out of line (+0x0474) when the first block behind the test still holds a call, which gives
//   29 percent. __attribute__((used)) on the copy constructor of intrusive_ptr stands in for its other callers in the
//   original file, which delay its expansion. The explicit instances are functions that retail keeps for this file.
// - The word at +8 of the buffer is a pointer: its test then gets 7 percent and the block moves to the end, as in retail.
// - Nested tests of the vehicle and its state give the arm 24 percent, so that the scale of 1 and the block that applies
//   the scale form a trace of their own (+0x0880) and radiusAdd stays on the stack.
// - Until round 43 a class StreamingGuard stood here for the two statements at the end. Since round 44 it is gone: as plain
//   statements they give `if (active->node)` 62 percent instead of 51, which retail's stack slots need.
// Open differences:
// - The second pop_front() calls __deque_buf_size() in retail; here the limit that expands the first gVertexBuffer->
//   also expands this call. The instances of deque<SSegmentExt *, GameAllocator> with the original library give it
//   (without any mark, limits 1940 to 2158), so the cause is the size of the original file.
// - The block for velocityLead (+0x06b8) is inline in retail and out of line here, because its call gives 29 percent.
//   Corrected in round 27 by hasVelocityLead() with two returns.
//   Solved in round 42: the second mesh test has its assertion inline. Solved in round 43: the place of the block that marks a
//   changed part (+0x0864), the order of the late assertions and the loads for the camera direction (+0x04cc).
// - The selection of the part, 5 words (+0x01a4, +0x01a8, +0x01c8, +0x01e8, +0x041c), see round 43. Solved in round 30 of w12.
// - r6 and r7 are exchanged in the block for the scale, 9 words (+0x0708..+0x07e0 and +0x0960), see round 51 of w01. Before it r6, r7 and sl
//   were permuted, 12 words, see round 44 and round 30 of w12.
// Round 9: inlining limits 40, position test 9, scale 12, part selection 7.
// Round 13, whole function, seven attempts (one over the limit of six): each fitted flag against six limits; narrower
// explicit instances; fine limits; what delays the copy of the camera's pointer; the instance of operator-> for the mesh,
// which retail emits for this unit; the same without early inlining; the instances with the forms below. Early inlining
// (the default) lets GCC expand the first gVertexBuffer-> and keep the call of __deque_buf_size(), as retail does.
// By section: array of the two parts ten forms (a pointer as loop variable keeps the stores to the stack, as in retail),
// selection of the part three, scale nine (nested tests instead of &&), camera seven (none gets 29 percent without
// another difference; `used` on getActiveCamera() moves the code out of line but then operator-() is expanded).
// Round 14, by section: deque and instances six searches (some with the original library headers, scratch only), camera two
// (delayed getter or copy constructor), scale seven searches, one over the limit (vehicle test, delayed getter, test of the
// changed part, null tests, a diagnostic for the early return, form of the last block, all combined; 68 variants).
// Round 19, four attempts (24, 32, 42 and 45 variants, some of which did not compile); the code is unchanged.
// - Getters and helpers for velocityLead: same code. The changed part tested as `active != previous`: 2,744 bytes, worse.
// - A named copy in the velocityLead block (`vector3d<float> ahead(streamed); ahead += velocity * velocityLead;
//   streamed = ahead;`) brings that block in line, as in retail: 476 instructions equal instead of 471 and 601 instead of
//   587 with the same shape (+0x0640: 52 and 84). But four instructions are then missing (2,740 bytes), because GCC keeps
//   the sums in registers where retail loads them from the stack again. So the form is only recorded here.
// - The same with other copies, a named offset set to zero first, or limits from 700 to 760: further away.
// - With that form, the changed part tested the other way round, its mesh in a variable, or the stores of the selection in
//   another order: same code. The block that marks a changed part has 29 percent for its call in each of them.
// Round 27, six attempts. The siblings have no source of this function. The two type errors that w09 found in
// WorldPart::UpdateStreaming do not apply here: push_back() already belongs to deque<SSegmentExt *, std::allocator<...> >, and
// the node already is a CStreamedBatchSceneNode.
// - Parts of the function moved into late helpers, 7 forms: the same code, or worse. Without StreamingGuard: 459 equal.
// - Predicates with separate returns for velocityLead, the changed part and the vehicle, 36 forms: two returns for
//   velocityLead alone give the code below. The others are worse.
// - Direction and lead of the camera, 29 forms: the same, or worse. `center.X = position.X + lead * direction.X` gives 482 equal
//   and 606 with the same shape, but 2,764 bytes.
// - Limits from 712 to 760 with three of these forms, 48 variants, and std::allocator for the two queues of World with four
//   sets of limits, 48 variants: never better. The limit that keeps __deque_buf_size() also keeps the first gVertexBuffer->
//   (three calls of operator-> and nine assertions). So another order of these two expansions is needed, not another limit.
// - The block of the changed part and the loop that waits for the mesh, 35 forms, 10 of which did not compile: the same, or worse.
// Round 28, six attempts. The missing call of __deque_buf_size() is back. GCC expands the cheapest call first: the average growth of
// the function, divided by the frequency of the call. The copies of __deque_buf_size() had 100 to 391, the first gVertexBuffer-> 1379,
// so every limit that reached the second one had expanded all of the first. With `used` the size of the function no longer
// counts as saved. The copies have 783 to 800, and the last one, which retail calls, comes behind gVertexBuffer->.
// - The test of vertexBufferLost in a member, with or without an early return, and in a predicate, each with 12 limits: the
//   frequency of gVertexBuffer-> stays at 0.29.
// - operator->() of gVertexBuffer without its explicit instance, or with the instance behind the function, 48 variants: without the
//   instance GCC expands all three calls early, where retail calls two of them. An instance of operator->() alone lowers the limits only.
// - The same with `used` on __deque_buf_size(), 48 variants: all three are still expanded.
// - `used` with the instance kept: this draft. Predicates for vertexBufferLost are worse, a helper for the test of the data is the same.
// - Loop over the two parts, 24 forms: an index, a do-while loop or two plain calls give 2,748 or 2,752 bytes, but fewer equal instructions.
// - Order and types of the speeds and the scale, 23 forms: reading the maximum before the scale gives one more instruction of the same shape.
// Round 29, six attempts for the two instructions too many. Both were in the loop over the two parts. operator->() of gVertexBuffer was
// already as in retail: the first call is expanded, the two others, in a block of a much lower frequency, stay calls.
// - The reload of the second part from the array is gone: a loop that fills the array and an index in the second loop (this draft).
//   GCC unrolls both loops, and the stored pointers stay in registers.
// - One jump is left. In retail the block of the second assertion stands inline, behind a "bne"; here it stands at the end, with a
//   jump back. Both copies of the loop body have a frequency of 261 here, and the assertion 27, so the second call follows the
//   test directly. My reading of the block order is that retail's second copy has a frequency near 0, which GCC gives if it
//   unrolls the loop late. No form below does that.
// - Attempts: 20 forms of the loop (members, ranges, late helpers, counting down), 24 limits for the late helper over the
//   array (2,744 or 2,752 bytes at best, fewer equal), 14 forms with references, a pair or an array class, 25 ways to fill the array,
//   26 combinations of counters and named values (all as this draft), and 24 loops that GCC can only count by running them. A bool as
//   index gives 486 equal instructions, but 2,708 bytes, and one assertion is missing.
// Round 30, four attempts for the jump. The first loop now counts what it stores, and the second runs to that count: GCC does not know the
// number of turns when it first unrolls loops (cunrolli), only later (cunroll). Every copy then gets the frequency of the edge into the
// second loop, 174 in place of 261, and 486 instructions are equal in place of 481.
// - Retail needs 0 for both copies, not only for the second: the first assertion is the last cold block, and "add r2, r2, #1" behind the
//   second call, where this draft has "mov r2, #1", would fit a block that GCC optimises for size. So the edge into the second loop
//   probably has the frequency 0 there. This is my reading; no form shows it.
// - 23 pairs of a counting first loop and a second loop, 18 second loops with an exit in the middle or a flag, 36 pairs with other first loops:
//   174 and 116 at the lowest. "if (i == 1) break;" in the second loop gives 2,756 bytes and 490 equal, but only 598 of the same shape.
//   A pointer that runs to "both + count" leaves the loop in the code (one call, 2,639).
// - Limits for this form: 717 to 724 give this result.
// Round 31, no build: does the second copy belong to the path behind an assertion? No. In retail the first assertion (+0x0a9c) jumps back in front
// of the first call (+0x0630), and the second test (+0x0638) follows that call on both paths. Only the block of the second assertion itself
// (+0x0644) is entered by a failed test. The question about the edge into the second loop stays open.
// Round 32, one attempt (13 forms), code unchanged: two exit tests in the second loop (the count and 2, the count and a null test, a null
// pointer at the end of the array, a break behind the call). The calls get 116 to 522, never 0. At best 490 equal instructions, but
// only 598 of the same shape (the "i == 1" form of round 30), or this draft's order with 481 equal.
// Round 34, reasoning only, no build: no source is known that gives these calls 0. Retail has code behind __assert2, so that
// function returns and is not declared noreturn, and a test that GCC folds later leaves its live arm a share above 0.
// Round 36, five attempts, 55 builds (w07), code unchanged; here 486 are equal and 615 have the same shape by this count.
// - "add r2, r2, #1" (+0x688) belongs to the block of the second call, which GCC joins with the code behind it. So only the second copy
//   has to be cold, not the arm: a branch hint on vertexBufferLost gives 2,676 to 2,692 bytes and 449 equal at best.
// - 12 do-while loops and loops with a break, with four ways to fill the array: GCC gives a loop with two passes 50 percent in
//   this form too, 261 for both copies. 2,752 to 2,792 bytes, 481 equal at best.
// - As a diagnosis, a local array with an empty constructor, whose loop makes all blocks cold: 2,752 or 2,756 bytes, 462 equal at best.
// - The flags: without both limits 2,752 bytes, 479 equal, 609 of the same shape, and only one thing is lost: the second pop_front()
//   expands _M_set_node() and with it __deque_buf_size(). Either limit alone is the same as none, and so is the draft without -fno-ipa-cp.
//   Without the limit on threading: 480 and 603. `used` or extern template on these functions does not bring the calls back.
// - The changed part with a branch hint: 463. As int or unsigned char compared with 1: 2,756 bytes, 485 and 605. Its two
//   statements exchanged: 2,756 bytes, 485 and 615, but one call less.
// Round 37, three attempts (6, 8 and 8 variants); the code is unchanged.
// - Why the second pop_front() needs the limits: GCC refuses a call that makes the code grow when its frequency is below 0.100. The arm of
//   pop_front() that calls _M_pop_front_aux() gets 0.101 here, so _M_set_node() and __deque_buf_size() are expanded. _M_pop_front_aux()
//   outside the class or delayed, and the destroy() calls of the library, do not change that.
// - The test the other way round (aux first) gives the arm 0.044 and all 49 calls without any limit, but both aux blocks then leave the
//   loops, where retail has them: 446 equal, 575 of the same shape. A form between the two values was not found.
// - The second mesh assertion: eight forms of the loop over the two parts with the stores behind it or in its last pass. None brings the
//   assertion in line; the closest has 2,752 bytes, 486 equal and 614 of the same shape.
// Round 42, six attempts, 122 builds (w07). The one instruction too many is gone, and "add r2, r2, #1" (+0x688) is there.
// - It was the jump back from the second mesh assertion, which the block order (bbro) had put at the end. Retail needs both copies of
//   the second loop hot when PRE runs (it moves the load of the mesh) and cold, with a frequency near 0, after cunroll. The
//   edge from the unrolled first loop into the second decides that, so the estimate of the first loop counts, not of the second.
//   A branch hint on the first loop gives it. The hint is a stand-in; the natural form is unknown.
// - Loop over the two parts, 29 builds: other exits and bounds of the second loop, elements with a constructor, a copy of the loops of
//   BOOST_FOREACH, hints on either loop. A hint on the second loop cools only its second copy and leaves the assertion out of line.
// - Loops without the limit on threading, 10 builds: 2,720 to 2,800 bytes, never better.
// - Limits for the hinted form, 21 builds: 724 to 730 give this draft; 705 to 715 call the copy constructor of the camera's pointer.
// - The changed part, 35 builds. Its block has a frequency of 182 here. The second round of the block order takes blocks from 180 (a
//   fifth of 900) on, so retail's must be a little colder. `if (active->node)` in place of `active->node.get()` gives 134 and brings
//   the block near its place, but the block for vertexBufferLost then comes in front of the camera (485 and 581). With
//   `if (inactive->node.get()) if (changed)` as well, the camera is right again: 2,748 bytes, 521 equal, but 606 of the same shape,
//   because the assertions in front of the changed part get 39 and 26, and retail's need 45 or more.
// - Limits from 715 to 760 for the form with `if (active->node)`, 12 builds: 485 and 581 at best.
// - Explicit instances of operator->() for the node, the mesh and the camera, 15 builds: 2,572 to 2,712 bytes. An instance
//   raises the share of an assertion from 6.7 to 10.1 percent, as its test is then estimated inside operator->(). With the node's
//   instance and `if (active->node)` the camera and the changed part both stand near their places (2,696 bytes, 499 and 595).
//   Limits for that form were not tried. Retail has no such instance for the node, so it would be one more stand-in.
// - Also open: the order of "mov" and "str" for currentPart (+0x410) and of the loads for the camera direction (+0x4cc).
// Round 43 (w07), 115 builds and three stand-ins: the limit, the instance of operator->() for the node, the branch hint.
// - The changed part and the late assertions, one attempt, 1 build. `if (active->node)` gives the block 134, below the 180 of the
//   second round of the block order. The instance of the node's operator->() raises the assertion of the inactive node from 6.7
//   to 10.1 percent, which is 46 and above the 45 of the third round. All cold blocks then stand as in retail.
// - Form of the selection, one attempt, 7 builds. Camera direction, one attempt, 28 builds (4 did not compile): three named
//   differences, then stored into a vector made by an empty constructor, give retail's order of loads and stores.
// - Order of the declarations in the selection, one attempt, 30 builds. `changed` before `active`, and `first` before `second`,
//   give retail's copy of the inactive part around the waiting loop and the spilled state of the vehicle.
// - The two arms of the selection, one attempt, 46 builds (if, switch, goto, do, integer tests, two inlined helpers).
//   Retail has `first` in r8 and `second` in r3, lets the arm for outside fall through and jumps on zero. GCC keeps a register
//   copy only from the arm that ends with a jump, before the block order. So the arm for the first part must come first there,
//   and the arm for outside must still be the more probable one. With `if (!outside)` the registers are right, but both arms
//   have 50 percent and the first one falls through. The switch below is the mirror image: the comparison with 1 gets 29
//   percent after expansion, so the arms, the constant and the registers are exchanged as a whole. It has the fewest different
//   words (79; the same with if/else 210). Open: what gives the arm for the first part less than 50 percent with a test for
//   zero. A call in that arm alone that is expanded late would give 29 percent (calculated, not built).
// - Without the branch hint, 3 builds (one of them repeats the draft with if/else): 2,748 bytes and 48 calls with limit 738, 2,760
//   bytes and 538 equal with 731. The second mesh assertion leaves the loop again, so the hint is still needed.
// - Seen only now: most of the other different words are stack offsets. Retail keeps the segment of the first queue loop at sp+152
//   and that of the second at sp+148; here both share sp+152, which moves all later objects by four bytes. So the two do not
//   share a slot in retail, as if their scopes overlapped. The slots of radiusAdd
//   (sp+20) and of the offset of gReprocess (sp+24) are also exchanged, and r6, r7 and sl are
//   permuted in the block for velocityLead (+0x0708..+0x07ac). No attempt was made on this.
// Round 44 (w07), six attempts, 35 builds (4 did not compile). The class StreamingGuard is gone, one new stand-in (the vehicle).
// - Slots of the two segments, 5 builds. Two locals in one block change nothing, because the objects in memory are the copies of
//   the parameter of add() and remove(). A temporary whose scope is no block of the source conflicts with all others: with a reference
//   as parameter, push_back(&segment) makes such a temporary, and both get slots of their own, as in retail.
// - Slots of radiusAdd and the offset of gReprocess. GCC gives the slots in the order of the weights, the smaller one first. radiusAdd
//   had 147 and needs 155. Plain statements at the end instead of StreamingGuard, 1 build, give 158.
// - The block that applies the scale then came in front of the changed part, because the test of the camera has 48 and the limit of the
//   third round is 45. With 72 percent for the null test of the vehicle instead of 85 it has 40. A smart pointer gives that (8 builds
//   for the tests of the vehicle). Other functions have a plain pointer there, so this is a stand-in and the real form is unknown.
//   isInVehicle() in four forms, and the same through getVehicle(): 48 calls or other stack slots.
// - The scale in a helper of its own, 1 build: the view's vectors get lower slots than in retail, so that code stands in this function.
// - Tests of the speed and the camera, 11 builds: get(), a reference to the camera, an else branch, the test the other way round, an
//   explicit instance of operator->() for the camera (the loops over the queues change), a delayed getter.
// - r6, r7 and sl: GCC colours the value with the highest cost per conflict first. maximumSpeed has 5, the scene manager 10, and retail
//   needs them the other way round. The speed test would need less than about 30 percent for that, but then GCC lays out
//   the other branch first. Open.
// - Selection of the part, 9 builds. `switch (inside)` with the first part as `case true` gives retail's registers and arms, but
//   the test is then inverted and "mov r3, #1" goes, as r2 already holds 1 (2,752 bytes). A helper that also tests the box: GCC threads
//   the test away, which retail does not (2,720 bytes). The nearest helper is still that of round 43 with an early return for the first
//   part: right registers, but 50 percent when it is expanded early, and 39 when late, which moves the arm behind the box test.
// Round 45 (w07), three attempts, 12 builds. The code is unchanged.
// - Selection with if/else and with `active` set to the first part beforehand, 4 builds: 160 words at best. With `active` joined to
//   `first` the copies of the inactive part around the waiting loop go.
// - selectPart() (or the same in place with ?:), 5 builds. The registers follow the arm that stands first in the source and so ends
//   with a jump. With the first part first they are right, with the other first they are exchanged. Expanded early, both arms have
//   50 percent and GCC lets the one in the source's first place fall through, which is the wrong one for the right registers. Marked
//   `used`, with limit 752 and an early return for the first part, registers, test and arms are all right (128 words): only
//   the arm for the first part stands behind the rest of the box test (+0x0458) and not in front of it (+0x0410). It has 351 there.
//   Only blocks from 450 on (half of 900) are placed in the first round of the block order, and the rest of the box test
//   comes before it in the second.
//   So retail's arm has 50 percent when the order is made, and yet the arm behind it in the source falls through. Open.
// - r6, r7 and sl, by calculation only. maximumSpeed has 11 + 2 references over about 20 conflicts (5), the scene manager 5 + 5 + 3 + 1
//   over 15 (10), the address of view 3 * 3 over 13 (9). Retail reads the scene manager once and maximumSpeed in front of
//   getLength(), as here, so neither its references nor its length of life can differ. Retail's order needs fewer than 30 in the
//   camera's block, so a speed test of less than about 27 percent; the block for the scale of 1 would then follow the test directly.
// - The vehicle as a plain pointer, 3 builds. A call behind the null test would give 69.8 percent and, by calculation, the right order.
//   But hasState() is no larger than a call, so GCC expands it before the estimate, even if marked `used`: still 85 percent. A getter
//   for the state lets GCC fold the test to one against zero (2,744 bytes). The smart pointer stays as a stand-in (17 words with it, 132 without).
// Round 30 of w12, five attempts. The selection matches; the switch and the smart pointer for the vehicle are gone. 12 words are left.
// - Selection, solved with 2 builds. Both arms have 50 percent, and for equal edges bb-reorder prefers the block of the lower frequency
//   (by more than a tenth). So the arm for the first part comes first in the source with 450, and the arm for outside needs 404 or
//   less. `else if (outside)` in place of `else` gives it 225: GCC removes the test, but it was weighed before. Fitted, one comparison.
//   Two separate tests, `if (!outside)` and then `if (outside)`, leave both arms at 450 (159 words).
// - The vehicle as a plain pointer, 18 builds: a second null test, which GCC removes, lowers the arm as the smart pointer did
//   (limits 738 to 744). Fitted, one comparison, so this function has its two. isInVehicle() behind the null test: 226 words or more.
// - r6, r7 and sl. A second speed test, 13 builds: directly behind the first one it gives the camera's block 28 in place of 56, and
//   the three registers are right (limit 742). But the trace then ends in that block, and the block for the scale of 1 (+0x0880) comes
//   in front of the one that marks a changed part (+0x0864), 128 words. Behind the camera's test only sl is right, 27 words.
// - By calculation retail needs all of this at once: the camera's block between 53 and 56 (times 0.85 not below 45, the limit of
//   the third round, and the next block below it), less than 30 percent of the block with the speed test, which so has about 177 to
//   204 and not 113, and the block for the scale of 1 below 180. So the arm of the vehicle must be about 1.7 times as frequent as
//   here. Other tests of the vehicle and its state, 24 builds, give 113, 201 or 280 with other code (217 words or more).
// - Each of these is still needed: the branch hint, the instance of operator->() for the node, `used` on the copy constructor and on
//   __deque_buf_size(), -fno-ipa-cp and the limit on threading (6 builds, 303 to 611 words without them).
// Round 40 (w10), five attempts (186 builds, counted without the unchanged draft). The code is unchanged, 12 words.
// - In front of the vehicle stand 559 (900 * 0.622). The estimates here: pointer 85, hasState() 28, isInVehicle() expanded early 50
//   (a bool), isInVehicle() marked `used` also 50, but its call lowers a null test in front of it to 69.8. The speed test has 50, twice 25.
// - Diagnosis, not allowed because of too many fitted tests: isInVehicle(), then the vehicle twice, then the speed test twice and the
//   camera by get(), limit 748. The arm has 202 and the camera's block 51. r6, r7 and sl are then right at all places. Only the blocks
//   at +0x0864 (changed part) and +0x0880 (scale of 1) are exchanged, 114 words, most of them by the shift.
// - The reason: both start a trace in round 3, and the heavier one comes first. The changed part has 162 (559 * 0.29), the block for the
//   scale of 1 has 180. It gets the arm less the path that computes the scale (0.425 of the camera's block with get(), 0.306 without).
// - A lighter arm (172, a third null test) gives it 154, but the order stays wrong: the camera's block has 43 there, its
//   null test passes on less than 45, and the trace ends at it. Retail thus needs about 53 or more in the camera's block and less than
//   162 in the block for the scale of 1: an arm of about 177 to 184 and a speed test of 29 to 30 percent. 85 * 37.8 percent
//   (the 28 of hasState() with an early return) would give 180. No source form is known that gives these two values.
// - The arm in a late helper, 49 builds: the call of operator-() for `view` is then hot and expanded, and retail calls it
//   (+0x07a0). So the code stands in this function. `switch` on the speed test keeps 50 percent.
// - The matched functions of World do not read the vehicle. WorldPartBillboards.cpp tests the camera by get() as well.
// Round 50 (w01), five attempts (43 builds, one of them repeats w10's diagnosis). The code is unchanged, 12 words.
// - Calculated with build/shared/tracesim.py. It repeats the traces of this draft and of three other builds exactly. Frequencies were
//   then changed by hand, with 162 for the changed part. This corrects the numbers of rounds 30 and 40:
//   - The speed test itself must keep about 50 percent. With 29 percent no arm from 60 to 329 gives retail's order, because the block
//     for the scale of 1 is then the better successor. So a call that is visible in the arm is not the reason (the lead of this round).
//   - The arm must stay below 180. From 180 on it starts in the second round, and its trace ends at the speed test.
//   - The camera's block needs 53 or more, and the call of getAbsolutePosition() must have fewer than 45 behind it, or the trace
//     ends in front of the scale of 1, which then comes first. The plain test of the camera gives that (72 percent), get() does not.
//   - Share of the camera's block in the arm, and the arms that give the order: 0.30 175 to 179, 0.33 160 to 179, 0.349 151 to 176, 0.361 146
//     to 170, 0.425 124 to 144, 0.5 105 to 122 (this draft: 113). Below 0.30 there is none. A share below 0.5 with a
//     test of 50 percent means a second test behind the speed test that GCC removes after the estimate. Retail shows no such test.
//   - The registers should need an arm of about 170 or more with such a share (maximumSpeed in front of the scene manager). Estimated
//     from the references only, not built.
// - Accessor for the scene manager, 1 build: no larger than a call, expanded before the estimate, same code.
// - The arm in a late helper with early returns, 1 build: null test 89.9, state 37.8 percent, so the arm gets 190, which is too much.
//   The limit 760 does not expand the helper, and operator-() has the better priority.
// - getLength() with its body and called twice, 3 builds: the speed test gets 29 percent, but both calls stay (2,652 bytes). GCC finds only
//   static functions to be pure, not inline members.
// - The formula for the scale in a late helper, called in front of the camera's test, 36 builds (five tests of the vehicle, limits 745
//   to 772): 29 percent, and the scale of 1 follows the speed test directly, as calculated (2,736 to 2,760 bytes).
// - A test of the vehicle behind the speed test, 1 build, a diagnosis and not allowed: getLength() lies between, so the test stays (2,780
//   bytes). Repeating the speed test gives 0.25, which is too little. So no value is known that a removed test could read.
// Round 51 (w01), four attempts, 25 builds. 9 words instead of 12: sl is right, r6 and r7 are still exchanged.
// - The vehicle in a local pointer, tested once in front of hasState() and once behind the speed test (1 build). GCC removes the second
//   test, since no call can change the pointer, but after the estimate: the arm has 133 and the camera's block 57 (0.425). It takes the
//   place of the doubled null test of round 30, so two fitted comparisons remain in this function.
// - r6 and r7, read from the .ira dump. The cost is divided by the number of conflicts left, and the lowest quotient gets its register last.
//   maximumSpeed has 130 / 18 = 7, the scene manager 150 / 15 = 10, the address of view 120 / 13 = 9. Retail needs maximumSpeed first.
//   By calculation that takes an arm of 170 to 179 (170 / 18 = 9) and a camera's block of 53 or 54, whose call then has 38 or 39
//   (140 / 15 = 9, and for equal quotients the higher cost goes first). So the share is 0.30 to 0.32.
//   As long as the test of the state has 28 percent, no arm gets above 157 (559 * 0.28). Other known forms give 195, 202 or 238.
//   A test with 69.8 percent does not help: with its share of 0.349 the arm for a camera's block of 53 is only about 153.
// - Diagnosis, not allowed: isInVehicle() behind three null tests (arm 172) and two or three behind the speed test, limits 748 to 768, 17
//   builds, 2,748 to 2,764 bytes. hasState() inside isInVehicle() leaves only 82 on the path into the arm, less than the 90 that
//   its first test needs to reach 45, so the trace breaks there. The arm must get its weight without such a bool.
// - Smaller changes of the new form, 6 builds. && behind the speed test, or the camera by get(): 129 words. && in front of hasState():
//   245 words. Both, or the vehicle tested together with the camera: 2,760 bytes.
// - Diagnosis with an invented smart pointer for the vehicle and the state in a bool, 1 build, 2,760 bytes: the state keeps 28 percent,
//   and the smart pointer gives 72 percent in all, not 0.85 * 0.72. The arm has 113.
// - A helper that returns the scale was not built: the slots of the view's vectors contradict it (round 44).
// Round 52 (w01), two attempts, 15 builds. The code is unchanged, 9 words. The other factors of the cost per conflict, from the .ira dump:
// - maximumSpeed: one load in the arm (133) and one conversion in the block of the comparison. Only the load counts in the cost of 130,
//   because the conversion costs as much from memory. Local as int: same cost, but 2,760 bytes; the same for minimumSpeed and for both.
//   One more use as an integer in the arm would add about 130 and be enough, but retail shows no such use.
// - Scene manager, 7 builds: a constant pointer, a reference to it, a reference or a pointer to the camera's smart pointer, and the
//   path read a second time behind the test all give the same 9 words. In the two that were dumped, PRE or FRE makes it one temporary
//   with the same references, 150 / 15 = 10. With the device in the local, or the whole path read each time, the value is split (90,
//   quotient 5), but GCC then loads the scene manager again behind the call, which retail does not (2,760 and 2,768 bytes).
// - Splitting it would not be enough: the address of view (120, quotient 9) also comes before maximumSpeed (7), and takes r6.
//   It would take a call of getAbsolutePosition() with 39 or less as well, which gives the address of view 90 / 13 = 6.
// - Order of the three locals, 5 builds: the costs stay, only the order of the loads changes (9 or 10 words). No two costs are equal
//   where it would matter, so the numbers of the allocnos decide nothing here.
// Round 51 of w16, six attempts, 174 builds. The code is unchanged, 9 words. A form without the two fitted tests of the vehicle was
// found; it has 2,756 bytes and 122 words.
// - The form: `if (Player::s_player->isInVehicle())` in place of the local pointer and the two tests, no test of the vehicle behind the
//   speed test, and in the arm `if (hasVelocityLead()) streamed += velocity * gPhonePerf->velocityLead;`, with a free function without
//   arguments, `__attribute__((used)) static inline bool hasVelocityLead() { if (gPhonePerf->velocityLead > 0.0f) return true; return
//   false; }`, limits 745 to 751. isInVehicle() is a bool of 50 percent; the call in the first block of the arm makes it 29, so the arm
//   has 162.
// - Without arguments the call is cheaper than the body, and `used` takes away the gain of the only caller, so GCC expands the function
//   late. As a member marked `used`, as an extern inline function or as an extern template, with one argument each, it is expanded
//   early: the arm has 280 (73 builds, 2,640 to 2,760 bytes, at best 293 words).
// - Without relocations and constants, that form differs from retail in two things only: r6 and r7, and the block of the changed part
//   (+0x0864), which stands behind the block of the scale of 1, with the assertion of the camera behind it. Both follow from the
//   camera.
// - Calculated from its dumps, the replay is exact: the camera's block has 81 and the call of getAbsolutePosition() 58. The order is
//   right when the call has 20 to 44 (the camera's block was varied from 53 to 89 only). The registers need the camera's block at 64 or
//   less and the call at 43 or less for 53, 33 for 58, 23 for 63, by the costs 2 * block + call of the scene manager and 3 * call of
//   view. So a call with 51 percent behind the test of the camera in place of 72 would be right for the order alone. The speed test
//   with one removed null test gives 69, too much; 0.70 to 0.72 in place of 0.85 would do, if the call then has about 51 percent of the
//   block.
// - The same numbers for the code of this draft: with 51 percent for the call an arm of 162 to 177 and a share of 0.33 to 0.36 are
//   enough.
// - The lead in a late helper of its own, 17 builds: 2,756 bytes at 750 to 758, 134 words, arm 162, but the temporary of operator* gets
//   the lowest slot (sp+40, retail sp+100). The whole arm in a late helper, 38 builds, limits to 1,110: 2,744 bytes from 780 on; the
//   same slot is wrong (sp+68), and operator-() is expanded for view. So the lead stands in this function.
// - The siblings have no source of this function. Retail compares both halves of the masked state with 0x100 (+0x0388, +0x0694), so ==
//   is right.
typedef __SIZE_TYPE__ size_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void CustomFree(void *memory, int hint);

template<class T> class GameAllocator {
public:
    void deallocate(T *pointer, size_t) { CustomFree(pointer, 0); }
};

namespace std {

template<class T> class allocator {
};

size_t __deque_buf_size(size_t size);

template<class T, class Reference, class Pointer> struct _Deque_iterator {
    static size_t _S_buffer_size() { return __deque_buf_size(sizeof(T)); }

    void _M_set_node(T **node)
    {
        _M_node = node;
        _M_first = *node;
        _M_last = _M_first + int(_S_buffer_size());
    }

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    T **_M_node;
};

// Stand-in: `used` stands for the other users of this function in the original file. Retail has its shared copy at 0x389748.
__attribute__((used)) inline size_t __deque_buf_size(size_t size) { return size < 512 ? size_t(512 / size) : size_t(1); }

template<class T, class Allocator = allocator<T> > class deque {
public:
    bool empty() const { return _M_impl._M_finish._M_cur == _M_impl._M_start._M_cur; }
    T &front() { return *_M_impl._M_start._M_cur; }
    void push_back(const T &value);
    void pop_front()
    {
        if (_M_impl._M_start._M_cur != _M_impl._M_start._M_last - 1)
            ++_M_impl._M_start._M_cur;
        else
            _M_pop_front_aux();
    }

private:
    struct _Deque_impl : public Allocator {
        T **_M_map;
        size_t _M_map_size;
        _Deque_iterator<T, T &, T *> _M_start;
        _Deque_iterator<T, T &, T *> _M_finish;
    };

    void _M_deallocate_node(T *node) { _M_impl.Allocator::deallocate(node, __deque_buf_size(sizeof(T))); }
    void _M_pop_front_aux()
    {
        _M_deallocate_node(_M_impl._M_start._M_first);
        _M_impl._M_start._M_set_node(_M_impl._M_start._M_node + 1);
        _M_impl._M_start._M_cur = _M_impl._M_start._M_first;
    }

    _Deque_impl _M_impl;
};

}

namespace glf {

class Mutex {
public:
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[48];
};

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

}

namespace glitch {

void atomicAdd(int *value, int change);
class IReferenceCountedBase {
public:
    void grab() const { atomicAdd(&references, 1); }

    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}

}

void *GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint);

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template<class U> intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    // `used` stands in for the other callers in the original file.
    __attribute__((used)) intrusive_ptr(const intrusive_ptr &other) : px(other.px)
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
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T *px;
};

}

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T factor) const;
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d &normalize();
    T getLength() const;
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X;
    T Y;
    T Z;
};

}

namespace video {

class IBuffer : public IReferenceCounted {
public:
    virtual void slot_08();
    virtual void reset(unsigned int size, void *data, bool ownsData);
    virtual void update(int unknown, int unknown2);

    bool needsUpdate() const // name inferred
    {
        if (flags & 0x10)
            return (flags & 6) != 0;
        return true;
    }

    // Creates the buffer in the driver; name inferred.
    void bind()
    {
        if (needsUpdate() && state != 4)
            update(6, 0);
    }

    void *data;
    unsigned char unknown_0c[13];
    unsigned char state;
    unsigned char flags;
};

}

namespace scene {

class SceneNodeBase {
public:
    virtual void slot_000();
};

class ISceneNode : public SceneNodeBase, public virtual IReferenceCounted {
public:
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);
    virtual void slot_074();
    virtual void slot_078();
    virtual void remove();
    virtual void slot_080();
    core::vector3d<float> getAbsolutePosition() const;

    unsigned char unknown_04[212];
    ISceneNode *parent;
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual void slot_0a4();
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void slot_0fc();
    virtual void slot_100();
    virtual const core::vector3d<float> &getTarget() const;
};

inline void intrusive_ptr_add_ref(const ICameraSceneNode *camera)
{
    static_cast<const IReferenceCountedBase *>(camera)->grab();
}

class CSceneManager {
public:
    boost::intrusive_ptr<ICameraSceneNode> getActiveCamera() const { return activeCamera; }

    void *unknown_00;
    boost::intrusive_ptr<ISceneNode> root;
    unsigned char unknown_08[208];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};

class SProactiveMemoryAllocator;

template<class Segment, class Policy, class Allocator> class CStreamedBatchMesh : public IReferenceCounted {
public:
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void clear(bool unknown);

    void reinitVertexBuffer(const boost::intrusive_ptr<video::IBuffer> &buffer);
    void reinitVertexBuffer();

    unsigned char unknown_08[597];
    bool geometryLoaded;
};

template<class Mesh> class CStreamedBatchSceneNode : public ISceneNode {
};

}

}

using glitch::core::vector3d;

void yieldToLoader(); // unnamed in retail; purpose inferred

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;
class SSegmentExt;

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator>
    StreamedMesh;

class WorldPart {
public:
    void Remove();
    void UpdateStreaming(vector3d<float> &position, float radiusAdd, float radiusSafe, float distance);

    void add(SSegmentExt &segment) { unknown_c4.push_back(&segment); }    // both names inferred
    void remove(SSegmentExt &segment) { unknown_ec.push_back(&segment); }
    bool isLoaded() const
    {
        const bool loaded = mesh->geometryLoaded;
        yieldToLoader();
        return loaded;
    }

    unsigned char unknown_00[32];
    boost::intrusive_ptr<StreamedMesh> mesh;
    boost::intrusive_ptr<glitch::scene::CStreamedBatchSceneNode<StreamedMesh> > node;
    unsigned char unknown_28[156];
    std::deque<SSegmentExt *> unknown_c4;
    std::deque<SSegmentExt *> unknown_ec;
    unsigned char unknown_114[36];
    bool unknown_138;
};

class BatchSegment {
public:
    unsigned char unknown_00[12];
    WorldPart *part;
};

class SSegmentExt {
public:
    unsigned char unknown_00[16];
    BatchSegment *batch;
};

struct PhonePerf {
    unsigned char unknown_00[88];
    unsigned int vertexBufferKilobytes;
    unsigned char unknown_5c[112];
    // Name inferred, form fitted: the two returns bring the block behind the test in line, as in retail.
    bool hasVelocityLead() const
    {
        if (velocityLead > 0.0f)
            return true;
        return false;
    }

    int cameraLead;
    float velocityLead;
    int unknown_d4;
    float minimumRadiusScale;
    int minimumSpeed;
    int maximumSpeed;
};

class ITimer {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void update(bool unknown);
};

class Device {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual ITimer *getTimer();

    unsigned char unknown_04[20];
    glitch::scene::CSceneManager *sceneManager;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

class Vehicle;

class Player {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual vector3d<float> getLinearVelocity() const;
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void slot_0fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual void slot_164();
    virtual void slot_168();
    virtual void slot_16c();
    virtual void slot_170();
    virtual void slot_174();
    virtual void slot_178();
    virtual void slot_17c();
    virtual void slot_180();
    virtual bool slot_184() const;

    static const unsigned long long STATE_IN_VEHICLE = 0x100ULL;

    bool hasState(unsigned long long bits) const { return (state & bits) == bits; }
    bool isInVehicle() const { return vehicle && hasState(STATE_IN_VEHICLE); }

    static Player *s_player;

    unsigned char unknown_004[2176];
    Vehicle *vehicle;
    unsigned char unknown_888[48];
    unsigned long long state;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void WaitForStreaming(bool wait);
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    void Update();
};

// Other functions of the original file use these as well.
template void std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>::_M_set_node(SSegmentExt ***);
template class boost::intrusive_ptr<glitch::video::IBuffer>;
template class boost::intrusive_ptr<glitch::scene::ISceneNode>;
// Stand-in, see round 43: retail does not export this one. It changes the estimate for the assertion of the inactive node.
template glitch::scene::CStreamedBatchSceneNode<StreamedMesh> *boost::intrusive_ptr<
    glitch::scene::CStreamedBatchSceneNode<StreamedMesh> >::operator->() const;
template vector3d<float> vector3d<float>::operator-(const vector3d<float> &) const;

extern PhonePerf *gPhonePerf;
extern boost::intrusive_ptr<glitch::video::IBuffer> gVertexBuffer;
extern bool gReprocess;
extern float gLowestLODRangeFactor;

Device *GetDevice();

class World {
public:
    virtual ~World();
    void UpdateStreaming(vector3d<float> &position, float radiusAdd, float radiusSafe);

private:
    unsigned char unknown_04[20];
    unsigned int partCount;
    WorldPart *parts;
    WorldPart *currentPart;
    unsigned char unknown_24[12];
    glf::Mutex mutex;
    std::deque<SSegmentExt *, GameAllocator<SSegmentExt *> > pending;
    std::deque<SSegmentExt *, GameAllocator<SSegmentExt *> > processing;
    void *unknown_b0[3];
    void *objectRoot;
    bool inFirstPart;
    bool vertexBufferLost;
};

class aabbox3d {
public:
    aabbox3d(float x, float y, float z, float X, float Y, float Z) : MinEdge(x, y, z), MaxEdge(X, Y, Z) {}
    bool isPointInside(const vector3d<float> &p) const
    {
        return p.X >= MinEdge.X && p.X <= MaxEdge.X && p.Y >= MinEdge.Y && p.Y <= MaxEdge.Y && p.Z >= MinEdge.Z && p.Z <= MaxEdge.Z;
    }
    vector3d<float> MinEdge;
    vector3d<float> MaxEdge;
};

inline bool isInFirstPart(const vector3d<float> &position) // name inferred
{
    return position.X >= -100206.078125f && position.X <= 100206.078125f && position.Y >= -106975.71875f
        && position.Y <= 100963.078125f && position.Z >= -100000.0f && position.Z <= 100000.0f;
}

inline bool isOutside(const vector3d<float> &position) // name inferred
{
    return !(position.X >= -100206.078125f) || !(position.X <= 100206.078125f) || !(position.Y >= -106975.71875f)
        || !(position.Y <= 100963.078125f) || !(position.Z >= -100000.0f) || !(position.Z <= 100000.0f);
}

// The differences are listed at the top of this file.
// Tried: ten forms of the position test, inliner limits from 300 to 900, early inlining on and off, other
// explicit instantiations, four forms of the queue loops.
void World::UpdateStreaming(vector3d<float> &position, float radiusAdd, float radiusSafe)
{
    if (vertexBufferLost) {
        ScriptManager::getInstance()->WaitForStreaming(true);
        if (!gVertexBuffer->data) {
            const unsigned int size = gPhonePerf->vertexBufferKilobytes * 1024;
            void *data = GlitchAlloc(size, glitch::memory::EMH_DEFAULT);
            gVertexBuffer->reset(size, data, true);
            gVertexBuffer->bind();
        }
        WorldPart *both[2];
        int count = 0;
        // This is the one branch hint of this function. It is a stand-in, see round 42: retail's second loop is cold after GCC
        // has unrolled the first.
        for (WorldPart *part = parts; __builtin_expect(part != parts + 2, 0); ++part)
            both[count++] = part;
        for (int i = 0; i < count; ++i)
            both[i]->mesh->reinitVertexBuffer(gVertexBuffer);
        vertexBufferLost = false;
        gReprocess = true;
    }

    vector3d<float> center = position;
    if (Player::s_player->slot_184()) {
        const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera =
            Application::s_application->device->sceneManager->activeCamera;
        const vector3d<float> &target = camera->getTarget();
        const float dX = target.X - position.X;
        const float dY = target.Y - position.Y;
        const float dZ = target.Z - position.Z;
        vector3d<float> direction;
        direction.X = dX;
        direction.Y = dY;
        direction.Z = dZ;
        direction.normalize();
        const float lead = gPhonePerf->cameraLead;
        center.X += lead * direction.X;
        center.Y += lead * direction.Y;
        center.Z += lead * direction.Z;
    }

    mutex.Lock();
    while (!pending.empty()) {
        SSegmentExt *segment = pending.front();
        pending.pop_front();
        segment->batch->part->add(*segment);
    }
    while (!processing.empty()) {
        SSegmentExt *segment = processing.front();
        processing.pop_front();
        segment->batch->part->remove(*segment);
    }
    mutex.Unlock();

    bool changed;
    WorldPart *active;
    WorldPart *inactive;
    WorldPart *first = &parts[0];
    WorldPart *second = &parts[1];
    aabbox3d box(-100206.078125f, -106975.71875f, -100000.0f, 100206.078125f, 100963.078125f, 100000.0f);
    const bool outside = !box.isPointInside(center);
    WorldPart *const previous = currentPart;
    if (!outside) {
        active = first;
        inactive = second;
        changed = active != previous;
        currentPart = active;
        inFirstPart = true;
    } else if (outside) { // fitted: GCC removes this test, but it halves the weight of the arm, see round 30 of w12
        active = second;
        inactive = first;
        changed = active != previous;
        currentPart = active;
        inFirstPart = false;
    }
    inactive->Remove();
    if (inactive->node.get() && changed) {
        while (!inactive->isLoaded()) {
            Application::s_application->device->getTimer()->update(false);
            glf::Thread::Sleep(0);
        }
        inactive->node->remove();
        inactive->mesh->clear(false);
    }

    if (active->node) {
        const vector3d<float> velocity = Player::s_player->getLinearVelocity();
        vector3d<float> direction(velocity);
        direction.normalize();
        vector3d<float> streamed(center);
        float radius = radiusAdd;
        // Nested tests: with isInVehicle() the arm gets 50 percent, and && in one test moves the slots on the stack.
        Vehicle *const vehicle = Player::s_player->vehicle;
        if (vehicle)
        if (Player::s_player->hasState(Player::STATE_IN_VEHICLE)) {
            if (gPhonePerf->hasVelocityLead())
                streamed += velocity * gPhonePerf->velocityLead;
            const float minimumSpeed = gPhonePerf->minimumSpeed;
            const float maximumSpeed = gPhonePerf->maximumSpeed;
            const float minimumScale = gPhonePerf->minimumRadiusScale;
            const float speed = velocity.getLength();
            float scale = 1.0f;
            if (minimumSpeed < speed)
            if (vehicle) { // fitted: always true here, GCC removes the test, but it lowers the weight of this block, see round 51 of w01
                glitch::scene::CSceneManager *sceneManager = Application::s_application->device->sceneManager;
                if (sceneManager->activeCamera) {
                    const vector3d<float> eye = sceneManager->activeCamera->getAbsolutePosition();
                    const vector3d<float> target = sceneManager->activeCamera->getTarget();
                    vector3d<float> view = target - eye;
                    view.normalize();
                    if (direction.dotProduct(view) > -0.75f) {
                        if (speed > maximumSpeed)
                            scale = minimumScale;
                        else
                            scale = 1.0f
                                - (speed - minimumSpeed) * ((1.0f - minimumScale) / (float(maximumSpeed) - float(minimumSpeed)));
                    }
                }
            }
            radius = scale * radiusAdd;
            streamed += direction * (1.0f - scale) * radiusAdd;
        }
        if (!active->node->parent)
            GetDevice()->sceneManager->root->addChild(active->node);
        if (changed) {
            active->unknown_138 = true;
            active->mesh->reinitVertexBuffer();
        }
        active->UpdateStreaming(streamed, radius, radiusSafe,
                                (gLowestLODRangeFactor < 1.0f ? gLowestLODRangeFactor : 1.0f) * radius);
    }
    gReprocess = false;
    CStreamTextureManager::Get()->Update();
}
