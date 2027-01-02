// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Text of a menu movie by pack name and string name.
// Not matching: 948 bytes, retail 972, 194 of 243 instructions in order since round 32 (w16; before that 908 bytes, 183). The file now has
// its own short declarations of the string, whose calls follow the library's headers. The notes up to round 31 that speak of 908 bytes
// and of LibraryContainers.h belong to the earlier form. What is left are the four copies named in round 19.
// Retail keeps a second copy of the string header address for the
// comparison with the shared empty string (mov r1, r3 at +0x108 and mov r1, r2 at +0x214), so it tests
// an empty string again in the second begin(); here GCC skips those tests (+0x378 to +0x3bc).
// With __builtin_expect(_M_rep() == &_S_empty_rep(), false) in _M_leak_hard() of LibraryContainers.h the size is
// 948 bytes and the tests are there, but the second copy of the address is not. The shared header is unchanged.
// Tried with it: named pointers in _M_leak() and _M_leak_hard(), other forms of the comparison and of end(), allocators
// without declared constructors, and single optimization flags.
// Round 11, three attempts: compiled against the string and algorithm headers of libstdc++ 4.4.3 (in scratch files), with
// _M_mutate(), _S_construct() and _M_dispose() only declared, the size is 948 bytes too, again without the second copy of
// the address. A helper with the string by reference or by pointer, named iterators, and other casts of tolower
// do not change that code; a written loop gives 980 bytes, and nine single optimization flags do not match either.
// _M_leak_hard() defined outside the class changes nothing.
// Round 18, six attempts. Retail has two names for the header address where the paths of the empty string join, and it
// keeps the test because the first path arrives with a known value. 1: _M_leak_hard() and end() expanded late give retail's
// 972 bytes, but another structure (197 instructions differ, 63 in the code below). 2: seven smaller helpers expanded late
// too, no change. 3: the original headers with late instances, 1,020 bytes with the release expanded. 4 to 6: the comparison
// with pointers of another type, as an integer or on the text, and the header address computed first (956 to 980 bytes):
// GCC then does keep a second name, but of the text pointer. Nearest is the comparison with __builtin_expect as above, 948
// bytes, 58 instructions.
// Round 19. Difference of the 948-byte form (the hint in _M_leak_hard()) to retail, 24 bytes: for each of the two strings retail
// has the copies "mov r1, r3" (+0x108; +0x214 with r2) on the path of the changed string and "mov r1, r8" (+0x3a8; r5 at
// +0x38c) on that of the empty one, and compares r1, not r3, with the empty string. The other differences are the order of the
// four small blocks at the end (+0x378 to +0x3bc) and one branch in them.
// Six attempts, none better. The hint is only a probability: it makes the path of the empty string so cold that PRE creates
// no PHI nodes for it. In retail that path skips the test of the reference count, but not the comparison, once for each string
// at the first join; our forms skip neither there (with the hint) or both (without it, with PHI nodes, by vrp2 and then dom2).
// dom2 fails at the first join because it replaces the header by the empty string before it looks up the count.
// 1: the empty string expected, as in _M_dispose(), 940 bytes, loops placed first. 2: ten orders of the comparison, no change.
// 3: ten other types; through _Rep_base dom1 does skip the count, but a second text pointer appears, 964 bytes.
// 4 and 5: single flags (no vrp, gcse, pre, copy-prop, ccp, dominator-opts, fre, ch, ter, dse, sink, sra, copyrename), 904 to
// 1,020 bytes; without early inlining 972 bytes, but the loops stand elsewhere. 6: _Rep_base in _M_leak() and for the count
// too, 908 to 988 bytes; 972 with other instructions.
// Round 26, five attempts, none better. The 16 missing instructions are no call and no release: for each string the copies
// named in round 19 and a block of their own for the empty string. Of retail's game code only two functions of
// glitch::gui::CGUITTFont have the same copy. 1: --param max-inline-insns-single from 1 to 8 (284 to 456 bytes; this GCC has no
// parameter for the early inliner). 2: -fno-tree-vrp or -fno-tree-dominator-opts with each of 12 other flags (884 to 1,004
// bytes). 3: members of the string expanded late, now together with the hint: the same code as the hint alone, or 900 to 932
// bytes. 4: _M_leak() and _M_leak_hard() with returns, nested or with else, and with three estimates of the comparison: the same
// code for each estimate; with the reference count tested first 972 bytes, but other instructions. 5: forms of the loop in
// transform() and a helper for both strings, late or not: the same code, or 904 bytes.

