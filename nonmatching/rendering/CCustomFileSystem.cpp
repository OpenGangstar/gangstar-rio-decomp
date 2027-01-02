// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING: addCustomPakArchive: 540 of 540 bytes, 13 words differ (round 48). Older notes: the null reader gives the ending of
// retail. Retail has one shared block for both failures, where GCC sets -1 twice, and compares the new length
// as "cmp r3, r8; bcs" with the limit as the end of the first copy; GCC copies the limit. The __builtin_expect in
// push_back_expanded is a hint. Tried: early returns, nested tests, 13 forms of the new length,
// 4 kinds of the test of the file, -fno-early-inlining, vector::insert at the
// end in place of push_back, the member pointer conversion of boost, -fno-tree-pre.
// Round 8, one sweep of 22: explicit instances of the pointer's members, a return inside the test and
// eight switched-off passes leave 116 words or change the size.
// Round 12, 6 attempts: five forms of the two returns, also with the real <vector> (no change); the null reader
// (115 words); 45 explicit instances of vector members and 20 forms of the length and the full test (none
// closer); "limit != last" (528 and 532 bytes); extern template class basic_string (no change).
// Round 13, 2 attempts. First different decision: retail sends both failures into one block that still has a PHI
// node for the file (r3 or the reloaded value). Here that block is empty, it is removed before dom1, and dom1 and
// dom2 thread the first failure past the test of the file. Tried: 36 forms of the scope of the file and of the
// failure test, which give a second copy of the release (540 to 572 bytes); 12 switched-off passes and limits
// on four forms, as a diagnosis only (none gives the shared block).
// Round 18, 4 attempts (181 compiles), none nearer. Without registers and in order 129 of 135 instructions agree.
// Diagnosis: with -fno-tree-dominator-opts the first 37 instructions are equal, registers included, -1 is set in a block
// that both failures share, and the limit serves as the end of the first copy, as in retail. The growth and the load of
// the file in the clean-up are then wrong (572 bytes), so it is not retail's flag. Likely cause: the jump threading of
// dom2 sends the first failure past the test of the file in the clean-up, because PRE has put the known null pointer
// into the PHI node there. Retail's source seems to hide that from dom2; how is open.
// No effect or farther: ten forms of the two failures, with iterators or pointers in the growth; the test of the file
// through a member pointer, a member function pointer (568 bytes), a bool or a plain pointer; a helper that returns -1;
// switching off PRE, VRP, FRE, copy propagation, copy renaming, sinking, DSE or CCP; limits on the threaded statements.
// Round 23, 6 attempts, source unchanged. Without registers 17 instructions differ: the ending, a second "mvn r9, #0", a copy of the
// limit, and "cmp r3, r8". Passes, from the dumps: copyprop1 moves -1 into the PHI node behind the block of the two failures, so that
// block is empty and is removed. dom1 then knows in the release test that the pointer is null and threads the first failure past it.
// - A switch on bool(file) in place of the first test hides the pointer, and two of five forms then keep one block for both failures. But the null
//   test in the copy for the reader comes back, which retail does not have (524 to 544 bytes).
//   So retail knows that the pointer is not null behind the test, but not that it is null in the failure.
// - In the release test, with four forms of the function: a switch on the bool or on the address, __builtin_expect, and the pointer
//   read through a cast give no change or 532 to 548 bytes. dom1 folds the first two, the third is gone before dom1.
// - 44 single switched-off optimisations, as a diagnosis only: none has fewer than 17 different instructions.
// Round 25, 6 attempts, source unchanged. The ten masked differences are the block of the two failures (six), a copy of `last`, and the
// operands of "cmp r3, r8; bcs".
// - A switch on the test of the reader: 544 bytes, 26 differences.
// - The creation of the reader and the adding to the vector as members, 25 forms: the same code as now, or farther. With a switch on
//   bool(file) in the first one the two failures share a block (536 bytes, 66 of 135 instructions equal), but the null test in the copy comes back.
// - A switch on `last != limit` in push_back_expanded in place of the hint: 604 and 608 bytes, because the same test in
//   insertAtEnd() then stays; with a member that only grows, 528 bytes and 20 differences.
// - `limit` as the place of insertion, in the call or in one of the copies: no change, or 528 and 532 bytes.
// - A switch on bool(file) with "case true" for the reader and "default" for the failure, seven forms: 540 to 616 bytes, 43 or more differences.
// Round 35 (worker w01), 3 attempts (4 builds), source unchanged. Each form had a reason from the passes first:
// - "if (file && (reader = new ...)) ... else index = -1": both tests lead to the failure directly. GCC makes a bool of the condition, which
//   stays (556 bytes).
// - Nested tests with one "return -1" at the end: the failure block has two predecessors and a PHI node for the memory, but
//   copyprop1 moves -1 out of it and the clean-up removes it all the same. dom1 then threads the null file to a return of its own (540
//   bytes, 22 differences).
// - "const bool opened = file;" with two uses ("if (opened)", "if (!opened || !reader)"): VRP follows the bool to the comparison, so the copy
//   has no null test, and dom1 knows only the bool, so it does not thread. This is the knowledge that retail shows. But vrp1 removes the
//   second use, forwprop3 then puts the comparison back into the test, and dom2 threads it. The bool also gives the test 50 instead of
//   85 percent, which changes the loops of the vector (528 bytes, 39 differences; 524 and 84 without the hint in push_back_expanded).
// So the source needs something that keeps the test on a bool from the profile pass to dom2 without a second use in the code.
// Round 39 (w16), 6 attempts (limit reached), new code for the two failures. In order and with registers 100 of 134 instructions agree
// (95 before), without registers 121 (129 before, where -1 was set twice). The size is now 544 bytes, 540 in retail.
// - Solved: retail's block for both failures. An empty block with two predecessors is merged by mergephi. But if both failures lead to a
//   second test whose result is known, VRP sends both past it and makes one copy of that block for them, after mergephi has run. The copy
//   has PHI nodes, so the clean-up keeps it, and dom1 and dom2 cannot thread the null file through it. So the source tests a result twice:
//   here a helper returns a status. Its name is inferred. No second test is left in the code.
// - Expanded late ("used", a stand-in) and with -1 as the failure, the helper gives the block the low weight (180) that puts it behind the
//   return, and the first 41 instructions get retail's registers. With a bool: weight 3339 or 1014, and the block stands in line. With two
//   early "return -1": 136 instructions. The tests "< 0", "== -1" and "!= 0", and 0, 1 or 2 as the success, give the same code.
// - Without effect: --param max-jump-thread-duplication-stmts from 3 to 15 (0 to 2 are farther), -fno-tree-copy-prop with four forms of the
//   returns (farther), the index in a small class (early SRA removes it).
// - Left, all in the growth of the vector: the copy of `last` (retail uses the limit as the end of the first copy), "moveq r3, #1" for the
//   new length, the operands of "cmp r3, r8; bcs", and the block that stores without growth. Retail puts that one in front of the failures,
//   so it has a higher weight there; the hint in push_back_expanded gives it 0. Without the hint: 132 instructions, 99 without registers.
// Round 40 (w16), 6 attempts (limit reached), all in the growth of the vector. Equal instructions in order, with and
// without registers: 104 and 129 of 134 (round 39: 100 and 121). Still 544 bytes.
// 1. Length: the size read anew for each use, as the calls of size() in the library do, gives "moveq r3, #1". Kept. The literal 0x3fffffff
//    gives it too (101, 126). size() as a call stays a call in the cold path (80, 115); nine other forms of the length are no better.
// 2. Position as an iterator, by reference, const, with .base(); "!(a == b)" in the loop: no change or farther.
// 3. construct() and the store: a placement new or a guarded store written out in push_back_expanded removes the copy of `last`, but
//    then `last` takes every use and the limit dies (132 instructions; 64, 118).
// 4. Ten members of the vector expanded late, alone and in 19 sets: no change or farther.
// 5. Full test. The store block must weigh more than 120, as the failures do. The hint gives it 1 percent, and the folded second test
//    in insertAtEnd() takes that away: 0. Without that test it weighs 450, but the failure block splits (89, 129). Without the hint or with
//    a late isFull() or a late member that stores: 41 to 58, the growth moves out of line.
// 6. Operands exchanged in the full test, the loop and the overflow test: the first is farther (58, 117), the others change nothing.
// Why the copy of `last` stays (dumps): vrp1 puts the limit in place of the position, as retail has it. dom2 knows that both are equal and
// turns every use back into `last`. In retail the end of the first copy is still the limit, while the test before the loop uses `last`.
// The copy of the D1 destructor here differs by one word; src/game/rendering/CCustomFileSystemDestructor.cpp matches it.
// The other functions here match and live in src/game; they are kept so the file compiles.
//
// The file system of the engine with two additions: archives that are read
// through CCustomPakReader, and a list of folders that are searched when a
// file name alone was not found. The class views are partial and members
// without a name in the binary are named after their use.
//
// Round 41 (w16), addCustomPakArchive, still open; the code was that of round 40. 4 attempts:
// 1. -fno-tree-dominator-opts keeps both names of the vector's end, but gives 143 instructions (retail 134).
//    --param max-fields-for-field-sensitive=0 changes nothing (135). Neither turns `cmp r8, r3` or moves the store block.
//    The position is the loaded member, not a name of PRE. In the pre dump both names carry the no-tbaa mark, so it does not part them.
// 2. copy_backward() as a function in the first half of insertAtEnd(): the same code.
// 3. _M_allocate() as a function of its own: the same code.
// 4. Calls of the allocator through the vector's own base object, as libstdc++ does, in 32 combinations. Only construct() of the new
//    element counts: with it the first copy's loop takes its end from the limit, as in retail, but the value that goes around the loop
//    is still `last`, and the registers get worse (137 instructions, 67 equal instead of 104). Round 42 uses it.
// Why dom2 keeps both names (dumps of the matched PlayerCustoms::SetBonus): dom2 records `limit = last` for the growing path on a stack
// with one marker per dominator level. Threading over the only edge of a block, or over the false edge of its test, into a block with
// several predecessors and a test removes one marker, and leaving the block removes another. So the record of an outer level is lost
// early, and later blocks keep the limit. In SetBonus it is lost after the code behind the first copy, just before that loop's header.
// The draft was one level short: the temporary Alloc() in front of construct() left an empty block of its own in the dominator tree.
// Retail needs more: the record must be lost before the test in front of the first copy, because the value around the loop is the limit.
// Next: one more threaded block between the test for room and that copy, or one level less (the end of Position(first) is such a block).
//
// Round 42 (w16), addCustomPakArchive, still open. Solved: both names of the vector's end stay (`cmp r7, r0`, loop end and the value
// around the loop from the limit, no copy of `last`); 122 of 134 instructions equal, 135 in all. What did it, together (round 43 went back on the second):
// - the allocator is the vector's base object and is called through it, so no temporary Alloc() leaves a block;
// - the position is an iterator with a written copy constructor that begin() returns (w05's form in DestructibleInfo::BackupGeometry).
// An inlined constructor ends in a label of its own, because constructors return `this` on ARM. GCC never merges the block behind it.
// Such a block behind grownCount() kept the jumps apart and was one dominator level. Without it vrp1 threads the overflow edge, and the
// clip and the allocation are two threaded blocks. Each removes one marker too many, so dom2 forgets `limit = last` before the copy.
// Open: 1. vrp1 also threads the edge `length > max_size()`, so the clip becomes branches, where retail has a minimum (`movcs`). Retail
// multiplies before its test for 0, so the overflow edge was still whole at PRE, but the record was lost before the copy's test.
// Calculated: that needs a jump threaded in vrp2 (dominators are then made anew and the block for length 0 comes first).
// 2. The operands of `cmp r3, r8`. 3. The store block stands behind the failure block, in retail before it.
// 6 attempts, and 2 for the iterator:
// 1. The size read once: length 0 is threaded too early and PRE folds it (`moveq r9, #4`), 137 instructions.
// 2. 9 places and forms of `before`: position - first gives the same code as the iterator; behind the allocation 136 to 139.
// 3. 14 forms of the length check on two bases. `if (grown < size) grown = max; return minOf(grown, max);` has 124 equal, but the clip
//    is still a branch. A minimum from a constant gives `movcs` and the calculated blocks, but the product comes behind the test (136).
// 4. -fno-tree-copy-prop: with the old position 133 instructions, both names kept, but `add r5, r0, r2` is missing. With the new 134.
// 5. 12 forms of maxOf(): by reference the same code, by value 133 instructions, 60 to 64 equal.
// 6. _M_allocate() and _M_check_len(count) as functions: the same code. With calls of size() 146 to 148: GCC then calls it.
//
// Round 43 (w16), addCustomPakArchive, still open, now 540 bytes as in retail. 97 of 134 instructions equal in order with registers,
// 129 without. Round 42's code had 122 and 123, but one instruction too many; it differs only in the two points of "Solved".
// Solved: the clip (`movcs`). The length check stands in the growing path and assigns to the count, and the position is the class without
// the written copy constructor. The block that its constructor leaves behind the count keeps vrp1 from threading `length > max_size()`, and
// phiopt makes the minimum. No copy of `last` either: the loop's end is the limit. But the value around the loop is not the limit yet.
// Open: 1. The operands of `cmp r3, r8`. 2. The store block stands behind the failures. 3. The registers of `last` and the limit are
// exchanged, and two comparisons (`cmp r7, r0`, `cmp r5, r1`) have turned operands.
// Clip, 2 attempts: --param max-jump-thread-duplication-stmts from 1 to 8 on round 42's code is no cure: 1 and 2 stop every threading (134
// instructions, 65 equal), 3 and 4 give 136, 5 to 8 give 133 and lose dom2's threading of length 0. Five forms of the check in place, with
// _M_allocate() by value and by reference, on two bases: the one in the code is the best; value or reference is the same code.
// Store, 3 attempts. The hint gives 0.04 percent, so the block weighs 2 and the failures 120 and 60. bb-reorder prefers a block that the
// end of a trace leads to, but the first trace runs on into the growth, because it looks at the weight of the edge (8099).
// - 17 forms of the full test, with and without the second test and the hint: 132 to 137 instructions, 47 to 95 equal.
// - 9 ways to hand over the position: the same code or farther. Without the parameter the growth weighs 900 in place of 6000; no effect.
// - 8 forms of the failure test: none leaves a jump for vrp2.
// Operands, 2 attempts: 11 forms of the overflow test (two returns, size read by a function, turned) and 22 forms of the sum and maxOf():
// the same code or farther. GCC puts the older name first, and dom2 replaces the newly read size by the first one.
// Round 44 (w16), one calculation with one probe, code unchanged. The hint is ours, not the library's. With the plain test, on the form
// where the growth weighs 900, the store block weighs 6205, the growth 164, the failures 145 and 73 and the clip 82. The growth then moves
// out of line: 134 instructions, 56 equal. The other side of the hint is the same test, so this is no way either.

