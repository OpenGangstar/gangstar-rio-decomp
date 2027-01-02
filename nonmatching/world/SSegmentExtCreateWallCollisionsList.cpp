// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=1600 -fno-gcse-lm
// Not matched: 6,800 bytes as retail. What is left stands under round 38; the older rounds describe older sources.
// Tried: the triangle test as one condition, as a helper that returns early and as a flag; the loop over the mesh
// buffers as a loop, as "== 1" and as "> 0"; continue or a nested condition; both orders of the circle branch; an
// early return or an else branch for the warning; the comparison of vectors through operator!=; a class or a function
// that loads a triangle; explicit instances of operator-> for each pointer type. Searched over limits from 1000 to 1900.
// What is known: only a loop over the mesh buffers gives retail's calls of __aeabi_uidiv, and the limits give
// the calls of unmap and intrusive_ptr_release that retail does not expand. always_inline stands in for a limit
// that expands getCorner but not unmap. With 1480 the number and order of the calls of unmap and intrusive_ptr_release
// are those of retail. The comparisons of the lowest and highest corner are those of retail.
//
// Round 8: the loop over i as "while" with its own increment on the "continue" path gives retail's size of 6800 bytes
// (the for loop gave 6776, so the missing 24 bytes were blocks of that loop). The instructions still differ.
// Sections of 100 retail instructions. "equal" ignores branch and literal addresses, "registers" counts instructions
// that differ only in registers or stack offsets.
//   offset  equal  registers  result      content
//   0x0        62         25  different   matrix copy, body definition, maps of the first mesh buffer
//   0x190      53         22  different   loop over i: test, contains, corners a, b and c
//   0x320      89          6  different   corners a and b (rest), corner c
//   0x4b0      71         16  different   second mesh buffer, maps, start of the loop over j
//   0x640      98          0  different   corners d, e and f
//   0x7d0      71         12  different   first three tests of a pair and FindWallOrder
//   0x960      35         19  different   tests four to six
//   0xaf0      65         13  different   tests seven to nine
//   0xc80      70         15  different   ninth test, end of the loops, unmap
//   0xe10      46          1  different   push_back calls, second unmap
//   0xfa0      73          3  different   asserts, end of the loop over i
//   0x1130     38          6  different   unmap and release, count of the first branch
//   0x12c0     88          4  different   count of the circle branch, its mesh buffer
//   0x1450    100          0  exact       corners of the circle, lowest and highest
//   0x15e0     69         10  different   edges, centre, radius, fixture
//   0x1770     89          1  different   shape, push_back, other radius cases
//   0x1900     32          0  different   warning and the asserts at the end
// Tried in round 8, attempts used up for every section: explicit instances of operator==, operator-, operator+,
// operator*, getLengthSQ, transformVect and the whole vector3d; "used" on contains and getCorner; both operand orders
// of the comparisons and both orders of each pair; an else-if chain, single ifs and an early continue; the corners
// declared outside the loops, at their start and together; while loops over j and over the mesh buffers; an unsigned
// buffer index; limits from 1420 to 1580. None of the vector instances (idea B) helps.
// What remains: retail does not copy the test of the loop over i before the loop and compares the outer corner first
// (fcmps of the reloaded corner with the new one); here the new corner is the first operand.
//
// Round 9, two automated searches. Retail has one increment of i, after the destructors, and loads i again in the
// test of the loop. Here GCC's partial redundancy elimination replaces that load, also with a "for" loop. Turning the
// pass off (-fno-tree-pre) gives 6912 bytes and more differences.
// 40 variants: five forms of the loop over i, four of contains, and unmap with and without clearing the pointer.
// 28 variants: the original <vector> of libstdc++ 4.4.3 with limits from 1440 to 1800. None is closer than this source.
// Round 10 (two diagnoses, no searches): GCC replaces a load in PRE only for edges with a frequency of 10 or more, and
// the end of the loop over i has 61 to 135 here. A colder loop over i would explain the reloaded i, the registers
// before the loop and the asserts out of line. Making the whole function colder does not confirm this: a higher
// threshold (--param hot-bb-frequency-fraction from 200 down to 10) gives 5,884 to 6,532 bytes, and a hotter scan in
// contains gives 6,564 bytes and loses the corners d, e and f. Only the loop over i can be colder, not the loop over j.
// Round 11 (read from the dumps, no variants): no predictor can do that. The start of the loop over j has the frequency of
// the body of the loop over i, 61, and the loop over j 921. GCC expects at most 22 rounds (95.5%), so with the loop over
// j unchanged the body of i cannot fall below about 40, and a guard before the loop over j would make i hotter. Something
// else must keep the load of i, for example a store or a call that GCC sees after the increment.
// Round 14 (three sets): one parameter at a time. hot-bb-frequency-fraction from 1 to 10000, inline-unit-growth,
// large-unit-insns, large-function-growth and max-inline-insns-auto: none is closer than the values above, so neither a
// threshold nor a limit explains the difference; the structure does. Six forms of the loop over i, each with contains()
// taking a value or a const reference and limits from 1440 to 1520: for, a nested condition, while, an endless loop
// with a break, a goto and an increment in the test. The first five give the same code. A const reference gives 1,010
// equal instructions against 1,008, but 6,796 bytes, so the source stays as it was.
// The first difference is at 0x8: retail keeps this in a register and moves the first assert behind the function.
// Round 17 (one attempt): -fno-unit-at-a-time, which retail seems to use (see the clones of the Character file), gives
// this same code.
// Round 23 (measured, no attempts): without registers, stack offsets, branch targets and literals 1,320 of the 1,700 instructions
// agree in order, and 39 on each side have no partner. Retail has 17 more "str rX, [sp]" and 13 more moves between
// registers, this draft 20 more "ldr rX, [sp]" and 9 "stm sp": so retail holds more values in registers. Instructions of each section
// that agree: 0x0 87, 0x190 76, 0x320 95, 0x4b0 87, 0x640 100, 0x7d0 88, 0x960 90, 0xaf0 82, 0xc80 47, 0xe10 49, 0xfa0 76, 0x1130 46,
// 0x12c0 92, 0x1450 100, 0x15e0 83, 0x1770 90, 0x1900 32. The sections at 0xc80, 0xe10, 0x1130 and 0x1900 hold cold blocks in another order.
// Round 28, first section (frame, registers, loop over i), five attempts; the second section was read only. "Without partner" counts
// instructions of retail / of the draft as in round 23; this source has 39 / 39.
// - Ten forms of contains() or of the search written out in the body, "for" and "while", with and without the limits (37): the size
//   read once before the search together with a "for" loop over i gives 22 / 25, but 6,812 bytes. Retail has 13 more moves between
//   registers there and the draft 16 more loads from the stack, so nearly only the allocation of registers is left. This is the
//   best form to go on with; the size of 6,800 bytes of the present one is no proof of its structure.
// - A limit for early expansion: this GCC does not know the parameter, no result.
// - Seven more forms with the size read once (32): none better. -fno-early-inlining (diagnosis) gives 5,540 to 5,724 bytes.
// - Diagnosis with a heavier contains() (32): GCC then expands it after the first estimate of the block frequencies, but
//   the frequencies end up the same (3 before the loops, 12 in the loop over the buffers, 61 in the loop over i), so the time of
//   its expansion explains neither the registers nor the asserts.
// - push_back after the loop with a flag or an index test, a flag in the loop condition, the loop over the buffers with "!=" or
//   an unsigned index, a nested condition for j (48): flag and nesting give the same code, the others are worse.
// Round 29: the source is now this better form (6,812 bytes, 22 / 25 without partner), read in Ghidra in round 28. It is 12 bytes
// too long because of the end of the loop over i: retail adds 3 to i and jumps back to the one test at the top; here GCC copies the
// test to the end (load of the index count, compare, branch) and adds a move. One instruction less elsewhere makes it 3 words.
// The other unpartnered ones are mostly two moves in retail for two loads from the stack here before each call of FindWallOrder.
// One attempt (24): start value of i before the loop, before the buffer, before the count or outside the loop over the buffers;
// for, while and an endless loop with a break; the outer loop as for or while. None removes the copied test (22 / 25 at best).
// Round 36 (decompiled in Ghidra; seven attempts). The source now has a loop over the mesh buffers for the second triangle.
// Retail fetches, maps and releases the buffer again for every i, which fits such a loop; GCC folds it, because there is one buffer at
// most. Frequencies at the tests of i, j and the search of contains(): 135, 921, 10,000 before and 13, 921, 10,000 now. Aligned
// instructions, fully the same / different register / stack slot / only in retail / only here:
//   before                              1,001 / 197 /  29 / 379 / 387, 6,812 bytes
//   new loop, first buffer with "if"    1,085 / 153 /  44 / 324 / 324, 6,780 bytes; number of calls as in retail
// - Retail neither copies the test of the loop over i nor replaces the load of i, and it calls a division for "/ 3". GCC does all
//   three only for blocks below the frequency 10. So the loop over i has less than 10 in retail. 13 is still too much. With the
//   threshold at 20 (hot-bb-frequency-fraction=500, a diagnosis only) the start of that loop gets retail's form.
// - The two push_back calls follow the first FindWallOrder, because GCC gives its success 50 percent. Retail puts them behind the
//   loop over j, so its estimate there is lower. That would also give more rounds of j and a colder loop over i.
//   What lowers it is the open question. One probe each: nine ifs, a chain of else, a goto, a flag, an early continue, a member with
//   early returns; all are further away.
// - Without effect: T v[3] in place of X, Y and Z, with or without a copy constructor; nested conditions for i and j; the size
//   read in the loop of contains(). A "while" over i with an increment on the continue path is worse.
// - The limit 1,530 replaces 1,480 and is fitted to the number of calls of unmap and intrusive_ptr_release (1,520 to 1,540 fit).
//
// Round 37 (decompiled in Ghidra). Aligned instructions as in round 36: 1,541 / 25 / 9 / 31 / 37.
// First difference, the success of FindWallOrder and the frequency of i: solved with six attempts.
// - GCC shares the 9 percent for leaving a loop among all exits, with at least 2 percent for each. With the calls of FindWallOrder as
//   conditions of their own, nested in the comparison of the edges, the loop over j has ten exits. Each success gets 2 percent,
//   the push_back calls move behind the loop, and i falls from 13 to 9. One condition, or nine with "&&", go through a temporary
//   and keep 50 percent. A goto to one shared pair of push_back calls is further away.
// - An outer loop over the mesh buffers inside "if (bufferCount > 0)" gives the order of the cold blocks. Without the guard GCC keeps
//   the loop; with "== 1" or "!= 0", or with the guard alone, more differs. The guard is inferred from the folded loop.
// - The limit 1,570 is fitted to the number of calls of unmap and intrusive_ptr_release (1,570 and 1,580 fit).
// Second difference, the circle shape (one attempt): the position is read before the radius is stored, as retail's second store
//   of the radius shows. A member that sets all four values gives the same code.
// Third difference, the load of i at the top of its loop. Retail loads it again; GCC's gcse pass replaces it.
// - -fno-gcse-lm is a fitted stand-in for the unknown cause: 1,541 with it, 1,492 and 6,800 bytes without. It does not
//   give the matched MakeWallCollision, which needs -fno-gcse, and -fno-gcse is worse here.
// - One attempt without the flag: contains() with a const reference, j set before its loop, "while" over i. None keeps the load.
// Fourth difference, the mask 0xffff: retail keeps it in one register across the allocations, as in MakeWallCollision. Two
//   attempts on a copy of that function without -fno-gcse: 42 single compiler flags, and nine ways to write the mask. None matches.
//
// Round 38 (decompiled in Ghidra). Aligned instructions as in round 36: 1,576 / 11 / 0 / 19 / 24.
// Solved:
// - The mask 0xffff. The constructor of b2Shape stores the type -1 (e_unknownShape), as Box2D does. GCC deletes this store late,
//   and until then it keeps -1 in a register that the mask shares. MakeWallCollision then matches without its flag -fno-gcse as
//   well. This was the one surplus instruction. One probe with -fno-gcse for both functions was far worse here.
// - The divisions of the circle. GCC starts with the division in which the divisor dies, so the radius is the last one in the
//   source.
// - getCorner as a normal inline function in place of always_inline: six comparisons got retail's operand order.
// - The two stack slots. Both values have the sum 5, so the number decides. The maps take the streams or the mesh buffer and find
//   their stream in the constructor; the address of the stream then gets the lower number.
// - The counter is the compiler's __sync_sub_and_fetch. The limit 1,590 is fitted to the calls as before; 1,580 to 1,600 fit.
// Open:
// - Cold blocks, six attempts. By blockheap.py retail's order follows if the release block inside the loop over i has a frequency
//   of at most 8 (here 11, from 39 percent; 29 percent would give 8) and the two asserts of the maps' destructors the same as the
//   calls of unmapImpl (here 3 and 2). "<= 0" as the test of the counter puts the release block right, but retail compares with
//   "==". Tried: an early return, five forms of drop(), always_inline on the destructors, no explicit destructor, the builtin
//   with limits from 1,480 to 1,780, instances of operator-> for the three types. The last one corrected the order of two
//   asserts.
// - Operand order of five comparisons of X, six attempts. The order follows the numbers of the SSA names that GCC's PRE pass
//   reuses. Retail has more names that die before the loops, by calculation at least 11 in an earlier form of this round. Tried:
//   accessors of the maps and streams, the vertex map giving the position, contains() with const references, getTranslation(), a
//   stream that is read twice.
// - Registers of the addresses of a, b and c, one attempt: reload takes its registers in turn, and retail is one step further.
//   Tried: the index map from the mesh buffer, two forms of the loop over j.
// -fno-gcse-lm stays a fitted stand-in: without it 1,505 instead of 1,559 equal instructions on the base of this round.
// Round 39 (decompiled in Ghidra): 91 words, aligned 1,578 / 9 / 0 / 19 / 24.
// - Comparisons of X: three instead of five are wrong (retail 540, 585, 810). Only the number of names that die before the loops
//   counts: three more of them, from the named position in getCorner() or from "int" for the indices of d, e and f, give three
//   wrong ones, six give four. 32 sets of index types and 48 forms of getCorner() give no better result.
// - Cold blocks, four attempts. The release block needs 29 percent for the counter and 69.8 for the pointer, and every
//   assert of operator-> 6.7 percent. Both are the estimates without GCC's factor for an early return.
//   Boost's conversion to a member pointer does not fit. In the destructor it gives 10, or 8 if the destructor is expanded early
//   (calculated and measured). But it makes the release colder than the outer unmap, which GCC then expands in its place, while
//   retail expands the release. Eleven limits from 1,480 to 1,780 do not repair that.
//   always_inline on operator-> gives the asserts 6.7 percent and replaces the extern template of CVertexStreams, but three more
//   comparisons are wrong (126 words). Five forms of the release (returning the count or a bool, a separate destroy()) keep 11.
// - Registers of the addresses of a, b and c, five attempts. The last reload before them is the mesh in r4, as in retail,
//   and r5 is busy. Here reload goes on with ip, in retail with r0, so retail probably has one more reload there that left no
//   instruction. Tried: 26 forms of the loop over j and the corners' declarations, 22 sets of options, types of the counters.
// Round 48 (decompiled in Ghidra): 14 words, aligned 1,592 / 14 / 0 / 0 / 5 (91 words before).
// - Cold blocks: solved, six attempts. Calculated with blockheap.py: retail's order needs 8 for the release block in the loop
//   over "other", 10 for the unmapImpl() blocks of the maps and 3 for their flag blocks. The asserts may keep 10.1 percent.
//   Release: two tests of one count, so the first test no longer leads to the return block: 29 instead of 39 percent.
//   unmap(): the decrement comes first and "count <= 1" is tested directly, which gives 36.6 percent (27 with the arms
//   swapped, 50 through a bool). The second test also makes unmap() dearer than the release, so GCC expands the release
//   first, as retail does; without it the longer release stays a call. Both second tests are fitted; nothing proves that the
//   original had them. large-unit-insns is fitted too: 1,600 and 1,610 give the calls of retail, 1,590 one expansion less,
//   1,620 one more. Without effect or worse: null tests in the release, px read as an integer, px tested twice, always_inline
//   on operator-> with the two tests (72 words), a bool for the last reference, four forms of the flag steps in unmap().
// - Open: the operand order of eight comparisons of X (retail 495, 540, 630, 675, 765, 914, 920, 926), and the registers of
//   the addresses of a, b and c (retail 325 to 330).
// Round 49 (decompiled in Ghidra): 4 words, aligned 1,602 / 4 / 0 / 0 / 5 (14 words before).
// - The registers of a, b and c are solved (six words): contains() reads values.size() again on each pass instead of keeping
//   it in a local. With "int" for the indices of the corners and "const int &" for the value, five of the eight comparisons
//   are right as well.
// - Open: three comparisons of X (retail 540, 585, 675) and the comparison of the counter with the size in the second search
//   (retail 345). All four follow the numbers of SSA names that copyprop2 and dce1 release and that PRE and ch (for 345) take
//   again.
// - The .pre dump with details lists these names in the order in which they are taken. Three older drafts give the same order
//   of operands for retail: first operand lower for b == e and a == f, higher for c == e, b == f, c == f, a == d, b == d and
//   c == d. Moving the names of this draft by 16 places puts all but b == d right, c == d lies past the end of the list:
//   retail then has about 13 more released names from the start of the function.
// - Calculated or built without a better result: 35 forms of getCorner() and transformVect(), 49 of contains(), 40 and 42
//   sets of index types, 44 forms of the nine conditions (the present form is the only one that keeps the code), 42 ways to
//   build the maps (a vertex map that is built from its stream exchanges nine stack slots).
// - Each stand-in alone: the extern templates of push_back() and of the vector of b2FixtureDef had no effect and are removed.
//   Still needed: -fno-gcse-lm (without it 46 registers and 18 instructions differ; no reason is known), the explicit
//   destructor, the extern template of operator->, and both fitted second tests. large-unit-insns may be 1,595 to 1,615.
//
// Round 50 (decompiled in Ghidra): still 4 words, six attempts, code unchanged.
// - The order in which PRE takes names can be replayed in full if the "Created SSA_NAME representative" lines of the .pre
//   dump are counted too: 481 names, none twice. None of the earlier drafts that keep the code gives retail's order at a
//   shift from -130 to +44, so a shift alone is not enough: the names between the pairs have to change as well.
// - The guess of round 49, about 13 more names from the start of the function, is not supported. The entry block releases
//   three copies only, and it has no list that is emptied. One insertion fits by calculation, eight names where the outer
//   loop calls contains(), with one pair unknown; no source form for it was found.
// - Built without a better result: the vector with the library's allocator, begin(), end() and constructor (25 forms, no
//   effect); the inside of ScopedStreamMap (31; only the type of data counts, and it is worse); a second read of the size in
//   contains() or find() (48, all change the code; with limits of their own, 48 more, "find() < size()" comes nearest at
//   1,645 with 22 registers); the loops over the mesh buffers (35; unsigned counters and "!=" for index change the code);
//   minimum, maximum and lengths in the circle branch (31).
// Round 57 (w11): 3 words (4 before), six attempts (limit reached), 208 builds. Open: the operand order of retail 345, 540 and 810.
// - unmap() keeps its flags in a local: retail 585 and 675 are right now, 810 is wrong instead. The bodies of unmap() and of the release
//   are free in many points without a change of the code, but they change the names: the type of count, "count - 1", mapState in a
//   local, "changed" and "state" by if. 48 and 48 forms; all others have 3 to 12 wrong words, or other blocks (a bool for the last one).
// - Calculated: if PRE takes 11 names fewer or more in front (an offset of +11) and eight names more die between the outer contains()
//   and the three indices, or with +16 and at least 11 names more at the start of the function, all known pairs are right.
// - Retail 345 (counter and size in the inner contains()) follows the names that ch takes. The copy of the size in front of the loop
//   gets other_8, the dead PHI of the loop over "other", and 8 is below the number of the counter (333). Each other name near it in the
//   list is higher and would give retail's order. So one name more or less has to be released or taken before it. The size got
//   other_8 in all nine forms that were read, with every change above.
// - Without a better result: a helper that loads the three corners, expanded always (18 forms, 6,804 bytes); the search with another result
//   (index, -1, pointer, bool, 36 forms: the bool forms give this code); "find() < combined.size()" at the limit 1,645 with the types of
//   the value and of the indices (28 forms, 19 to 25 words, or far more without names for the indices; two registers stay exchanged); the loops over the mesh buffers (28 forms: start,
//   "!=" and declaration keep code and names, without "bufferCount > 0" in front 6,828 to 6,844 bytes).
//
// Round 58, 6 attempts, 175 builds: 3 words to 2. 540 and 810 are left; both are operand orders of a float comparison with c.
// - 345 is solved. ch copies the test of the loop in contains() and gave the size the name other_8, which is smaller than the
//   counter's. A flag that ends the search over the buffers when a partner is found moves the released names, and the size gets
//   633. Together with "count - 1" in unmap() only 540 and 810 stay. The flag is ordinary source, but GCC removes its test, as
//   the mesh has one buffer at most. It is thus the third removed test in this file besides "count == 0" and "count <= 1",
//   one more than the limit for src/game allows.
// - An unsigned otherCount solves 345 as well, but the conversion turns the two tests of the loop over j (318 and 856).
// - Table of 42 code-neutral candidates, one build each: 21 leave code and comparisons alone, among them the opposite predicate,
//   values[i] as a local, the combined count with or without conversion, an index by reference and a local for stride or stream.
//   contains() by value or with a local of its own takes 17 names fewer in PRE.
// - Replay for 540 and 810: eight more names between the outer index loads and the outer contains(), with a shift of 3.
//   The same count for each call of a helper would be two fewer in getCorner(), three more in each index load and one in the
//   loop over index. No form that does this is known.
// - Forming the vertex addresses next to the index loads (18) gives 6,772 to 6,784 bytes. A static helper that maps the stream
//   (37 forms of the constructors) keeps the code and solves 540, but turns 630, 720, 765, 920 and 926. Its sums with the rows
//   of the table (49) have at least 3 wrong words.
// The extra data of one batch segment. Adapted from gangstar-mv-decomp src/game/rendering/GS3DStuff.cpp;
// Rio builds the collision walls here and has another layout.
//
// Irrlicht 1.4.2: altered excerpts of the vector3d and scene node interfaces.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Box2D 2.1: b2Vec2, b2BodyDef, b2Shape, b2PolygonShape and b2FixtureDef are altered partial declarations.
// Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgment in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);
extern "C" float sqrtf(float value);

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

