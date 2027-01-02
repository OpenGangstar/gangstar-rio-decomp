// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=2
// The last flag is fitted. The matched DestructibleInfoUpdate.cpp and DestructibleInfoHit.cpp carry the same one for the same reason (the
// null test of the lock is not threaded), so it looks like a property of the original file.
// DestructibleInfo::BackupGeometry: 2512 bytes as in retail, 1 of 628 words differs (since round 41). The operations agree. What differed up to round 31:
// Sections of the retail function, measured in round 14 (branch targets and constant pool offsets ignored):
//   +0x0000..+0x0190  82 of 100 instructions equal, 97 with the same shape
//   +0x0190..+0x0320  88 of 100 instructions equal, 99 with the same shape
//   +0x0320..+0x04b0  60 of 100 instructions equal, 81 with the same shape
//   +0x04b0..+0x0640  40 of 100 instructions equal, 93 with the same shape
//   +0x0640..+0x07d0  47 of 100 instructions equal, 59 with the same shape
//   +0x07d0..+0x0960  76 of 100 instructions equal, 86 with the same shape
//   +0x0960..+0x0af0  4 of 5 instructions equal, 4 with the same shape
// +0x000 to +0x230: other order. Retail puts the release of the mesh without a lock before GetSegmentInfo.
// +0x230 to +0x3b0: same shape, other registers (retail keeps the address of the mesh entry on the stack).
// +0x3b0 to +0x630: retail keeps the old and the new end of the points in two registers (r6, fp), so the copy of a
//     point becomes conditional instructions. Here both share r6 and the copy stays a branch.
// +0x630 to +0x770: retail keeps the buffer in ip and saves it around calls; here it has r9.
// +0x770 to the end: same blocks, other order.
// __attribute__((used)) on _M_allocate_and_copy, SetLinearVelocity and, up to round 34, the destructor of intrusive_ptr delays their
// expansion, as copies in other files of retail would. The growth in vector::reserve then moves behind the loop and
// the test of the body type gets the order of retail. The number of the segment is signed in Mesh, as in
// the draft of update(). With it the flag value 2 gives the code that needed 1 before, so all three functions agree.
// Compared with the original headers of libstdc++ (scratch copies only): std::vector, its growth and push_back give the
// same calls and nearly the same blocks as the classes below, so the library is not the cause. Two estimates are:
// - The test of the lock. Retail continues with the segment that is not locked, so the locked side has less than about
//   45 percent there; here it has 50, because both sides call something (GetSegmentInfo and the destructor of the lock).
//   When the destructor is expanded early the side falls to 29 percent and that part agrees, but then the failure of
//   GetSegmentInfo becomes the likely side and moves up, which retail does not have.
// - "access > 2" in unmap. Retail puts its body behind unmapImpl and before the two failed checks of the buffer. With
//   the frequencies here that needs 35 to 41 percent; it has 50. Other functions of retail show the order for 50.
// The release of the vertex buffer shares ip and a stack slot in retail when the locked side has the lower frequency.
// Attempts in round 10 (5): original headers with 3 forms; lock helper and early exit, 24 forms; the same with an
// explicit _M_allocate_and_copy, 24 and 24 forms; unmap, 6 forms; helpers with an early return, 32 forms, no effect.
// Attempts in round 11, section +0x000..+0x230 (2, no gain): three forms of the null check in the lock, two destructors
// and both types of the number, 24 forms; nested, joined and early exits with two orders of the handle and delayed
// members of the lock, 32 forms.
// Attempts in round 13, section +0x0000..+0x0190 (2, no gain). In retail the block order pass duplicates the last release
// of the mesh (+0x0120 and behind unlockSegment()) and continues with the end of the loop, so the release of the last
// reference must be clearly below 50 percent there. Here it has 47 (301 of 636), while the temporary's has 30. Tried:
// nested tests, named bools, early exits, joined tests and predicates, 28 forms; the release itself, 16 forms. Only a
// smart pointer as member gives 30 percent, but then the null check in front of the lock changes places.
// Attempts in round 14, same section (2): instances of operator-> and push_back, which retail keeps for this file, with and
// without the marks, 24 variants, no effect or worse; forms of a smart pointer member in the lock, 36 variants. The member
// initialised from operator->() leaves the null check in its place and lowers the last release to 35 percent (236 of 677,
// before 47). The code grows by 28 bytes, but the release is still not duplicated as in retail.
// Round 15: a merged scratch file with all ten functions of the class in the order of retail, -fno-unit-at-a-time and no
// marks gives 2464 bytes with the lock class below and 2432 or 2436 with those of the other two files.
// Round 17, three attempts, same size. The two extern templates in front of the function make the last section exact and
// +0x07d0..+0x0960 86 of 100 instructions instead of 76. An extern template of operator-> for const IBuffer gives 6 more
// in all, but this unit of retail keeps only the copy for IBuffer without const (0x3f48b0), and the text of the report says
// const, so it is not used. The lock as a template with extern constructor, destructor, isLocked() and release changes
// at most one instruction (48 variants), so it does not stand for the missing difference. An early "continue" for the
// lock gives 2504 bytes, but 493 instead of 530 instructions with the same shape. Five forms of push_back() and three of
// unmap() change nothing, apart from a local copy of the end in push_back(), which gives 2552 bytes (45 variants).
// Round 18, two attempts, no gain; the code is unchanged. Other comparisons in the second capacity test, which repair the
// growth in LightZoneInfo::addLight, give 343 to 387 equal instructions instead of 408. With "less than" there are 427 and
// 2536 bytes, but only because GCC then keeps the branch that retail drops. Three forms of the copy loop change nothing, a
// pointer as the result of lockSegment() is worse (24 variants). Other comparisons in the first test, with and without a
// local copy of the end, give 2480 to 2664 bytes (32 variants).
// Round 20, three attempts, no gain; the code is unchanged. The seven missing instructions are mostly stores and loads of the
// stack in the loop over the points (+0x3b0 to +0x630) and in unmap(): retail has one more value alive there, so it
// spills the buffer and the end of the range, and its frame is eight bytes larger.
// - Four forms of the lock class, four of its test and three of the GetSegmentInfo() test (48 variants): 408 at best.
// - The loop in readVertices() (36 variants). Counting up to an end pointer, with a local copy of the point, gives 2520 bytes
//   and 429 instead of 408 equal instructions, 534 instead of 530 with the same shape. But retail counts the size down and
//   copies the point from the buffer, so the loop itself is further away and the form is only recorded here.
// - An object that holds the mapped buffer (36 variants). With a reference to the smart pointer and a test of the data
//   before unmap() there are 2504 bytes and 422 equal instructions, but retail has no such test. With its own smart pointer
//   there are 2556 bytes and 427 equal instructions.
// Round 31, six attempts (one or two single probes each, no search), no match; the code is unchanged. The seven missing
// instructions are the sum of two differences in the lock: retail has the last release of the mesh twice (14 more), and
// this draft reports the missing mesh twice, through the initialiser and through the use of the member (7 fewer).
// - mesh(reference) with "locked = reference->lockSegment()" gives one report, as in retail: 2456 bytes.
// - The locked side has 50 percent because the join behind the test starts with a call as well. __throw_length_error()
//   does not return, so no block comes after all others for certain, and GCC counts the call in the join against both sides.
// - __builtin_expect on the lock: 2164 bytes, the locked side becomes cold. On GetSegmentInfo(): 2452 bytes, lock still 50.
// - unlock() called in the function in place of the destructor: 2412 bytes, 2428 with a hint on GetSegmentInfo(); still 50.
// - The same with the destructor of intrusive_ptr without "used": 2476 bytes, the lock has 29 percent and the fourth release
//   of retail appears, but the growth in vector::reserve moves again.
// - unlock() and a plain pointer as member with its own test in the destructor: lock 29 and GetSegmentInfo() 50 percent, 2364
//   bytes, because the release is then a call; 2388 with the hint.
// - The same with mesh->drop() in the destructor: 2444 bytes. The frame has the 156 bytes of retail, the vertex buffer has
//   its slot at sp+44 and the side without a lock comes first. But the pointer to the entry gets fp, which is on the stack
//   in retail, and the release is not duplicated. So the locked side needs more than 29 and less than 50 percent.
// Round 32, six attempts, no match, but the code below replaces the older one: 201 lines of the comparison are missing
// instead of 302, many of them branch targets and pool words. Frame, block order up to +0x390, the second copy of the
// last release and the stack slots of the entry and the buffer agree.
// - backupPoints() as a helper that is expanded late, with the test of the lock as an early return: 29 percent for the call
//   and 61 for the return give 39 for the locked side, as calculated. unlock() must start with its call (mesh.get()), or
//   GetSegmentInfo() has 29 instead of 50 percent.
// - With 50 percent for GetSegmentInfo() the loop has frequency 992 and the entry pointer gets fp. An early return of its
//   own gives 813 and puts it on the stack; the hint gives 496, and then the last release is duplicated as in retail.
// - In vector::_M_move() a loop with its test in front lets VRP replace the position by the iterator of the first copy. With
//   the test in front and a do loop the position stays, and the frame has the 156 bytes of retail (19 forms; "if" around
//   the old loop has 193 missing lines, but tests the range twice).
// Still open after round 32: one register for both ends in push_back(), and "start + 1" in both arms in front of the second
// copy. 17 forms of push_back() did not change that.
// Round 33, no match, but both are solved and the code below replaces the older one. Without branch targets, pool offsets and
// call names, 57 lines of retail are missing in the comparison.
// - "start + 1": a position passed as an iterator, the plain loop with its test in front, and the old end held in a local
//   (oldFinish) as the source of the second copy, as in src/game/hud/GPSRetrievePath.cpp. Each alone is not enough. Without
//   effect or worse: 11 ways to step the target, 16 loops written in the growth, 6 allocation helpers, LibraryContainers.h.
// - push_back(): "used" on it delays the expansion. The test of the placement address then has 90 instead of 85 percent, the
//   end that is read again gets fp, and the copy becomes conditional as in retail. An early return in construct() that is
//   expanded late lowers the capacity test to 60 percent and is worse (7 forms).
// - The hint on GetSegmentInfo() is still needed: 117 missing lines without it, 107 to 117 with five helpers in its place.
// Open after round 33: the share of "access > 2" in unmap(), growth registers, stack slots and the moves before unlockSegment().
// Round 34, no match, but unmap() is solved and the code below replaces the older one. Without targets, pool offsets, call
// names and stack offsets, about 28 lines of retail are missing in the comparison.
// - unmap() expanded late, with setChanged() as a late call directly behind "access > 2": 29 percent for the call and 61 for the
//   side that runs to the end give 39, as calculated. Its body then lies between unmapImpl() and the reports, as in retail.
// - The count test as an early return in front ("> 1", count down, return) has 37 instead of 27 percent for the last mapping.
//   Without it IRA finds memory 40 units cheaper for the buffer (3500 against 3540) and takes it out of ip. Worse or without
//   effect: a switch, a late or plain bool helper, guards in helpers of their own. "changed | state" in one step gives the orr.
// Open after round 34 (the slots, the release, the moves and the exit are solved in round 35, see below):
// - Stack slots sp+20 to sp+36. Retail: index, segment, constant of the division, handle, buffer. Here: constant, index,
//   segment, buffer, handle. GCC sorts them by frequency. The constant costs 181, so the outer loop needs a frequency of
//   about 764 to 805 (here 496) while the loop over the ranges has 636. An "if (!GetSegmentInfo()) { unlock; return; }" in
//   place of the hint gives 61 percent, 793 or 813 and exactly the slots of retail, so retail probably has no hint. But then
//   the last release of the mesh is not duplicated. GCC decides that with twice the frequency of the release against the
//   frequency of the edge around it. Both are equal before rounding, so only some frequencies give retail's order: 496 does,
//   also 765, 772, 785, 788, 795 or 798; 793 and 813 do not. 42 pairs of forms for the two guards and 11 of the early exit
//   have either the slots or the release, never both.
// - push_back() gives the growth 15 percent, because finishPosition() is expanded in front of the call and hides it from the
//   estimate. A visible call gives 6.7 percent and is worse (15 forms).
// - Growth registers, two pointer compares (a third in reserve()) and three moves in front of unlockSegment(): independent of
//   the above. 11 orders of the closing stores and the release have no effect or are worse.
// - The exit of the function lies before the reports of the buffer, in retail behind them.
// Round 35, no match, but the hint is gone and the code below replaces the older one. About 26 lines of retail are missing in
// the comparison, without targets, pool offsets and call names. All stack slots agree.
// - backupPoints() and the destructor of intrusive_ptr no longer need "used", and GetSegmentInfo() gives a pointer. The
//   symbol does not show the type of a result, so the pointer is inferred. Its test has 85 percent, the outer loop has 860,
//   and the release (234) lies below half of its edge (525), so the last release of the mesh is duplicated as in retail.
// - unlockSegment() with a result gives the three moves in front of its call the order of retail. The other users of the
//   class (DestructibleInfo.cpp and DestructibleInfoHit.cpp) still match with int or bool there. The type is inferred.
//   On other bases the result does not have this effect, so it is no proof. 13 other forms of the call change nothing or are worse.
// - The exit of the function now lies behind the reports of the buffer, as in retail.
// Still open:
// - The report of the missing mesh in the lock lies before the last part of unmap(), in retail behind it. GCC orders both by
//   frequency: 259 for the report against 233. It needs an outer loop below about 772, and the slots need at least 764. The
//   locked side also needs more than 30 percent. A PointReader in front of GetMeshBuffer() gives 71 percent and 766 and puts
//   the report in its place, but computes the address of the points too early (92 lines). backupPoints() without "used" but
//   with the late destructor and a bool result gives 773 and then no second release; 772 would have both.
// - Growth registers: GCC ranks the size in bytes (1440) above the new start (1030), because the zero of the start is copied
//   from it. In retail the start comes first. 19 forms of the allocation and 12 orders of the growth have no effect or are worse.
// - Two compares have their operands exchanged ("first != last" in reserve() and the first copy of the growth). GCC orders
//   them by the number of the value, not by the source: 9 loop forms, 11 forms close to the library and 24 forms of the
//   position and of the late expansion of _M_insert_aux() do not give the order of retail.
// Round 36, no match; the code is unchanged. Six attempts for the frequency of the outer loop, four for the growth.
// - The nearest form tests the buffer with "if (buffer)" and the conversion of Boost (px == 0 ? 0 : &intrusive_ptr::px), and has
//   "used" on backupPoints(). The pointer is then tested twice (0.85 * 0.85), the locked side has 39 percent and the outer loop 756.
//   2512 bytes, 25 lines without stack offsets: the report of the missing mesh has its place and both compares of the growth
//   agree. But 756 is 8 below the window, so three spilled constants, the segment number and a register exchange their
//   slots (39 lines with stack offsets, 149 words), and the exit of the function moves in front of the reports again.
// - The exit: GCC gives the end of the outer loop 11.1 percent, because the loop has one exit and reads meshes[i] in every pass,
//   which bounds it by 8. Retail needs 5.3 or less. A second exit in the loop (the length error of reserve() when
//   backupPoints() is expanded early) gives 4.5. A late helper for the whole body that takes the mesh by reference,
//   around backupPoints(), gives only 9.0, and with the conversion above the last release is then not duplicated.
// - The probability of the back edge of the outer loop does not change its frequency against the inner loops. Only the tests
//   on the way in do: with 39 percent for the lock, the three guards must multiply to about 0.301, for example 0.85 * 0.71 * 0.5.
// - 766 (round 35) has 92 lines because the PointReader in front computes the address of the points before GetMeshBuffer(). That
//   takes a register, and all registers of reserve() move by one. Its frequencies are right.
// - No effect on the frequency: results of any type from backupPoints(), also -1 and 2. Guards as returns in a copying helper
//   give 756, 820, 1285 or 1648. readVertices() with other tests or expanded late gives 673, 730, 749, 753, 767 or 889, the
//   late forms with more than 220 lines.
// - Growth: a late operator-() of the iterator gives 140 lines or more. A late second layer around only the first copy
//   corrects its compare but turns that of the second copy; 16 ways to read the ends do not correct both. 15 forms of reserve()
//   do not turn its compare.
// Round 37, six attempts, no match, but the frequencies are solved and the code below replaces the older one: 22 lines of retail are
// missing in the comparison, all in push_back(), its growth and reserve(), from +0x4dc on.
// - The lock holds a plain pointer, adds its reference and reports the missing mesh in one test, and releases the mesh in its
//   destructor (the class and its members are inferred). The branch with the report then has 15 instead of 30 percent, so the report
//   counts 129 instead of 259 and lies behind the end of unmap() with the outer loop at 860. The window of 764 to 772 from
//   round 36 was only needed for a report with 30 percent. Slots, second release and exit of the function stay right.
// - With a call in place of the release the function has 2444 bytes, so mesh->drop() must stay expanded behind a test of its own.
// - 20 triples of the known percentages give 764 to 772 with 39 percent for the lock; none has the conversion of Boost.
//   0.71 * 0.85 * 0.5 gives 766 with an object that holds mesh.bounds in front of GetMeshBuffer(), but the exit of the function then
//   lies in front of the reports and four slots are exchanged (145 words). An early inline constructor hides the call behind it
//   only if its argument is the address of a member; references to the whole mesh, the handle or the buffer do not.
// - An instance of ~intrusive_ptr, "continue" for the lock, and a bounds reader passed by value: 42 lines or more, or 26 as before.
// - Growth: ten forms of the capacity tests and of the split of the growth, 22 lines at best. Still open there: the first compare of
//   the copy, the one in reserve(), and the registers of start, length and bytes.
// Round 38, six attempts, no match; the code is unchanged (22 lines, 89 words). GCC makes no ".clone." here, so -fno-ipa-cp has no effect.
// - Why the size in bytes gets its register before the new start: the block for length 0 counts 685 and names the size twice and the
//   start once (1440 against 1030). The block is that heavy because dom1 threads the second capacity test away, and the block with
//   _M_check_len() then merges with the one before it (965), while all blocks behind the call keep 65. The start comes first
//   when the block for length 0 counts below about 270, which needs the block with the call to stay apart.
// - It stays apart if an iterator is made in front of the call ("const iterator oldEnd = finishPosition();"): 65 and 46. But then
//   slots and registers of the whole function move (2536 bytes, about 200 lines; the second capacity test is threaded all the same). With the
//   old end read through finishPosition() the call is hidden from the estimate (15 percent): 2544 bytes. 22 forms in front of the call.
// - Late helpers: _M_move_backward() in the other arm, construct() with "used" or as an extern template, _M_allocate(), _M_deallocate()
//   and _M_move(). They keep the register order. The best ones have the same 22 lines. Others repair the wrong compare of the growth
//   but turn two that were right (23 lines, 90 words). 32 forms of the other arm give only these two states or 2492 bytes.
// - Flags, one probe each: -fno-early-inlining 2496 bytes and about 480 lines, -fno-tree-vrp 2376 bytes, -fno-tree-dominator-opts 90 words.
// Round 39, four attempts and one comparison, no match; the code is unchanged (22 lines, 89 words).
// - The block for length 0 has one way in, from the block with _M_check_len(). That block counts 965 after vrp1 has threaded the second
//   capacity test. The block for length 0 is the side without a call, so it gets 71 percent (685), or 61 (589) with a late _M_allocate().
//   The 39 and 29 percent belong to the side with the allocation. ?:, if/else, an early return and a local give the same numbers, and so
//   does a late allocate() (16 forms).
// - The arm with free room in a late function of its own: the growth then has 21.6 instead of 6.7 percent and the start ranks above the
//   size (2320 against 2000), but 2492 bytes and about 180 lines. Expanded early it changes nothing. 26 forms of its copy loop: the loop
//   sets the scale of all frequencies (965, 1148 or 1365 for the block of the call), none is better.
// - The flag for the threading, 1 to 10 and the default, with this code and two forms of round 38: 22 lines with 1, otherwise 94 or more.
// - The library's begin() in "before" (position.base() - begin().base(), seen in PhysicAttributesRandomDestination.cpp) ends the block
//   behind the call, as calculated: the block for length 0 counts 46, and the start ranks above the size (390 against 160). Compiled once:
//   2460 bytes, 147 lines, because the pointer to the mesh entry now gets fp, which is on the stack in retail. This is the most
//   natural form so far and the next base to look at; the weight of that pointer in the outer loop is then the open question.
// Round 40, no match, but the code below replaces the older one: 2 of 628 words differ, the branch at +0x2a0 and the compare at +0x588.
// - New: begin() in "before", -fno-tree-dominator-opts (a fitted flag) in place of the limit for the threading, and a late size()
//   ("used", a stand-in) in place of the one on _M_allocate_and_copy(). The late size() corrects the compare of reserve(). begin() alone
//   does not change that compare.
// - With the dominator pass on, begin() gives 2460 bytes, and the pointer to the mesh entry takes fp. Its own weight (sum 472, before 581)
//   does not decide that. In the block behind the first capacity test the second dominator pass records that the old end equals the end of
//   storage and replaces the later uses, so the old end dies early and fp is free. Six attempts with the pass on (places of the iterators,
//   late helpers, the arm with free room as a function, no second capacity test): 145 lines or more. With the pass off, the entry is on
//   the stack, and all 52 missing bytes are back.
// - +0x2a0: retail jumps from the test of the count behind the null test of the buffer, which only the dominator pass does for a pointer
//   (the range pass of GCC 4.4 seems to thread tests of integers only). Four attempts: the limit of the threading, ten forms of the two
//   tests, the pass on with late helpers, and 22 forms of the capacity tests with the pass on (2428 to 2584 bytes).
// - +0x588: "cmp r0, r6", retail "cmp r6, r0". The order follows the SSA numbers. The old end is the value that the redundancy pass makes
//   in its second round, number 864; retail needs one between those of the first start (267) and the new load of the end (280). Four
//   attempts: late helpers of the growth, the text of the arm with free room, the forms of DestructibleInfoUpdate.cpp (check(), its lock,
//   Boost's conversion), and the ways to hold the old end (the library's position.base() gives 2492 bytes). The number stays fresh.
// Round 41, six attempts on the marks of the points-to analysis (no-tbaa), no match; the code is unchanged (2 words). Attempts 1 to 5
// have the dominator pass on, with and without the limit for the threading.
// - The marks: only the end that goes into placement new is marked. The end in the capacity test and the end of storage are not. The old
//   end that the second dominator pass sees is a new name of the redundancy pass, and it behaves as unmarked even if its source is
//   marked. So this mark cannot keep the two values apart here.
// - 1: --param max-fields-for-field-sensitive=0, 1 and 200: 2452 and 2460 bytes, and 2460 also with 0 and the dominator pass off.
// - 2: six forms of construct(): 2428 to 2480 bytes. A cast through void * changes nothing.
// - 3: twelve ways to read the ends in push_back(): 2416 to 2476 bytes. One local for the test and for construct() ("loc") marks the end
//   and gives the compares of retail before the second dominator pass, also "old end, new end" at +0x588, but that pass undoes it.
// - 4: a mark forced on the end of storage by a call of placement new's function (a probe, not a source form): 2396 to 2468 bytes, 73
//   lines or more, because the passes before it change as well.
// - 5: one more join between _M_check_len() and the first compare (30 forms of _M_allocate(), construct() and _M_move()): 103 lines or more.
// - 6: the reads of attempt 3 with the pass off: 2 words at best, 36 with the one local. The old end keeps a number of 863 to 866 in the
//   three forms whose numbers were read.
// Worker w05, round 33: four attempts on the knowledge of the second dominator pass and three on +0x588, no match; the code is
// unchanged (2 words).
// - Right before the second dominator pass the code is as in retail: vrp2 puts the old end into "before" and into the tests in front of
//   the two copies, and the loops keep the end of storage. The pass then replaces the start of the second copy by the old end.
// - 1: 13 forms of the capacity test (a bool, a member with and without "used", size() != capacity(), a difference, a switch): the first
//   forward propagation puts a bool back into the test. 2468 or 2472 bytes; the difference, size() and the switch 2576 to 2648.
// - 2 and 3: a switch on the test, with the growth alone, with the second test, and with the growth as "case" or as "default" (12 forms).
//   Without the second test the dominator pass learns nothing from a switch, but the range passes do not either, so the end of storage
//   never enters the growth. 2440 to 2584 bytes.
// - 4: the old end declared in front of both arms of _M_insert_aux(), with three forms of push_back() (13 forms): 2416 to 2472 bytes.
// - +0x588: 25 forms with copied iterators, the pass off. The old end keeps number 864. A written copy constructor makes it worse. With
//   the pass on the old end gets a number that was used before (71), so both words probably need that pass.
// - +0x588, two more attempts: inline bool functions with two returns around existing tests (the form of NativeGetSkillBonus.cpp), at 13
//   places alone and in 36 sets. None corrects the compare. In the null test of _M_deallocate() the form moves two blocks.
// - Three more attempts with the pass on, on the cause that w16 found (a threaded jump makes dom2 drop one marker too many, see
//   CCustomFileSystem.cpp). Cause found here; the code is still unchanged, because its 2 words are fewer than what the new base leaves.
//   In the growth the blocks of the allocation and of the new element each drop one marker too many. That is one too few to lose
//   "end of storage = old end" before the second copy, because the block behind _M_check_len() is a level of its own.
// - New base, without -fno-tree-dominator-opts: a written copy constructor in the iterator,
//   "iterator(const iterator &other) : current(other.current) {}". The blocks then merge, dom2 loses the record in time, and the second
//   copy starts from the end of storage as in retail. In the code both open words are then right. 2500 bytes; 512 of 628 instructions
//   agree in order. An iterator copied once more in "before" undoes it.
// - 1: a base with an implementation object that derives from the allocator, as in libstdc++, and the allocator as reference, copy or
//   temporary at six calls (30 forms): no change, the empty blocks are merged.
// - 2 and 3: on the new base the old end has number 71 instead of one behind the first start and before the new load of the end, so the
//   test for room and the first test of the first copy are turned. Inline bool functions with two returns around existing tests move
//   the number (72 forms, 2 did not compile). Inside the window, with all compares of the growth as in retail: 277 (_M_deallocate(), the
//   three constructors of intrusive_ptr, both tests of the lock, the segment), 279 (_M_deallocate(), the loop of _M_move(), the
//   constructors, staticShape; 2512 bytes, 483 instructions) and 274 (the same with the segment in place of staticShape).
// - Next: take the new base and check the older forms that were fitted with the pass off (late size(), the two extern templates).
// Worker w05, round 34: six attempts on the new base of round 33 (written copy constructor in the iterator, dominator pass on), no
// match. The code below is still the older one with 2 wrong words. The new base is build/workers/w05/r34/base34.cpp (scratch): it is the
// code below with that constructor and "--param max-jump-thread-duplication-stmts=2" in place of -fno-tree-dominator-opts.
// - The limit of 2 is the flag of the matched DestructibleInfoUpdate.cpp and DestructibleInfoHit.cpp. Without it dom1 threads the null
//   test of the lock at +0x188, which retail keeps. With it: 2512 bytes, 584 instead of 512 of 628 instructions in order. What is left
//   is one exchange of r2 and r3 in the growth, with what follows from it, and the compare at +0x588. +0x2a0 and the slots are right.
// - Every late member, both extern templates and the late size() are still needed (7 removals: 368 to 575 instructions). begin(),
//   startPosition() and _M_start in "before" give the same code.
// - Why r2 and r3 are exchanged: the block for length 0 counts 685, retail needs less than about 270. vrp1 removes the second test for
//   room and merges its block (965) with the growth (65). That block is not empty because it holds the copy of the position, which the
//   no-tbaa mark of the end keeps alive. If it is empty it disappears, and the growth counts 65 and the block for length 0 46.
// - Forms that empty it: the test, the place or the position through end() or a helper (2480 bytes), a local of the end in the arm that
//   grows, or the position made in the growth (2536 or 2544 bytes). But then the call of _M_check_len() counts 65 as well, and registers in
//   the whole function move (at most 429 instructions). So retail probably has 965 for the call and 46 behind it, as without the
//   copy constructor, and dom2 must lose its record although the block is split.
// - Tried for that: existing tests in two-return helpers without the copy constructor (19 forms), 13 forms of the second test, 21 ways
//   to read the end, 37 forms of a local, 11 places of the position.
// - Next: what makes dom2 visit the block for length 0 before the one behind it. It is visited last because it is made when critical
//   edges are split; rebuilt dominators between that pass and dom2 would put it first, and the record would then be lost in time.
// - No call in retail takes the iterator, so the constructor changes no interface.
// Worker w05, round 35: six attempts on base34.cpp, no match, no gain (88 words); the code below is unchanged (2 words).
// - The limit for the threading now has three users, this function and the matched update() and Hit(). So it looks like a property of the
//   original file.
// - The 685 of the block for length 0 is 71 percent (the other arm calls) of the merged block of 965, so the test itself is not the cause.
// - 1: 10 forms of _M_allocate() and of the length check (if, early return, arms exchanged, a local, a function of its own), on this base
//   and without the copy constructor: the same blocks and frequencies.
// - 2: the library's text (begin() and end() return the iterator, "position - begin()", an implementation object that derives from the
//   allocator, 17 forms on both bases, w16's pair among them): the same code as now, so the plain library text may replace ours.
// - 3: the lock of update() (locked tested in the destructor, two null tests in the constructor), 23 forms on both bases: 580 instructions at
//   best, so the lock below stays.
// - 4: 48 combinations of what the two tests for room, the place and the position read: vrp1 always removes the second test.
// - 5: diagnostic probes with one more test in the growth: none is removed later than vrp1 and leaves retail's blocks.
// - 6: __builtin_expect on "count != 0": the block for length 0 becomes light, but the allocation moves into line; retail has it at the end.
// - In the dumps dom2 visits the block for length 0 last in every base, because crited appends it to the dominator tree. An unrolled loop in
//   front does not change that. GCC hangs the sons of a block over in reverse when it merges the block into its predecessor. So if growth
//   and call were merged between crited and dom2 only, the call would count 965, the block for length 0 would keep 46 and be visited
//   first, and the record would be lost in time. This would explain retail, but it is a theory: no form was found that does it.
// Worker w08, round 39: six attempts, one probe each, no match; the code below is unchanged (2 words). But the growth
// is explained. The new base is build/workers/w08/r39/base39.cpp (scratch): base34.cpp without the copy constructor,
// and with the types named below.
// - Cause: without the copy constructor the blocks and the 46 of the block for length 0 are as in retail. vrp1 then
//   replaces the old end by the end of storage, vrp2 turns that back in the compares in front of the two copies, and
//   dom2 replaces it again. Only the last step is wrong. A copy is not propagated into a name of a restrict type, while
//   the other direction is allowed.
// - 2: "T *__restrict _M_finish" (a fitted type) therefore stops dom2, and dom2 need not lose its record. The compares
//   at +0x518 and +0x588 then name the old end.
// - 3 and 4: the position must be a plain T *, or vrp1 cannot use the end of storage in the first copy. The value has
//   to be loaded straight into a local "T *const finish", and the iterator has to take its pointer by value. With the
//   reference (3) nothing changes. With both (4) the growth in the dom2 dump has the blocks, the frequencies and both
//   ends as in retail.
// - Left, 2480 bytes: in the arm with free room retail has the constant 0 in the join behind the null test, and a
//   register of its own (fp) for the new end. vrp2 may not put a plain null into a name of a restrict type, so the old
//   and the new end share r6, fp becomes free, and the pointer to the mesh entry takes it. All other differences seem
//   to follow from that.
// - 1: "void *_M_finish" instead: 2544 bytes. The join has its 0, but vrp2 cannot put the old end into the compares.
// - 5 and 6: a null test of _M_finish in front of construct(), and a cast of the old end through void * in the step:
//   the same code as 4. The null has the plain type, and the front end drops the cast.
// - Next: a conversion that stays in front of "+ 1", for example a value that passes through a void * parameter as in
//   placement new. The join is then made for the converted value, which is a plain T * and may take the 0.
// Worker w08, round 40: six attempts, no match; the code below is unchanged (2 words). The missing condition is known
// now, and it is no type: some integer test of the function must be threaded by vrp2. The base is
// build/workers/w08/r40/base40.cpp (scratch): base34.cpp without the copy constructor of the iterator (2460 bytes). It
// needs no __restrict.
// - Shown by a diagnostic build (diagnostic40.cpp beside it, no source form): two tests "if (count & 1)", each with a
//   call, in front of the function. Apart from the code of these tests and the registers next to them, all instructions
//   are as in retail, with +0x2a0 and the registers of the growth; only the two operands at +0x588 stay exchanged.
// - Why: only the threading differs in the vrp2 dump, and dom2 then visits the blocks in another order. That fits a new
//   calculation of the dominators after a threaded jump (read from the order of the blocks, not from the source of
//   GCC). The block for length 0 (46) is then visited before the join behind it and no longer last. It drops one marker
//   more, dom2 loses "end of storage = old end" in time, and vrp2's compares with the old end stay.
// - What the test must be: an integer, because vrp2 threaded none of the pointer tests here. With the limit of 2 its
//   block must be too long for vrp1 and dom1 (a load, a mask and the test), and the redundancy pass must leave only a
//   PHI node in front of it. The test must leave no code of its own in retail. Which test that is stays open.
// - The constant 0 in the join of the arm with room comes from vrp2: it replaces the old end by 0 in the PHI node in
//   front of "+ 12". In base39.cpp (__restrict) vrp2 may not do that. So that base is a dead end.
// - 1: the value through a void * parameter in base39.cpp: 2480 bytes, no change. The sum is taken from the unconverted
//   value.
// - 2: limit 1 in base40.cpp: the null test of the mesh buffer's release stays until vrp2 as a PHI node, but it is a
//   pointer: no change.
// - 3: that pointer read as an integer in both of its tests: GCC turns the test back into one of the pointer, no
//   change.
// - 4 and 5: the diagnostic with "if (count)" and limit 1 is not threaded (a PHI node counts as a statement); with the
//   mask and limit 2 it is.
// - 6: the result of the lock tested in the destructor of the lock, 40 forms (five types, late or early, two orders, as
//   a bool or not): vrp2 threads nothing. 473 equal instructions at best, as in the base.
// - Next: integer tests with a mask on a value that is known on one way in, for example the flags of a class that is
//   still missing here.
// Worker w16, round 48: six attempts, no match; the code below is unchanged (2 words). The integer test that round 40 (w08) looked for is
// found, as a source form: the count of vertices is tested a second time behind reserve(), by a helper that takes the number of the
// segment as an argument. The new base is build/workers/w16/r48/base48.cpp (scratch): base40.cpp with that helper, limit 2, and without
// -fno-tree-dominator-opts. 2508 bytes, 595 of 605 instructions in order, and +0x2a0 is right.
// - if (count) mesh.points.reserve(count); readPoints(*this, mesh, mesh.segment, count), and readPoints() begins with
//   "if (!count) return;". Every way into the second test is known, so it leaves no code. That the original has this helper is inferred.
// - Why vrp2 and not dom1: in front of the test stand the load of the number and its conversion to unsigned, so the block is too long for
//   the limit of 2. Probably the sink pass moves the conversion behind the test later (read from the result, not from a dump).
// - Left: one instruction and the order at +0x2e4 to +0x310 (retail loads this a second time, and the mesh before the number of the
//   segment), and "cmp r0, r6" at +0x588, as before.
// - 1: unmap() as in the matched OverrideVertexColor.cpp and VehicleSetUv.cpp, 12 forms: vrp2 threads nothing, 460 in order at best.
// - 2: the flags of the lock as bit fields, 21 forms with three destructors: nothing threaded. A destructor that unlocks and tests locked
//   and mesh, as in the matched DestructibleInfo.cpp, gives the same code as unlock() in base40.cpp, so it may replace it.
// - 3: other types for the result of GetSegmentInfo(), 16 forms: only a pointer keeps the estimate (an integer gives 407 in order).
//   SegmentHandle.cpp has void there, but retail tests the result here.
// - 4: 18 forms of the second test of the count. Only the two with reader and number in front of it are threaded (2512 bytes, 481).
// - 5 and 6: 16 and 22 forms of what stands between the two tests. Only the number alone works. With the mesh, its map of segments, the
//   points or the reader added, vrp2 threads nothing.
// - Next: on base48.cpp the order at +0x2e4, then the late members one by one, because they were fitted without this test.
// Worker w16, round 49: six attempts on base48.cpp, no match, no gain (595 of 605 instructions at best); the code below is unchanged.
// - The missing instruction at +0x2f8 loads "this" from the stack a second time. Ours needs one load, because "this" gets r2 there and not
//   r3, so the number of the segment does not overwrite it. The registers of these reloads follow in turn: retail r3, r0, r1, r2; ours
//   starts one step earlier with r2, r3, r0. So no value is missing in the source, only the start of the turn is different.
// - Probable reason for the other start: all three ways into the repeated test are threaded ("36, 124 to a copy, 123 keeps the block").
//   The way with count 0 keeps the original block, and the copy with the loads goes to the end of the function. In w08's diagnostic the
//   block stays in its place, and the start is right.
// - Why only the number may stand in front of the test: vrp2 adds an assertion "this != 0" behind a load through this, which counts as a
//   statement. A load of streamedMesh and the test are then three, over the limit of 2. Loads through the induction variable, as that
//   of the number, get no assertion.
// - 1: the count by five types and with four tests in the helper, which takes the mesh and the entry, 23 forms: no threading in vrp2.
// - 2: the index in place of the entry, as RestoreGeometry() has it, 16 forms: dom1 stops threading, but vrp2 does not thread either.
// - 3: the late members taken out, 9 forms. Without the two extern templates 592 in order, without setChanged() 582,
//   SetLinearVelocity() 577, size() 546, unmap() 511, push_back() 376. Without setChanged() and unmap() the compare at
//   +0x588 is right (581 in order).
// - 4 and 5: 13 forms of the first test of the count and 10 of the tests in reserve(): the same code, or no threading.
// - 6: 12 places of the count (in front of the test of the buffer, 0 without a buffer, first and last as locals): no threading, apart from
//   a local number, which gives the code of base48.cpp.
// - Next: a form in which a way with a count other than 0 keeps the original block.
// Worker w10, round 41: six attempts, no match. The code below is new: 1 word differs, the operand order of the compare at +0x588.
// It is base48.cpp of round 48 with a number that is 0 and is read from the mesh entry only behind reserve(), and with a signed count.
// - Which path keeps the block (read from the vrp2 dumps): the target of the first edge in the list of incoming edges keeps the original,
//   and its block gets the frequency of that first edge. All other targets get copies, which go to the end of the function.
// - The edge for count 0 is always first, because the inliner copies edges in the order of the blocks. An edge in front of it that is
//   removed later changes this: the last edge of the list takes the free place.
// - 1: an else with a return in a helper: the order is right only until the helper is expanded. 2: a null test and the count joined by ||:
//   GCC makes one test of it. 3: a null test of the buffer in a helper: 33 words, the cold reports are exchanged because the test costs 15
//   percent of the frequency. 4: a null test of &info, which is removed during the expansion: 12 words, only r7 and r8 exchanged.
//   5: two null tests, so that the edge with 64 comes first: still 12 words, because r7 needs a block with a frequency of 90.
// - 6: one search, 50 variants: a value that is set in the arm behind reserve() keeps that arm as a block of its own with 90. With a pointer
//   the test is not threaded. With an int for the number of the segment it is, and the null tests are no longer needed: 2 words with an
//   unsigned count, 1 word with an int. A helper that returns the number, ?:, an else, -1 in place of 0 and a reference give the same code.
//   Passing the vector, the streamed mesh or the reader in place of the entry gives 2488 or 2492 bytes.
// - Fitted: the start value 0 of the number, and the second test of the count, which the compiler removes.
// - Left: GCC puts the older SSA name first in a compare. The name that PRE makes for the end of the vector has version 319 here. Retail needs
//   one between 268 (the value compared at +0x518) and 281 (the value compared at +0x588). PRE takes its names from the released ones, and
//   with an unsigned count it gets 156. So the order depends on how many names are released before, not on the form of the compare.
// - Not done: the late members and the two extern templates taken out one by one on this base. That also changes the number of names.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp. Rio keeps up to eight
// meshes per destructible instead of one block of saved points.

