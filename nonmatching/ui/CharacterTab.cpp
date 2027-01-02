// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-access-control
//
// CharacterTab::CharacterTab(Character *, const char *, const char *), 18304 bytes (C1) and 18264 bytes (C2).
// Both match since round 54, each with its own table of stand-ins: CONSTRUCTOR 1 below gives C1 and CONSTRUCTOR 2 gives C2.
// The table is not retail's source. It stands for the state of the inliner's queue in the lost original file, so this file
// stays a draft until the project decides whether it accepts that. The flag -fno-access-control is not retail's either: it
// only lets the stand-ins use private members of the string class from outside the shared header.
//
// Round 54 (what was missing besides the table, each confirmed in both copies by leaving it out alone):
// - Retail's _M_copy tests "count == 1" first, as the library does. With "count != 1" the copy of one character stands in
//   line and memcpy out of line, because GCC predicts the other branch.
// - std::string's destructor is expanded late in retail: three one-byte temporaries get the slots behind those of the lists.
// - _M_clone is expanded late too. Then "if (_M_length)" in it is taken with 39 percent instead of 29, calculated from the
//   order of retail's blocks: the copy has to be between 0.233 and 0.255 of reserve(), and 0.61 * 0.39 = 0.238 fits.
// - appendText needs "used": if its body goes away, GCC expands the body itself for the last call and does not scale the
//   frequencies of the calls in it (0.15 instead of 15), so one reserve() of 16 stays a call.
// - Without the table this source expands 32 calls of reserve() in each copy (24 and 22 sites differ from retail), because
//   reserve() counts 26 instructions until _M_clone is expanded into it. Retail expands 16, so there _M_clone was probably
//   expanded into reserve() before the lists were reached. A later attempt without the table should start here.
// - setstate() no longer needs "used". The notes below are older and describe the draft without the table.
//
// Sections, cut after each call of PushGroup. Addresses are offsets in retail; the numbers are instruction counts in
// retail and here. Shifted branch and literal addresses are ignored. "stack" means equal apart from stack offsets (the
// frame had 444 bytes here and 452 in retail before round 34), "registers" means equal apart from stack offsets and registers.
//    #   C1 offset  retail/here  result       C2 offset  retail/here  result
//    0   0x0        108/108      stack        0x0        108/108      stack
//    1   0x1b0       48/48       stack        0x1b0       48/48       stack
//    2   0x270      127/127      stack        0x270      127/127      stack
//    3   0x46c       13/13       stack        0x46c       13/13       stack
//    4   0x4a0      177/177      stack        0x4a0      177/177      stack
//    5   0x9e4       24/24       stack        0x9e0       24/24       exact
//    6   0xa44       69/69       stack        0xa40       69/69       stack
//    7   0xb58       79/79       stack        0xb54       79/79       stack
//    8   0xc94      161/161      spill order  0xc90      161/161      stack
//    9   0xf18       83/83       stack        0xf14       83/83       stack
//   10   0x1064      89/89       stack        0x1060      89/89       stack
//   11   0x11c8      72/72       registers    0x11c4      72/72       stack
//   12   0x12e8      19/19       registers    0x12e4      19/19       stack
//   13   0x1334     516/557      lists        0x1330     533/610      lists
//   14   0x1b44     280/324      lists        0x1b84     279/350      lists
//   15   0x1fa4     523/669      lists        0x1fe0     604/725      lists
//   16   0x29dc      96/96       stack        0x2b60      96/98       differs
//   17   0x2b5c     311/311      stack        0x2ce0     311/310      differs
//   18   0x3038     889/638      lists        0x31bc     784/524      lists
//   19   0x3e1c     305/323      lists        0x3dfc     305/308      lists
//   20   0x42e0      27/27       stack        0x42c0      27/27       registers
//   21   0x434c     187/187      stack        0x432c     187/187      stack
//
// Zero stores: retail stores the zeros at +400 and +404 before the four fields that share the next zero; here they come
// later (solved in round 35, see below).
// Tried: 60 orders of the assignments, 42 positions of x, y and z, 11 forms of the loops over the arrays, chained
// assignments and an initialiser list. None gives retail's order.
//
// Lists: GCC inlines other calls to basic_string::reserve than retail does. Both constructors reach the limit of
// --param large-function-growth, and 16 of the 40 calls are inlined, as in retail. The calls appear to have equal
// priority, so the order of GCC's heap would decide which ones are chosen; it changes when other functions are
// added to the file, and retail compiled the class together with Character.cpp. C1 and C2 also differ from each other.
// Retail in address order (R = call, C = inlined, | = next list; the last group is out-of-line blocks):
//   C1 RRRC|CRRR|CRCR|RRRR|RRRR|RCRRCRCRCCRCRRCCCCCC
//   C2 RRRC|CRRC|RRCC|RCCR|RRCC|CCRRRCCRCRCRRRRRRCRR
// Tried: limits from 80 to 1000, onSetValue before or after the constructor in the same file, 1 to 44 further callers
// of reserve before the constructor, and explicit instances of every combination of the string members on the way to
// reserve. Each changes the pattern; none gives retail's (at best 12 of the 40 places differ).
//
// Round 8: which reserve calls each constructor expands in retail. These are the only calls whose number or kind
// differs between C1 and C2. Each append of the five lists contains two calls of reserve, one for a text inside the
// string (in line) and one for a text outside it (out of line). The out-of-line calls were assigned by the address
// they jump back to. First letter: in line, second letter: out of line; R = call, C = expanded; four appends per list.
// In these notes "outer call" is the one in line (o) and "inner call" is the one out of line (i).
//   list          C1            C2
//   Action        RR RR RC CR   RR RC RC CR
//   Next action   CR RR RC RC   CR RC RC CR
//   Animation     CR RR CR RC   RR RC CR CR
//   Animation1    RC RC RC RC   RR CR CR RR
//   Animation2    RC RC RC RC   RC RC CR CR
// Only C1 expands: the inner call of appends 8, 12, 13, 14, 15, 16, 19 and 20 and the outer call of append 9.
// Only C2 expands: the inner call of appends 2, 6 and 10 and the outer call of appends 8, 12, 14, 15, 19 and 20.
// No append has both calls expanded. Four appends have none: 1, 2, 6 and 10 in C1; 1, 9, 13 and 16 in C2.
// Both constructors therefore stop after 16 expansions, and only the choice among equal candidates differs.
// Tried in round 8 (idea A): std::string as an extern template, alone and with bodies for its constructors,
// assignment and copy; the same bodies without the declaration; GameString as an extern template; an explicit
// instance of GameString. The first three change the choice; C1 differs in 14 to 28 of the 40 places and C2 in 18 to
// 20, against 24 and 18 for this source; with GameString declared extern or instantiated the lists are not expanded at all.
//
// Round 9. A model of GCC's inliner heap (Fibonacci heap with its keys) predicts all 90 expansions of this source in
// order. All calls of reserve in the lists have the same key, and the limit allows 16 of them for each constructor.
// After one call of an append is expanded, the other one gets a worse key, so no append has both, as in retail. Only
// the state of the heap decides which calls are chosen, and it depends on every inline call of the whole file (retail
// compiled about 380 functions there). About 1.48 million random start states gave neither constructor's list; this
// does not prove that no state does.
// Compiled against the original <string>, <vector> and <sstream> of libstdc++ 4.4.3, alone, with onSetValue and with
// an inline destructor, _M_dispose as a specialisation or not: 6 files, no match; the best had 12 wrong places of 40
// in C1 and 14 in C2.
// Frame: the 8 missing bytes follow from the choice of calls. Variants that expand other calls have retail's 452.
// Zero stores: in sched1 each of the two instructions of the first move of a string (r0 = &button) and of the four
// constants pairs with a store. Here x and y are stored in one cycle, so the zeros at +400 and +404 are issued after
// r0 = &button and get a lower priority in sched2. Three positions of x, y and z and five ways to assign them (vector
// assignment, a set function, a constructor in place, integers, a chain) did not give retail's order.
//
// Round 14, a diagnosis without searches: one parameter at a time, 22 sections cut after the calls of PushGroup and
// numbered as in the table above. E = exact, s = equal apart from stack offsets, r = equal apart from registers,
// d = same number of instructions, . = another number.
//   parameter                              C1                      C2
//   none                                   dsss.sssdssrr...ss..s.  dsss.Esssssss.......r.
//   large-function-growth=60               drs..srd...dr...r...r.  drsd.srd...dr.......s.
//   large-function-growth=90               dsss.ssssss.........r.  dssE.sEsdssss.......r.
//   large-function-growth=110              dsss.sssdssrr...ss.ds.  dsss.Essdssrr......dr.
//   large-function-growth=150              dssr.srsdssrr.......r.  dssr.srssssrr.......r.
//   large-function-growth=300              dsdr.s...ssdd.........  dsdr.s...ssdd.........
//   hot-bb-frequency-fraction=100          dssr.sssdssrr...rd..s.  dssr.Essdssss.......r.
//   hot-bb-frequency-fraction=2000, 10000  as without              as without
// Without effect: inline-unit-growth 0 to 200, large-unit-insns=100000, large-function-insns 1000 to 4000,
// large-stack-frame=1000, its growth, max-inline-insns-auto=60 and max-inline-insns-single. Smaller values of
// large-unit-insns, large-stack-frame and max-inline-insns-auto, and inline-call-cost 8 and 20, leave at most three
// sections equal. No parameter makes more sections equal than the default values. The cause is the inliner, not the
// block frequencies: most sections that differ hold the lists, and the growth limit decides how many calls they expand.
// Round 25. Without literal pools C1 has 4,203 instructions in retail and 4,201 here, and C2 has 4,195 and 4,208. The table
// above was counted again and still holds: all differing counts are in sections 13 to 19 (C1: 13, 14, 15, 18, 19;
// C2: also 16 and 17). Calls of reserve and of _S_create (one for each expanded reserve) in retail and here:
//   section          13          14          15          18
//   C1, retail/here  6+2 / 5+3   2+2 / 1+3   8+0 / 3+5   8+12 / 15+5
//   C2, retail/here  5+3 / 3+5   2+2 / 0+4   4+4 / 1+7   13+7 / 20+0
// Both copies call reserve 24 times and expand it 16 times, in retail and here. No statement is missing.
// Zero stores, two attempts: single moves of eight assignments (48 builds) and a climb over their order (50). Differing
// instructions went from 10 to 6 with weaponAccuracy first, but the constant 1 then comes before the constant 2, which
// retail does not have; not adopted.
// Lists, three attempts, wrong places of 40 in C1 and C2 (this source: 24 and 18):
// - GameAllocator without its own copy constructor or destructor: no effect in any combination. length() marked "used" or as a
//   call of strlen, with "used" on _M_copy and operator+= (48 builds): at best 11 in C1, with 21 in C2.
// - Late length() with "used" on operator+=, _M_copy, both forms of append and _M_clone (32): at best 11 and 21, or 21 and
//   15. With "used" on _M_clone no call of reserve is expanded.
// - Separate guards and nested tests in reserve, append, _M_disjunct and _M_check_length (48): at best 12 and 22, or 13
//   and 15.
// No form gives the list of either constructor, so none was adopted: a better count for one copy is chance here.
// Round 26, a calculation from -fdump-ipa-inline-details. Sizes are GCC's own estimates. Each constructor has 2,090 before
// inlining, so large-function-growth allows 2 * 2,090 = 4,180.
//   step                                     size after it (C1 and C2)   limit
//   1 getInstance                     +29    2,119                       4,180
//   6 operator<<                      +17    2,221                       4,180
//   20 operator+= of the lists        +61    3,441                       4,180
//   reserve, expansions 1 to 16       +45    3,486, 3,531, 3,576, 3,621, 3,666, 3,711, 3,756, 3,801,
//                                            3,846, 3,891, 3,936, 3,981, 4,026, 4,071, 4,116, 4,161
//   reserve, 17th                     +45    4,206, refused              4,180
//   1 operator<<                      +17    4,178                       4,180
// Retail also expands 16 calls in each copy. With a size S before inlining, 16 fit and 17 do not if S is 2,071 to 2,115, and the
// last operator<< needs 2,088. The limit was therefore 4,176 to 4,230 at every step, in both copies. This source fits.
// Expanded calls of reserve by append (o = text inside the string, i = text outside it):
//   C1, retail  3i 4o 5o 7i 8i 9o 11o 12i 13i 14i 15i 16i 17i 18i 19i 20i
//   C2, retail  2i 3i 4o 5o 6i 7i 8o 10i 11o 12o 14o 15o 17i 18i 19o 20o
// All 40 candidates have the key 285 and the growth 45 while the 16 are chosen, so neither the keys nor the limit tell the retail
// sites from the others. Only the state of the heap is left, which the other functions of retail's file decide.
// Two attempts for forms that could change the candidates:
// - Accessors declared in CharacterTab for the character, isCurrentPlayer() and the weapons, plain or "used" (14 builds):
//   they are expanded early, and the code stays the same.
// - A helper for one entry of a list or for one text and its separator (24): 12 to 19 expansions in place of 16. So
//   retail calls operator+= directly in the loops.
// Neighbours in retail by address: Character::setRandomAnimation, onSetLod, updateShader and updateSpecValues before
// the constructors; onSetValue, Character::addToDebugger, removeFromDebugger, setCollisionMask, addHealth,
// updateState and debug after them. This draft contains none of these functions.
// Round 27. build/shared/inlineheap.py replays the queue of GCC's inliner and gives all 90 expansions of this source in order, in
// both copies. The reverse question, which other entries in the queue give retail's sites, has no answer so far. Distance =
// wrongly chosen plus missing calls in both copies, 64 at most; this source has 42.
// - In retail's own file only the constructors call operator+= and _S_create of this string, and reserve is called by them and
//   by operator+= only (bl instructions from 0x560000 to 0x599128). The calls that other functions share are those of
//   WeaponManager::getInstance and of the engine string's destructor. All 3,840 orders of the five candidates with these callers,
//   as far as src/game has them, before or behind the constructors: at best 28.
// - A search with free further entries (248,000 states of the queue, 640 starts): at best 18. So a fit would need entries of the
//   about 380 other functions, whose number and keys are not known. No state was good enough for a build.
// - Retail expands 20 inner calls (i) of 32. Of 1,500 random states with this source's candidates 2 had 20 or more, most had 4
//   to 11. The builds of round 9 with the original <string> and <sstream> that expand 16 calls have 14 to 21. This suggests
//   that retail's queue held many more entries while the lists were expanded, as the original headers bring them.
// The replay holds for this file only: of 78 matched files of the retail unit it gives 44 exactly, because it does not know all
// limits for functions that are not declared inline. So the queue of the whole unit cannot be put together from them yet.
// Round 28, what the next worker needs:
// - The best state found has 18 wrong sites. Seed 1 (10 wrong in C1, 8 in C2): keys of foreign entries before the candidates
//   300, 285, 20, 150, 57, 1000, 300, between them 150, 80, 150, 300, 57, 285, 150, 80, after them 80, 300, 1000, 80, 50, 285.
//   Seed 2 (8 and 10): before 1000, 284, between 300, 300, after 285, 1000. C2 comes first in both. The order of the
//   candidates reserve (0), operator+= (1), ~string (2), operator<< (3) and getInstance (4) is 1, 0, 4, 3, 2 and 0, 4, 3, 1, 2.
//   These numbers are fitted and name no functions; they only show what kind of queue comes close.
// - The sign of a much fuller queue: retail expands 20 inner calls, the original headers 14 to 21, other states mostly 4 to 11.
// - So the entries of all functions of the unit (about 380) are needed first, and a replay that also knows
//   max-inline-insns-auto, the growth of the unit and clones. More searches over this file alone will not help.
// Round 32, a diagnosis (C1 decompiled in Ghidra, only the first list read). The table of the sections was
// counted again with the same result.
// Instructions without literal pools, aligned without registers and stack offsets:
//        retail/here   same    other stack slot   other register   only in retail / only here   calls
//   C1   4,203/4,201   2,706   399                521              577 / 575                    491 / 493
//   C2   4,195/4,208   2,603   278                560              754 / 767                    491 / 491
// Almost all unaligned instructions stand in the sections 13 to 19 with the lists, where other calls of reserve are expanded.
// First call in the tree of expanded calls that differs from retail (o, i as above): in C1 the inner reserve of append 1, a call
// in retail and expanded here; in C2 append 2, where retail expands the inner call and this source the outer one.
// One attempt, calculated without builds: other sizes of reserve, operator+=, ~basic_string, operator<< and getInstance, in any
// order (127,000 random states of the queue, 115,000 different results): at best 20 wrong of 64, this source has 42. So another
// form of these five functions alone most likely does not give retail's choice either.
// Round 33 (six sets of explicit instances, one build each, none adopted). Retail's own file keeps one copy of a member of
// GameString, operator+=(const char *) at 0x595e4c. Other members have copies that earlier files emitted, for example
// ~basic_string() at 0x3f5104 and append(const char *) at 0x405644. Wrong sites of reserve in C1 + C2, of 64:
//   this source                                          24 + 18 = 42
//   GameString::~basic_string()                          25 + 23 = 48, 15 expansions in each copy
//   GameString::append(const char *)                     no reserve is left in the constructors, unlike retail
//   GlitchString::~basic_string()                        24 + 22 = 46
//   operator<< for a text "used"                         42, the same sites
//   both destructors                                     25 + 21 = 46, 15 expansions
//   GameString::operator+= and ~GlitchString()           24 + 16 = 40
// 16 sites chosen by chance from 40 give about 19 + 19 = 38 wrong ones, so none of these sets, nor this source, is closer to
// retail than chance. Small changes of this number are therefore no progress.
// Round 34 (both constructors decompiled in Ghidra; three attempts). The string operations of all five lists were compared one by
// one: number of texts, literals, temporaries, constructors and the four calls of operator+= in front of the last loop are the
// same in retail and here. A build with the library's own headers also has retail's calls, in number and kind.
// - One difference was found outside these lists. In the list of teleporters retail calls operator<< for a text three times, in
//   both copies, while this source expanded one. So the seventh operator<< did not fit after the 16 calls of reserve. The
//   conclusion of round 26 that it did is wrong. With the real headers operator<< counts 22 instructions, here it had 21, because
//   setstate() was expanded early. 2,090 + 29 + 6 * 18 + 20 * 61 + 16 * 45 = 4,167, and another 18 pass the limit of 4,180. With
//   a late setstate() the frame has retail's 452 bytes and both copies have retail's 491 calls.
// - A string stream that derives from istream and ostream, as in the library, corrects the order of two addresses in section 19.
// - Sections 1 to 10, 16, 17 and 19 to 21 are now equal apart from stack offsets in C2. The same holds in C1, where section 8
//   still has two instructions in another order. The table above is older.
// - Aligned instructions that are fully the same before round 34: 2,706 in C1 and 2,603 in C2. Now: 3,022 and 2,833.
// - Wrong sites of reserve: 18 + 20 = 38, which is chance. With the matched onSetValue in front of or behind the constructors,
//   and with length() or _M_copy late, nine builds have 32 to 48. None was adopted.
// Round 35 (both constructors and the file's static initializer at 0x598608 decompiled in Ghidra).
// - Zero stores solved: section 0 is equal apart from stack offsets in both copies. In sched1 a store shares its cycle with one
//   instruction that is not a store through r3. If x and y, or animationScale and movementScale, stand next to each other, their
//   two fsts share a cycle, and the move of &button to r0 comes before the zeros at +400 and +404. With an integer
//   between each of these two pairs it comes behind them, as in retail. A single pair is not enough. Of 28 orders with an integer
//   in both places the 15 that assign all integers before movementScale give retail's code. They cannot be told apart, so the
//   order below is one of 15 and was chosen by this search (one attempt).
// - Sites of reserve, four attempts, none adopted. Scratch units joined the constructors and onSetValue with the other functions
//   of Character, in the order of retail's addresses. The tab stood in a namespace of its own, so strings and getInstance() were
//   not shared with the other functions. Wrong sites in C1 + C2, of 64; chance is about 38:
//     57 matched sources of Character, tab behind or in front     16 + 12 = 28 or 24 + 20 = 44
//     about 365 functions of Character, tab at retail's place     22 + 18 = 40, the same with -fno-toplevel-reorder and with
//                                                                 -finline-limit=300 -fno-unit-at-a-time
//     the same with the library's own headers for the tab         16 + 16 = 32
// - Eight builds of the last unit, each without one other function: the sites changed in seven of them, to 26 to 42. So one
//   function too many or too few is enough to choose other sites, and 28 or 26 is no progress. Only a complete unit with the
//   right inline functions and shared strings can give retail's sites; single neighbours or instances cannot.
// - The static initializer holds std::ios_base::Init, three floats, 16 AllInOneDefinition and one type object. It has no static
//   string or stream, so it does not keep a function of the strings in the queue.
// Left: the sites of reserve in the sections 13 to 15 and 18. Registers in 11 and 12 and three instructions of section 8 in C1
// were not tried again, because they may follow from those sites.
// Round 52, five attempts with the joined unit of the whole retail file (scratch: build/workers/w04/r52/, see its README).
// The source here is unchanged. The unit now holds all 382 functions of the address range and shares std::string, GameString,
// std::vector and getInstance() of two managers between the tab and Character. Wrong sites in C1 + C2, of 64 (about 38 by
// chance):
//   renewed unit, strings not shared        20 + 26 = 46 at retail's place, 14 + 22 = 36 behind the unit
//   shared strings and managers             20 + 8 = 28 at retail's place, 20 + 16 = 36 behind the unit
//   equal helpers merged                    16 + 22 = 38; also without the mark "used" 18 + 28 = 46
//   destructor inline, as retail's weak one 18 + 22 = 40
//   vector operators late / _M_dispose as in the library / both   36 / 36 / 40
// Each has 16 expansions in both copies. 46 builds, 44 of them with one doubtful element changed, gave 30 to 46, 38 on
// average. So the 28 is most likely chance too.
// - GameString::_Rep::_M_dispose() is an inline candidate in retail and no specialisation: with the library's own body
//   ~CharacterTab() (312 bytes) and Character::onAnimationStart() get retail's size in the unit.
// - Vector3::operator+ and operator- are candidates as well: retail calls them 21 and 15 times in this file and expands them
//   elsewhere.
// - 340 of 384 functions found in leases.tsv have retail's size in the unit. Most others expand getInstance() or push_back()
//   where retail calls them. In our queue these checked calls are expanded late, from about number 850 of 909, after 9,900 of
//   12,800 instructions of growth, while the sizes before inlining already add up to 42,431. If the limit is the default 30
//   percent, retail's queue had at least about 2,000 more instructions of growth before that point. So the unit still lacks
//   many late inline calls.
// Round 53, six attempts with the joined unit (scratch: build/workers/w04/r53/, see its README). The source here is unchanged.
// The object of the unit called 31 functions that are weak in .dynsym and that it did not define; with their own weak calls, and
// with names that the scratch namespaces had hidden, the set has 66 functions. It now has the bodies of most of them: the
// Tweakable and CTweakable members, quaternion, getInstance() of CHudManager and WantedLevelManager, four virtual members of
// LevelObject, and the vectors of MeshInfo, LodMesh and ModuleInfo. Left out are the setParameter group, getId,
// GameObjectBasic::Read and the other virtual members of LevelObject (notify, IsVisible, hasLod, canDelete, getLockOffset).
// The start of the unit rose from 42,431 to about 44,300 insns. That is 1,900 and not the 6,700 that were expected.
// Functions of Character and CharacterTab with retail's size, of 393: 340 (of 384) before, 348 with the small bodies, 360 with
// the vectors, 362 with CustomAlloc(size) in place of CustomAlloc(size, 0).
// -finline-limit=300, the value in the NDK's setup.mk, explains which vector members retail keeps apart: _M_fill_insert of
// Group, ModuleInfo, LodMesh and AllInOneInfo* and push_back of MeshInfo are functions of their own, while _M_insert_aux is
// always inside push_back. Without the flag GCC expands all of them early. PushGroup (272), Construct (4,108) and
// _M_fill_insert<AllInOneInfo*> (692) then get retail's size. The count falls to 351, because other calls are expanded later
// than in retail.
// Order of the heap with the flag: nearly every expansion that retail lacks has a priority above about 5,400, at 56,430 insns,
// where the unit ends at 57,590. So retail stopped about 1,160 insns earlier. That equals about 900 insns that our sources hold
// in their text and retail got from inline functions, or a start that is 3,870 insns smaller. About 400 insns are duplicates of
// library members in the foreign files.
// Wrong sites in C1 + C2, of 64: 36, 42, 46, 36, 42, and 32 to 40 in the seven builds of the last attempt. All of them are
// chance. The expansions of reserve come early in the order, so the limit of the unit does not choose them; the history of the
// heap does.
#define CONSTRUCTOR 1