// Round 48 (w06), addCustomPakArchive, still open, 540 bytes, 13 words (43 before). All registers and operands are right.
// Left: the block that stores without growth stands behind the failures, in retail before them; the 13 words are that block,
// its branches and the one for the failures. Ten single builds in all, no search. Steps:
// - The library vector of LibraryContainers.h in place of the one written for this file, with copy_backward() as one memmove
//   (as in PlayerCustoms::SetBonus): the operands in the growth are right, but size() stays a call, since its block is too
//   rare (604 bytes).
// - vector::insert at the end: 600 bytes. The hint in push_back: 624 bytes. The size read from the members: 552. Without the
//   first half of _M_insert_aux: 540 bytes, 44 words without branches. The hint in both tests: 588. The place calculated in
//   front of the length: 544, clip as branches.
// - Why: GCC expands size() late only if its call runs at least 0.1 times for each run of the function. If the call stands
//   in the first block of the growth, that block gets 6.7 percent, otherwise 15. The latter gives 0.11. A temporary
//   allocator in max_size() ends the first block, because its constructor leaves a label, and `count = 1` stays in front of
//   it. size() is then expanded after the length has its name, which gives `cmp r3, r8`. The iterator of begin() behind the
//   length keeps the clip a minimum.
// - Next, calculated and not built: the store block weighs 2, the failures 120. bb-reorder takes a block first, whatever it
//   weighs, if its predecessor ends a trace. The first trace ends at the test for room if both edges weigh less than 4114.
//   At 50 percent each has 4053, and the longer trace, the growth, is joined. So try a member that returns `finish != end of
//   storage` as a bool, in push_back() and in _M_insert_aux(), without the hint: 0.73 * 0.5 * 0.29 = 0.106, so size() would
//   still be expanded.
// Round 49 (w06), the order of the two blocks, still open, code unchanged. Three single builds, the rest is calculation. The
// step named as next in round 48 is wrong: GCC folds such a bool back into the comparison before it estimates, and the 0.29
// in it does not belong to the library's code.
// - tracesim.py repeats the dump exactly. The store comes in front of the failures, with the growth in line, if its share of
//   the test for room lies between 1.5 and 50.7 percent. The hint gives 0.04. With the hint, both failure blocks would have
//   to weigh 2 or less; they weigh 60 and 120.
// - size() is expanded in the growth only if (share of success) * (share of growth) * (share in _M_insert_aux) is at least
//   0.1. With 0.73 and 0.15 the store may have at most 8.7 percent, and 33 even if the reader always succeeded. So 50
//   percent is no answer here.
// - The library compares two pointers, which gives the store 85 percent. Read through _Vector_impl or a reference they stay
//   pointers.
// - `end() != iterator(end of storage)`: folded to the pointers early, 85 percent as calculated (600 bytes).
// - `size() != capacity()`: 72 percent, and both subtractions stay in the code, with the start loaded first. Retail has
//   neither (692 bytes).
// - createReader() without "used": 540 bytes, same order of blocks, but r6, r7 and r8 change places (39 words without
//   branches, 10 with "used").
// - Each failure has 0.7 percent: a pointer test (15) and the return of -1 (4). No call that does not return and no early
//   return is in it.
// Round 50 (w06), the order of the two blocks, still open, code unchanged. Five single builds (words without branches, 10 in
// the code here).
// - insert(end(), reader) as in the library, without the hint: 600 bytes, the store stands in line. The second test is
//   folded in fre, after the estimate. That does not help: the test for room keeps its own 85 percent for the store, and
//   bb-reorder looks at that edge. The 50 percent of the joined condition belong to a later block. The growth gets 547 of
//   10000, too rare for size().
// - insert() with the hint on the test for room and _M_insert_aux() declared `extern template`: a call, since the function
//   is not inline (280 bytes). Inline as well: expanded late, and size() then counts from the start of _M_insert_aux(), so
//   15 percent are enough. 544 bytes, 97 words: the loops weigh 3209 in place of 9100 and the registers move. The store
//   still weighs 3, because GCC merges its block into the light one in front of it.
// - The ends compared as iterators with operator!= declared `extern template`: still expanded early, 85 percent (532 bytes,
//   101 words).
// - Diagnosis only, no library has it: a bool member with two returns for both tests. Expanded early too; its inner test
//   keeps the 85 percent (556 bytes, 99 words). The growth weighs 900 as calculated.
// - _M_fill_insert() and _M_range_insert() cannot be the source: they compare the free room with the count, retail the two
//   ends, and their store is a loop.
// Round 56 (w13), the order of the two blocks, still open, code unchanged. Four attempts.
// - What GCC 4.4.3 gives the store in the test for room (pointers compared, test file, profile dump): pointers alone 85 percent,
//   78 with the early return, 60 with a call in the store as well, 39 if the store returns null, 19 if it returns -1; integers
//   in place of pointers 72. Only three predictors replace the 85 and are not mixed with it: a call that does not return and a
//   cold call (both 0.0), and the exit of a loop (9 percent, divided by the number of exits, here 4.5). So of the predictors
//   tested, only the loop exit gives the share of 1.5 to 8.7 percent.
// - Diagnosis, not retail's source: push_back() in a loop that runs once (`do { if (room) { store; break; } grow; } while (!value);`)
//   gives the store 3 percent. The growth then stands in line and the store directly in front of the failures, as in retail. This
//   confirms the calculated share. The rest gets worse (528 bytes, the clip stands in line), and nothing in retail shows a loop.
// - insert(end(), 1, reader), that is _M_fill_insert(): 540 bytes, 98 words. The loops with a count of one do vanish, but the
//   test for room stays a shift of the free bytes (`lsrs`), and the store stands in line.
// - A switch in place of the hint, four forms, each with the library's _M_insert_aux(), with the same switch in it, and without
//   its first half: 532 to 676 bytes. In the form read, 50 percent puts the store in line in front of the join, so the upper end of
//   50.7 percent from round 49 does not hold in a real build.
// - The hint without the first half of _M_insert_aux(): 540 bytes, 50 words; the registers of the growth move.
// - Calculated, not built: another user of push_back(), _M_insert_aux() or size() changes when they are expanded, but not the
//   share of the test for room, so the queue cannot give this order.
// The functions of this class that match are no longer repeated here; they live in src/game.