extern "C" float sinf(float angle);
extern "C" float cosf(float angle);
extern "C" float sqrtf(float value);
extern "C" float fabsf(float value);

void CustomFree(void *memory, int type);

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }

    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    vector3d &operator*=(T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    vector3d &normalize()
    {
        const T square = X * X + Y * Y + Z * Z;
        if (square != 0)
            *this *= 1.0f / sqrtf(square);
        return *this;
    }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion(float angle, const vector3d<float> &axis)
    {
        const float half = 0.5f * angle;
        const float sine = sinf(half);
        X = sine * axis.X;
        Y = sine * axis.Y;
        Z = sine * axis.Z;
        W = cosf(half);
    }
    vector3d<float> operator*(const vector3d<float> &point) const
    {
        const vector3d<float> axis(X, Y, Z);
        vector3d<float> first = axis.crossProduct(point);
        vector3d<float> second = axis.crossProduct(first);
        first *= 2.0f * W;
        second *= 2.0f;
        return point + first + second;
    }

    float X;
    float Y;
    float Z;
    float W;
};

template<class T> class aabbox3d {
public:
    aabbox3d()
        : MinEdge(BIG, BIG, BIG), MaxEdge(-BIG, -BIG, -BIG)
    {
    }

    vector3d<T> getCenter() const { return (MinEdge + MaxEdge) * 0.5f; }
    void move(const vector3d<T> &offset)
    {
        MinEdge += offset;
        MaxEdge += offset;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;

private:
    static const T BIG = 3.4028234663852886e+38f;
};

}

}