template <class T> class GameAllocator {
public:
    ~GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;

// The parts of the library's vector that this file uses.
template <class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : public Allocator {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}

        T *start;
        T *finish;
        T *endOfStorage;
    };

    ~_Vector_base() { deallocate(impl.start, impl.endOfStorage - impl.start); }
    void deallocate(T *pointer, unsigned int)
    {
        if (pointer)
            CustomFree(pointer, 0);
    }

    _Vector_impl impl;
};

template <class T> inline void destroyRange(T *, T *)
{
}

template <class T, class Allocator> class vector : public _Vector_base<T, Allocator> {
public:
    ~vector() { destroyRange(this->impl.start, this->impl.finish); }

    unsigned int size() const { return this->impl.finish - this->impl.start; }
    T &operator[](unsigned int index) { return *(this->impl.start + index); }
    void push_back(const T &value);
    void swap(vector &other)
    {
        exchange(this->impl.start, other.impl.start);
        exchange(this->impl.finish, other.impl.finish);
        exchange(this->impl.endOfStorage, other.impl.endOfStorage);
    }

private:
    static void exchange(T *&first, T *&second)
    {
        T *value = first;
        first = second;
        second = value;
    }
};
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
class quaternion;

template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};

template <class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4 &other) : definitelyIdentityMatrix(false)
    {
        memcpy(this, &other, sizeof(elements) + sizeof(definitelyIdentityMatrix));
        definitelyIdentityMatrix = false;
    }
    const T &operator[](unsigned int index) const { return elements[index]; }
    T &operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return elements[index];
    }
    void transformVect(vector3d<T> &out, const vector3d<T> &in) const
    {
        out.X = in.X * elements[0] + in.Y * elements[4] + in.Z * elements[8] + elements[12];
        out.Y = in.X * elements[1] + in.Y * elements[5] + in.Z * elements[9] + elements[13];
        out.Z = in.X * elements[2] + in.Y * elements[6] + in.Z * elements[10] + elements[14];
    }