// Round 36 (w12), the order of the two blocks, still open, code unchanged. Six attempts (36 + 18 + 26 + 18 + 22 + 15 builds).
// - Of retail's other functions found with a push_back() in line, those with the growth directly behind the test for room have the store in
//   front of it, mostly in loops. None found has it far behind, as here. StateMachine::_pushState (matched) uses the plain library member.
// - New: --param hot-bb-frequency-fraction=10000 lets GCC expand size() although it runs only 0.02 times for each call. With
//   it the library's own push_back(), without the hint, gives 540 bytes and 134 instructions as in retail, 84 equal in order with registers
//   and 113 without (the hint: 131). So the limit of 0.1 from rounds 48 and 49 no longer rules out a form. 2000 is not enough.
// - Without the hint the store always stands in line, at 85 percent and also at 70 (diagnosis: a call of size() without a use in the store).
//   The early return, the turned test and push_back() expanded late change nothing essential (540 or 544 bytes).
// - A late helper with "used" for the test (bool or int): 648 bytes, since the same test in _M_insert_aux() then stays. The same
//   reason gives 612 to 640 bytes for five forms of a switch, the difference of the pointers against 0, and "<".
// - The pointers cast to int are folded back into the pointers before the estimate.
// - size() != capacity() with the parameter: 624 bytes.
// - Twelve switched-off passes as a diagnosis, among them the block order and the estimate itself: none gives retail's order.
// - Each older fitted form taken out alone, with the parameter at 10000 (always 540 bytes, same 131 without registers): the
//   hint excepted, max_size() leaves 113 equal with registers, copy_backward() 123, "used" on createReader() 113. All are still needed.

