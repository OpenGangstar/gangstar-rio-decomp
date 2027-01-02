// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/characters/PhysicAttributes.h"

void *CustomAlloc(size_t size);
namespace glitch {
namespace core {
class quaternion {
public:
    quaternion() {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion &operator=(const quaternion &other)
    {
        // Inferred: no copy by this operator is left in retail. In a loop it explains the estimates of the loops, see round 58.
        for (int i = 0; i < 4; ++i)
            (&X)[i] = (&other.X)[i];
        return *this;
    }

    float X, Y, Z, W;
};
} // namespace core
} // namespace glitch

void GetPos(TriangleUID triangle, vector3df &a, vector3df &b, vector3df &c);
glitch::core::quaternion GetRotationFromTri(TriangleUID triangle);
float AreaFromTri(TriangleUID &triangle);

// A place where something may appear.
struct SpawnPointInfo {
    char type; // Name inferred: 3 for roads, 2 and 1 for other materials.
    vector3df position;
    glitch::core::quaternion rotation;
    int unknown_20;
    TriangleUID triangle;
    float area;
};

namespace std {
template <class T> inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}
// The allocator and the vector, as far as the growth needs them.
// The checks of the library. GCC removes both calls here, but while it estimates they are exits of the loops, see round 57.
void __throw_length_error(const char *) __attribute__((noreturn));
void __throw_bad_alloc() __attribute__((noreturn));
template <class T> struct VectorAllocator {
    // max_size() of the vector asks a copy of the allocator, as in the library.
    VectorAllocator() {}
    VectorAllocator(const VectorAllocator &) {}
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count)
    {
        if (__builtin_expect(count > max_size(), false))
            __throw_bad_alloc();
        return static_cast<T *>(CustomAlloc(count * sizeof(T)));
    }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
};
template <> class vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > : private VectorAllocator<SpawnPointInfo> {
    typedef SpawnPointInfo T;

public:
    size_t size() const { return finish - start; }
    size_t maxSize() const { return VectorAllocator<SpawnPointInfo>(*this).max_size(); }
    // Fitted: as a function of its own, this step leaves the growth in one piece in front of the steps of the materials.
    inline void fillFree(const T &value)
    {
        this->construct(finish, value);
        ++finish;
    }
    inline void push_back(const T &value)
    {
        if (finish != limit) {
            fillFree(value);
        } else {
            insertAtEnd(end(), value);
        }
    }

private:
    struct iterator {
        explicit iterator(T *const &place) : current(place) {}
        T *const &base() const { return current; }
        int operator-(const iterator &other) const { return base() - other.base(); }
        T *current;
    };
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    inline T *copyItems(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            this->construct(result, *first);
        return result;
    }
    // _M_check_len() of the library. As a function of its own it ends the block in front of the lengths, see rounds 57 and 58.
    size_t checkLength(size_t added, const char *message) const
    {
        if (maxSize() - size() < added)
            __throw_length_error(message);
        const size_t length = size() + max(size(), added);
        return (length < size() || length > maxSize()) ? maxSize() : length;
    }
    inline void insertAtEnd(iterator position, const T &value)
    {
        // The library's first half inserts when there is room. push_back() never uses it, but GCC weighs it in its estimates.
        if (finish != limit) {
            this->construct(finish, *(finish - 1));
            ++finish;
            T copied = value;
            for (T *to = finish - 2; to > position.base(); --to)
                *to = *(to - 1);
            *position.base() = copied;
            return;
        }
        const size_t count = checkLength(size_t(1), "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart = count != 0 ? this->allocate(count) : 0;
        T *newFinish = newStart;
        this->construct(newStart + before, value);
        newFinish = copyItems(start, position.base(), newStart);
        ++newFinish;
        newFinish = copyItems(position.base(), finish, newFinish);
        if (start)
            this->deallocate(start, limit - start);
        start = newStart;
        finish = newFinish;
        limit = newStart + count;
    }

    T *start;
    T *finish;
    T *limit;
};
} // namespace std

static inline float clampToRange(float value, float low, float high)
{
    return high < value ? high : (low > value ? low : value);
}