struct b2Vec2 {
    b2Vec2() {}

    float x;
    float y;
};

void *CustomAlloc(unsigned int size);

template<class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory) { CustomFree(memory, 0); }
    void construct(T *memory, const T &value) { new (static_cast<void *>(memory)) T(value); }
};

inline void *operator new(__SIZE_TYPE__, void *memory) throw() { return memory; }

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template<class T, class Allocator> class vector : private Allocator {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector() { _M_deallocate(_M_start); }

    // A position in the vector, as __gnu_cxx::__normal_iterator.
    class iterator {
    public:
        explicit iterator(T *const &pointer) : current(pointer) {}
        T *const &base() const { return current; }

    private:
        T *current;
    };

    iterator finishPosition() { return iterator(_M_finish); }
    iterator startPosition() { return iterator(_M_start); }

    // "used" is a stand-in that delays the expansion.
    __attribute__((used)) unsigned int size() const;
    T *begin() const { return _M_start; }
    T *end() const { return _M_finish; }
    T &operator[](unsigned int index) const { return _M_start[index]; }
    void reserve(unsigned int count)
    {
        if (count > max_size())
            __throw_length_error("vector::reserve");
        if (capacity() < count) {
            const unsigned int length = size();
            T *start = _M_allocate_and_copy(count, _M_start, _M_finish);
            _M_deallocate(_M_start);
            _M_start = start;
            _M_finish = start + length;
            _M_end_of_storage = _M_start + count;
        }
    }
    unsigned int capacity() const { return _M_end_of_storage - _M_start; }
    void clear() { _M_erase_at_end(_M_start); }

    // "used" is a stand-in that delays the expansion.
    __attribute__((used)) void push_back(const T &value)
    {
        if (_M_finish != _M_end_of_storage) {
            this->construct(_M_finish, value);
            ++_M_finish;
        } else {
            _M_insert_aux(finishPosition(), value);
        }
    }

    void release()
    {
        T *old = _M_start;
        _M_start = 0;
        _M_finish = 0;
        _M_end_of_storage = 0;
        _M_deallocate(old);
    }

private:
    T *_M_allocate_and_copy(unsigned int count, T *first, T *last)
    {
        T *result = _M_allocate(count);
        _M_move(first, last, result);
        return result;
    }
    unsigned int max_size() const { return 0xffffffffu / sizeof(T); }
    unsigned int _M_check_len(unsigned int count, const char *message) const;

    T *_M_allocate(unsigned int count) { return count != 0 ? this->allocate(count) : 0; }
    void _M_deallocate(T *pointer)
    {
        if (pointer)
            this->deallocate(pointer);
    }
    void _M_erase_at_end(T *position) { _M_finish = position; }

    T *_M_move(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            this->construct(result, *first);
        return result;
    }

    void _M_insert_aux(iterator position, const T &value)
    {
        if (_M_finish != _M_end_of_storage) {
            this->construct(_M_finish, *(_M_finish - 1));
            ++_M_finish;
            T copy = value;
            for (T *last = _M_finish - 2; last != position.base(); --last)
                *last = *(last - 1);
            *position.base() = copy;
        } else {
            T *const oldFinish = _M_finish;
            const unsigned int length = _M_check_len(1, "vector::_M_insert_aux");
            const unsigned int before = position.base() - startPosition().base();
            T *start = _M_allocate(length);
            this->construct(start + before, value);
            T *finish = _M_move(_M_start, position.base(), start);
            ++finish;
            finish = _M_move(oldFinish, _M_finish, finish);
            _M_deallocate(_M_start);
            _M_start = start;
            _M_finish = finish;
            _M_end_of_storage = start + length;
        }
    }

    T *_M_start;
    T *_M_finish;
    T *_M_end_of_storage;
};