// Round 37 (w12), the weights of the failures, still open, code unchanged. Two of six attempts (4 diagnosis builds, one search of 37 forms).
// - Weights in the last round of bb-reorder, where all three blocks are placed by weight: store 2, first failure (`mov r0, r3`) 60,
//   shared block (`mvn r9, #0`) 120, entry 8226. The store comes first only if it weighs more than the shared block.
// - The hint gives the store 0.04 percent, not 1. At the entry weight of 8226 that is 2 to 4. Each failure has 0.7 percent: the pointer
//   test (15) combined with the negative return (4). The shared block holds both failures, so it weighs at least the sum.
// - Diagnosis, over the limit of hints: both failures hinted as well gives 6 for their block against 2 for the store. It still comes first, and
//   the two failure blocks become one (540 bytes, 128 instructions equal). The reader's test alone hinted: the code of the draft. So hints
//   on both sides are no match either, and with this hint on the store no colder failure can help.
// - Search, all with the hint on the store: createReader() in five forms (nested, early return, result variable, `&&`, compared with 0)
//   with six forms of the caller (`< 0`, `== -1`, `>= 0`, `== 0`, an index that starts with -1, the index as the status), and
//   seven forms without the helper, with the conversion to bool and with `!`. The lightest shared block is the 120 of the draft; the early return and the
//   result variable give 159 for one block. `&&` and a reader that starts with 0 give each failure 15 percent and a conditional
//   `mvneq r9, #0` in place of the shared block (548 and 536 bytes).
// - -fno-reorder-blocks: the store stands in line in front of the growth, the failures at the end. -fno-guess-branch-probability: both stand
//   in line at their tests. So the source order does not give retail's layout.