#include "../../src/game/ui/CharacterTab.h"

// The string streams have no names in retail; their offsets follow the call sites.
namespace std {

class ios_base {
public:
    enum iostate { badbit = 1 };

protected:
    int unknown_00[5];
    int state;
};

inline ios_base::iostate operator|(ios_base::iostate left, ios_base::iostate right)
{
    return ios_base::iostate(int(left) | int(right));
}

class ios : public ios_base {
public:
    void clear(iostate newState);
    void setstate(iostate newState) { clear(iostate(state | newState)); }

private:
    // The padding is int: with -fstack-protector an array of characters would move the whole stream in the frame.
    int unknown_18[28];
};

class ostream : virtual public ios {
public:
    ostream &operator<<(int value);
    ostream &operator<<(unsigned int value);
};

ostream &__ostream_insert(ostream &stream, const char *text, int size);

inline ostream &operator<<(ostream &stream, const char *text)
{
    if (!text)
        stream.setstate(ios_base::badbit);
    else
        __ostream_insert(stream, text, char_traits<char>::length(text));
    return stream;
}

class stringbuf {
public:
    string str() const;

private:
    int unknown_00[10];
};

class istream : virtual public ios {
private:
    int lastCount; // name inferred
};

class iostream : public istream, public ostream {
};

// Offsets follow the retail call sites; the stream has no names in retail.
class stringstream : public iostream {
public:
    stringstream();
    ~stringstream();
    string str() const { return buffer.str(); }

private:
    stringbuf buffer;
};

}