// Round 31 (w16), more than six attempts, code unchanged. Retail's calls are all there; the assignment of a text does not occur here.
// Base: the original headers (scratch only), _M_mutate(), _S_construct() and _M_dispose() only declared, 932 bytes, 189 of 243
// instructions in order (this draft has 183). Registers, loops and calls are as in retail.
// - toString() expanded late (used) puts the two blocks with strlen() in retail's order: 193.
// - With that and the hint of round 19: 940 bytes, 194, and the third comparison of each string has retail's order of operands.
// - With -fno-cse-follow-jumps, as a test only, 956 bytes: the empty string then reaches the second comparison, as in retail. What is
//   left are the four copies of round 19, 16 bytes. So retail holds the header of the second comparison in a register of its own,
//   which keeps cse from skipping that comparison. Here copyrename and the way out of SSA join it with the header of the first one.
// Without effect on that: 18 small string and iterator members late, helpers for the lower case by reference, pointer or iterators,
// the comparison as void, const, by a member or with the sides exchanged (as a number, char or base 956 bytes, other instructions).

// Round 32, six attempts (w16). Found in the dumps, as a test with the original headers:
// - Retail's path of the empty string enters behind the test of the count and in front of the next comparison. dom2 does that alone
//   only without vrp2 (-fno-tree-vrp as a test). Otherwise vrp2 passes the count and then dom2 also the comparison.
// - After that two PHI nodes hold the same header, and copyrename4 joins them, because both are temporaries of PRE of the same type.
// - Forms tried: 1. the count read through _Rep_base in eight ways, with and without the hint (932 to 980 bytes). 2. and 3. the comparison
//   as _Rep_base, a number or char, also without vrp (932 to 964). 4. the empty header named first, or both tests in _M_leak() (932 to
//   944). 5. and 6. the address of the header calculated through a pointer of another type, for the count or the comparison (932 to 1,004).
//   That gives two registers, and 972 bytes in three forms, but the text pointer moves too: 165 instructions at most.

// Round 33, three attempts (w16), none better, code unchanged. What retail does with the empty string, read from its code:
// - First comparison equal (+0xd0): +0x3a4 copies the address of the empty header to r3 and r1 and enters at +0x118, behind the load and
//   the test of the second count. The second comparison tests r1 and is equal again (+0x11c).
// - From there +0x394 loads the length, copies the text pointer and enters at +0x168, behind the third count. That comparison tests r3. The
//   second string does the same with r2 and r1 (+0x388, +0x3b0). So each path skips a count and never a comparison.
// - The text pointer is loaded again only on the path that changed the string, and no value is chosen from two strings. A header that is
//   read anew on the empty path, or that comes from a choice of two strings, is therefore excluded.
// - The third comparison can stay if GCC does not know that r3 and r1 are equal. So r1 is probably a name of its own before dom2.
// Tried (bytes without the constants at the end; this form has 940): 1. the count, the comparison or both as a switch (900 to 940 bytes, at
// most 180 instructions in order). 2. --param max-jump-thread-duplication-stmts from 0 to 5 (900 to 932, at most 158). 3. the header in a
// named constant for the count and the comparison, also without vrp or copyrename (same code, or at most 182).

