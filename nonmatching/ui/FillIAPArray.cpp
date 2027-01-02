// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=2390
// Not matching: 7,864 bytes as in retail; 38 words differ (35 without relocations), first at +0x3f8. All 195 calls, the frame and
// all stack slots agree with retail. The two inlining limits are fitted: they decide which strings are built in place.
// Up to +0x1d7c only 3 instructions and 10 branches differ. Open, by cause (round 54 at the end is the newest):
// 1. Solved in round 54. +0x584: the end test of the first find() has its operands exchanged (+0x604 agrees since round 38). GCC orders them by the number of the
//    variable, which depends on the order in which it expands and releases names.
// 2. +0x118c: two spilled values are reloaded into other registers.
// 3. From +0x1d7c on: cold blocks that round to the same frequency, 0 or 1, stand in another order; their branches follow.
// Proved: IsNull() with two returns, find() that returns the position of an empty text without a check, and a discount
// that is set to zero in its own branch. Notes of earlier rounds on 583 against 568 and on isOnHeap() are superseded by round 19.
// Round 9 (six more attempts on the cold blocks): retail's copies of one character stand among the blocks of frequency
// 549 to 568, so their share is 28.0% to 29.0% of the entry; here it is 29.8% (61% times 48.8%). Tried without gain:
// the string parts of the matching ReplaceAll.cpp ("used" on _M_copy, _M_dispose and find(), which gives the copies
// 23.1% and puts them after the frees of the names), a trivial or derived allocator, _S_copy_chars, std::distance,
// char_traits::copy, the full test of the position in find(), "used" on ten other string members, and the limits
// 2200 to 3000. In the two price texts retail keeps the end of the text in r9, the register of the length.
// Round 10 (three more attempts): "used" or an instance on 24 members of the string, ObjectArrayRef, String and ASValue,
// extern template for the class, the constructor, the destructor and _S_create, __builtin_expect in the null test of
// _S_construct (which only shifts the limit to 2375), and nine forms of "position > size()". None changes the 48.8%:
// it combines the guesses "not equal" (72%) and "block with a call" (29%), and a separate _M_copy adds the early
// return (37.8%). Retail needs 46% to 47.5% after the same 61%.
// Round 11: a scratch copy on the original headers of libstdc++ 4.4.3 is farther away with every tried setting (four
// limits from 2350 to 2900, an instance of compare(), the equality test in place): at 2680 it has 8,032 bytes and 196
// calls. The copies of one character have 23.1% there, as with "used" on _M_copy, so the original layers do not explain
// retail's 28% to 29% either. -fdump-ipa-inline-details lists the order of the expansions: _S_construct four times,
// _S_create four times, then replace(). Retail stops after replace() and does not expand compare().
// Round 14, section +0x04b0, 2 attempts, no gain: 1, the allocator without its own copy constructor and destructor, the
// constructor from text with "text + npos", tagged layers of _S_construct, "extern template" for the string and explicit
// instances of _M_copy and _M_dispose, each at four limits; "extern template" gives 7,320 bytes at 2350 and the instance
// of _M_copy 7,764. 2, eleven forms of the tests in _S_construct at three limits: the same code or farther away. The
// three copies of one character keep the frequencies 583, 582 and 582 against 568 for the calls of GetBonusAmount.
// Round 16, whole function, then 1 attempt: without relocated words and distances to literals the instructions are the same as
// in retail except for the end of a few cold blocks. The differing words have three causes: 1, the place of the copies of one
// character among the cold blocks, which moves every branch to a block behind them; 2, two pairs of equal frequency, the
// names freed on the heap and the two blocks with the discount, in the other order; 3, the end of the two price texts in r0
// instead of r9. The attempt was nine forms of the tests and of copy() at two limits: none is closer than 99 words.
// Round 17, 5 attempts, about 160 forms, code unchanged (7,864 bytes, 99 instructions that are no branches). 1 and 2: the
// returned address, the empty text and the null test of the string constructor in other spellings, with and without a branch
// hint: the three one-character copies keep the frequencies 583, 582 and 582, above the bonus calls (568). 3 and 4: without
// the helper isNullPointer() the end of both price texts gets r9 as in retail, but the block that handles a null text
// disappears (7,760 bytes at best). 5: equality of allocators, empty text, null test and the copy expanded late, and the
// first condition split in two: 583 again, or 859. Retail's order needs copies just below 568, which is 46% to 47.5% of
// the estimate for a text that is not empty; the forms so far give 48.8% or 37.8%.
// The end of a price text is in r0 here because its copy with the result of strlen() weighs 1074 and the one with the
// length 1016; retail probably weighs them in the other order. The order of the blocks that free the names is a tie.
// Round 18, 6 attempts, in a merged file of all 198 sources between 0x598608 and 0x5b32d0 with the real string headers,
// -finline-limit=300 -fno-unit-at-a-time and no fitted limit: 7,824 bytes at best, with every call that GCC expands or
// keeps as in retail. 1 and 2: 60 forms of operator[] and IsNull(): with "!IsNull() && index < Size()" and IsNull() as
// "array() == 0" all 23 accesses are expanded as in retail, and GetMinPriceItem matches in the same file. 3: 23 more forms.
// 4 and 5: 24 forms of the two price texts. 6: 36 combinations; the test with == "" and "found == -1" is closest.
// Still missing there: the two blocks that handle a null price text whose end is null too (+0x1d2c and +0x1d54).
// Round 19, 8 attempts, and 6 merged builds: 339 words became 138. 1: with an allocator that has no copy constructor or destructor of
// its own, the merged file gets both missing blocks for a null price text and the clamp of the capacity as in retail (7,856
// bytes), and operator>> for strings matches there too. So the test belongs to the string constructor and not to an accessor
// of the text. 2: "found < 0" and "size() == 0" are right. 3: in that file the copies of one character have 23.1% and the
// blocks that free a name 19.9%, because isOnHeap() is one comparison; with that and one _M_copy() for all copies the cold
// blocks fall into retail's order here. 4 and 5: forms of the price, of the assignment and of the search. 6 to 8: 40 forms of
// operator[], IsNull() and Size(), seven with the other constructor, and 32 combinations, each with several unit limits,
// of the constructor, Size() and operator[]. Size() asks IsNull() first, and the constructor chooses between two pointers.
// Round 20, 9 attempts of at most 50 builds (6 for the cold blocks, 3 for the rest) and 1 merged build: 138 words became 97.
// The frequencies were compared with those of the merged file. What counted is char_traits::length(): GCC still has to see a call
// there when it estimates the null test of the constructor, which then gets 69.8% instead of 85%. That put the blocks that free
// the names into retail's order and moved the end of both price texts to r9. Explicit instances of _M_dispose, _M_copy and
// _S_construct change nothing, one of the constructor is worse, and so is "used" on other helpers. equals() with an early return
// gives the branches at +0x1238. The merged file with these forms has the same four places of the causes 1 and 2, so the real
// headers do not explain them.
// Round 21, 4 attempts for the operands and 2 for the cold blocks, 193 builds: 97 words became 93. The discount is set to zero in the
// first branch of its "if"; that gives the operands at +0x584. At +0x604 a local "size_t start = found" before the test
// gives retail's operands, but every combination tried exchanges those at +0x584 again or changes the size; it is not used. "discount" from a
// conditional expression gives both, but has 7,856 bytes and other stack slots. Cold blocks: 50 forms and ten unit limits, none with retail's order.
// The heap of the block layout, replayed from -fdump-rtl-bbro-details, gives the order here exactly. In the replay, changing the frequency of one
// block, or of two (one of them the release of a temporary StringI of the discount or the allocation for an empty text), never
// gives retail's order.
// Round 22, 4 attempts for the cold blocks, 97 builds: still 93 words. The reverse question to the replay (up to five changed blocks) brings
// the 18 pairs in the wrong order down to 5, not to 0. The best sets agree on two points: the call of __stack_chk_fail needs the estimate 0
// instead of 1 (the exit below 1250, here 1343), and the path of the second "regularPriceText = priceText" that finds the same text
// needs at least 87 of 568 (15%), where the null test and the early return give 10%. One factor on all frequencies gives no better order.
// 1: 24 forms of assign(), Size() and the outer loop. 2: 23 forms of the price texts and of the branches on them. 3: a hidden
// loop in ten places as a diagnosis, as in JumpParentMarker::setupChildren: it uses up the inlining limit, so it shows nothing.
// 4: 20 forms of the test before replace(), of assign() and of the end of the loop. No form changes one of the two estimates alone.
// Partial layouts; members named unknown_ and most other member names are inferred.
// Round 23, 2 attempts, 65 builds: a hidden loop of constant length, the cause in JumpParentMarker::setupChildren, does not explain the
// cold blocks here. In a replay of the block layout all frequencies were scaled by 24 factors from 0.05 to 3, together with the blocks
// that round to 0 or 1: at least 8 pairs of blocks stay in the wrong order. 1: the number in ASValue copied as two
// words, in four forms with six unit limits: 98 registers or more differ instead of 74. 2: an empty loop at four places with five
// limits (diagnosis in scratch copies only): 155 or more, because the loop also counts for the inliner and other calls are expanded.
// Round 25, 4 attempts, 50 builds: still 93 words. 1: the text kept as a pointer to void gives 7,904 bytes and 1,155 words. 2: the same
// with limits from 2300 to 2400, all worse; a function that returns the text changes nothing. 3: nine forms of the search for the line
// break and three of them with six limits. 4: ten forms of the test that skips an item. None changes the cold blocks without changing
// the code before them. The replay of the block layout had counted blocks without a place as correct. Asked again, 18 pairs are in the
// wrong order; the best set of three changed estimates (the exit 0 for 1, one block 183 for 294 and one 87 for 58) leaves 5.
// Round 26, no attempt. The three changed estimates that explain most of the block order in the replay, by block number there: 249, the call
// of __stack_chk_fail, 0 instead of 1; 142, line 126 of the scratch copy, 183 instead of 294; 165, the second "regularPriceText = priceText",
// 87 instead of 58. The best single change leaves 10 of the 18 wrong pairs, the best two leave 8 and these three leave 5.
// Round 27, 3 attempts, 25 builds: still 93 words. The exit has 1,343 because GCC adds the entry (674) and the return (669) when it makes the
// instructions, so 0 for the call of __stack_chk_fail needs an entry of about 626 or less. None of the forms lowers it below 671.
// 1: IsNull(), both Size() and assign() as "extern template", Size() in such a template with a constant, and a size check before the
// allocation. 2: what helped NativeGetSkillBonus, with three limits each: a check function in _S_construct gives the same code, isEmpty() with
// two returns and a switch in _M_copy() are worse. 3: six forms of assign(), operator= and the second "regularPriceText = priceText".
// Round 30, 3 attempts, 57 builds: still 93 words. The end of the text comes from a helper of its own, as in TrainManagerInit.cpp:
//     const T *_S_end(const T *text) { if (text) return text + Traits::length(text); return text + npos; }
// with "used" on it, none on length() and the limit 2376. That gives retail's operands at +0x604 as well, and the end of both price texts
// stays in r9. Before +0x1794 only the two reloads at +0x118c and +0x145c and the targets of branches differ then. It is not used
// here, because 120 words differ: the block at +0x1810 that frees the name of "title" comes first of its group instead of last, and
// the cold blocks are still in another order. With the null test first it is 128 words, and with a late length() the size is wrong at every limit tried.
// Further forms on top of it (_M_copy(), _S_copy_chars(), _S_construct() and _M_dispose() early or late, the tests of _S_construct())
// give 120 words or another size.
// Round 31, 4 attempts, 36 builds on that form with 120 words. The copies of one character have 452 there and stand in retail's order.
// The replay of the block layout is exact for it; 36 pairs of cold blocks are in the wrong order: 10 among the blocks that free a name
// (all 390), 1 of the empty price texts, 2 because the second "regularPriceText = priceText" has 58 and needs at least 87, 12 among the
// blocks that release a string and 11 among those that throw. Taking any one block of the first round out of the queue lowers the last two
// groups together from 23 to 8, so most of this is the order of equal keys and one cause further up. The best single change leaves 15 pairs,
// two leave 13 and three 11. 1: the body of the neighbour GetMinPriceItem as a further caller, 12 limits for both forms: 7,556 to 8,240
// bytes. 2: four forms of assign() and operator=: the same code or 7,768 bytes. 3: -fno-unit-at-a-time: over 9,000 bytes. 4: explicit
// instances of seven members, or none of _S_create(): 7,548 to 7,948 bytes.
// Round 32, 2 attempts, 22 builds on the form with 120 words: still 93 words here. In the replay the block that calls _M_mutate() in the
// expanded replace() helps most: 300 instead of 514 leaves 24 instead of 36 wrong pairs, together with 87 for the second
// "regularPriceText = priceText". 1: _M_replace_safe() late ("used"), 13 limits: it stays a call, but retail expands it, so it is
// expanded early. 2: _M_disjunct() late, 9 limits: 1,222 words at best. GCC makes no clones of the string members for constants
// here, so -fno-ipa-cp, which TrainManagerInit.cpp needs, is no cause.
// Round 33, 4 attempts: still 93 words. No function in the inline dump is a ".clone." copy, so -fno-ipa-cp is of no use here.
// The copies that this file emits were compared with retail's: _S_construct(), _M_dispose(), _S_create(), _M_copy(),
// operator=(), the copy constructor and the destructor are the same. gameswf::String(const char *) was 4 bytes short: it tests
// the text for null, and with that test it equals retail's copy at 0x599128. The larger body needs the limit 2390 (2385 to 2395).
// The string's constructor from a text equals retail's copy at 0x3f5048 only when _M_copy(), _S_end() and length() are all
// expanded late; _S_end() tests the text first. Whether a member is moved or cloned changes only the order of expansion,
// not the frequencies of the blocks.
// 1: the null test, with the limits from 2360 on. 2: on the form with 120 words, length() expanded late as well: 7,868 bytes at 2400
// to 2410, with the same instructions as retail but for one comparison, five turned branches and one nop. The cold blocks stand in
// another order. 3: _S_end() with a conditional expression (the same code) or with a variable for the result (7,752 to 8,016 bytes, and the
// constructor is no longer exact). 4: the two price texts as conditional expressions of strings: 7,708 to 7,832 bytes.
// Open: retail expands the first _M_copy() in _M_replace_safe() and calls the second, which needs "if (newLength)" at 0.35 or more.
// Round 34, 4 attempts, 43 builds on the form of round 33 with 7,868 bytes: still 93 words here. The turned branches have one cause:
// behind the second GetRegularPrice() and GetPrice() GCC places the block that throws for a null text, retail places strlen().
// _S_end() gives a text 59.7 percent (pointer, call and early return), and retail's copy of the constructor needs less than 61.8, or
// r5 and r6 are exchanged in it. The path with "" goes straight to its constant, which takes its share from strlen() alone: with 69.8 percent
// for "price ? price : """ 42.3 are left for strlen(), and 57.7 go to the throw. Retail needs 81 percent or more for that test.
// 1: operator[] of the items expanded early, so that the call rule does not count for the test, 19 limits: 7,684 to 9,148 bytes, and all 13
// index tests turn (bcs for bcc), so retail expands it late. 2: as a test only, a branch hint on both price tests: no turned
// branch is left, but 7,848 bytes and other registers, so 100 percent is too much; 85 would fit. 3: the price texts as conditional
// expressions of strings, limits 2600 to 3000: 7,832 to 9,004 bytes. 4: the same with an empty string by its own constructor, 12
// limits: 7,580 to 8,164 bytes.
// Round 35, 6 attempts: 93 words became 76. Both price tests compare the pointer that the getter returns with null, nothing else;
// GCC estimates them from the pointer (85) and the call behind them (29), 69.8 together.
// 1: the null test back in the constructor of the string, from the form with 7,868 bytes, 13 limits: the code of this file again, with no
// turned branch. So 69.8 percent is right here, and the late _S_end() was the cause of the turned branches.
// 2: assign() with both allocators or the other string in a variable: its test falls from 89.9 to 78.3 percent, because the call of
// _M_grab() then stands in the first block, but the frame is 8 bytes short. 3: get_allocator() for both, as in libstdc++, and an
// allocator with its own copy constructor: 78.3 percent and retail's frame. The second "regularPriceText = priceText" has 123 now
// instead of 58, at least 87 were needed, and its block stands in retail's place. This form is used.
// 4: find() with the test of the position for an empty text, as in ReplaceAll.cpp, 12 limits: 7,880 bytes at best and wrong code.
// 5: ten forms of the tests in find(): the same code, or 7,880 and 7,904 bytes. The loop of the expanded find() is the hottest
// block and sets the scale of all frequencies. 6: ten forms for the operands at +0x604: 76 words at best, unchanged.
// Open: the replay needs 0 instead of 1 for __stack_chk_fail, that is an entry of 626 or less (here 674); that alone leaves 6 pairs
// of cold blocks in the wrong order.
// Round 36, 2 attempts, 47 builds, code unchanged. The entry has 900 of 10,000 when GCC estimates this function; the loop of the expanded
// find() reaches 13,464 and presses everything to 674. In the replay with one factor on everything, limits of the rounds included, 6 pairs
// is the best result for an entry of 626 or less, so a hotter loop cannot be the only cause.
// 1, as a diagnosis: a local array with an empty constructor. 16 elements before the loop over the items give an entry of 588, but
// the array shifts the numbers of the variables: 7,880 to 7,960 bytes at nine limits. In the loop: entry 104 to 222, 7,708 to 7,848 bytes.
// 2: find() as in ReplaceAll.cpp and as here, with find(), its wrapper, compare() or eq() late, limits 2390 to 2700: the entry stays
// at 673 or 674 (902 or 903 if only the wrapper or compare() of the library form is late), 7,524 to 8,532 bytes. Wherever find() or its
// wrapper is late, one search stays a call, which retail expands. Only compare() late, with find() as here, has 7,864 bytes: 160 words.
// Round 37 (w10), 3 attempts, 36 builds, and 1 build as a diagnosis: still 76 words.
// The two reloads at +0x118c are no question of aliases. Both versions load the same two spill slots; only the registers differ (r0 and ip in
// retail, r2 and r6 here). GCC hands out reload registers in turn, over the blocks in their order before the block layout. Our last reload
// before the exit takes r1; retail's must take sl. So retail has another end of that chain of blocks. At +0x145c the code is the same now.
// The alias dump has no "no-tbaa" mark in this function, and --param max-fields-for-field-sensitive=0 gives the same code. Seven small test
// functions show what sets the mark: an inlined operator new that is given the place, whatever its other arguments and the type of the
// object. A cast through void *, a helper that returns void * and a plain assignment do not set it.
// +0x604: PRE replaces "(unsigned) found" by a new name, which is younger than the size, so the operands turn. 1: "found" as a size_t that is
// tested as signed: 7,832 bytes. 2: 25 forms with one more or one less named local: the operands never turn back.
// Cold blocks: all have retail's instructions, only their order differs. The four pairs of the two price texts are mirrored: retail
// has 123, 142, 143, 124, 247, 246 and then 126, 145 (block numbers of the bbro dump). All have equal estimates, and in the replay a
// difference of one unit puts the first six into retail's order: 123 at 295 or 142 at 293 in place of 294, or one of the two branches of
// the last currency.compare("cash") (197 and 206, 284 each) one unit apart. The other group has the estimates 0 and 1; with 0 for
// __stack_chk_fail as well 11 of 16 pairs stay wrong. That call's estimate counts entry and return together in every function.
// 3: ten forms of the order and nesting of the branches on that comparison: the same code, or 7,852 and 7,872 bytes.
// Round 38 (w10): 76 words without relocations became 37. Cold blocks, 4 attempts, 167 builds; +0x604, 4 attempts, 180 builds; +0x118c, 3 attempts, 132 builds.
// The two branches of the last currency.compare("cash") have equal estimates (284). Their place in the queue decides, and that is the
// order of the edges in the flow graph: retail's queue has the branch for the other currency first. An inlined function that sets its
// result to true and changes it to false, together with two separate "if"s on the stored result, gives that: GCC threads the jumps
// and the true edge of "!= 0" leads to the later block. That puts the blocks of both price texts into retail's order.
// Cold 1: five forms of that function, used in one to three places, three limits each. 2: nine uses of the result with four forms of the
// function; only two separate "if"s keep 7,864 bytes and gain. 3: 36 forms of the branches around the discount: hasPriceDiscount set in two
// steps turns the operands at +0x584. 4: stored flags and separate "if"s for the other two discount branches: 53 words or more.
// +0x604: solved by "const size_t start = found" before the test, which spares PRE the new name; it exchanges +0x584 again.
// 1: 15 conversions and locals on three forms. 2: 50 forms with other locals, 3: 35 with one more variable that is set in a branch:
// +0x584 never turns. 4: existing tests moved into functions with two returns, as in NativeGetSkillBonus.cpp, 41 and 9 builds: with
// the tests for the bundle and "KRW" together both places agree, but the comparisons at +0x110c and +0x111c turn (39 words); with
// isCash() for the first price as well and a test function for the object in ASValue, four comparisons at +0x83c turn (41 words).
// +0x118c: retail's last reload before the exit takes sl, ours r1. The destructors at the end of the loop take r2, r3, r6, r7, sl after
// an r1, so a second copy of them at the end of the chain, merged again later, would explain it. That is not proved. 1: 50 forms of the loop's
// end. 2: "continue" after push() with 34 limits: 7,860 bytes at best and another frame. 3: six forms in which the bundle without a discount
// ends by itself, eight limits each: 7,864 bytes with 932 words at best.
// Left in the cold blocks: the six releases, __stack_chk_fail and the throws (15 pairs; 13 with 0 for __stack_chk_fail).
// Round 39 (w10): no new code, still 37 words. Cold blocks, 4 attempts, 129 builds; operands, 3 attempts, 134 builds; +0x118c, 3 attempts, 111 builds.
// Cold blocks: all 15 wrong pairs are ties: the releases and __stack_chk_fail have frequency 1, the throws 0. The order in which the heap of
// bbro is emptied decides, and estimates elsewhere change it. Calculated only, not built: the two blocks "if (newLength)" in replace() at 50
// instead of 29 percent, with 569 instead of 568 in one block, give retail's order of the releases with __stack_chk_fail at 1. The
// call rule holds them at 29 percent. 1: 41 forms of the test for a shared or overlapping text. 2: 20 places of the returns in replace()
// and _M_replace_safe(). 3: 36 uses of functions that return one of two values: another size, except for the title alone. 4: 13 tests written the other way round,
// 19 combinations. No build of 1 to 4 with retail's size changes the order.
// Operands: each inlined test with two returns leaves PHIs with one argument. dce1 frees their names, and the last one is taken first.
// The copying of loop headers (ch) takes the limit of find() from place 20 of that list, PRE later the address of the empty string. +0x584 needs
// a name below that of the index at place 20 (1298 against 1244 here). +0x110c and +0x111c need a low name for the empty string: lists of
// 88 and 92 names gave one, 89 and 90 did not. The tests for the bundle and "KRW" give place 20, but 89 names.
// 1: 47 builds of such functions, 2: 39 of named locals, which change nothing unless the code changes, 3: 48 of places where results are kept.
// +0x118c: 1: 25 forms with two ends of the iteration, 7,820 bytes at best. 2: 44 forms of find(), the registers of their bases in the three that were
// compared. 3: 42 forms with the last promotion test in a function: r7 and sl, not ip and r0, and the block at +0x1bac changes.
// Round 50 (w13): 6 attempts, 197 builds, no new code, still 37 words.
// The two blocks "if (newLength)" at 50 percent, which round 39 only calculated, were built, and they are not the answer.
// 1: a helper for that test with two returns, 24 limits. 2: six ways to write it, expanded early or late, four limits each. With two returns
// the dumps show 50 percent for both blocks, as wanted. At 2400 the version that returns true first has retail's size and 204 other words:
// GCC then places both calls of _M_copy() near their tests (+0x1aac, +0x1b1c), while retail has them among the cold blocks (+0x1ce8, +0x1d00),
// and the releases are not in retail's order either. So retail keeps less than 50 percent there. The operands at +0x584 are right in
// that version, but four comparisons of the releases (+0x83c, +0x95c, +0x1138 and +0x114c) and the one at +0x18bc turn.
// 3: isShared(), _M_disjunct(), isOnHeap(), isNullPointer(), eq() and a new empty() with two returns, alone and in pairs: 70 words at best.
// 4: 21 changes of a declaration or type in find(), replace() and the search for the line break. 17 give the same words. A const int for
// "start" puts +0x584 right and turns +0x604 and the four comparisons of the releases (43 words, relocations included, against 40). The length
// in find() read after the test of an empty text gives 49, one expression for the offset in replace() 70, a name as a temporary for "|" 7,916 bytes.
// 5: combinations of those that keep the size: 52 words at best, relocations included. 6: nine forms of _M_dispose(), four limits each:
// those that keep the size give the same words. _M_destroy() in place of CustomFree(), as in libstdc++, changes nothing.
// Round 48 of w01: 4 attempts, 136 builds in the searches, 11 single builds; no new code, still 37 words (40 with relocations).
// +0x118c: a test moves the reload registers of the exit. With isCash() as "if (compare != 0) return false; return true;" and the two
// separate "if"s of this file the size stays; vrp1 puts the copy of the test for the cash shop at the end of the chain, and its arm with the
// block that reads hasPriceDiscount moves there. The exit then takes r6 and r7, and that block takes r2 where retail has r3 (+0x145c):
// 41 words. So moving this block alone is not retail's order. The arm for the other currency cannot move in the same way: its
// copy holds nothing but a jump, and GCC removes it instead of merging it with the arm.
// Calculated only: behind our last reload (r1), the three tests of the destructors at the end of the loop, without the one of the title, would take
// r2, r3, r6, r7 and sl, and the exit ip and r0, as in retail. No source form is known that gives such a second copy.
// 1: the tests for "KRW", the bundle and the two prices in functions, four bodies, 36 builds; part of them repeats round 38. 2: five bodies of
// isCash() in five uses, 24 builds, mostly the forms of round 38 again, because that round noted no registers of the exit.
// +0x584: with the tests for "KRW" and the bundle in functions with two returns it agrees, but the comparison at +0x1124 and its loads turn
// (42 words with relocations). Calculated: the empty string takes the name at place 230 from the end of the list, and it needs 231, or 228 and less.
// 3: five more tests in such functions to move that place, all 31 combinations: 7,804 to 7,888 bytes. 4: the same, alone and in pairs, with
// limits from 2394 to 2416, 45 builds: 7,796 to 7,896 bytes. In six builds of 3 and 4 trial named other constants instead of a size.
// The containers of LibraryContainers.h were not tried: its string has no find() and no replace(), which retail expands here.
// Worker w16, round 50: 6 attempts, 189 builds, code unchanged, still 37 words (40 with relocations).
// Cold blocks, calculated only. Retail's order by block number of the bbro dump is 211, 214, 220, 85, 72, 249, 217 for the releases and
// __stack_chk_fail, then 22, 48, 46, 126, 145, 62 for the throws. The replay is exact for this draft; 15 pairs are in the wrong order. The
// order of the edges (the cause in round 38) does not help: no single exchange leaves fewer than 15, or 9 with __stack_chk_fail at 0. One
// factor on all estimates, with the lost fractions drawn at random, leaves 9 or more, also together with one to three exchanged edges. Up
// to three other branch estimates, each passed on to the blocks behind it, leave 8 or more in 273,000 runs of a random search. The best
// single change is the throw for a null regular price (125) above the one for the price (144), both 152 here, with __stack_chk_fail at 0:
// 5 pairs. With 211, 214 and 220 at 2 instead of 1 and __stack_chk_fail at 0 it is 4 pairs. A test of this kind has 1957 times 0.04
// percent, so 2 is out of reach. Perhaps retail's graph has other blocks near the destructors, which would fit the second copy supposed
// for +0x118c; not proved.
// +0x118c, 1: one item in a function of its own that holds the locals, in eight forms (position outside, by reference or as the result, an
// early return for the bundle or without a discount), five limits each: 7,520 to 8,024 bytes, none with retail's size.
// +0x584, 2: the tests for the bundle and "KRW" in functions with two returns, 22 ways to pass the parameters, by value, pointer and
// reference: the loads and comparisons at +0x110c and +0x111c turn in all of them, and in three +0x584 is wrong as well.
// 3: 24 older forms of this file taken out one at a time, here and with those two functions. With the two functions and equals() as one
// expression, "compare(...) == 0 && length == otherLength", +0x584, +0x110c and +0x111c are all right, but the two branches at +0x123c
// turn (bne +0x115c, b +0x208): 40 words with relocations again, so it is not used. Three forms are not needed for the present code: the
// local "characters" in find(), "isInside" in _M_limit() and the "else" in front of the third case of replace().
// 4: 20 bodies of equals() with the two functions: of those with retail's size none has both +0x123c and +0x110c right. 5: ten spellings
// of the condition that skips an item, three bodies each: the branches at +0x123c follow equals() alone. 6: the amount of the bonus, the
// title, the two tests of "found", the discount and the promotion in functions with two returns, alone and in pairs: the same code or
// another size.
// Round 53 (w01): 6 attempts, 226 builds in the searches with their probes, 5 single builds; still 37 words (40 with relocations). Three older forms are gone.
// 1: the numbers of the PIC labels have no effect here. 0 to 1,100 addresses in a function in front, 36 counts with every remainder modulo 4
// and the limit raised by 3 for each address, give the same 40 words each time. So the cause found for CCustomCuller::cullStart does not apply.
// 2: the tests for the bundle (B) and "KRW" (W) in functions with two returns and equals() as one expression (E), all subsets. B alone: the same
// code. W: 44 words. B and W: +0x584 is right, +0x110c and +0x111c turn, 42. All three: 40, only the two branches at +0x123c are wrong. E with
// W: 42. E alone or with B: 7,800 bytes. So B is needed for +0x584 and E for +0x110c.
// The branches at +0x123c (inferred, not read from a dump): neither end of that test follows it, and GCC then turns a jump that is taken in less than half of the cases. E compares
// the lengths in the condition itself, and the jump for equal texts is turned; with a stored bool it is not.
// 3: six bodies of equals() with eight limits each. Two returns for the lengths and the conditional operator have the wrong branches at
// +0x123c, the three with a stored or returned bool the wrong operands at +0x110c; from 2390 to 2406 the limit changes nothing, below it the
// size differs. The body of libstdc++ has 7,856 or 7,872 bytes.
// Names: the empty string takes the name at one place, counted from the end of the list that copyprop2 frees. Right are names between 348 and
// about 660: here those at 231, 234, 235 and from 228 down. This draft has 231, W or B and W have 230, and E moves that back to 231. The bool of
// equals() is one name that forwprop3 frees, which E lacks.
// 4: 46 other spellings and types of locals and tests with B and W. Of those with retail's size only the test of
// "found" as static_cast<int>(start) >= 0 moves the name: place 229, which is name 60, so +0x110c is right, but the comparisons at +0x83c,
// +0x95c, +0x1138 and +0x114c turn. One place more (228) would do.
// 5: 42 spellings together with that one: place 229 in all that were measured. 6: 46 forms with the other tests in functions with two returns and with
// four bodies for B and W: the same four comparisons, some with more words, or another size. A change that frees one more name behind this place is still wanted.
// +0x118c and the cold blocks are the same in every build of retail's size above.
// Round 54 (w01): 6 attempts, 226 builds in the searches with their probes, 17 builds of checks. 37 words became 35 (38 with relocations): +0x584 is solved.
// The three forms that round 53 took out are back. Without them the tests for the bundle and "KRW" no longer put +0x584 right, and the library of
// GCC 4.4 is probably written with these forms (from memory, not compared with a copy).
// The name of the empty string: the list that copyprop2 frees holds one entry for each repeated read that FRE replaced. One entry less behind the
// place, with both tests in functions with two returns, gives place 229 with a name of about 600. Two forms do it: one local for the text in
// _S_construct(), used here, or one for the own text in _M_disjunct(). Both together are wrong again (+0x83c, +0x95c, +0x1138, +0x114c), and
// so is one expression in equals(). Without the function for the bundle +0x584 turns; without the one for "KRW" the size is 7,808 bytes.
// The comparisons at +0x83c, +0x95c, +0x1138 and +0x114c are of this same name; they need it above about 348, those at +0x110c and +0x111c below 660.
// 1 and 2: 16 bodies of the access to the items, then two of them with other tests and limits: 42 words at best. 3: 20 bodies of String and
// ASValue: the place does not move. 4: nine forms that spare a repeated read in the library, five limits each: the two above. They keep
// their size with the limits 2390 to 2402.
// +0x118c: in the replay of round 48 the last reload before the exit must take sl, which is five reloads behind our last one (r1). The blocks at the
// end of our chain are copies that the last two jump-threading passes make (vrp2, dom2). Five more reloads there are not explained. 5: seven ways to leave an
// inner scope for the texts early, six limits each, so that the destructors stand twice: 7,712 to 7,980 bytes, never retail's size.
// 6: 14 orders and spellings of statements near the discount and the texts: the same words or another size.
// Cold blocks: nothing new is calculated. Retail has the releases in the order +0x111c, +0x112c, +0x1154, +0x964, +0x844, __stack_chk_fail,
// +0x1140 (named by the place they return to), this draft +0x112c, +0x1140, +0x964, +0x111c, +0x844, __stack_chk_fail, +0x1154.
// Round 55 (w01): 1 attempt, 14 builds, and 2 single builds; code unchanged, 35 words (38 with relocations). The rest of the round is calculation.
// Cold blocks. The replay of bbro, traces and their joining, gives this draft's order exactly. Blocks by number, with the frequency of the test in front:
// priceText 210 (1957), regularPriceText 213 (1957), separator 216 (1957), title 219 (1957), "promo_amount" 85 (1959), "regular_amount" 72
// (1959), __stack_chk_fail 250 (1343). Each has one predecessor, an edge of 0.04 percent and frequency 1, the throws 0; the entry has 674. So 15 pairs
// are ties that the heap orders. Retail: 210, 213, 219, 85, 72, 250, 216 and then 22, 48, 46, 126, 145, 62.
// In reverse, with everything else in retail's order: no exchange of the edges of one or two tests, no set of up to three kinds of tests and no exchange
// among all tests of the releases leaves fewer than 5 pairs. Nor do one unit more or less anywhere, other estimates (random, up to eight
// changes), another entry or scale, or up to four added blocks. 5 pairs need __stack_chk_fail at 0 and one unit more at block 125 (the throw
// for a null regular price), or 237 near 278. What is left there is 210 behind 213 and 219, and 216 and 22 in front of 250.
// Only other frequencies of the releases themselves come closer: 3, 3, 0, 2 for 210, 213, 216 and 219 leave 2 pairs. A test run 1957 times cannot
// give 2 or 3 at 0.04 percent. Crossjumping runs before bbro and might add up the frequencies of merged copies, so this could be the second
// copy of the destructors that +0x118c also asks for (a guess, not proved).
// +0x118c cannot follow from the cold order: reload (pass 182) runs before the block order (197), on the blocks in the order of their creation.
// 1: 14 forms of the loop and of the test that skips an item: the same cold order in the five with retail's size, two did not compile.
// One read of items[i] for both prices has 7,704 bytes; retail computes the item for each use. The first compare stored in a bool gives the same code.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
int strcmp(const char *left, const char *right);
int sprintf(char *text, const char *format, ...);
int abs(int value) __attribute__((const));
}
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template <class T>
class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