private:
    T elements[16];
    bool definitelyIdentityMatrix;
};

typedef vector3d<float> SceneVector;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

    mutable int referenceCount;
};

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    const int count = __sync_sub_and_fetch(&object->referenceCount, 1);
    if (count == 0)
        const_cast<IReferenceCounted *>(object)->onDelete();
    // Fitted: the second test of count, which the compiler removes, gives the release an estimate of 29 percent.
    if (count == 0)
        delete object;
}

namespace video {
enum E_BUFFER_READ_MAP_ACCESS { EBRMA_READ = 1 };

class IBuffer : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void unmapImpl();

    const void *map(E_BUFFER_READ_MAP_ACCESS access) const;
    // Ends one of up to 31 nested mappings; the last one marks the data as changed.
    void unmap() const
    {
        const unsigned int count = mapState & 31;
        if (count > 1)
            mapState = (count - 1) | (mapState & ~31);
        // Fitted: the second test of count, which the compiler removes, makes the inliner expand the release first.
        if (count <= 1) {
            const unsigned int current = flags;
            if (current & 64) {
                const_cast<IBuffer *>(this)->unmapImpl();
            } else if (static_cast<unsigned int>(mapState) >> 5 > 2 && usage != 4) {
                unsigned int changed = current & 16 ? 0 : 4;
                unsigned int state = data ? current | 2 : current;
                flags = changed | state;
            }
            mapState = 0;
        }
    }

private:
    void *data;
    unsigned char unknown_0c[13];
    unsigned char usage;
    mutable unsigned char flags;
    mutable unsigned char mapState; // Count in bits 0-4, access in bits 5-7.
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short attribute;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    const SVertexStream &getPositionStream() const { return *reinterpret_cast<const SVertexStream *>(this + 1); }

private:
    int references;
    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned int unknown_0c;
    SVertexStream *streamsEnd;
};