// Round 37 (w16), four attempts (limit reached), no gain; only toString() is now textOrNull(), because retail's ASValue::toString() is
// another function (196 bytes). "Instructions" counts changed lines of the diff without branches; this form has 93.
// 1. The library copies that this file emits, compared with retail's (build/shared/lib.py): retail's constructor expands _S_construct(),
//    which is only declared here. No other difference found.
// 2. Helpers that return through a conditional expression, for the count and the empty string (9 forms): folded, 908 or 948 bytes.
// 3. _M_leak_hard() with the header as a parameter, early or late, with and without the hint (9 forms): 908 to 948 bytes, at best 93. With
//    the base type 972 bytes, but 175 instructions. A late test that takes the header by value: 908 bytes, 99.
// 4. That test with other parameter types (7 forms): base type or number 964 bytes, 179; with the hint 948 bytes, 103.

// Round 38 (w16), six attempts (limit reached), code unchanged. Numbers as in round 37: bytes, changed lines without branches.
// 1. The constructor's path written out down to _S_create(), the layers from NativeGetSkillBonus: 1,396 bytes, everything is expanded.
// 2. In retail _S_construct() (2), _M_mutate() (6) and _M_dispose() (2) are calls here; only the constructor and the leak path are
//    expanded. --param max-inline-insns-single from 20 to 80 keeps _S_construct() a call. _M_dispose() is then still expanded (1,020
//    bytes); only declared, the code is that of this draft: 908 bytes, 103, and 948, 93 with the hint. So the bodies decide nothing.
// 3. Single passes off on that base (12 sets, with and without the hint): none better. What is left, by kind: the jumps of the empty
//    string (behind the count, in front of the comparison), the second register for the header, the registers of the second string.
//    Retail's "beq" after "cmp r2, #0" shows that vrp ran ("ble" without it), so -fno-tree-vrp is no answer.
// 4. The comparison in 11 other types, with and without the hint (908 to 1,012 bytes). As a number, with the hint, 980 bytes, 189: a second
//    register appears and the second join skips only the count, but the first skips both tests and the text pointer splits.
// 5. --param max-jump-thread-duplication-stmts from 1 to 12. With the hint and 7: 948 bytes, 117, but only 155 changed lines in all (169
//    here): the second join is entered as in retail, the first is entered in front of the count.
// 6. The count read through _Rep_base with that limit from 4 to 15: 940 to 1,012 bytes, at best 147.

// Round 42 (w03), six attempts (limit reached), code unchanged. "Equal" is the number of instructions in order, counted by difflib; this
// draft has 198 by that count. No form changed it for the better.
// 1. The string class of NativeGetSkillBonus.cpp, tests with two returns, no hint: 908 bytes, 187. 2. The same with _M_leak_hard() late:
//    916 bytes, 177. None of the three open points changes.
// 3. 48 forms: the count read directly, through _Rep_base or by a member of _Rep_base; the comparison as _Rep or _Rep_base; with and
//    without the hint, a late _M_leak_hard() and two returns: 908 to 988 bytes, at best 198. Where the count is read makes no difference
//    at all. With two returns the hint has no effect unless _M_leak_hard() is late too.
// 4. The empty header named in _M_leak(), in _M_leak_hard() or as an argument, in four types (48 forms, some of them like round 32):
//    908 to 996 bytes, at best 198.
// 5. Small members of the string late, alone and in groups (41 forms): at best 198. 6. begin(), end(), _M_leak() and _M_leak_hard() late in
//    all groups with begin() or end() (48 forms): at best 198.
// Read in the dumps of the form with the hint: in dom2 the first comparison is "header == empty" and the second "empty == header". The
// name with the lower number stands first, and the empty address has one name for the whole string, made after the first header. At the
// second join the path of the empty string enters as in retail, behind the count and in front of the comparison. At the first join it
// enters in front of the count. This fits round 19: on that path the header is replaced by the empty address, whose count is not known.
// With the empty address named before the first header both comparisons read "empty == header", but then the first path passes the second
// comparison too (960 bytes, 124). Not found: a form where the empty address is the older name, but is not yet known in dom1.