template<class T, class Allocator>
inline unsigned int vector<T, Allocator>::size() const
{
    return _M_finish - _M_start;
}

}

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace std {

template<class T> struct equal_to;

template<class First, class Second> struct pair {
    First first;
    Second second;
};

}

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;
struct GroupExtraDataHandlingPolicy;
struct LodExtraDataHandlingPolicy;

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            __sync_add_and_fetch(&px->referenceCount, 1);
    }

    template<class Other> intrusive_ptr(const intrusive_ptr<Other> &other) : px(other.get())
    {
        if (px)
            __sync_add_and_fetch(&px->referenceCount, 1);
    }

    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            __sync_add_and_fetch(&px->referenceCount, 1);
    }

    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    T *get() const { return px; }

private:
    T *px;
};

}

namespace glf {

class SpinLock {
public:
    void Lock();
    void Unlock();

private:
    int state;
};

}

namespace std {

template<class T> class allocator;

template<class T, class Allocator = allocator<T> > class deque {
public:
    void push_back(const T &value);

private:
    unsigned char unknown_00[40];
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void destroy(); // name inferred

    void drop() const
    {
        if (__sync_sub_and_fetch(&referenceCount, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->destroy();
            delete this;
        }
    }

    mutable int referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {

enum E_MEMORY_HINT { MEMORY_HINT_NONE };

}

namespace core {

template<class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    typedef T value_type;
    typedef T *pointer;

    template<class Other> struct rebind {
        typedef SAllocator<Other, Hint> other;
    };
};

}

}

namespace boost {

template<class T> struct hash;

namespace unordered_detail {

template<class Alloc> struct allocator_pointer {
    typedef typename Alloc::pointer type;
};

template<class Alloc, class T> struct rebind_wrap {
    typedef typename Alloc::template rebind<T>::other type;
};

template<class Alloc> class hash_table_data_unique_keys {
public:
    typedef typename Alloc::value_type value_type;

    struct bucket {
        bucket *next;
    };

    struct value_base {
        value_type value;
    };

    struct node : value_base, bucket {
    };

    typedef typename allocator_pointer<typename rebind_wrap<Alloc, bucket>::type>::type link_ptr;

    static node &get_node(typename allocator_pointer<typename rebind_wrap<Alloc, bucket>::type>::type p)
    {
        if (!p)
            __assert2("../../lib/glitch/include/boost/unordered/detail/hash_table_impl.hpp", 321,
                      __PRETTY_FUNCTION__, "p");
        return *static_cast<node *>(p);
    }

    static const unsigned int &get_key(link_ptr p) { return static_cast<node *>(p)->value.first; }
    static value_type &get_value(link_ptr p);
};

}

namespace unordered_detail {

// The part of the table that the meshes use directly.
template<class Value, class Key, class Hash, class Equal, class Allocator> class hash_table_unique_keys {
    typedef hash_table_data_unique_keys<Allocator> Data;
    typedef typename Data::bucket bucket;

public:
    class iterator {
    public:
        iterator(bucket *node) : buckets(0), node(node) {}
        Value *operator->() const { return &Data::get_node(node).value; }
        bool operator==(const iterator &other) const { return node == other.node; }
        bool operator!=(const iterator &other) const { return node != other.node; }

    private:
        bucket *buckets;
        bucket *node;
    };

    iterator find(const Key &key) const;
    iterator end() const { return iterator(buckets[bucketCount].next); }

private:
    unsigned char unknown_00[20];
    bucket *buckets;
    unsigned int bucketCount;
    unsigned char unknown_1c[8];
};

}

template<class Key, class Value, class Hash, class Equal, class Allocator> class unordered_map {
    typedef unordered_detail::hash_table_data_unique_keys<Allocator> Data;
    typedef typename Data::bucket bucket;

public:
    class iterator {
    public:
        iterator(bucket *node) : buckets(0), node(node) {}
        iterator(bucket *buckets, bucket *node) : buckets(buckets), node(node) {}
        std::pair<const Key, Value> *operator->() const { return &Data::get_value(node); }
        std::pair<const Key, Value> *get() const { return &Data::get_node(node).value; }
        bool operator==(const iterator &other) const { return node == other.node; }
        bool operator!=(const iterator &other) const { return node != other.node; }

    private:
        bucket *buckets;
        bucket *node;
    };

    iterator find(const Key &key);
    iterator end() { return iterator(buckets[bucketCount].next); }

private:
    unsigned char unknown_00[20];
    bucket *buckets;
    unsigned int bucketCount;
    unsigned char unknown_1c[20];
};

}

namespace glitch {

namespace video {

enum E_BUFFER_READ_MAP_ACCESS { EBRMA_READ = 1 };

class IBuffer : public IReferenceCounted {
public:
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unmapImpl();