#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

extern "C" {
char *strcpy(char *destination, const char *source);
char *strstr(const char *text, const char *pattern);
char *strrchr(const char *text, int character);
size_t strlen(const char *text);
}

void *CustomAlloc(size_t size, const char *file, int line, int hint);
void GlitchFree(void *memory);

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}
void *operator new(size_t size, int hint, int unknown, const char *file, int line);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
}

void *GlitchAlloc(size_t size, glitch::memory::E_MEMORY_HINT hint);

namespace glitch {
class IReferenceCountedBase;
class IReferenceCounted;
void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
void intrusive_ptr_release(const IReferenceCounted *object);

class IReferenceCountedBase {
public:
    mutable int references;
};

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    IReferenceCountedBase counter;
};

inline void addReference(const IReferenceCounted *object)
{
    __sync_add_and_fetch(&object->counter.references, 1);
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    SAllocator() {}
    SAllocator(const SAllocator &) {}
    ~SAllocator() {}

    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t)
    {
        if (memory)
            GlitchFree(memory);
    }
    void construct(T *place, const T &value) { ::new (place) T(value); }
};
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : object(0) {}
    intrusive_ptr(T *pointer) : object(pointer)
    {
        if (object)
            glitch::intrusive_ptr_add_ref(&object->counter);
    }
    intrusive_ptr(const intrusive_ptr &other) : object(other.object)
    {
        if (object)
            glitch::addReference(object);
    }
    ~intrusive_ptr()
    {
        if (object)
            intrusive_ptr_release(object);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other.object).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *const pointer = object;
        object = other.object;
        other.object = pointer;
    }
    T *get() const { return object; }
    bool operator!() const { return object == 0; }
    operator bool() const { return object != 0; }