extern bool gDebugAnimationTree;
extern bool gDebugScreenTargeting;
extern bool gDebugAim;
extern bool gDisableCarButtonWhenPassenger;
extern bool g_grenadesInSelector;
extern bool g_oldCalculateRotation;
extern int g_minCone;
extern int g_maxCone;
extern const char *animationSetNames[235];

// Stand-in: an explicit instance for the other callers that this destructor has in retail's own file. It keeps its body, so
// GCC expands it late, as in retail. That gives the slots of three one-byte temporaries.
template std::string::~basic_string();

namespace std {

// The library tests for one character first. The shared header has the two branches the other way round.
template<> inline void GameString::_M_copy(char *target, const char *source, unsigned int count)
{
    if (count == 1)
        char_traits<char>::assign(*target, *source);
    else
        char_traits<char>::copy(target, source, count);
}

// Stand-in: "used" stands for the other callers in retail's own file. GCC then expands this function late, and the copy in
// it is less likely, which gives the order of the blocks behind the lists. The body is that of the shared header.
template<> __attribute__((used)) inline char *GameString::_Rep::_M_clone(const GameAllocator<char> &allocator, unsigned int extra)
{
    const unsigned int requested = _M_length + extra;
    _Rep *const copy = _S_create(requested, _M_capacity, allocator);
    if (_M_length)
        _M_copy(copy->_M_refdata(), _M_refdata(), _M_length);
    copy->_M_set_length_and_sharable(_M_length);
    return copy->_M_refdata();
}

}