    const void *map(E_BUFFER_READ_MAP_ACCESS access) const;

    // "used" is a stand-in that delays the expansion.
    __attribute__((used)) void setChanged() const
    {
        if (usage == 4)
            return;
        const unsigned int changed = flags & 16 ? 0 : 4;
        const unsigned int state = data ? flags | 2 : flags;
        flags = changed | state;
    }

    // Ends one of up to 31 nested mappings. Adapted from src/game/rendering/ASprite.cpp.
    // "used" is a stand-in that delays the expansion.
    __attribute__((used)) void unmap() const
    {
        if (static_cast<unsigned int>(mapState & 31) > 1) {
            mapState = ((mapState & 31) - 1) | (mapState & ~31);
            return;
        }
        if (flags & 64)
            const_cast<IBuffer *>(this)->unmapImpl();
        else if (static_cast<unsigned int>(mapState) >> 5 > 2)
            setChanged();
        mapState = 0;
    }

    char *data;

private:
    unsigned char unknown_0c_data[13];
    unsigned char usage;
    mutable unsigned char flags;
    mutable unsigned char mapState; // the count is in the low 5 bits, the access in the others
};

class CVertexStreams : public IReferenceCounted {
public:
    unsigned short getStride() const { return stride; }

private:
    unsigned char unknown_08[26];
    unsigned short stride;
};

}

namespace scene {

class CMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

struct SProactiveMemoryAllocator;

struct SSegmentInfo {
    SSegmentInfo() : unknown_00(0), box(0) {}