// Round 37 of w05, six attempts (limit reached), code changed: 948 bytes as before, but without the hint. Without registers and branch targets
// the code is now retail's up to +0x388, with the second copy of the header address at +0x108 and +0x214. Before, 17 words differed
// without registers, now 16; the words that are equal with registers are as many as before (173, before 174).
// NativeGetMissionInfo.cpp and NativeGetProgressInfo.cpp have no begin(), end() or _M_leak(), so their string layers do not help here. The
// matched files with _M_leak() (TrainManagerInit.cpp, TrackingLogEntry.cpp) have the text that this draft had.
// 1. Each use of the header through a second type, in all combinations (48 forms): none better.
// 2. Diagnosis with flags (20 sets): without vrp and copyrename together the copy for the comparison is still missing.
// 3. _M_leak() and _M_leak_hard() return the header, as _Rep *, const void * or _Rep_base * (48 forms). As _Rep_base * and with the length
//    read from it the second copy appears, without a hint. As const void * the code is that of _Rep *.
// 4. to 6. On that form: 6 comparisons with 3 other uses, 5 forms of the test with 3 estimates, 25 pairs of result types (48, 30, 50
//    forms). Setting the count through _Rep_base gives the registers below; nothing closes the rest.
// Left: a. retail compares the copy (r1) and reads the count through the original (r3), here it is the other way round; b. the third
// comparison is "cmp r3, r8" in retail and "cmp r8, r3" here; c. the path of the empty string passes both later comparisons here, where
// retail enters in front of each of them (+0x388 to +0x3bc, 8 instructions).

// Round 38 of w05, four attempts (limit reached), code unchanged. Sizes here are without the constants at the end; this form has 940.
// 1. The count read or set through _Rep or _Rep_base, with three results of _M_leak_hard(), all with the hint of round 19 (48 forms): 932 to
//    980 bytes. With "return _M_rep()" at the end of _M_leak() and the hint, 956 bytes: the second join of each string is then entered as
//    in retail, behind the count and in front of the comparison, and its block has retail's instructions in another order. The first join
//    is still entered in front of the count, and "mov r1, r3" stands at the third comparison, not at the second. 154 words equal, 19
//    differ without registers (here 173 and 16), so it is not the code below.
// 2. On that form the comparison in four types, both orders, with a named header, with and without the hint (32 forms): order and name
//    change nothing. Without the hint the empty string passes both comparisons (908 bytes); as _Rep_base or a number 964 to 980.
// 3. On that form begin() and end() with the text or the length from the returned header (48 forms, half with the hint): 900 to 1,028 bytes.
// 4. Without a hint, _M_leak_hard() with the header as a parameter of three types (48 forms): 908, 940 (this code) or 964 bytes.