// The parts of libstdc++ 4.4.3 that this file uses.
namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_out_of_range(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits {
    static bool eq(const T &left, const T &right) { return left == right; }
    // Expanded late, as in the original file; that gives the estimate for the null test of the constructor.
    __attribute__((used)) static size_t length(const T *text) { return __builtin_strlen(text); }
    static int compare(const T *left, const T *right, size_t count) { return __builtin_memcmp(left, right, count); }
};

template <class T>
inline bool isNullPointer(T *pointer)
{
    return pointer == 0;
}

template <class T, class Traits, class Allocator>
class basic_string {
public:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - 3 * sizeof(size_t)) / sizeof(T) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *text() { return reinterpret_cast<T *>(this + 1); }
        bool isShared() const { return references > 0; }
        void setSharable() { references = 0; }
        void setLengthAndSharable(size_t size)
        {
            setSharable();
            length = size;
            text()[size] = 0;
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
        {
            if (capacity > MAX_SIZE)
                __throw_length_error("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeaderSize = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            const size_t adjustedSize = size + mallocHeaderSize;
            if (adjustedSize > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjustedSize % pageSize;
                capacity += extra / sizeof(T);
                capacity = capacity > MAX_SIZE ? MAX_SIZE : capacity;
                size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            }
            _Rep *rep = static_cast<_Rep *>(CustomAlloc(size));
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        T *_M_grab(const Allocator &first, const Allocator &second);
        void _M_destroy() throw() { CustomFree(this, 0); }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator())
        : data(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    size_t size() const { return rep()->length; }
    // The search of the general form, where retail inlined it.
    size_t find(const T *text, size_t position, size_t count) const
    {
        const size_t length = size();
        const T *const characters = data;
        if (count == 0)
            return position;
        if (count <= length) {
            for (; position <= length - count; ++position)
                if (Traits::eq(characters[position], text[0])
                    && Traits::compare(characters + position + 1, text + 1, count - 1) == 0)
                    return position;
        }
        return npos;
    }

    size_t find(const T *text, size_t position = 0) const { return find(text, position, __builtin_strlen(text)); }

    size_t find(const basic_string &text, size_t position = 0) const { return find(text.data, position, text.size()); }
    const T *c_str() const { return data; }
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    basic_string &operator=(const T *text);
    basic_string &operator=(const basic_string &other) { return assign(other); }
    Allocator get_allocator() const { return Allocator(); }
    basic_string &assign(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator = this->get_allocator();
            T *const text = other.rep()->_M_grab(allocator, other.get_allocator());
            rep()->_M_dispose(allocator);
            data = text;
        }
        return *this;
    }
    int compare(const T *text) const;
    // The comparison where retail expanded it.
    bool equals(const T *text) const
    {
        const size_t length = size();
        const size_t otherLength = __builtin_strlen(text);
        if (Traits::compare(data, text, length < otherLength ? length : otherLength) != 0)
            return false;
        return length == otherLength;
    }
    basic_string &replace(size_t position, size_t count, const basic_string &text)
    {
        return replace(position, count, text.data, text.size());
    }
    basic_string &replace(size_t position, size_t count, const T *text, size_t length)
    {
        _M_check(position, "basic_string::replace");
        count = _M_limit(position, count);
        _M_check_length(count, length, "basic_string::replace");
        bool isLeft;
        if (_M_disjunct(text) || rep()->isShared())
            return _M_replace_safe(position, count, text, length);
        else if ((isLeft = text + length <= data + position) || data + position + count <= text) {
            size_t offset = text - data;
            if (!isLeft)
                offset += length - count;
            _M_mutate(position, count, length);
            _M_copy(data + position, data + offset, length);
            return *this;
        } else {
            const basic_string temporary(text, length);
            return _M_replace_safe(position, count, temporary.data, length);
        }
    }
    size_t _M_check(size_t position, const char *name) const
    {
        if (position > size())
            __throw_out_of_range(name);
        return position;
    }
    void _M_check_length(size_t oldLength, size_t newLength, const char *name) const
    {
        if (_Rep::MAX_SIZE - (size() - oldLength) < newLength)
            __throw_length_error(name);
    }
    size_t _M_limit(size_t position, size_t count) const
    {
        const bool isInside = count < size() - position;
        return isInside ? count : size() - position;
    }
    bool _M_disjunct(const T *text) const { return text < data || data + size() < text; }
    basic_string &_M_replace_safe(size_t position, size_t oldLength, const T *text, size_t newLength)
    {
        _M_mutate(position, oldLength, newLength);
        if (newLength)
            _M_copy(data + position, text, newLength);
        return *this;
    }
    void _M_mutate(size_t position, size_t oldLength, size_t newLength);
    static void _S_copy_chars(T *destination, const T *first, const T *last)
    {
        _M_copy(destination, first, last - first);
    }
    __attribute__((used)) static void _M_copy(T *destination, const T *source, size_t count)
    {
        if (count == 1)
            *destination = *source;
        else
            __builtin_memcpy(destination, source, count);
    }
    basic_string(const T *text, size_t length, const Allocator &allocator = Allocator())
        : data(_S_construct(text, text + length, allocator))
    {
    }

    static const size_t npos = static_cast<size_t>(-1);

private:
    template <class Iterator>
    static T *_S_construct(Iterator first, Iterator last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return _Rep::empty().text();
        if (__builtin_expect(isNullPointer(first) && first != last, 0))
            __throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        // Inferred: one read of the place instead of two; that gives the operands at +0x110c (round 54).
        T *const text = rep->text();
        _S_copy_chars(text, first, last);
        rep->setLengthAndSharable(length);
        return text;
    }

    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

}

namespace std {
template <class T, class Traits, class Allocator>
basic_string<T, Traits, Allocator> operator+(const basic_string<T, Traits, Allocator> &left, const T *right);
template <class T, class Traits, class Allocator>
basic_string<T, Traits, Allocator> operator+(const T *left, const basic_string<T, Traits, Allocator> &right);
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);
int Strcpy_s(char *destination, unsigned int size, const char *source);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

// Short texts live in the object; a length byte of -1 marks one on the heap.
class String {
public:
    String(const char *text)
    {
        local.length = 1;
        local.text[0] = 0;
        if (text) {
            const int length = strlen(text);
            resize(length);
            Strcpy_s(data(), length + 1, text);
        }
        hash = -1;
        unknown_13 = false;
    }
    ~String()
    {
        if (isOnHeap())
            free_internal(heap.text, heap.capacity);
    }
    void resize(int length);

private:
    bool isOnHeap() const
    {
        return local.length == -1;
    }
    char *data() { return isOnHeap() ? heap.text : local.text; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    };
    int hash : 24;
    unsigned int unknown_13 : 1;
};

class StringI : public String {
public:
    StringI(const char *text) : String(text) {}
};

class RefCounted {
public:
    void addRef() const;
};

class ASObject : public RefCounted {
public:
    ASObject(Player *player);
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[56];
};

class ASArray : public ASObject {
public:
    void push(const ASValue &value);
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(int from) : type(NUMBER), flags(0)
    {
        const double number = from;
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ASValue(ASObject *object) : type(OBJECT), flags(0)
    {
        value.object = object;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

}

extern const char *kBundleId;

namespace glwt {

class Referencable {
public:
    Referencable(const Referencable &other);
    virtual ~Referencable();

protected:
    Referencable *target; // The counted object of a reference.
};

template <class T>
class ObjectArray : public Referencable {
public:
    unsigned int Size() const { return last - first; }

    unsigned char unknown_08[16];
    T *first;
    T *last;
};

template <class T>
class ObjectArrayRef : public Referencable {
public:
    virtual ~ObjectArrayRef() {}
    unsigned int Size() const
    {
        if (IsNull())
            return 0;
        return array()->Size();
    }
    bool IsNull() const
    {
        if (array())
            return false;
        return true;
    }
    T &operator[](unsigned int index) { return !IsNull() && index < array()->Size() ? array()->first[index] : none; }

private:
    ObjectArray<T> *array() const { return static_cast<ObjectArray<T> *>(target); }

    T none; // Returned for an index out of range.
};

}

namespace iap {

class StoreItem {
public:
    const char *GetUid() const;
    const char *GetProperty(const char *name) const;
    double GetDoubleProperty(const char *name) const;
    int GetAmount() const;
    int GetBonusAmount() const;
    double GetBonusAmountPercent() const;
    bool HasAmountPromotion() const;
    const char *GetPrice() const;
    const char *GetRegularPrice() const;
    const char *GetCurrency() const;
};

class InAppStore {
public:
    static InAppStore *GetStoreInstance();
    StoreItem *GetItemInfo(const char *uid);
};

}

class StringManager {
public:
    const char *getString(int id) const;
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

extern bool hasAmountDiscount;

template <class T>
GameString ToString(const T &value);
GameString FormatAmount(const GameString &currency, int item, int amount, bool isBundle);
// Inferred name: the compiler's copy of operator+ for the text "-", 0x5b68b0.
GameString prependMinus(const GameString &text);
int NormalizeDiscountPercent(double percent);
int CalcPriceDiscount(double oldPrice, double price, int amount, double referencePrice, double referenceAmount);
iap::StoreItem *GetMinPriceItem(glwt::ObjectArrayRef<iap::StoreItem *> items, const GameString &currency);
void EraseArray(gameswf::ASArray *array);

template GameString::_Rep *GameString::_Rep::_S_create(size_t, size_t, const GameAllocator<char> &);

// The neighbour ReplaceAll of retail (0x599798): its use of find() and replace() keeps them from being expanded too
// early. It matches in src/game/core/ReplaceAll.cpp.
extern inline __attribute__((gnu_inline, used)) GameString &ReplaceAll(GameString &text, const GameString &wanted, const GameString &replacement)
{
    if (text.size() == 0 || wanted.size() == 0)
        return text;
    size_t position = 0;
    while ((position = text.find(wanted, position)) != GameString::npos) {
        text.replace(position, wanted.size(), replacement);
        position += replacement.size();
    }
    return text;
}

// Inferred: the two steps give the order of the branches on the result.
inline bool isCash(const GameString &currency)
{
    bool result = true;
    if (currency.compare("cash") != 0)
        result = false;
    return result;
}

// Inferred: the two returns of this and of the next function give the names that decide the operands at +0x584 (round 54).
inline bool isBundleItem(const iap::StoreItem *info)
{
    if (strcmp(info->GetUid(), kBundleId) == 0)
        return true;
    return false;
}

inline bool isWon(const iap::StoreItem *item)
{
    if (strcmp(item->GetCurrency(), "KRW") == 0)
        return true;
    return false;
}

// Fills the list of the shop with the items that sell the given currency, and with the bundle.
void FillIAPArray(gameswf::ASArray *array, glwt::ObjectArrayRef<iap::StoreItem *> items, const GameString &currency)
{
    // The prices of the steps in both shops; only the first step serves as reference.
    const double cashPrices[7] = {0.0, 1.99f, 4.99f, 9.99f, 19.99f, 49.99f, 49.99f};
    const double respectPrices[6] = {0.0, 2.49f, 2.99f, 33.99f, 26.99f, 19.99f};
    const double &firstPrice = currency.compare("cash") == 0 ? cashPrices[1] : respectPrices[1];
    currency.compare("cash");
    EraseArray(array);
    GetMinPriceItem(items, currency);
    const double referencePrice = firstPrice;

    int position = 0;
    for (int i = 0; i < items.Size(); ++i) {
        const iap::StoreItem *info = iap::InAppStore::GetStoreInstance()->GetItemInfo(items[i]->GetUid());
        const bool isBundle = isBundleItem(info);
        if (!info || !(isBundle || currency.equals(info->GetProperty("virtual_cash_type"))))
            continue;

        gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
        gameswf::ASValue value(entry);
        entry->setMember("idx", gameswf::ASValue(i));
        entry->setMember("isBundle", gameswf::ASValue(isBundle));

        GameString title = info->GetProperty("title");
        GameString separator = "CRLF";
        int found = title.find(separator);
        if (found < 0) {
            separator = "|";
            found = title.find(separator);
        }
        const size_t start = found;
        if (found >= 0) {
            const GameString lineBreak = "\n";
            title.replace(start, separator.size(), lineBreak);
        }
        entry->setMember("title", gameswf::ASValue(isBundle ? "" : title.c_str()));

        entry->setMember("regular_amount",
                         gameswf::ASValue(FormatAmount(currency, position, items[i]->GetAmount(), isBundle).c_str()));
        entry->setMember("promo_amount",
                         gameswf::ASValue(FormatAmount(currency, position,
                                                       items[i]->GetAmount() + (isBundle ? 0 : items[i]->GetBonusAmount()),
                                                       isBundle).c_str()));
        hasAmountDiscount =
            items[i]->GetAmount() < items[i]->GetAmount() + (isBundle ? 0 : items[i]->GetBonusAmount());
        entry->setMember("has_amount_discount", gameswf::ASValue(hasAmountDiscount));
        entry->setMember("discount", gameswf::ASValue(""));
        if (!isBundle) {
            if (items[i]->HasAmountPromotion())
                entry->setMember("discount",
                             gameswf::ASValue((ToString(NormalizeDiscountPercent(items[i]->GetBonusAmountPercent())) + "%\n"
                                               + Application::s_application->strings->getString(4307)).c_str()));
        }

        GameString regularPriceText = items[i]->GetRegularPrice() ? items[i]->GetRegularPrice() : "";
        const GameString priceText = items[i]->GetPrice() ? items[i]->GetPrice() : "";
        if (regularPriceText.size() == 0)
            regularPriceText = priceText;
        const double price = items[i]->GetDoubleProperty("price");
        double regularPrice = items[i]->GetDoubleProperty("regular_price");
        if (regularPrice == 0.0) {
            regularPrice = price;
            regularPriceText = priceText;
        }

        char formattedPrice[32];
        char formattedRegularPrice[32];
        if (isWon(items[i])) {
            sprintf(formattedPrice, "%s %s", priceText.c_str(), items[i]->GetCurrency());
            sprintf(formattedRegularPrice, "%s %s", regularPriceText.c_str(), items[i]->GetCurrency());
        } else {
            sprintf(formattedPrice, "%s %s", items[i]->GetCurrency(), priceText.c_str());
            sprintf(formattedRegularPrice, "%s %s", items[i]->GetCurrency(), regularPriceText.c_str());
        }
        bool hasPriceDiscount = false;
        if (abs(static_cast<int>(price - regularPrice)) > 0.001)
            hasPriceDiscount = true;
        entry->setMember("price", gameswf::ASValue(formattedPrice));
        entry->setMember("regular_price", gameswf::ASValue(formattedRegularPrice));

        double discount;
        if (isBundle && !hasPriceDiscount)
            discount = 0.0;
        else
            discount = CalcPriceDiscount(regularPrice, price, items[i]->GetAmount(), referencePrice, 0.0);
            if (discount > 0.0) {
                const bool isCashItem = isCash(currency);
                if (isCashItem) {
                    if (hasPriceDiscount)
                        entry->setMember("discount",
                                         gameswf::ASValue((prependMinus(ToString(discount)) + "%\n"
                                                           + Application::s_application->strings->getString(4308)).c_str()));
                    else if (!items[i]->HasAmountPromotion())
                        entry->setMember("discount",
                                         gameswf::ASValue((ToString(discount) + "%\n"
                                                           + Application::s_application->strings->getString(4306)).c_str()));
                }
                if (!isCashItem && hasPriceDiscount) {
                    entry->setMember("discount",
                                     gameswf::ASValue((prependMinus(ToString(discount)) + "%\n"
                                                       + Application::s_application->strings->getString(4308)).c_str()));
                }
            }
        array->push(value);
        if (!isBundle)
            ++position;
    }
}