    int unknown_00;
    core::aabbox3d<float> *box;
    int unknown_08[4];
    int first; // the kind of these two is not known; they are equal when there is no geometry
    int last;
    int unknown_20[2];
};

// One continuous range of vertices.
struct SVertexRange { // name inferred
    int offset;
    int size;
    unsigned short before; // skipped bytes at both ends
    unsigned short after;
    SVertexRange *next;

    unsigned int skipped() const { return before + after; }
};

template<class Segment> struct SStreamBatchSegmentInternal {
    unsigned char unknown_00[24];
    SVertexRange *ranges;
    unsigned char unknown_1c[16];
    unsigned short batch;
};

template<class Segment, class Policy, class Allocator> class CStreamedBatchMesh : public IReferenceCounted {
public:
    struct SBatch {
        int getVertexStride() const;
        // The same value; retail expands this in update and BackupGeometry.
        int getInlinedVertexStride() const { return meshBuffer->vertexStreams->getStride(); }

        unsigned char unknown_00[24];
        boost::intrusive_ptr<CMeshBuffer> meshBuffer;
    };

    struct SSubDataJob {
        unsigned int segment;
        int offset;
        int size;
        char *data;
    };

    typedef SStreamBatchSegmentInternal<Segment> SegmentData;
    typedef boost::unordered_detail::hash_table_unique_keys<
        std::pair<const unsigned int, SegmentData *>, unsigned int, boost::hash<unsigned int>,
        std::equal_to<unsigned int>,
        core::SAllocator<std::pair<const unsigned int, SegmentData *>, memory::MEMORY_HINT_NONE> > SegmentMap;
    typedef boost::unordered_detail::hash_table_unique_keys<
        std::pair<const unsigned int, SBatch *>, unsigned int, boost::hash<unsigned int>,
        std::equal_to<unsigned int>,
        core::SAllocator<std::pair<const unsigned int, SBatch *>, memory::MEMORY_HINT_NONE> > BatchMap;

    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual int getSegmentInfo(unsigned int segment, SSegmentInfo &info); // these names are inferred
    virtual int isLoaded(unsigned int segment);
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setSegmentVisible(unsigned int segment, bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual int lockSegment(unsigned int segment, bool wait, bool unknown);
    // The type of the result is inferred from the order of the arguments in retail.
    virtual int unlockSegment(unsigned int segment, bool changed);

    typename SegmentMap::iterator findSegment(unsigned int id) const { return segments.find(id); }
    typename BatchMap::iterator findBatch(unsigned int id) const { return batches.find(id); }

    void addJob(const SSubDataJob &job)
    {
        jobLock.Lock();
        jobs.push_back(job);
        jobLock.Unlock();
    }

    unsigned char unknown_08[56];
    BatchMap batches;
    SegmentMap segments;
    unsigned char unknown_88[376];
    boost::intrusive_ptr<video::IBuffer> vertexBuffer;
    unsigned char unknown_204[92];
    std::deque<SSubDataJob> jobs;
    glf::SpinLock jobLock;
};

class ISceneNodeAnimator {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual int getType() const;
};

template<class Mesh, class Segment, class Group, class GroupPolicy, class LodPolicy>
class CLODStreaming : public ISceneNodeAnimator {
public:
    struct SSubSegment {
        unsigned int id;
        unsigned char unknown_04[48];
    };

    struct SLevel {
        unsigned int size() const { return last - first; }

        SSubSegment *first;
        SSubSegment *last;
        SSubSegment *limit;
        int unknown_0c;
    };

    struct SLevels { // name inferred
        SLevel &operator[](unsigned int index) { return data[index]; }

        int unknown_00;
        unsigned int count;
        int unknown_08;
        SLevel data[1]; // the real length is not known
    };

    struct SGroup {
        unsigned char unknown_00[28];
        SLevels levels;
    };

    struct SLODState {
        int level;
        int unknown_04;
        int unknown_08;
        SGroup group;
        unsigned char unknown_44[140];
        signed char forcedLevel;
        bool changed;
        bool loaded;
    };

    typedef boost::unordered_map<unsigned int, SLODState *, boost::hash<unsigned int>, std::equal_to<unsigned int>,
                                 core::SAllocator<std::pair<const unsigned int, SLODState *>,
                                                  memory::MEMORY_HINT_NONE> > StateMap;

    SGroup *findGroup(unsigned int id)
    {
        typename StateMap::iterator state = states.find(id);
        if (state != states.end())
            return &state->second->group;
        return 0;
    }

    typename StateMap::iterator findState(unsigned int id) { return states.find(id); }

    void forceLevel(unsigned int id, int level)
    {
        typename StateMap::iterator state = states.find(id);
        if (state != states.end())
            state.get()->second->forcedLevel = level;
    }

    unsigned char unknown_04[40];
    StateMap states;
    Mesh *mesh;
    unsigned char unknown_60[28];
    glf::SpinLock lock;
};

class ISceneNode {
public:
    struct Animator {
        Animator *next;
        Animator *previous;
        ISceneNodeAnimator *value;
    };

    class iterator {
    public:
        explicit iterator(Animator *link) : link(link) {}
        ISceneNodeAnimator *operator*() const { return link->value; }
        iterator &operator++()
        {
            link = link->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return link != other.link; }

    private:
        Animator *link;
    };

    iterator begin() { return iterator(animators.next); }
    iterator end() { return iterator(&animators); }

    unsigned char unknown_00[188];
    Animator animators;
};

}

}

namespace glitch {

namespace scene {

// Retail expands this release for the mesh, but not for the vertex buffer.
inline void intrusive_ptr_release(const CMeshBuffer *buffer)
{
    buffer->drop();
}

template<class Segment, class Policy, class Allocator>
inline void intrusive_ptr_release(const CStreamedBatchMesh<Segment, Policy, Allocator> *mesh)
{
    mesh->drop();
}

}

}

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator> SegmentBatchMesh;
typedef glitch::scene::CLODStreaming<SegmentBatchMesh, SSegmentExtPtr, SSegmentExtPtr, GroupExtraDataHandlingPolicy,
                                     LodExtraDataHandlingPolicy> SegmentLODStreaming;

SegmentLODStreaming *getCurrentLodStreamingAlgo();

class GameWorld { // name inferred
public:
    unsigned char unknown_00[40];
    bool destroyed; // name inferred
};

class SceneOwner { // name inferred
public:
    unsigned char unknown_00[40];
    GameWorld *world;
};

class Device {
public:
    unsigned char unknown_00[24];
    SceneOwner *owner;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

class AutoLockSegment {
public:
    AutoLockSegment(SegmentBatchMesh *mesh);
    ~AutoLockSegment();

private:
    SegmentBatchMesh *mesh;
};

class SegmentHandle {
public:
    SegmentHandle(SegmentBatchMesh *mesh, unsigned int segment);
    const glitch::scene::SSegmentInfo * GetSegmentInfo(glitch::scene::SSegmentInfo &info);
    boost::intrusive_ptr<const glitch::scene::CMeshBuffer> GetMeshBuffer() const;
    bool IsLoaded() const;

private:
    SegmentBatchMesh *mesh;
    unsigned int segment;
};

// The failed check of boost::intrusive_ptr::operator->. Retail makes a single test for the check and
// for the new reference, which a call of that operator does not reproduce.
static inline void reportNullMesh()
{
    __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
              "T* boost::intrusive_ptr<T>::operator->() const [with T = "
              "glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, "
              "glitch::scene::SProactiveMemoryAllocator>]",
              "px != 0");
}

// Keeps a segment in memory while its vertices are read or changed.
class SegmentLock { // name inferred
public:
    SegmentLock(const boost::intrusive_ptr<SegmentBatchMesh> &reference, unsigned int segment, bool write)
        : mesh(reference.get()), segment(segment), write(write)
    {
        if (mesh)
            __sync_add_and_fetch(&mesh->referenceCount, 1);
        else
            reportNullMesh();
        locked = mesh->lockSegment(segment, write, false);
    }
    ~SegmentLock()
    {
        if (mesh)
            mesh->drop();
    }
    void unlock() { mesh->unlockSegment(segment, write); }
    bool isLocked() const { return locked != 0; }

private:
    SegmentBatchMesh *mesh;
    unsigned int segment;
    bool write;
    int locked;
};

class DestructibleInfo;

struct SSegmentExt {
    enum { STREAMED = 0x20 };