// Round 55 (w11), three attempts, 21 builds and 7 of known forms as a base, code unchanged. The eight instructions of the empty string are no
// constructor: they are the two joins of the equal comparison. r3 and r1 both become the empty header, r7 keeps the text.
// Read in the dumps (bb numbers left out, "h" is the header, "E" the empty header, "count" the reference count):
// - A jump over the count needs two things in dom: the count of h has to be found again, and dom may not yet know "h is E", because it
//   then looks for the count of E. It records the left operand as equal to the right one. The first comparison is "h == E", so h becomes E
//   and the lookup fails. In the second one PRE puts the older E in place of the new one, dom2 turns it into "E == h", and the lookup
//   works. That is why the hint form (plain library bodies and the hint of round 19) has the second and third join as in retail, and the
//   right order "cmp r3, r8" of the third comparison, but not the first join.
// - Each pass takes one test away on that path. Retail lost one test at each join. Where dom1 or vrp2 takes the count, dom2 takes the
//   comparison as well. So at the first join only dom2 may take the count: dom1 and vrp2 have to fail there.
// - "mov r1, r3" in front of the load of the count means that the value for the comparison exists before the count is read.
// 1. The comparison as a number on the plain bodies, with and without the hint, and on this draft (964, 964 and 1,020 bytes). After dom1 the
//    first two have retail's joins, all of them, but PRE then sees that the copied block holds the first header, and dom2 takes the
//    comparison of the first join too. The swap of operands by expand (pointer registers go first) would allow retail's three orders.
// 2. That number named in _M_leak() and given to _M_leak_hard(), the count and the shared test through it or a fresh header, with and
//    without the hint (8 forms): always 964 bytes, because forwprop folds the casts back to the header.
// 3. The header given as _Rep_base *, compared as such or as _Rep, the count through it or a fresh header, with and without the hint
//    (8 forms, 924 to 996 bytes), two of them without vrp as a diagnosis (940). Nearest without registers is the comparison as
//    _Rep_base with the hint, 968 bytes, 11 changed instructions (this draft has 6); its first join enters in front of the count.
// Point a of round 37 is only a matter of registers: here too the copy is compared and the count is read through the original.
// Open: a form in which dom2, but not dom1, finds the count at the first join.