// Stand-in, not retail's source: retail writes "range += text" in the loops below. Each += holds two calls of reserve(),
// one for a text outside the string and one for a text inside it. All 40 calls in the loops look equal to GCC's inliner,
// which expands 16 of them in each constructor. Which ones it takes follows from the state of its queue in the lost
// original file. The table gives retail's choice, and appendText() is operator+= with that choice made by hand.
enum Expanded { NONE, OUTSIDE, INSIDE };

#if CONSTRUCTOR == 1
enum {
    ACTION_NUMBER = NONE, ACTION_EQUALS = NONE, ACTION_NAME = OUTSIDE, ACTION_END = INSIDE,
    NEXT_ACTION_NUMBER = INSIDE, NEXT_ACTION_EQUALS = NONE, NEXT_ACTION_NAME = OUTSIDE, NEXT_ACTION_END = OUTSIDE,
    ANIMATION_NUMBER = INSIDE, ANIMATION_EQUALS = NONE, ANIMATION_NAME = INSIDE, ANIMATION_END = OUTSIDE,
    ANIMATION1_NUMBER = OUTSIDE, ANIMATION1_EQUALS = OUTSIDE, ANIMATION1_NAME = OUTSIDE, ANIMATION1_END = OUTSIDE,
    ANIMATION2_NUMBER = OUTSIDE, ANIMATION2_EQUALS = OUTSIDE, ANIMATION2_NAME = OUTSIDE, ANIMATION2_END = OUTSIDE
};
#else
enum {
    ACTION_NUMBER = NONE, ACTION_EQUALS = OUTSIDE, ACTION_NAME = OUTSIDE, ACTION_END = INSIDE,
    NEXT_ACTION_NUMBER = INSIDE, NEXT_ACTION_EQUALS = OUTSIDE, NEXT_ACTION_NAME = OUTSIDE, NEXT_ACTION_END = INSIDE,
    ANIMATION_NUMBER = NONE, ANIMATION_EQUALS = OUTSIDE, ANIMATION_NAME = INSIDE, ANIMATION_END = INSIDE,
    ANIMATION1_NUMBER = NONE, ANIMATION1_EQUALS = INSIDE, ANIMATION1_NAME = INSIDE, ANIMATION1_END = NONE,
    ANIMATION2_NUMBER = OUTSIDE, ANIMATION2_EQUALS = OUTSIDE, ANIMATION2_NAME = INSIDE, ANIMATION2_END = INSIDE
};
#endif