    void Hit();
    bool hasFlag(int flag) const { return (flags & flag) != 0; }

    short type;
    short flags;
    unsigned char unknown_04[12];
    union { // the kind of mesh depends on the flags
        glitch::scene::ISceneNode *node;
        SegmentBatchMesh *mesh;
    };
    unsigned int segmentId;
    void *body;
    void *definition;
    DestructibleInfo *destructible;
    unsigned int state;
    unsigned int magic;
};

void ReleaseDestructible(DestructibleInfo *info);

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Fixture {
public:
    void SetFilterData(const b2Filter &filter);
    b2Fixture *GetNext() { return next; }

private:
    unsigned char unknown_00[28];
    b2Fixture *next;
};

inline float b2Dot(const b2Vec2 &a, const b2Vec2 &b)
{
    return a.x * b.x + a.y * b.y;
}

class b2Body {
public:
    void SetAwake(bool awake);
    void WakeUp();
    __attribute__((used)) void SetLinearVelocity(const b2Vec2 &velocity)
    {
        if (type != 0) {
            if (b2Dot(velocity, velocity) > 0.0f)
                WakeUp();
            linearVelocity = velocity;
        }
    }
    b2Fixture *GetFixtureList() { return fixtures; }

private:
    int type;
    unsigned char unknown_04[80];
    b2Vec2 linearVelocity;
    unsigned char unknown_5c[28];
    b2Fixture *fixtures;
};

struct PhysicShape { // name inferred
    unsigned char unknown_00[32];
    b2Body *body;
};

class DestructibleInfo {
public:
    DestructibleInfo();
    ~DestructibleInfo();