// Round 56 (w11), six attempts (limit reached), 64 builds, code unchanged, but the first join can now be entered as in retail.
// 1. Another member first: in the library only begin(), end(), operator[] and at() call _M_leak(), and at() has a test of its own.
//    operator[] in front gives the same code as begin() (4 forms).
// 2. The string by a reference, by a helper (early, late, by pointer) or as a member of a local structure, each on four bodies (20 forms):
//    the same code; the structure is worse (166 changed instructions or more). GCC puts the address of the local in before the first pass that
//    looks loads up. Between the first two accesses of the string retail has no statement, so nothing there can hide the count from dom1.
// 3. _M_rep() marked late (1 form): no change, members of that size are always expanded early.
// 4. Diagnosis: -fno-tree-vrp with "count != 0" in place of "count > 0" on the plain bodies (1 form). In dom2 all joins are then entered as in
//    retail. The code is no match, because the estimates of the tests change, and "beq" after "cmp r2, #0" shows that retail ran vrp.
// 5. What makes vrp2 fail and dom2 succeed: a PHI for the header as _Rep_base *, but none for the count. dom2 then knows "h is E" for the
//    _Rep * only, and finds the count through the other pointer. PRE makes such a PHI if the header is calculated again behind the store
//    of the count (_M_leak_hard() returns it, and the caller uses it) and the path of the empty string is cold (the hint). Seen at the third
//    join, where end() uses the header; at the first one the result is unused and is removed before PRE (1 form, 940 bytes).
// 6. begin() uses the result too. With the text as header + 1 (the library's _M_refdata()) dom2 enters the first join behind the count and in
//    front of the comparison, 968 bytes, but the text is then "header + 12", a second text pointer (29 changed instructions). With the
//    text returned by _M_leak() in three forms, three forms of end(), two of the count, with and without the hint (36 forms): 928 to 1,012
//    bytes, at best 23.
// Open: a use of the returned header in begin() that lasts until PRE and leaves no second text pointer. Scratch: build/workers/w11/r56.
//
// Round 42 of w14, five attempts, 106 builds, code unchanged. "Plain" are the library's bodies, "hint" the same with the hint of round 19.
// - Retail has the second copy of the header in four more functions: CGUITTFont::draw() and drawInTexture(), and two of VoxUtils
//   (LoadDataSourceFromFileAutoDetectDecoder() and ...Ex()). StringManager::init() has the same begin(), end(), begin() on a string by
//   reference, matches with the plain bodies, and has no copy.
// 1. Loops with operator[] as in those functions, and the jumps of the first string written out by hand as a test (22 builds, a few with
//    flags). A loop like that of VoxUtils gives the copy with the plain bodies: the PHI for the store of the count and the PHI for the next
//    header are alive together. The jumps written out with one name for the header give no copy. So retail has two names here.
// 2. --param hot-bb-frequency-fraction as a test, 38 values from 20 to 400 on the plain bodies: from 122 to 133 the code is that of the
//    hint. So the hint only makes the path of the empty string too cold for PRE. From 100 to 120 960 bytes. Both joins have the same
//    frequency, so no value makes only one of them cold.
// 3. begin() and end() with a leak function each, one with the hint (2 forms): 916 bytes, the empty address is loaded anew each time.
// 4. Single flags (24 builds). Without the loop passes (-fno-tree-loop-optimize) the copies that PRE leaves are still there in vrp2, and the
//    second comparison then has a PHI of its own for the header, as in retail. But dom2 still passes the comparison, and the final code has
//    one register (940 and 964 bytes). Strict aliasing gives 608 bytes.
// 5. The library's steps one by one (void * in _S_empty_rep(), the index of _M_rep(), the length in end()), and other forms of transform(),
//    of the iterator and of the destructor (20 builds): 908 and 948 bytes as before, except for a named allocator in the destructor
//    (912 and 952). So names released by the loop or the destructor do not matter here.
// Read from the operands: the third comparison is "header, empty" in retail, which the plain bodies give only without a PHI of PRE at the
// second join. So the second join is that of the hint form. At the first join a second name for the header has to reach dom2.
// Scratch: build/workers/w14/ng*.py.
//
// Round 43 of w14, four attempts, 74 builds, code unchanged. Question: is the work on the two strings a loop in the source?
// Read in retail: the code for both strings (+0xac to +0x2c8) has the same instructions apart from registers and offsets, so it does not
// decide. But the first string stands at sp + 20 and the second at sp + 16, and the second one is released first. In an array the first
// one would have the lower address. The characters' loop holds no call of _M_mutate(), so text[i] in that loop is excluded too.
// 1. An array, an array of pointers, or a reference chosen by the index, with a loop over transform(), and a loop of one pass around each
//    transform() (8 builds): GCC 4.4 does not unroll a loop that holds another one, so the loop stays (672 to 728 bytes). One pass each
//    gives the code without a loop.
// 2. transform() and the members of the iterator as explicit instances, alone and in pairs (42 builds), after the idea that iterators passed
//    by reference stay in memory and hide the count from dom1: the same code, or 912 bytes with transform() late.
// 3. The empty address named in _M_leak() and given to _M_leak_hard(), with late members (22 builds): 904 or 944 bytes. It is then loaded in
//    front of the test of the count; retail loads it behind that test.
// 4. The two texts read in a loop, then the two strings (2 builds): 932 and 972 bytes, but the pointers stay on the
//    stack, and the instructions are others (115 in order at most).
// Still open: a second name for the header at the first join. Scratch: build/workers/w14/lp*.py.
//
// Round 47 of w15, six attempts (5, 1, 1, 1, 1 and 33 builds), code unchanged, but one form now has both joins of each string as in retail in the
// trees. "Unpaired" counts instructions without a partner when registers and branch targets are left out; this draft has 6.
// - VoxUtils is another case. Its two names are two PHI nodes of PRE, one for the store of the count and one for the header of the next
//   operator[], and no jump is threaded there. So it is no model for the joins here.
// - What retail's joins need: vrp2 skips the test of the count, and dom2 must not be able to prove the comparison behind it. In this draft dom2
//   knows "header is empty" on that path, puts the empty header in and skips the comparison as well. That is the whole difference of 24 bytes.
// - dom2 cannot prove it if end() compares as _Rep_base * and begin() as _Rep *, while both test the count through the _Rep_base *. The
//   base pointer is then calculated in front of the first comparison, and dom2 knows nothing about it. Retail's operands fit: only end()'s
//   comparison is "empty, header".
// 1. Plain bodies with -O2 -ftree-vectorize -fgcse-after-reload: the code of -O3, 908 bytes. 2. Without the loop and the dominator passes: 984.
// 3. Only end() compares as _Rep_base *, with the empty header cast from the storage: 916 bytes. begin() is then expanded late, and the label that the
//    iterator's constructor leaves keeps the PHI nodes and the test of the count in two blocks, so that no jump is threaded.
// 4. Plain bodies with -fno-early-inlining, 972 bytes: the same label at every join, no jump threaded. The equal size is a coincidence.
// 5. Diagnosis with a label in front of the comparison: no change, GCC merges that one.
// 6. The type of the header in four places, and a returned header (1 build and 32 with "used" on both leak functions, which keeps begin() early).
//    The form described above (u6_BRBR0) has retail's joins after dom2, but 964 bytes and 36 unpaired, because _M_is_shared() still reads the count
//    through the _Rep * and so loads it a second time. By number the best has 22.
// Next, not built: u6_BRBR0 with _M_is_shared() through the same _Rep_base * as the first test. Then the empty header as
//    static_cast<_Rep_base *>(&_S_empty_rep()) against the cast from the storage. Scratch: build/workers/w15/r47 (a6.py, a6s.py).
//
// Round 48 of w15, six attempts (1, 30, 48, 36, 1 and 31 builds), code unchanged, because this draft still has the fewest unpaired instructions (6).
// The next best form (c1) has retail's blocks at both joins, but 948 bytes and 20 unpaired.
// 1. c1 is u6_BRBR0 of round 47 with the shared test through the same _Rep_base *. The count is no longer loaded twice, and both branches are "beq" as
//    in retail. Three differences are left at each join: the copy of the header (mov r1, r3 at +0x108), the two moves of the empty header on the
//    empty path (+0x388 and +0x3a4), and the empty header, which is loaded again from the GOT for end()'s comparison where retail still has it in r8.
//    The cause of the last one: static_cast<_Rep_base *>(&_S_empty_rep()) folds to the address of the storage, so end() has a second name for it.
// 2. A _Rep_base * of its own, calculated from the characters, for the test for leaked, the test for shared, the store and the length, each alone
//    and together, with and without the hint: 892 to 1,004 bytes, at best 14 unpaired (only the length, with the hint).
// 3. The same with begin() and end() apart, where a comparison uses _M_rep() or the converted _Rep_base *: 932 to 1,044 bytes, at best 22.
// 4. The header by three routes for each use. Characters minus sizeof(_Rep) gives the code of _M_rep(). Only the _Rep_base * from the characters
//    stays a different value. With it in end()'s comparison (c4_mmcm) GCC writes retail's "mov r1, r3" and "cmp r8, r1" with the empty header
//    still in r8, but it copies the text pointer too: 1,004 bytes, 28 unpaired.
// 5. End() compares the address of the header's first member: GCC turns it back into the header, 908 bytes. Only this one form was built.
// 6. c1 with all types of the two comparisons, the count and the store: 908 to 1,020 bytes, at best 20. Exchanging the two types gives c1's numbers.
// - The label of the late String constructors stands in front of the first load of the text pointer, not at a join.
// - None of the 188 objects of rounds 47 and 48 that were searched has retail's tail "mov a, e; mov b, e; b".
// Open, not built: a header for end() that dom2 cannot relate to the first one (as in 4) and that does not start at the characters, compared with
//    the same name of the empty header. Whether c1 needs "used" on its two leak functions is not tested either.
//    Scratch: build/workers/w15/r48 (c1.py to c6.py, scan.py, eq.py).