private:
    T *object;
};
}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > GlitchString;

namespace glf {
class Fs;

namespace ios {
enum openflag {
    READ = 1,
    WRITE = 2,
    APPEND = 4,
    BINARY = 2048
};
inline openflag operator|(openflag a, openflag b) { return openflag(int(a) | int(b)); }
}

class Stream {
public:
    virtual ~Stream();
    bool IsOpened() const;
};

class FileStream : public Stream {
public:
    FileStream(const char *name, ios::openflag flags);

private:
    unsigned char unknown_04[1392 - 4];
};

class ReadWriteMutexLock {
public:
    int writeLock(unsigned int unknown);
    void writeUnlock();
};

int Stricmp(const char *left, const char *right);
int NormalizePath(char *destination, unsigned int size, const char *path);
}

namespace glitch {
namespace io {
class IReadFile : public IReferenceCounted {
};
class IWriteFile;

class CGlfFileSystem : public IReferenceCounted {
public:
    CGlfFileSystem(glf::Fs &fs);
    virtual ~CGlfFileSystem();
    virtual boost::intrusive_ptr<IReadFile> createAndOpenFile(const char *name);
    virtual void createMemoryReadFile(void *memory, int size, const char *name, bool deleteMemory);
    virtual void createAndWriteFile(const char *name, bool append, bool unknown);
    virtual void createAndWriteTempFile();
    virtual int addZipFileArchive(const char *name, bool ignoreCase, bool ignorePaths, unsigned int unknown);
    virtual int addFolderFileArchive(const char *name, bool ignoreCase, bool ignorePaths);
    virtual int addPakFileArchive(const char *name, bool ignoreCase, bool ignorePaths);
    virtual int addObfuscationFileMap(const char *name, unsigned char key, const GlitchString &path);
    virtual bool removeFileArchive(const char *name);
    virtual const char *getWorkingDirectory() const;
    virtual bool changeWorkingDirectoryTo(const char *name);
    virtual GlitchString getAbsolutePath(const GlitchString &name) const;
    virtual GlitchString getFileDir(const GlitchString &name) const;
    virtual GlitchString getFileBasename(const GlitchString &name, bool keepExtension) const;
    virtual void createFileList() const;
    virtual bool existFile(const char *name) const;
    virtual bool existFile(const GlitchString &name) const;
    virtual void createXMLReader(const char *name);
    virtual void createXMLReader(const boost::intrusive_ptr<IReadFile> &file);
    virtual void createXMLReaderUTF8(const char *name);
    virtual void createXMLReaderUTF8(const boost::intrusive_ptr<IReadFile> &file);
    virtual void createXMLWriter(const char *name);
    virtual void createXMLWriter(const boost::intrusive_ptr<IWriteFile> &file);
    virtual void createEmptyAttributes(void *driver);
    virtual void clear();
    virtual void releaseUnusedPoolHandles();
    virtual void releaseUnusedPoolHandles(const char *name);