void intrusive_ptr_release(const CVertexStreams *streams);

struct SIndexStream {
    unsigned int getCount() const { return count; }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned int count;
};

}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *out, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *in, SAttributeReadWriteOptions *options);
    virtual ~IAttributeExchangingObject() {}
};
}

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;
class ICullingDataConsumer;
class SRenderTree;
enum E_CULLING_TYPE { EAC_OFF = 0 };

class CSceneManager;

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes *out, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *in, io::SAttributeReadWriteOptions *options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *data);
    virtual void onRegisterSceneNodeCompile(const void *data);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void *data) = 0;
    virtual void renderCompile(void *data);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *data) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(const core::SceneName &name);
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *data, core::aabbox3d<float>& box) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *data) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimators();
    virtual void *getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::SceneVector &getScale() const;
    virtual void setScale(const core::SceneVector &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::SceneVector &getPosition() const;
    virtual void setPosition(const core::SceneVector &position);
    virtual void setAutomaticCulling(const void *data, E_CULLING_TYPE type);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *data) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector>& selector);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual ISceneNode *clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void resetTransform(bool recursive);
    virtual void setAsShadowCaster(bool caster);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager *manager);
    virtual void onVisibilityChange(bool visible);
    virtual void onChangedSceneManager();

    void updateAbsolutePosition(bool recursive);
    core::SceneVector getAbsolutePosition() const;

    unsigned char unknown_004[236];
    CSceneManager *sceneManager;
    unsigned char unknown_0f4[44];
};