typedef __SIZE_TYPE__ size_t;

extern "C" size_t strlen(const char *text);

template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

// Parts of the library that this function uses. _S_construct(), _M_mutate() and _M_dispose() are calls in retail, so they are only
// declared.
namespace __gnu_cxx {

template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}

    typename Container::reference operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

}

namespace std {

template <class C> struct char_traits {
    static size_t length(const C *text) { return strlen(text); }
};

template <class C, class Traits, class Allocator> class basic_string {
public:
    typedef C &reference;
    typedef __gnu_cxx::__normal_iterator<C *, basic_string> iterator;

private:
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };
    struct _Rep : _Rep_base {
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_leaked() { this->_M_refcount = -1; }
        void _M_dispose(const Allocator &allocator);
    };
    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}

        C *_M_p;
    };

public:
    basic_string(const C *text, const Allocator &allocator = Allocator());
    ~basic_string() { _M_rep()->_M_dispose(get_allocator()); }

    iterator begin()
    {
        _M_leak();
        return iterator(_M_data());
    }
    iterator end()
    {
        const size_t length = _M_leak()->_M_length;
        return iterator(_M_data() + length);
    }
    size_t size() const { return _M_rep()->_M_length; }
    const C *c_str() const { return _M_data(); }
    Allocator get_allocator() const { return _M_dataplus; }