// The same reserve() under a second name without a body, so that GCC can only call it.
void callReserve(GameString &text, unsigned int count) __asm__("_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj");

template<int Site> __attribute__((used)) inline GameString &appendText(GameString &text, const char *other)
{
    const unsigned int count = std::char_traits<char>::length(other);
    if (count) {
        text._M_check_length(0, count, "basic_string::append");
        const unsigned int length = count + text.size();
        if (length > text.capacity() || text._M_rep()->_M_is_shared()) {
            if (text._M_disjunct(other)) {
                if (Site == OUTSIDE)
                    text.reserve(length);
                else
                    callReserve(text, length);
            } else {
                const unsigned int offset = other - text._M_data();
                if (Site == INSIDE)
                    text.reserve(length);
                else
                    callReserve(text, length);
                other = text._M_data() + offset;
            }
        }
        GameString::_M_copy(text._M_data() + text.size(), other, count);
        text._M_rep()->_M_set_length_and_sharable(length);
    }
    return text;
}

CharacterTab::CharacterTab(Character *character, const char *prefix, const char *suffix)
    : CTweakable(Application::s_application->device), character(character)
{
    char title[64];
    if (character->isCurrentPlayer())
        sprintf(title, "%sPlayer%s", prefix, suffix);
    else
        sprintf(title, "%s%s%s", prefix, this->character->getIdString().c_str(), suffix);
    instanceName = title;

    for (int i = 0; i < 168; ++i)
        properties[i] = false;
    unknown_110 = false;
    unknown_111 = false;
    unknown_112 = false;
    x = 0.0f;
    action = 0;
    nextAction = 0;
    y = 0.0f;
    z = 0.0f;
    animationScale = 1.0f;
    weapon = 0;
    armorPercent = 0;
    movementScale = 1.0f;
    moveInCover = 1.0f;
    wantedLevel = 0;
    healthLevel = 0;
    ai = 2;
    animationTransition = 125;
    healthPercent = 100;
    weaponAccuracy = 1;
    strengthLevel = 0;
    drivingLevel = 0;
    shootingLevel = 0;
    sprintDuration = 0;
    healthCapacity = 0;
    strikingDamage = 0;
    damageAbsorption = 0;
    firingDamage = 0;
    vehicleAcceleration = 0;
    button = "{button}";

    PushGroup("General");
    registerVariable("Print", button);
    RegisterVariable("Health percent", healthPercent);
    setRangeDesc("Health percent", "[0,100]", "");
    if (this->character->isCurrentPlayer()) {
        RegisterVariable("Armor percent", armorPercent);
        setRangeDesc("Armor percent", "[0,100]", "");
        RegisterVariable("Armor absorb", this->character->armorAbsorption);
        setRangeDesc("Armor absorb", "[0,100]", "");
        char range[16];
        sprintf(range, "[0,%d]", 5);
        RegisterVariable("Wanted level", wantedLevel);
        setRangeDesc("Wanted level", range, "");
    }
    registerVariable("Movement scale", movementScale);
    setRangeDesc("Movement scale", "[1,50]", "");
    PushGroup("Gravity");
    verticalGravity = 0.0f;
    registerVariable("Vertical", verticalGravity);
    setRangeDesc("Vertical", "[-1,1]", "Amplified by movement scale. Wiggle it!");
    registerVariable("Reset", button);
    popGroup();
    registerVariable("Invulnerable", character->invulnerable);
    registerVariable("Poll for cover", character->pollForCover);
    registerVariable("Debug", character->debug);
    registerVariable("Debug AI", character->debugAI);
    registerVariable("Debug animation", character->debugAnimation);
    registerVariable("gDebugAnimationTree", gDebugAnimationTree);
    registerVariable("Debug sound", character->debugSound);
    registerVariable("Debug cover", character->debugCover);
    registerVariable("Debug damage", character->debugDamage);
    registerVariable("Debug path finding", character->debugPathFinding);
    if (this->character->isCurrentPlayer()) {
        registerVariable("On screen target debug", gDebugScreenTargeting);
    } else {
        registerVariable("Target player", button);
        registerVariable("Target player target", button);
        registerVariable("Destination player", button);
    }
    registerVariable("Debug camera", button);
    if (!this->character->isCurrentPlayer()) {
        registerVariable("Make actor", button);
        registerVariable("Release", button);
    }
    canDespawn = this->character->canDespawn();
    registerVariable("Can despawn", canDespawn);
    if (this->character->isCurrentPlayer())
        registerVariable("Respawn", button);
    else if (this->character->isActor())
        registerVariable("Disable", button);
    else
        registerVariable("Despawn", button);
    popGroup();

    PushGroup("Misc");
    if (this->character->isCurrentPlayer()) {
        teleporter = -1;
        RegisterVariable("Teleporters", teleporter);
        std::stringstream range;
        for (int i = 0; i < Teleport::s_teleports.size(); ++i) {
            range << i << "=" << Teleport::s_teleports[i]->getName() << ";";
            if (teleporter == -1)
                teleporter = i;
        }
        setRangeDesc("Teleporters", range.str().c_str(), "");
        registerVariable("To teleporter", button);
    }
    PushGroup("Unstuck");
    registerVariable("Teleport to road", button);
    registerVariable("Teleport to sidewalk", button);
    registerVariable("Teleport to park", button);
    registerVariable("Teleport to building", button);
    registerVariable("Teleport to intersection", button);
    registerVariable("Teleport to intersection center", button);
    registerVariable("Teleport to water", button);
    registerVariable("Teleport to death water", button);
    popGroup();
    registerVariable("X", x);
    registerVariable("Y", y);
    registerVariable("Z", z);
    registerVariable("Set position", button);
    registerVariable("Get position", button);
    registerVariable("Marker", marker);
    registerVariable("Go to marker", button);
    registerVariable("Add Marker_test_00", button);
    registerVariable("Add Marker_test_01", button);
    registerVariable("Sandbox", button);
    registerVariable("Swap seat", button);
    registerVariable("Set on fire", button);
    registerVariable("Move to Player targeted vehicle", button);
    registerVariable("Move player out of vehicle", button);
    registerVariable("Toggle collisions", toggleCollisions);
    registerVariable("debug under vehicle", this->character->debugUnderVehicle);
    registerVariable("stealthed", this->character->stealthed);
    registerVariable("Rotate", button);
    registerVariable("g_oldCalculateRotation", g_oldCalculateRotation);
    mass = this->character->getBody()->mass;
    registerVariable("Mass", mass);
    setRangeDesc("Mass", "[0,2]", "");
    if (this->character->isCurrentPlayer()) {
        registerVariable("gDebugAim", gDebugAim);
        registerVariable("Disable Car Button when passenger", gDisableCarButtonWhenPassenger);
        registerVariable("Grenades In Selector", g_grenadesInSelector);
        reputationLevel = StoryManager::getInstance()->getLevel(Player::s_player->getReputation());
        RegisterVariable("Rep level", reputationLevel);
        setRangeDesc("Rep level", "[0,19]", "");
        registerVariable("Followers", button);
        registerVariable("Add medkit", button);
        registerVariable("Sub medkit", button);
        PushGroup("Cash");
        cash = 15;
        RegisterVariable("Cash", cash);
        registerVariable("Add cash", button);
        registerVariable("Sub cash", button);
        popGroup();
    }
    PushGroup("Scale");
    registerVariable("Inflate", button);
    registerVariable("Deflate", button);
    registerVariable("Reflate", button);
    popGroup();
    popGroup();
    PushGroup("Weapons");
    registerVariable("Debug weapon", character->debugWeapon);
    if (!this->character->isCurrentPlayer())
        registerVariable("Debug sweet spot", character->debugSweetSpot);
    if (this->character->weapons)
        unlimitedAmmo = WeaponManager::getInstance()->areAmmoUnlimited(*this->character->weapons);
    registerVariable("Unlimited ammo", unlimitedAmmo);
    RegisterVariable("Weapon accuracy", weaponAccuracy);
    setRangeDesc("Weapon accuracy", "[0,100]", "");
    registerVariable("Firing rate", this->character->firingRate);
    setRangeDesc("Firing rate", "[0,1]", "");
    if (!this->character->isCurrentPlayer()) {
        registerVariable("Min sweet spot", this->character->minSweetSpot);
        setRangeDesc("Min sweet spot", "[0,1]", "");
        registerVariable("Max sweet spot", this->character->maxSweetSpot);
        setRangeDesc("Max sweet spot", "[0,1]", "");
    }
    if (this->character->isCurrentPlayer()) {
        registerVariable("Unlock All Weapons", button);
        registerVariable("Lock All Weapons", button);
        RegisterVariable("min cone", g_minCone);
        setRangeDesc("min cone", "[0,180]", "");
        RegisterVariable("max cone", g_maxCone);
        setRangeDesc("max cone", "[0,180]", "");
    }
    PushGroup("Burst");
    registerVariable("Debug burst", character->debugBurst);
    RegisterVariable("Min burst length", this->character->minBurstLength);
    setRangeDesc("Min burst length", "[0,5000]", "");
    RegisterVariable("Max burst length", this->character->maxBurstLength);
    setRangeDesc("Max burst length", "[0,5000]", "");
    RegisterVariable("Min burst wait", this->character->minBurstWait);
    setRangeDesc("Min burst wait", "[0,5000]", "");
    RegisterVariable("Max burst wait", this->character->maxBurstWait);
    setRangeDesc("Max burst wait", "[0,5000]", "");
    popGroup();
    PushGroup("Weapon");
    weapon = -1;
    RegisterVariable("Weapons", weapon);
    {
        std::stringstream range;
        for (int i = 0; i < 44; ++i) {
            const Weapon *const object = WeaponManager::getInstance()->getWeaponInList(i, *Player::s_player->weapons);
            if (object) {
                range << object->getWeaponType() << "="
                               << GameObjectManager::sGom.definitions[object->id].name << ";";
                if (weapon == -1)
                    weapon = i;
            }
        }
        setRangeDesc("Weapons", range.str().c_str(), "");
        if (this->character->isCurrentPlayer())
            registerVariable("Unlock Weapon", button);
        if (this->character->isCurrentPlayer())
            registerVariable("Lock Weapon", button);
        else
            registerVariable("Set Weapon", button);
        if (this->character->isCurrentPlayer())
            registerVariable("Add Ammo", button);
        damage = 0;
        RegisterVariable("Set Dammage", damage);
        setRangeDesc("Set Dammage", "[0,500]", "");
    }
    popGroup();
    popGroup();

    PushGroup("Targeting");
    registerVariable("Debug target", character->debugTarget);
    registerVariable("Debug notify attacked", character->debugNotifyAttacked);
    registerVariable("Range factor", character->rangeFactor);
    setRangeDesc("Range factor", "[0,10]", "");
    registerVariable("Camera factor", character->cameraFactor);
    setRangeDesc("Camera factor", "[0,10]", "");
    registerVariable("Angle factor", character->angleFactor);
    setRangeDesc("Angle factor", "[0,10]", "");
    registerVariable("Threat factor", character->threatFactor);
    setRangeDesc("Threat factor", "[0,10]", "");
    registerVariable("Targets", button);
    popGroup();
    PushGroup("Guard");
    registerVariable("Debug guard", this->character->debugGuard);
    registerVariable("Stay within zone", this->character->stayWithinZone);
    guardZoneRadius = this->character->guardZoneRadius;
    registerVariable("Guard zone radius", guardZoneRadius);
    setRangeDesc("Guard zone radius", "[0,5000]", "");
    guardDetectionRadius = this->character->guardDetectionRadius;
    registerVariable("Guard detection radius", guardDetectionRadius);
    setRangeDesc("Guard detection radius", "[0,5000]", "");
    guardProximityRadius = this->character->guardProximityRadius;
    registerVariable("Guard proximity radius", guardProximityRadius);
    setRangeDesc("Guard proximity radius", "[0,5000]", "");
    guardDetectionAngle = this->character->guardDetectionAngle;
    registerVariable("Guard detection angle", guardDetectionAngle);
    setRangeDesc("Guard detection angle", "[0,180]", "");
    registerVariable("Go back to post", button);
    popGroup();
    PushGroup("Path");
    registerVariable("Debug path", this->character->debugPath);
    loopPath = false;
    registerVariable("Loop path", loopPath);
    reversePath = false;
    registerVariable("Reverse path", reversePath);
    combatPath = false;
    registerVariable("Combat path", combatPath);
    waitTimer = 0;
    RegisterVariable("Wait timer", waitTimer);
    setRangeDesc("Wait timer", "[0,5000]", "in ms");
    if (this->character->isCurrentPlayer()) {
        registerVariable("Add waypoint", button);
        registerVariable("Delete path", button);
    }
    registerVariable("Set player path", button);
    registerVariable("Remove path", button);
    registerVariable("Print path", button);
    PushGroup("Path finding");
    registerVariable("Triangles", this->character->debugTriangles);
    popGroup();
    popGroup();
    PushGroup("Animation");
    registerVariable("Print animators", button);
    registerVariable("Animation scale", animationScale);
    setRangeDesc("Animation scale", "[0.0f,10.0f]", "");
    registerVariable("Reset animation scale", button);
    RegisterVariable("Animation transition", animationTransition);
    setRangeDesc("Animation transition", "[0,1000]", "Some actions (like moving) will reset this value.");
    registerVariable("Reset animation transition", button);
    registerVariable("Use Animation Motion", this->character->animator.usesAnimationMotion);
    RegisterVariable("Action", action);
    {
        GameString range("");
        for (int i = 1; i < 235; ++i) {
            char number[16];
            sprintf(number, "%d", i);
            appendText<ACTION_NUMBER>(range, number);
            appendText<ACTION_EQUALS>(range, "=");
            appendText<ACTION_NAME>(range, animationSetNames[i]);
            appendText<ACTION_END>(range, ";");
        }
        setRangeDesc("Action", range.c_str(), "");
    }
    RegisterVariable("Next action", nextAction);
    {
        GameString range("0=None;");
        for (int i = 1; i < 235; ++i) {
            char number[16];
            sprintf(number, "%d", i);
            appendText<NEXT_ACTION_NUMBER>(range, number);
            appendText<NEXT_ACTION_EQUALS>(range, "=");
            appendText<NEXT_ACTION_NAME>(range, animationSetNames[i]);
            appendText<NEXT_ACTION_END>(range, ";");
        }
        setRangeDesc("Next action", range.c_str(), "");
    }
    PushGroup("AnimPlayer");
    animation = -1;
    RegisterVariable("Animation", animation);
    {
        GameString range("");
        for (int i = 1; i < 235; ++i) {
            if (animation == -1)
                animation = i;
            char number[16];
            sprintf(number, "%d", i);
            appendText<ANIMATION_NUMBER>(range, number);
            appendText<ANIMATION_EQUALS>(range, "=");
            appendText<ANIMATION_NAME>(range, animationSetNames[i]);
            appendText<ANIMATION_END>(range, ";");
        }
        setRangeDesc("Animation", range.c_str(), "");
    }
    registerVariable("Add animation", button);
    registerVariable("Clear animations", button);
    registerVariable("Play animations", button);
    popGroup();

    PushGroup("Blender");
    animation1 = -1;
    RegisterVariable("Animation1", animation1);
    {
        GameString range("");
        for (int i = 1; i < 235; ++i) {
            if (animation1 == -1)
                animation1 = i;
            char number[16];
            sprintf(number, "%d", i);
            appendText<ANIMATION1_NUMBER>(range, number);
            appendText<ANIMATION1_EQUALS>(range, "=");
            appendText<ANIMATION1_NAME>(range, animationSetNames[i]);
            appendText<ANIMATION1_END>(range, ";");
        }
        setRangeDesc("Animation1", range.c_str(), "");
    }
    animation2 = -1;
    RegisterVariable("Animation2", animation2);
    {
        GameString range("");
        char number[16];
        sprintf(number, "%d", -1);
        range += number;
        range += "=";
        range += "NONE";
        range += ";";
        for (int i = 1; i < 235; ++i) {
            sprintf(number, "%d", i);
            appendText<ANIMATION2_NUMBER>(range, number);
            appendText<ANIMATION2_EQUALS>(range, "=");
            appendText<ANIMATION2_NAME>(range, animationSetNames[i]);
            appendText<ANIMATION2_END>(range, ";");
        }
        setRangeDesc("Animation2", range.c_str(), "");
    }
    registerVariable("Set animation", button);
    lean1 = 0.0f;
    registerVariable("Lean1", lean1);
    setRangeDesc("Lean1", "[-1.0f,1.0f]", "");
    lean2 = 0.0f;
    registerVariable("Lean2", lean2);
    setRangeDesc("Lean2", "[-1.0f,1.0f]", "");
    frame1 = 0.0f;
    registerVariable("Frame1", frame1);
    setRangeDesc("Frame1", "[0.0f,1.0f]", "");
    frame2 = 0.0f;
    registerVariable("Frame2", frame2);
    setRangeDesc("Frame2", "[0.0f,1.0f]", "");
    balance = 0.0f;
    registerVariable("Balance", balance);
    setRangeDesc("Balance", "[0.0f,1.0f]", "");
    popGroup();
    popGroup();
    PushGroup("Behavior");
    if (this->character->getAIController()->getBehavior() == BehaviorManager::PLAYER)
        ai = 0;
    else if (this->character->getAIController()->getBehavior() == BehaviorManager::DIE)
        ai = 1;
    else if (this->character->getAIController()->getBehavior() == BehaviorManager::SHUTDOWN)
        ai = 2;
    else if (this->character->getAIController()->getBehavior() == BehaviorManager::CHARACTER)
        ai = 3;
    RegisterVariable("AI", ai);
    setRangeDesc("AI", "0=PLAYER;1=DIE;2=SHUTDOWN;3=CHARACTER;", "");
    registerVariable("Current behavior state", button);
    registerVariable("Debug properties", this->character->debugProperties);
    PushGroup("Properties");
    registerVariable("WantToRun", properties[WANT_TO_RUN]);
    registerVariable("WantToFollowTarget", properties[WANT_TO_FOLLOW_TARGET]);
    registerVariable("CanFight", character->canFight);
    registerVariable("CanFightPlayer", character->canFightPlayer);
    registerVariable("CanCombatMove", character->canCombatMove);
    registerVariable("CanUseVehiclesInCombat", character->canUseVehiclesInCombat);
    registerVariable("CanUseCoversInCombat", character->canUseCoversInCombat);
    registerVariable("CanGetOutOfVehicle", character->canGetOutOfVehicle);
    registerVariable("CanBeArrested", character->canBeArrested);
    registerVariable("WantToAttack", properties[WANT_TO_ATTACK]);
    registerVariable("WantToUseDeadlyForce", properties[WANT_TO_USE_DEADLY_FORCE]);
    registerVariable("IsScared", character->isScared);
    registerVariable("WantToFlee", properties[WANT_TO_FLEE]);
    registerVariable("WantToEnterVehicle", properties[WANT_TO_ENTER_VEHICLE]);
    registerVariable("WantToHijackVehicle", properties[WANT_TO_HIJACK_VEHICLE]);
    registerVariable("CannotLoseTarget", character->cannotLoseTarget);
    AddColumn();
    registerVariable("WantToExitVehicle", properties[WANT_TO_EXIT_VEHICLE]);
    registerVariable("WantToEjectFromVehicle", properties[WANT_TO_EJECT_FROM_VEHICLE]);
    registerVariable("WantToDrive", properties[WANT_TO_DRIVE]);
    registerVariable("WantToCloseVehicleDoor", properties[WANT_TO_CLOSE_VEHICLE_DOOR]);
    registerVariable("DriveReckless", properties[DRIVE_RECKLESS]);
    registerVariable("PerformingOvertakeManeuver", properties[PERFORMING_OVERTAKE_MANEUVER]);
    registerVariable("PerformingBumpManeuver", properties[PERFORMING_BUMP_MANEUVER]);
    registerVariable("PerformingPitManeuver", properties[PERFORMING_PIT_MANEUVER]);
    registerVariable("PerformingCutoffManeuver", properties[PERFORMING_CUTOFF_MANEUVER]);
    registerVariable("PerformingLayBackManeuver", properties[PERFORMING_LAY_BACK_MANEUVER]);
    registerVariable("PerformingCopStop", properties[PERFORMING_COP_STOP]);
    AddColumn();
    registerVariable("WantToTakeCover", properties[WANT_TO_TAKE_COVER]);
    registerVariable("WantToCover", properties[WANT_TO_COVER]);
    registerVariable("IsScripted", properties[IS_SCRIPTED]);
    registerVariable("ForceScripted", character->forceScripted);
    registerVariable("DesignatedDriver", character->designatedDriver);
    registerVariable("IsHijackable", character->isHijackable);
    registerVariable("IsThrowableOutOfVehicle", character->isThrowableOutOfVehicle);
    registerVariable("CanFlinch", character->canFlinch);
    registerVariable("IsKnockOut", character->isKnockOut);
    registerVariable("IsFallingDown", character->isFallingDown);
    registerVariable("IsFallingDown", character->isFallingDown2);
    registerVariable("IsGettingUp", character->isGettingUp);
    registerVariable("IsBusted", character->isBusted);
    registerVariable("AttackPlayerOnSight", character->attackPlayerOnSight);
    registerVariable("IsWaitinForABeatin", character->isWaitingForABeating);
    registerVariable("WantToMoveInCover", moveInCover);
    setRangeDesc("WantToMoveInCover", "[0,2]", "0 left; 2 right; else stop");
    popGroup();
    registerVariable("Flee", button);
    popGroup();
    PushGroup("Skills");
    RegisterVariable("Health Level", healthLevel);
    setRangeDesc("Health Level", "[0,10]", "");
    RegisterVariable("Strength Level", strengthLevel);
    setRangeDesc("Strength Level", "[0,10]", "");
    RegisterVariable("Driving Level", drivingLevel);
    setRangeDesc("Driving Level", "[0,10]", "");
    RegisterVariable("Shooting Level", shootingLevel);
    setRangeDesc("Shooting Level", "[0,10]", "");
    RegisterVariable("Improve sprint duration", sprintDuration);
    setRangeDesc("Improve sprint duration", "[0,100]", "");
    RegisterVariable("Improve HP capacity", healthCapacity);
    setRangeDesc("Improve HP capacity", "[0,100]", "");
    RegisterVariable("Improve striking damage", strikingDamage);
    setRangeDesc("Improve striking damage", "[0,100]", "");
    RegisterVariable("Improve damage absorption", damageAbsorption);
    setRangeDesc("Improve damage absorption", "[0,100]", "");
    RegisterVariable("Improve vehicule acceleration", vehicleAcceleration);
    setRangeDesc("Improve vehicule acceleration", "[0,100]", "");
    RegisterVariable("Improve firing weapons accuracy and damage", firingDamage);
    setRangeDesc("Improve firing weapons accuracy and damage", "[0,100]", "");
    popGroup();

    if (this->character->isCurrentPlayer()) {
        PushGroup("Custom");
        const glitch::collada::CModularSkinnedMeshSceneNode *const mesh = this->character->GetModularSkinMesh();
        skinModules.resize(mesh->getCategoryCount(), ModuleInfo());
        for (unsigned int i = 0; i < mesh->getCategoryCount(); ++i) {
            const char *const name = mesh->getCategoryName(i);
            skinModules[i].category = name;
            skinModules[i].module = mesh->getCurrentModuleId(i);
            RegisterVariable(name, skinModules[i].module);
            std::stringstream range;
            for (unsigned int j = 0; j < mesh->getCategoryModuleCount(i); ++j) {
                const char *const module = mesh->getModuleName(i, j);
                range << j << "=" << module << ";";
            }
            setRangeDesc(name, range.str().c_str(), "");
        }
        popGroup();
    }
    if (this->character->isCurrentPlayer()) {
        PushGroup("Shaders");
        registerVariable("Lambert power", Character::s_lambertPower);
        setRangeDesc("Lambert power", "[-32,32]", "");
        popGroup();
    }
}