static inline vector3df getPosition(const HeightmapVertex &vertex)
{
    return vector3df(float(vertex.x << 2), float(vertex.y << 2), float(vertex.z));
}

// As in src/game/world/TriangleUID.h.
static inline void readPositions(const TriangleUID &triangle, vector3df &a, vector3df &b, vector3df &c)
{
    vector3df *positions[3] = { &a, &b, &c };
    const HeightmapSegment &segment = triangle.getSegment();
    const unsigned short *vertices = triangle.getTriangle().vertices;
    for (int i = 0; i < 3; ++i)
        *positions[i] = getPosition(segment.vertices[vertices[i]]);
}

// Centre of a triangle.
static inline vector3df getAverage(const vector3df &a, const vector3df &b, const vector3df &c)
{
    vector3df center;
    center.X = (a.X + b.X + c.X) * (1.0f / 3.0f);
    center.Y = (a.Y + b.Y + c.Y) * (1.0f / 3.0f);
    center.Z = (a.Z + b.Z + c.Z) * (1.0f / 3.0f);
    return center;
}

// Not matching, see round 58 for the present state. The counts and sections that follow describe an older text.
// Sections, by retail offset:
//   0x000 lists of materials                        same shape, other registers; retail has types 5 and 1 at the end
//   0x040 test of the outer loop, first segment     different: retail steps the outer index at the bottom
//   0x0d4 layer and triangle count of a segment     nearly the same; the offset of the segment is stored elsewhere
//   0x130 identifier, vertices of the triangle      retail loads the segment array again after it writes the identifier
//   0x20c sum of the corners, GetPos                same shape, other registers
//   0x300 zone test                                 same shape
//   0x390 rotation, record                          same instructions, a few in another order
//   0x4a8 other materials, step of the triangles    same shape; retail puts the segment step behind the growth
//   0x514 growth of the list                        tests as in retail; the end of the new list is stepped too early
//   0x730 steps of the segments and the materials   different place
// Needed: the outer index is stepped in the loop test, so that the test stays at the top as in retail; the vertex indices
// through a pointer; min() and max() of the library for the growth, without its branch for free capacity: then the
// growth is frequent enough to come before the steps of the loops, as in retail.
// Round 10, six attempts: forms of the outer loop (28), of the new length and of the memory partitions (32), growth
// without the free-capacity branch (24), forms of the zone test (36) and its type (24), the growth or the sizes
// as explicit instances with inlining limits (28). None makes GCC load the segment array a second time.
// Round 13, four attempts (16, 24, 48 and 49 forms), no gain: the position filled field by field, the steps of the three
// loops (an index stepped in the body gives retail's head of the outer loop, but not its step at the bottom), the length
// as in the library, the identifier built in other ways, the centre taken from a copy of the identifier,
// CreateFixtureForTri in the same file.
// Round 15, two attempts (36 and 48 forms), no gain: the identifier declared outside the loops or copied, the skip of a
// segment as a nested condition, other heads of the outer loop, the centre by value, the segment kept as a reference.
// Round 19, three attempts (48, 48 and 48 forms): the function is not one instruction short, the near size is chance. A
// material index that is stepped before the test from -1 gives 139 differing instructions but 2,112 bytes. With -fno-
// tree-vrp GCC keeps the test of the new length for zero, which retail has, but 190 or more instructions differ.
// Without effect: matching functions of the class in front, types and operators of the material loop, the limit of the
// new length written out.
// Round 22. Retail's instructions that are missing here: the second load of the segment array (0x174 and 0x180) and,
// before this round, the test of the new length for zero (0x7a8).
// Loops, two attempts (36 and 36 forms), no gain: do-while behind a test of the count for the segments and the
// triangles, other steps of the material index.
// Identifier and corners, three attempts (24, 45 and 42 forms; 21 more compiles with other flags to find a cause): the
// three vectors for GetPos are locals of the loop, not of a helper. That gives retail's frame of 236 bytes and retail's
// stack slots. Another way to reach the segment (helper, iterator, pointer, reference) has no effect on the second load.
// Growth, four attempts (47, 48, 44 and 47 forms): size() written out each time and the limit as a minimum of two
// values give retail's three tests, with the test for zero. When that test fails, the new list is a constant 0 here,
// and GCC steps its end before the copy. Forms of the copy, of the step and a free-capacity branch do not change that.
// Before this round the draft had 2,124 bytes and 141 differing instructions, with a frame of 220 bytes.
// Round 40 (w09), three attempts of one build or one pair of builds, unmatched instructions with / without registers (572 / 176 before):
//   1. The plain loop over the materials, this text: 560 / 200, 526 instructions (retail 524). The older form, "m++ < count" in the test, had
//      a wrong estimate: the end of the loop over the segments then leads straight to the head of the outer loop, and GCC takes that for
//      a jump back and gives it 86 percent. The segments had 1.2 passes in place of 11, the entry 978 in place of 16.
//   2. The copy into free capacity as a call that GCC expands late, so that the growth has 30 in place of 15 percent: 558 / 290. The growth
//      then stands in front of the step of the segments as in retail (900 against 820).
//   3. Diagnosis with --param hot-bb-frequency-fraction=70, not kept: 543 / 165 and 565 / 173 (with 2). The head of the outer loop and the
//      test of the new length for zero are then as in retail.
// What follows: in retail the head of the loop over the materials has a frequency below 10, here it has about 137, and the loop over the
// segments has 10 or more. So something in the loop over the triangles was about 16 times as frequent as its body when GCC
// estimated, for example two loops of three passes inside each other (4 * 4) that GCC unrolled later. No source for it is known. It may
// also explain the second load of the segment array, if its variables make GCC put memory into partitions (not tested).
// Round 41, two attempts; the text is unchanged. Retail's frame has the same slots from 108 to 232 as this text: two quaternions, the
// record, the three corners for GetPos and three identifiers. It shows no other local array; GCC drops an array that it removes completely.
//   1. The positions in an array of three, filled by a loop over the corners and one over the coordinates: calculated 16 times the
//      body, measured 12, because the inner test runs 3 * 4 times. The body of the loop over the materials gets 11, its head stays
//      above 10 and is copied. 517 instructions, 423 / 181. Not kept: nothing in retail shows these loops, and the indices of the
//      vertices are then read without retail's pointer to them (0x1e4).
//   2. The same with --param hot-bb-frequency-fraction=600 as a diagnosis: 521 instructions, 447 / 159. The head is then as in retail, but
//      the step of the segments still stands in front of the growth and the segment array is loaded once.
// Loops of three inside each other are not enough, and retail gives no number of passes for another loop. The function rests.
// Round 46 (w13), six attempts. Counts as in round 40, by another script: 572 / 318 unmatched before, 427 / 171 now, 529 instructions.
// The two instructions too many and most of the growth came from the vector, the second load and the order of the blocks from two limits:
// 1. and 2. The new list from a test of the count and the place as the difference of two iterators give the path of the empty vector
//    (283, 2,124 bytes). 30 forms of the length and 28 spellings of its tests do not add to that.
// 3. The first half of the library's _M_insert_aux(), which GCC removes again: without parameters the growth then has the instructions of
//    retail in order, apart from stack slots (446 / 260, 2,096 bytes). A written copy constructor of the iterator, alone or with the
//    allocator as the vector's base, is worse here. The value copied by constructor and the allocator as the base are in the text below.
// 4. Diagnosis: with hot-bb-frequency-fraction=70 the head of the outer loop is rare, and all blocks stand in retail's order if the free
//    capacity is filled by a late function (496 / 254).
//    Diagnosis: with max-aliased-vops of 10 to 300 and avg-aliased-vops=1 GCC puts memory into partitions, and the second load of the
//    segment array appears. So round 40 was right that retail had more at this place: more accesses to memory and loops that GCC
//    removed later. That source is still not known.
// 5. The vector with its components in an array, as the header suggests, gives the same code as the names, also with the sum in a loop.
// 6. 48 forms of the growth with both limits: 162 to 171 with the first half, 190 to 223 without. 162 needs a late function that fills the
//    free capacity (a stand-in), so the text has the form with 171.
// Left: the source behind the parameters, the registers and stack slots, and the steps of the loops.
// Round 47 (w16), six attempts; the text is unchanged. Equal instructions of 524 with / without registers: 317 / 475 for this text.
// The three missing instructions are the test of the new length for zero in the growth (0x7a8, 0x7ac and 0x7bc).
// 1. and 2. Diagnosis: a local array of 16 floats, set in a loop in the triangle loop and never used, leaves no instruction. GCC unrolls
//    it after it has estimated the frequencies, so the head of the outer loop becomes rare and the first parameter is not needed:
//    2,116 bytes and 356 / 494, or 2,124 and 353 / 497 in front of the layer index. The two alias parameters are still needed. It is
//    not in the text, because retail shows no trace of such a local. 3 to 15 passes and nested loops score no better without registers.
// 3. and 4. The zero test stays if all three lengths of the growth come from size(), as in the library; with the + removed or with any
//    length written out it goes. The size then comes later in GCC's numbering than the new length, and its value range is lost.
// 5. Retail also has the product for the largest length as a constant (-4 at 0x540). Partial redundancy elimination makes it only if the
//    growth runs at about 10 of 10,000 or more; at 9 it does not. Both parts appear together with size() and up to 10 passes (2,088 to
//    2,124 bytes, at most 261 / 446), but then the head of the outer loop is not rare. Retail needs a rare head and a growth that is not.
// 6. The vector of core/LibraryContainers.h, copied for the test: same code as 3. (251 / 465). Its call of __throw_length_error(), which
//    retail does not have, gives 370 / 496 with 529 instructions.
// Open: with size() the growth is estimated half as frequent as with the lengths written out (13 against 27). What halves it is not
// known. The first half of _M_insert_aux() is a candidate; taking it out together with size() has not been tried.
// Round 31 (w12), six attempts. The text is new: all lengths from size(), the start of the list read first, and the step into free
// capacity as a function of its own. 2,124 bytes, 523 instructions, 335 / 466 (317 / 475 before; the count without registers is lower
// because the steps of the segments now stand in front of the growth). The zero test and the folded product are both there.
// 1. What halves the growth: GCC's call heuristic (71 percent). With three uses GCC does not expand size() early, so the block behind the
//    test of the limit starts with a call when GCC estimates; the growth gets 15 in place of 30.2 percent. With two uses size() is
//    expanded before that. With begin() read in front of the lengths the block ends before the call, and the growth is back at 30.2.
//    The first half of _M_insert_aux() is predicted alike in both forms, so it does not explain the difference; it was not taken out.
// 2. Nine forms of what stands in front (228 to 288 / 441 to 469): begin() or begin().base() gives both parts, a plain start only the zero test,
//    max_size() neither.
// 3. The older fitted forms taken out one by one, and other result types of the callees (23 forms). Without effect: const on the argument of
//    AreaFromTri(), bool, int or float from GetPos(), the structure copy of the rotation, char for the surface, the size for deallocate().
//    Needed: the + in the minimum, memcpy of the rotation, the value initialization of the record, the vertex pointer,
//    the assignment of the quaternion, both alias limits.
// 4. Functions expanded late (20 forms): only the step into free capacity matters, and it needs no "used" for that.
// 5. Diagnosis with the unused array of round 47 in place of the first parameter (30 forms). Both conditions hold together from 13 to 20
//    passes: the head of the outer loop is then at 9 or less and the growth at 10 or more. By calculation something in the loop over the
//    triangles ran about 12 to 21 times for each triangle when GCC estimated
//    (at 24 the folded product is lost). 16 passes give 2,128 bytes and 524 instructions like retail,
//    354 / 486, and the lists of materials as in retail; 26 instructions, the steps of the segments, stand in front of the growth.
// 6. 18 forms of where the constructions are expanded (36 compiles), no gain over 4.
// Open: the source of those passes, the place of the steps of the segments, the registers.
// Round 32 (w12), six attempts. 2,128 bytes and 524 instructions like retail, 411 / 486 (335 / 466 before). The corners now come from
// the helper of src/game/world/TriangleUID.h, a loop over three pointers, which matched functions expand as well. Its stores through
// pointers make GCC partition the memory, so both alias parameters are gone; its loop makes the limit 200 in place of 70 enough.
// 1. Candidates for the loop of round 31. CMatrix4: retail's constructor and makeIdentity() are functions of their own, and nothing here
//    uses a matrix. Three corners: the vectors for GetPos() stand in falling order on the stack, so they are no array. SpawnPointInfo:
//    its copy constructor in retail has no loop. rand(): retail calls nothing of the kind here. The loop over the corners is real, but
//    it gives 4 tests for each triangle, and 14 to 21 are needed.
// 2. 12 forms of that helper (24 compiles): only the order of the locals, the segment read once and the triangle by reference matter.
// 3. The parameter with the helper: 180 to 250 are alike, 150 and 280 are worse.
// 4. Growth, 42 forms: the test of the length as one condition, as in the library, gives the same code and needs no + any more.
//    Without fillFree() the blocks of the growth stand in retail's place, but the registers go: 302 / 488.
// 5. Types of the counters (21 forms, without the parameter): none makes GCC guess a number of passes from types.
// 6. Hints at three places as a diagnosis (5 forms, 4 limits, 20 compiles): on the loop over the triangles the growth stands in front of the steps of
//    the segments, as in retail, but the registers go (at most 324 / 481).
// What follows, by calculation: the growth has 114 and the step of the segments 343 of 10,000, and retail has the reverse order. The
// head of the materials has 34 and needs less than 10. Both come right if the loop over the triangles has 25 to 250 passes for
// each segment in GCC's estimate; here it has 7 (11 behind the test of the layer). So one cause may explain the parameter and the 26
// instructions of the steps; an extra inner loop explains only the parameter. GCC has such a guess ("guessed loop iterations", up to 100
// passes), but what triggers it here is not known. build/shared/tracesim.py does not repeat this dump (DIFFERENT).
// Round 33 (w12), six attempts. The text has the growth as in the library (the start is no longer read first, a fitted form less), a signed
// counter for the segments and the count declared before the list. 2,140 bytes, 415 / 478 with the parameter (411 / 486 before). It is kept
// because the same text, without any parameter, gives 2,120 bytes and 469 / 517 as soon as GCC guesses 100 passes for the triangles.
// With the parameter the folded product at 0x540 is missing again; with the guess it is there.
// 1. Test file: GCC writes "guessed loop iterations" if the counter indexes an array of fixed size N; the guess is N, at most 100 passes
//    (99.0 percent). The array may be global, the last member of its class, or used in one arm only. An index through a pointer, the
//    type of the counter and a second limit in the test of the loop give no guess.
// 2. Forms of the growth with functions expanded late (45): the blocks of the growth stand in retail's place with insertAtEnd() late
//    (318 / 493) or without the first half (293 / 471), both with other registers.
// 3. Diagnosis, not in the text: a store to a global array of N floats with the index t, in an arm that GCC removes later because the layer is
//    always below 8. It leaves no instruction. No parameter is needed then. Sizes of 25, 40, 60, 80 and 100 give 331 / 443, 454 / 496,
//    439 / 480, 449 / 499 and 460 / 515 with the growth as in the library; all steps stand in retail's place from 80 on.
// 4. and 5. With that diagnosis: the signed counter of the segments gives retail's offset of the segment (0x0d4), 447 / 517; the count
//    declared first 469 / 517. A guess for the segments as well changes nothing. 24 other types and orders do not help.
// 6. Without it: 200 is still the best limit, and a hint on the loop over the triangles is no substitute (at most 324 / 481).
// Open: which array of 100 or more elements retail indexes with the triangle. Retail's code shows none: the triangle is read through the
// pointer of the layer's vector (0x1d8, 0x1e0), the segment through that of the manager. So it stands in code that GCC removed. The
// only such array known in the class is s_PoolID[100], which has nothing to do with triangles. Then the registers.
// Round 34 (w12), five attempts. The same 415 / 478; the copy of the count is out, it has no effect.
// 1. The guess also appears for a fixed array behind a pointer, with the code of a plain pointer, if the counter itself is the index and the
//    element is read in the loop's own body. It does not appear if only the address is taken, if the read stands in an inner loop, or if
//    the index comes from a bit field, a mask or an unsigned short.
// 2. So the triangles of the layer are not that array. Retail indexes them with the 15 bits of the identifier (r4 at 0x1e0), which gives no
//    guess. Indexed by the counter they give it, but then the address is built in another way: 20 forms, at most 257 / 473.
// 3. The matched users of the header (15 files, with a scratch copy) say the same. With TriangleUID::getTriangle() reading a fixed array
//    13 functions in 9 files stop matching; with layers as one 3, with segments as one 5. With the vertices as one all still match,
//    but their index is not the counter. Retail has the plain vectors.
// 4. With the diagnosis of round 33, 27 forms of the counter and the identifier: none gives retail's step of the segment (0x74c to 0x788)
//    together with its offset (0x0d4). An unsigned counter has 482 / 515, the signed one 469 / 517.
// 5. With the diagnosis, each older fitted form taken out (12): fillFree() is needed (288 / 491 without), also the first half, the assignment of
//    the quaternion and the value initialization of the record. Without the diagnosis the parameter is needed (334 / 459).
// The sixth attempt was not used: no other array with the counter as its index is known.
// Round 57 (w13), six attempts. 2,128 bytes and 524 instructions like retail, without any parameter: 478 / 491 equal instructions with / without
// registers (415 / 443 before, by the same script; it counts stack slots, so its numbers are not those of round 34).
// 1. Solved: the cause of the many passes. It is no array. GCC gives the exit of a loop 9 percent, divided by the number of exits. The library's
//    checks in the growth (__throw_length_error() for the length, __throw_bad_alloc() in the allocator) do not return, so each is one more exit
//    of all three loops. They stand in a rare block, so they take nothing themselves, and the test of each loop is left with 4.5 percent
//    (one check) or 3 (both): 22 or 33 passes in place of 11. GCC proves later that neither check can fail and removes both calls. One check
//    gives 480 / 486, both 478 / 491, three (a diagnosis) 429 / 483.
// 2. The older fitted forms on this base (17 forms): fillFree(), the first half, the assignment of the quaternion and the value initialization
//    are still needed. Without effect: memcpy of the rotation, the keyword inline, the hint in the allocator.
// 3. Left: the 26 instructions of the segment step. By the frequencies the growth has 57 and the step 107, and retail has the reverse order. The
//    growth gets 15 percent because its first block starts with a call of size(), which GCC expands late, so the call heuristic cancels.
//    With _M_check_len() as a function of its own, as in the library, whose count by value has its address taken by max(), and
//    max_size() asking a copy of the allocator, the block ends before the call. The growth gets 30.2 percent and 114, and all blocks
//    stand in retail's order (build/workers/w13/r57/ycm.cpp). That text has 531 instructions (391 / 409), so it is not kept.
// 4. Why: partial redundancy elimination steps the end of the new list before the first copy if the edge past that copy, 9 percent of the
//    growth, has 10 or more of 10,000. So retail's growth lies between the step of the segments (107) and about 105 to 111.
//    Diagnosis: an unused local array of 4 floats set in a loop scales all frequencies down by a fifth, and both conditions hold: 525
//    instructions, 456 / 507, all blocks in place, only registers left (build/workers/w13/r57/d04.cpp). 5 to 8 passes score alike, 3 do not,
//    and 10 or more are farther. So retail has a loop with at least 5 tests for each triangle, or a slightly rarer segment step.
// 5. Without effect or farther, 31 forms of the growth and 13 of the length: a function for the allocation, the place of `before`, the larger
//    of two values written out (406 / 470).
// Next: on the text of 3, the source of that factor: a loop of 4 to 8 passes, or a skip of the segments below 28 percent. Then the registers.
// Round 58 (w13), six attempts. 2,132 bytes and 525 instructions (retail 2,128 and 524): 451 / 503 equal instructions with / without registers
// (478 / 491 before, same script). All blocks stand in retail's order; the older text has the better count with registers only.
// The notes above on the section table and on Rotation, memcpy and the value initialization belong to the older texts.
// 1. Solved: the factor that round 57 asked for. It is the assignment of a quaternion written as a loop over its four components. The first
//    half of _M_insert_aux() assigns whole records in a loop of its own, so that loop stood inside it while GCC estimated. Later
//    GCC removes this half completely, so nothing of the loop is left in retail's code. The body of the triangle loop goes from 2,500 to
//    1,878 and the segment step from 107 to 81, and the seven instructions too many of the _M_check_len() form are gone.
// 2. Solved: the record is an aggregate with an initializer, { type, position, rotation, 0, triangle, area }. GCC clears it and then
//    constructs its members. That replaces three fitted forms: the structure Rotation, the memcpy of the rotation and the value
//    initialization. A constructor for the record (248 / 318) or a default constructor (261 / 335) is farther.
// 3. The zone test as a loop over three axes leaves a copy of the point on the stack (211 / 320), so it is not that.
// 4. Taken out alone: fillFree() 446 / 489, the library's checks 443 / 486 (allocator) and 431 / 484 (length). The hint in the allocator
//    has no effect.
// 5. 31 forms of the growth (30 compiled): the larger of two lengths written out gives 462 / 476 with 522 instructions, the rest is equal or farther.
// 6. 45 types and places of the loops' variables: an unsigned counter of the segments gives retail's size and 524 instructions, but
//    435 / 492. The others are equal or farther.
// Left: one register copy too many behind the step of the triangles (the address of the global
// table is loaded into another register than the one at the head of the loop), stack slots 80 and 84 exchanged (segment index and new
// list), the registers of the identifier and the limit exchanged (sl and r9), and the order of the instructions in front of the triangle loop.
// Appends a spawn point for the centre of each triangle in the zone: pavements for pedestrians (0), roads or water
// for vehicles (1) and pavements for type 5. Only road points carry a rotation.
void PhysicAttributes::FillPointsFromZone(int type, int category, const aabbox3df &zone,
                                          std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > &points)
{
    static const int walkMaterials[] = { 1, 2 };
    static const int otherMaterials[] = { 1, 2 };
    static const int roadMaterials[] = { 0 };
    static const int waterMaterials[] = { 6 };
    int materialCount = 0;
    const int *materials = 0;
    if (type == 0) {
        materials = walkMaterials;
        materialCount = 2;
    } else if (type == 5) {
        materials = otherMaterials;
        materialCount = 2;
    } else if (type == 1) {
        if (category == 0 || category == 1) {
            materials = roadMaterials;
            materialCount = 1;
        } else if (category == 2) {
            materials = waterMaterials;
            materialCount = 1;
        }
    } else {
        return;
    }
    for (unsigned int m = 0; m < materialCount; ++m) {
        const int material = materials[m];
        for (int i = 0; i < gPhysicMgr.segments.size(); ++i) {
            const int layer = gPhysicMgr.segments[i].materials[material];
            if (layer == 0xfe)
                continue;
            const unsigned int triangleCount = gPhysicMgr.segments[i].layers[layer].triangles.size();
            for (unsigned int t = 0; t < triangleCount; ++t) {
                const int layerIndex = gPhysicMgr.segments[i].materials[material] & 7;
                TriangleUID triangle(i, layerIndex, t);
                vector3df a, b, c;
                readPositions(triangle, a, b, c);
                vector3df cornerA, cornerB, cornerC;
                GetPos(triangle, cornerA, cornerB, cornerC); // Retail ignores the result.
                const vector3df center = getAverage(a, b, c);
                const float height = clampToRange(center.Z, zone.MinEdge.Z, zone.MaxEdge.Z);
                bool isInside = zone.MinEdge.X <= center.X && zone.MaxEdge.X >= center.X;
                if (!(zone.MinEdge.Y <= center.Y && zone.MaxEdge.Y >= center.Y))
                    isInside = false;
                if (!(zone.MinEdge.Z <= height && zone.MaxEdge.Z >= height))
                    isInside = false;
                if (isInside) {
                    glitch::core::quaternion rotation(0.0f, 0.0f, 0.0f, 0.0f);
                    int surface;
                    if (material == 0) {
                        surface = 3;
                        rotation = GetRotationFromTri(triangle);
                    } else if (material == 1) {
                        surface = 2;
                    } else {
                        surface = 1;
                    }
                    SpawnPointInfo info = { surface, center, rotation, 0, triangle, AreaFromTri(triangle) };
                    points.push_back(info);
                }
            }
        }
    }
}