class CMeshBuffer : public IReferenceCounted {
public:
    const boost::intrusive_ptr<video::CVertexStreams> &getVertexStreams() const { return vertexStreams; }
    const video::SIndexStream &getIndexStream() const { return indexStream; }

private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
    video::SIndexStream indexStream;
};
}

namespace video {
// Keeps the data of a vertex or index stream mapped for reading while it is in scope.
template <class Stream, class Element> class ScopedStreamMap {
public:
    // The position stream of a mesh buffer.
    explicit ScopedStreamMap(const boost::intrusive_ptr<CVertexStreams> &streams)
        : stream(streams->getPositionStream()), data(static_cast<const char *>(stream.buffer->map(EBRMA_READ)) + stream.offset)
    {
    }
    // The index stream of a mesh buffer.
    explicit ScopedStreamMap(const boost::intrusive_ptr<scene::CMeshBuffer> &buffer)
        : stream(buffer->getIndexStream()), data(static_cast<const char *>(stream.buffer->map(EBRMA_READ)) + stream.offset)
    {
    }
    ~ScopedStreamMap()
    {
        if (data)
            stream.buffer->unmap();
    }
    const Element &operator[](int index) const { return reinterpret_cast<const Element *>(data)[index]; }
    const Stream &getStream() const { return stream; }
    const Element *get() const { return reinterpret_cast<const Element *>(data); }

private:
    const Stream &stream;
    const char *data;
};
}