    static glf::ReadWriteMutexLock RWLock;

private:
    unsigned char unknown_08[48 - 8];
};
}
}

class CCustomPakReader : public glitch::IReferenceCounted {
public:
    CCustomPakReader(boost::intrusive_ptr<glitch::io::IReadFile> file, bool ignoreCase, bool ignorePaths);

private:
    unsigned char unknown_08[48 - 8];
};

// The library moves plain data as one block.
namespace std {
template <>
inline CCustomPakReader **copy_backward(CCustomPakReader **first, CCustomPakReader **last, CCustomPakReader **result)
{
    const int count = last - first;
    __builtin_memmove(result - count, first, sizeof(CCustomPakReader *) * count);
    return result - count;
}
}

typedef std::vector<CCustomPakReader *, glitch::core::SAllocator<CCustomPakReader *, glitch::memory::EMH_DEFAULT> > ArchiveList;

namespace std {
// The library asks a copy of the allocator. The copy leaves no code, but it ends a block, see round 48.
template <>
inline size_t ArchiveList::max_size() const
{
    return glitch::core::SAllocator<CCustomPakReader *, glitch::memory::EMH_DEFAULT>(this->_M_get_Tp_allocator()).max_size();
}

template <>
inline void ArchiveList::push_back(CCustomPakReader *const &value)
{
    // The __builtin_expect is a hint: retail has the growth in line and the store at the end.
    if (__builtin_expect(this->_M_impl._M_finish != this->_M_impl._M_end_of_storage, false)) {
        this->_M_impl.construct(this->_M_impl._M_finish, value);
        ++this->_M_impl._M_finish;
    } else {
        _M_insert_aux(end(), value);
    }
}
}