    void Init();
    void Deinit();
    bool Hit();
    void BackupGeometry();
    void RestoreGeometry();
    void update(unsigned int elapsed);

    struct Mesh {
        int segment; // name inferred
        glitch::core::aabbox3d<float> bounds;
        std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > > points;
    };

    PhysicShape *staticShape; // both shape names follow the sibling project
    PhysicShape *shape;
    b2Vec2 velocity;
    glitch::core::vector3d<float> push;
    SSegmentExt *segment;
    SegmentBatchMesh *streamedMesh;
    void backupPoints(Mesh &mesh, SegmentHandle &handle, SegmentLock &access, glitch::scene::SSegmentInfo &info);

    unsigned int meshCount;
    Mesh meshes[8];
    int count;
};

struct CalledStride {
    static int get(const SegmentBatchMesh::SBatch *batch) { return batch->getVertexStride(); }
};

struct InlinedStride {
    static int get(const SegmentBatchMesh::SBatch *batch) { return batch->getInlinedVertexStride(); }
};

template<class Stride, class Visitor>
static inline void readVertices(const SegmentBatchMesh *mesh, unsigned int id, Visitor visitor)
{
    SegmentBatchMesh::SegmentMap::iterator found = mesh->findSegment(id);
    const SegmentBatchMesh::SegmentData *segment = found != mesh->segments.end() ? found->second : 0;
    if (!segment)
        return;
    SegmentBatchMesh::BatchMap::iterator batch = mesh->findBatch(segment->batch);
    const int stride = Stride::get(batch != mesh->batches.end() ? batch->second : 0);
    const glitch::scene::SVertexRange *range = segment->ranges;
    boost::intrusive_ptr<const glitch::video::IBuffer> buffer(mesh->vertexBuffer);
    for (; range; range = range->next) {
        const int offset = range->before + range->offset;
        unsigned int size = range->size - range->skipped();
        const char *vertex = static_cast<const char *>(buffer->map(glitch::video::EBRMA_READ)) + offset;
        for (; size != 0; size -= stride) {
            visitor(vertex);
            vertex += stride;
        }
        buffer->unmap();
    }
}

// Saves the position of every vertex.
struct PointReader {
    typedef std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > > Points;

    PointReader(Points &points) : points(points) {}
    void operator()(const char *vertex)
    {
        points.push_back(*reinterpret_cast<const glitch::core::vector3d<float> *>(vertex));
    }

    Points &points;
};

static inline void readPoints(const DestructibleInfo &info, DestructibleInfo::Mesh &mesh, unsigned int id, unsigned int count)
{
    if (!count) // fitted: repeats the test of the caller, and the compiler removes it
        return;
    readVertices<InlinedStride>(info.streamedMesh, id, PointReader(mesh.points));
}

// Stand-ins for the copies that retail keeps in this unit at 0x3f4c30 (CMeshBuffer) and 0x3f4b54 (CVertexStreams).
// GCC then expands both members only after the branch estimates, and the cold reports of the last section get the order of retail.
extern template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;
extern template glitch::video::CVertexStreams *boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;

// Name inferred.
inline void DestructibleInfo::backupPoints(Mesh &mesh, SegmentHandle &handle, SegmentLock &access, glitch::scene::SSegmentInfo &info)
{
    if (!access.isLocked())
        return;
    if (handle.GetSegmentInfo(info)) {
        boost::intrusive_ptr<const glitch::scene::CMeshBuffer> buffer = handle.GetMeshBuffer();
        mesh.bounds = *info.box;
        handle.IsLoaded();
        if (buffer.get()) {
            const int count = info.last - info.first;
            int id = 0; // fitted: the value is never used when the count is 0
            if (count) {
                mesh.points.reserve(count);
                id = mesh.segment;
            }
            readPoints(*this, mesh, id, count);
        }
    }
    access.unlock();
}

void DestructibleInfo::BackupGeometry()
{
    if (staticShape) {
        b2Filter filter;
        filter.maskBits = 0;
        filter.categoryBits = 0;
        filter.groupIndex = 0;
        for (b2Fixture *fixture = staticShape->body->GetFixtureList(); fixture; fixture = fixture->GetNext())
            fixture->SetFilterData(filter);
        shape->body->SetLinearVelocity(velocity);
        staticShape = 0;
    }
    AutoLockSegment lock(streamedMesh);
    for (unsigned int i = 0; i < meshCount; ++i) {
        glitch::scene::SSegmentInfo info;
        SegmentHandle handle(streamedMesh, meshes[i].segment);
        SegmentLock access(streamedMesh, meshes[i].segment, false);
        backupPoints(meshes[i], handle, access, info);
    }
}