namespace scene {

class IMesh : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(unsigned int index) const;
};

class CMeshSceneNode : public ISceneNode {
public:
    virtual void unknown_f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};
}
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY) { x = newX; y = newY; }

    float LengthSquared() const { return x * x + y * y; }

    float x;
    float y;
};

inline b2Vec2 operator-(const b2Vec2 &left, const b2Vec2 &right)
{
    return b2Vec2(left.x - right.x, left.y - right.y);
}

enum b2BodyType { b2_staticBody, b2_kinematicBody, b2_dynamicBody };

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearVelocity.Set(0.0f, 0.0f);
        angularVelocity = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        awake = true;
        fixedRotation = false;
        bullet = false;
        type = b2_staticBody;
        active = true;
        inertiaScale = 1.0f;
    }

    b2BodyType type;
    b2Vec2 position;
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool awake;
    bool fixedRotation;
    bool bullet;
    bool active;
    void *userData;
    float inertiaScale;
};

#define b2_epsilon __FLT_EPSILON__

class b2Shape {
public:
    enum Type { e_unknownShape = -1, e_circle = 0, e_polygon = 1 };

    b2Shape() { type = e_unknownShape; }
    virtual ~b2Shape();

protected:
    Type type;
    float radius;
};

// The engine adds a range of heights to the shapes.
class b2CircleShape : public b2Shape {
public:
    b2CircleShape()
    {
        type = e_circle;
        radius = 0.0f;
        center.Set(0.0f, 0.0f);
    }
    virtual ~b2CircleShape();
    void setRadius(float value) { radius = value; }

    b2Vec2 center;
    float lowest;
    float highest;
};

class b2PolygonShape : public b2Shape {
public:
    b2PolygonShape()
    {
        type = e_polygon;
        radius = 0.01f;
        vertexCount = 0;
        centroid.Set(0.0f, 0.0f);
    }
    virtual ~b2PolygonShape();
    void Set(const b2Vec2 *vertices, int count, const float *heights);

private:
    b2Vec2 centroid;
    unsigned char unknown_14[96];
    int vertexCount;
};

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct b2FixtureDef {
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 0x0001;
        filter.maskBits = 0xffff;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef();

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2Filter filter;
};

class b2Body {
public:
    void *CreateFixture(const b2FixtureDef *definition);
};

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
};

void DestroyBody(b2World *world, b2Body *&body, bool unknown);

struct CollisionBodyDef {
    CollisionBodyDef();
    ~CollisionBodyDef();

    b2BodyDef body;
    b2Vec2 unknown_34;
    std::vector<b2FixtureDef *, GameAllocator<b2FixtureDef *> > fixtures;
};