class CCustomFileSystem : public glitch::io::CGlfFileSystem {
public:
    CCustomFileSystem(glf::Fs &fs);
    virtual ~CCustomFileSystem();
    virtual boost::intrusive_ptr<glitch::io::IReadFile> createAndOpenFile(const char *name);
    virtual int addFolderFileArchive(const char *name, bool ignoreCase, bool ignorePaths);
    virtual GlitchString getAbsolutePath(const GlitchString &name) const;
    virtual boost::intrusive_ptr<glitch::io::IReadFile> CreateAndOpenFile(const char *name);
    virtual int addCustomPakArchive(const char *name, bool ignoreCase, bool ignorePaths);
    __attribute__((used)) static int createReader(const boost::intrusive_ptr<glitch::io::IReadFile> &file, bool ignoreCase, bool ignorePaths, CCustomPakReader *&reader);

    static glf::Stream *openFile(const char *name, const char *mode);

private:
    ArchiveList archives;                       // 0x30
    std::vector<GlitchString> folders;  // 0x3c
};

extern const char *gPackFilenames[];

// Creates the reader of an archive. Returns 0, or -1 when the file does not open. The function and its name are inferred: retail has only
// its code, expanded. "used" is a stand-in, see round 39.
inline int CCustomFileSystem::createReader(const boost::intrusive_ptr<glitch::io::IReadFile> &file, bool ignoreCase, bool ignorePaths, CCustomPakReader *&reader)
{
    if (file) {
        reader = new (0, 0, "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CCustomFileSystem.cpp",
                      182) CCustomPakReader(file, ignoreCase, ignorePaths);
        if (reader)
            return 0;
    }
    return -1;
}

// Returns the index of the new archive, or -1 when the file does not open.
int CCustomFileSystem::addCustomPakArchive(const char *name, bool ignoreCase, bool ignorePaths)
{
    boost::intrusive_ptr<glitch::io::IReadFile> file = createAndOpenFile(name);
    CCustomPakReader *reader;
    if (createReader(file, ignoreCase, ignorePaths, reader) < 0)
        return -1;
    archives.push_back(reader);
    return archives.size() - 1;
}