private:
    C *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    // Fitted: in the library neither function returns anything. Here both return the header as _Rep_base *, for end(); see round 37 of w05.
    _Rep_base *_M_leak()
    {
        _Rep_base *header = _M_rep();
        if (!static_cast<_Rep *>(header)->_M_is_leaked())
            header = _M_leak_hard();
        return header;
    }
    _Rep_base *_M_leak_hard()
    {
        if (_M_rep() == &_Rep::_S_empty_rep())
            return _M_rep();
        if (_M_rep()->_M_is_shared())
            _M_mutate(0, 0, 0);
        static_cast<_Rep_base *>(_M_rep())->_M_refcount = -1;
        return _M_rep();
    }
    void _M_mutate(size_t position, size_t oldLength, size_t newLength);
    template <class Iterator> static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator);

    _Alloc_hider _M_dataplus;
};

template <class C, class Traits, class Allocator>
inline basic_string<C, Traits, Allocator>::basic_string(const C *text, const Allocator &allocator)
    : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + static_cast<size_t>(-1), allocator), allocator)
{
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

extern "C" int tolower(int character);

namespace std {

template <class InputIterator, class OutputIterator, class Function>
inline OutputIterator transform(InputIterator first, InputIterator last, OutputIterator result, Function function)
{
    for (; first != last; ++first, ++result)
        *result = function(*first);
    return result;
}

}

namespace gameswf {

class ASValue {
public:
    enum { STRING = 3, STRING_OBJECT = 4 }; // Names inferred.

    ASValue() : m_type(0), m_flags(0) {}
    ASValue(bool value) : m_type(1), m_flags(0) { m_bool = value; }
    ASValue(const char *value) : m_type(0), m_flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    double toNumber() const;
    const char *toCStr() const;
    bool isString() const { return m_type == STRING || m_type == STRING_OBJECT; }
    // "used" stands for other callers in retail's file. It puts the two blocks with strlen() in retail's order.
    __attribute__((used)) const char *textOrNull() const { return isString() ? toCStr() : 0; } // Name inferred.

private:
    unsigned char m_type;
    unsigned char m_flags;
    union {
        bool m_bool;
        double *unknown_04;
    };
    int unknown_08;
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *env;
    int argumentCount;
    int firstArgument;

    ASValue &arg(int index) const { return env->m_stack[firstArgument - index]; }
};

}

class StringManager {
public:
    const char *getString(const char *pack, const char *name) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *m_stringManager;
};

void NativeGetString(const gameswf::FunctionCall &call)
{
    const StringManager *strings = Application::s_application->m_stringManager;
    String pack(call.arg(0).textOrNull());
    String name(call.arg(1).textOrNull());
    std::transform(pack.begin(), pack.end(), pack.begin(), tolower);
    std::transform(name.begin(), name.end(), name.begin(), tolower);
    *call.result = strings->getString(pack.c_str(), name.c_str());
}

// Stand-in for the shared copy of the constructor at 0x3f5048: with it GCC expands the constructor late.
template String::basic_string(const char *, const GameAllocator<char> &);