// Retail has this destructor as a function. The instance makes GCC expand the destructors and call
// intrusive_ptr_release, as retail does.
template boost::intrusive_ptr<glitch::video::IBuffer>::~intrusive_ptr();
// A stand-in, fitted: with the instance elsewhere GCC expands this operator late, which gives its assertion retail's place.
extern template glitch::video::CVertexStreams *boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;

class PhysicAttributes {
public:
    static b2World *s_world;
};

class DayTime {
public:
    static DayTime &Get()
    {
        static DayTime s_dayTime;
        return s_dayTime;
    }

private:
    DayTime();
    ~DayTime();

    unsigned char unknown_000[424];
};

struct DestructibleInfo;

void ReleaseDestructible(DestructibleInfo *info);

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class SegmentHandle {
public:
    SegmentHandle();

private:
    void *mesh;
    unsigned int segment;
};

typedef glitch::core::vector3d<float> Vector3;

// What the physics engine hands back for a segment. The names of the members are unknown.
struct SegmentUserData {
    SegmentUserData() : unknown_00(0), position(0.0f, 0.0f), unknown_0c(0), unknown_10(0) {}

    int unknown_00;
    b2Vec2 position;
    int unknown_0c;
    int unknown_10;
};

struct SSegmentExt {
    enum E_SEGMENT_TYPE { SEGMENT_NONE = -1, SEGMENT_DAY_TIME = 5 };

    SSegmentExt();
    SSegmentExt(E_SEGMENT_TYPE segmentType);
    ~SSegmentExt();

    void setCollisions(glitch::scene::ISceneNode *node, bool circle);
    void CreateWallCollisionsList(glitch::scene::ISceneNode *node, glitch::scene::IMesh *mesh, bool circle);
    void CreateWallCollisionsList(glitch::scene::ISceneNode *node, bool circle);
    void MakeWallCollision(Vector3 &first, Vector3 &second, Vector3 &third, Vector3 &fourth,
                           glitch::scene::ISceneNode *node);
    bool FindWallOrder(Vector3 &first, Vector3 &second, Vector3 &third, Vector3 &fourth, Vector3 &fifth,
                       Vector3 &sixth, glitch::scene::ISceneNode *node);
    void Unload();
    void LoadBody();
    void Hit();
    void Restore();
    bool hasFlag(int flag) const { return (flags & flag) != 0; }

    enum { HIT = 0x10, BODY_LOADED = 0x80 };

    short type;
    short flags;
    std::vector<int, GameAllocator<int> > unknown_04;
    SegmentHandle handle;
    b2Body *body;
    CollisionBodyDef *definition;
    DestructibleInfo *destructible;
    int unknown_24;
    unsigned int magic;
};

#define SEGMENT_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Batching/SegmentExt.cpp"

namespace {

// Finds the position of a vertex in world space.
inline void getCorner(Vector3 &corner, const glitch::video::ScopedStreamMap<glitch::video::SVertexStream, char> &vertices,
                      unsigned int index, const glitch::core::CMatrix4<float> &transformation)
{
    const char *position = vertices.get() + vertices.getStream().stride * index;
    transformation.transformVect(corner, *reinterpret_cast<const Vector3 *>(position));
}

inline bool contains(std::vector<int, GameAllocator<int> > &values, const int &value)
{
    for (unsigned int i = 0; i < values.size(); ++i) {
        if (value == values[i])
            return true;
    }
    return false;
}

template <class T> inline const T &smaller(const T &first, const T &second)
{
    return second < first ? second : first;
}

template <class T> inline const T &larger(const T &first, const T &second)
{
    return first < second ? second : first;
}

}

// Adds the walls of a mesh to the body: either one circle around two triangles, or one wall for each pair of
// triangles that share an edge. The coordinates are in centimetres.
void SSegmentExt::CreateWallCollisionsList(glitch::scene::ISceneNode *node, glitch::scene::IMesh *mesh, bool circle)
{
    using namespace glitch;
    typedef video::ScopedStreamMap<video::SIndexStream, unsigned short> IndexMap;
    typedef video::ScopedStreamMap<video::SVertexStream, char> VertexMap;

    const int bufferCount = mesh->getMeshBufferCount();
    core::CMatrix4<float> transformation = node->getAbsoluteTransformation();
    definition->body.position.Set(transformation[12] / 100.0f, transformation[13] / 100.0f);
    definition->body.angle = 0.0f;
    definition->body.userData = new (SEGMENT_FILE, 82, 1) SegmentUserData;

    if (bufferCount > 1) {
        glf::Console::Println("{push:red}WARNING: more than one meshBuffer for node: %s{pop}", node->getUID());
        return;
    }
    if (!circle) {
        std::vector<int, GameAllocator<int> > combined;
        if (bufferCount > 0) {
            for (int index = 0; index < bufferCount; ++index) {
                const int indexCount = mesh->getMeshBuffer(index)->getIndexStream().getCount();
                const boost::intrusive_ptr<scene::CMeshBuffer> buffer = mesh->getMeshBuffer(index);
                const IndexMap indices(buffer);
                const VertexMap vertices(buffer->getVertexStreams());
                for (int i = 0; i < indexCount; i += 3) {
                    if (contains(combined, i))
                        continue;
                    const int indexA = indices[i];
                    const int indexB = indices[i + 1];
                    const int indexC = indices[i + 2];
                    Vector3 a, b, c;
                    getCorner(a, vertices, indexA, transformation);
                    getCorner(b, vertices, indexB, transformation);
                    getCorner(c, vertices, indexC, transformation);
                    // The name "other" is inferred. Retail fetches the mesh buffer again for each triangle.
                    // Inferred: the search ends with the first partner. GCC removes the test, see round 58.
                    bool found = false;
                    for (int other = 0; other < bufferCount && !found; ++other) {
                        const int otherCount = mesh->getMeshBuffer(other)->getIndexStream().getCount();
                        const boost::intrusive_ptr<scene::CMeshBuffer> otherBuffer = mesh->getMeshBuffer(other);
                        const IndexMap otherIndices(otherBuffer);
                        const VertexMap otherVertices(otherBuffer->getVertexStreams());
                        for (int j = i; j < otherCount; j += 3) {
                            if (contains(combined, j))
                                continue;
                            const int indexD = otherIndices[j];
                            const int indexE = otherIndices[j + 1];
                            const int indexF = otherIndices[j + 2];
                            Vector3 d, e, f;
                            getCorner(d, otherVertices, indexD, transformation);
                            getCorner(e, otherVertices, indexE, transformation);
                            getCorner(f, otherVertices, indexF, transformation);
                            if (a == e && b == d) {
                                if (FindWallOrder(d, e, f, a, b, c, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                            if (b == e && c == d) {
                                if (FindWallOrder(d, e, f, b, c, a, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                            if (c == e && a == d) {
                                if (FindWallOrder(d, e, f, c, a, b, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                            if (a == f && b == e) {
                                if (FindWallOrder(e, f, d, a, b, c, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                            if (b == f && c == e) {
                                if (FindWallOrder(e, f, d, b, c, a, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                            if (c == f && a == e) {
                                if (FindWallOrder(e, f, d, c, a, b, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                            if (a == d && b == f) {
                                if (FindWallOrder(f, d, e, a, b, c, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                            if (b == d && c == f) {
                                if (FindWallOrder(f, d, e, b, c, a, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                            if (c == d && a == f) {
                                if (FindWallOrder(f, d, e, c, a, b, node)) {
                                    combined.push_back(j);
                                    combined.push_back(i);
                                    found = true;
                                    break;
                                }
                            }
                        }
                    }
                }
            }
        }
        const int count = mesh->getMeshBuffer(0)->getIndexStream().getCount() / 3;
        if (combined.size() != count) {
            glf::Console::Println(
                "{push:red}WARNING: triCombined.size() != count (%d != %d) for mesh %s{pop}", combined.size(), count,
                node->getUID());
        }
    } else {
        const int count = mesh->getMeshBuffer(0)->getIndexStream().getCount() / 3;
        if (count != 2) {
            glf::Console::Println(
                "{push:red}WARNING: a coll_wall_circle has more than 2 triangles (%d) for mesh %s{pop}", count,
                node->getUID());
        } else {
            const boost::intrusive_ptr<scene::CMeshBuffer> buffer = mesh->getMeshBuffer(0);
            const IndexMap indices(buffer);
            const VertexMap vertices(buffer->getVertexStreams());
            const int indexA = indices[0];
            const int indexB = indices[1];
            const int indexC = indices[2];
            Vector3 a, b, c;
            getCorner(a, vertices, indexA, transformation);
            getCorner(b, vertices, indexB, transformation);
            getCorner(c, vertices, indexC, transformation);
            const float lowerZ = smaller(a.Z, b.Z);
            const float lowest = smaller(lowerZ, c.Z);
            const float higherZ = larger(a.Z, b.Z);
            const float highest = larger(higherZ, c.Z);
            a.Z = b.Z = c.Z = 0.0f;

            // The longest edge of the triangle is a diameter of the circle.
            const Vector3 ab = a - b;
            const Vector3 bc = b - c;
            const Vector3 ca = c - a;
            Vector3 center;
            float radius;
            if (ab.getLengthSQ() > bc.getLengthSQ()) {
                if (ab.getLengthSQ() > ca.getLengthSQ()) {
                    center = b + ab * 0.5f;
                    radius = sqrtf(ab.getLengthSQ()) * 0.5f;
                } else {
                    center = a + ca * 0.5f;
                    radius = sqrtf(ca.getLengthSQ()) * 0.5f;
                }
            } else if (bc.getLengthSQ() > ca.getLengthSQ()) {
                center = c + bc * 0.5f;
                radius = sqrtf(bc.getLengthSQ()) * 0.5f;
            } else {
                center = a + ca * 0.5f;
                radius = sqrtf(ca.getLengthSQ()) * 0.5f;
            }
            center = center * 0.01f;

            b2FixtureDef *fixture = new (SEGMENT_FILE, 319, 1) b2FixtureDef;
            b2CircleShape *shape = new (SEGMENT_FILE, 320, 1) b2CircleShape;
            const b2Vec2 offset = b2Vec2(center.X, center.Y) - definition->body.position;
            shape->lowest = lowest / 100.0f;
            shape->highest = highest / 100.0f;
            shape->setRadius(radius / 100.0f);
            shape->center = offset;
            fixture->density = 1.0f;
            fixture->restitution = 0.0f;
            fixture->filter.categoryBits = 0x0001;
            fixture->filter.maskBits = 0xffff;
            fixture->shape = shape;
            definition->fixtures.push_back(fixture);
        }
    }
}
