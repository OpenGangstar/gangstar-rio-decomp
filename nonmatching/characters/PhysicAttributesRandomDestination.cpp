// FLAGS: --param large-unit-insns=100 --param inline-unit-growth=27 -O3 -fno-strict-aliasing -fsigned-char
#define PHYSIC_DISTANCE_INLINED
#define PHYSIC_LIBRARY_VECTOR
#include "../../src/game/characters/PhysicAttributes.h"

typedef std::vector<int, GameAllocator<int> > IntList;
void *CustomAlloc(size_t size);
extern "C" float fabsf(float);

namespace std {
template <> void vector<int, GameAllocator<int> >::push_back(const int &value);
template <> vector<int, GameAllocator<int> >::~vector();
template <class Iterator> void random_shuffle(Iterator first, Iterator last);

template <class T>
inline T *copyItems(T *first, T *last, T *result)
{
    for (; first != last; ++first, ++result)
        new (static_cast<void *>(result)) T(*first);
    return result;
}

template <class T>
inline T *copyItemsBack(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class T, class Allocator>
inline void vector<T, Allocator>::_M_insert_aux(__gnu_cxx::__normal_iterator<T *, vector> position, const T &value)
{
    if (finish != limit) {
        new (static_cast<void *>(finish)) T(*(finish - 1));
        ++finish;
        const T copy = value;
        copyItemsBack(position.base(), finish - 2, finish - 1);
        *position.base() = copy;
    } else {
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position.base() - begin().base();
        T *newStart = length != 0 ? static_cast<T *>(CustomAlloc(length * sizeof(T))) : 0;
        T *newFinish = newStart;
        new (static_cast<void *>(newStart + before)) T(value);
        newFinish = copyItems(start, position.base(), newStart);
        ++newFinish;
        newFinish = copyItems(position.base(), finish, newFinish);
        if (start)
            CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        limit = newStart + length;
    }
}
template <class T, class Allocator>
inline void vector<T, Allocator>::push_back(const T &value)
{
    if (finish != limit) {
        new (static_cast<void *>(finish)) T(value);
        ++finish;
    } else {
        _M_insert_aux(__gnu_cxx::__normal_iterator<T *, vector>(finish), value);
    }
}
// Stand-ins for the other callers in retail's file, which has these symbols. They keep the functions calls until GCC has
// made its estimates. Their order decides which of two equally priced calls is expanded before the limit is reached.
template unsigned int vector<Neighbor, GameAllocator<Neighbor> >::size() const;
template vector<TriangleUID, GameAllocator<TriangleUID> >::~vector();
template void vector<TriangleUID, GameAllocator<TriangleUID> >::push_back(const TriangleUID &);
template void vector<TriangleUID, GameAllocator<TriangleUID> >::_M_insert_aux(
    __gnu_cxx::__normal_iterator<TriangleUID *, vector<TriangleUID, GameAllocator<TriangleUID> > >, const TriangleUID &);
} // namespace std

// Stand-in, as above.
namespace glitch {
namespace core {
template float vector3d<float>::getDistanceFromSQ(const vector3d<float> &) const;
} // namespace core
} // namespace glitch

// Fitted: a template with an explicit instance, so that the number of segments is a call for the estimates.
template <class Manager>
inline int countSegments(const Manager &manager)
{
    return manager.segments.size();
}
template int countSegments<PhysicMgr>(const PhysicMgr &);

static inline TriangleUID randomTriangle(const int &segment, unsigned char layer)
{
    return TriangleUID(segment, layer, lrand48() % gPhysicMgr.segments[segment].layers[layer].triangles.size());
}

static inline bool isInsideWorld(const vector3df &center)
{
    return fabsf(center.X) < 98000.0f && fabsf(center.Y) < 98000.0f;
}

static inline bool isCloser(float distance, float middle, float best)
{
    return best > fabsf(distance - middle);
}

static inline void shuffle(TriangleUID *first, TriangleUID *last)
{
    if (first != last) {
        for (TriangleUID *item = first + 1; item != last; ++item) {
            TriangleUID *const other = first + lrand48() % ((item - first) + 1);
            const TriangleUID value = *item;
            *item = *other;
            *other = value;
        }
    }
}

// Not matching: 2180 bytes as in retail, 2 words differ. Every instruction has retail's kind and place.
// Sections, by retail offset: all exact from 0x000 to 0x863 and from 0x870 to the end. At 0x868 two copies of a zero into
// two parts of `best` are exchanged.
// Attempts of round 10: 6 on the whole function (searches of 24, 24, 32, 22, 48 and 44 forms).
// The limits of the inliner are fitted: retail's file is larger and has reached its limit here, so that one size() and one
// destructor of the list stay calls. The explicit instances, which retail has too, are needed for the same reason.
// Round 23: eight attempts, two more than the limit of the round allowed; the text comes from the second.
//   - The text of round 10 had retail's size but a frame of 132 bytes. Retail keeps the three centres in separate stack
//     slots, which GCC only does when each is declared first and then assigned the result of GetTriCenter().
//   - 1 (30 forms of the centres), 2 (49 forms of both band tests): the tests written in place lower the
//     instructions that differ in kind from 456 to 370 and give the frame of 148 bytes.
//   - 3 (45 forms, flags), 4 (42 forms, order of the two arms and late helpers), 5 (50 forms of the band helper and the
//     limits of the world), 6 (48 forms, helper in one or both places): none better.
//   - Over the limit, not used here: 7 (48 forms, push_back() and the constructor of the list kept as calls) and 8 (44
//     limits of the inliner). inline-unit-growth=1 gives 296 but only 1836 bytes, as more calls stay.
// Round 24, six attempts. Retail lays out the rest of the thorough search before the quick form, so the quick form needs
// an estimate below 50%. It gets 29% if its first block holds a call when GCC makes the estimates. The constructor of
// the list ends that block, so the call must stand before the list.
//   1. 6 forms with the number of segments read first: a helper that stays a call brings the blocks in order.
//   2. 6 forms of a static helper, 3. 8 forms of a helper that returns the list: expanded too early, no effect.
//   4. 39 limits of the inliner with the helper of 1: from inline-unit-growth=8 the helper is expanded.
//   5. 48 forms (12 did not compile): an explicit instance of size() instead of the helper, with the limit 8, also keeps
//      the last size() a call as in retail. Used here. Differences in kind of instruction: 150 instead of 370.
//   6. 13 forms with vector3d as an array of three values, in a copy of the header: no effect.
// Round 25, six attempts; the text is unchanged. Three instructions are surplus. Two are jumps of the quick form: one for the
// push_back() of the segments, which stands out of line, and one for the reload at the end of that loop, where retail has
// conditional loads. The third is not located; it is spread over the set-up code and the walk of the triangles.
//   1. 32 forms of the comparisons. Retail's branches (bhi, blt, ble) are those of "minimum <= distance && maximum >=
//      distance" and "bestDistance > difference", but the blocks do not move.
//   2. 48 forms of a helper for the band: no effect, or calls that stay.
//   3. 30 forms with the distance calculated again in the tests. The 15 with a late helper did not compile.
//   4. 19 forms with an explicit instance of vector3d<float>::getDistanceFromSQ(), a symbol that retail has. If the second
//      band test calls it again, the first test fails with 71%, and the triangle outside the band and the walk of a layer
//      (0x170 to 0x298) have retail's shape. The growth of the list then moves forward and the frame gets larger.
//   5. 31 forms on top of 4 with the growth of the list or push_back() as a weak function: the growth is a call, exactly
//      where retail has the code, and the size is 1904 bytes.
//   6. 32 forms with _M_insert_aux() as a template with an explicit instance: also stays a call, at every limit of growth.
// Round 26. Each difference had its own count of attempts.
//   Growth of the list, six attempts: 1. 24 limits with _M_insert_aux() "inline" outside the class and an explicit
//      instance: it stays a call for the estimates and is expanded afterwards. 2. 40 forms of nested band tests. 3. 44
//      forms of its body: with the branch for free room first, as in the library, the growth is rare enough to move out
//      of line. 4. 24 forms of the backward copy: the explicit instance then has retail's size and words. 5. 34 forms and
//      limits with both band tests in one condition: 25 differences, used here. 6. 48 forms with a small helper in front
//      of a call of the band test: 32 differences, no effect on the growth.
//   push_back() of the segments, one attempt (48 forms): the test of the world's limits in a helper keeps it in line.
//   Closest triangle of the quick form, three attempts (36, 7 and 29 forms): the distance to the middle of the band,
//      calculated again for the assignment, gives retail's separate block.
//   size() of the chosen layer, two attempts (44 forms, 48 orders of the explicit instances): solved by the order.
//   Loops over segments and layers, four attempts (32, 36, 25 and 48 forms): the number of segments from
//      a template helper instead of an instance of size() gives retail's compare of the segment index.
// Round 27. Each difference had its own count of attempts.
//   Growth of the list, three attempts (30, 40 and 8 forms): the stored distance compared twice in nested tests,
//      without a second call of getDistanceFromSQ(), gives CustomAlloc() a frequency of 4 and retail's block order.
//      A fourth attempt (20 forms with a copy of the candidate for push_back()) was worse.
//   Registers of `best`, one attempt (44 forms): declared first and assigned afterwards.
//   Order of the zeros of `best` at 0x868, six attempts (44, 31, 48, 31, 35 and 46 forms; the first is the one above):
//      base() in the test for an empty list puts one of the three right. The order follows the numbers of the SSA names
//      that the compiler frees before it splits `best`.
//   Two stack slots, five attempts (47 forms of the returns, of which 12 did not compile, 20 of the shuffle, 32 of the
//      allocation, 35 of the loops, 49 of the byte count), no effect or worse.
// Round 28. Two stack slots, one attempt (11 forms, of which 4 did not compile): solved. Both are spilled values. The
//   byte count had the sum 17 and the return pointer 16, because the first block of the growth kept the frequency of
//   push_back(). The library's begin() between _M_check_len() and the allocation ends that block, and the sum is small.
//   Copies of the zero, three attempts: 1. 36 forms of small test helpers. 2. 31 forms with helpers written out, of which
//      24 did not compile. 3. 47 forms of the neutral helpers, combined. None better.
// Round 29. Copies of the zero, two attempts (five of six are used): 4. 42 forms of how `best` is constructed and
//   cleared. 5. 41 forms with a function that returns a reference, at up to three places. No effect or worse. SRA creates
//   the parts at their first use, which is the constructor in the header, so another order would rename both loops alike.
// Open: the copies at 0x868 follow the numbers of the names that SRA gives the parts of `best` in the head of the loop
// over the segments. Retail needs X < Z < Y there, and Z < X < Y in the loop of the quick form. Here both are Z < X < Y.
// Round 39 (w03). Copies of the zero, six attempts (five single probes, and one probe with a search of 28 forms). None
//   matches; the text is unchanged. Two places can turn the copies, and both were read from the tree dumps:
//   - The early SRA (the line above): no shift of all names turns them. One to four names that are lower than that of Z must
//     be freed shortly before the name that X takes.
//   - The first VRP pass. It gives the values that leave the two loops new names, in the ascending order of the old ones,
//     and takes the names that copy propagation has freed: blocks in reverse, and inside a block in the order of the text.
//     At 0x868 the copies follow these names: Z 203, X 198, Y 28. The quick form has 477, 443, 41 and is right. Retail
//     needs Y < Z < X at 0x868. That follows if one or two more names are freed between size() in the first loop of the
//     quick form (477) and the last read of found.start (443). The dead copies of the number of segments (450, 451, 476)
//     lie there.
//   1. A local for the number inside countSegments(): GCC merges it early, so no name is added.
//   2. The layer of the first loop as int: one more name, but it lies in front of 203 and turns the wrong names.
//   3. countSegments() with an unsigned result: one copy is replaced by another, so the number of names stays the same.
//   4. A helper that returns the layer as int, for both readings: names are added in the later blocks only.
//   5. An explicit instance of size() for the segments: 2136 bytes. Retail has no such symbol either.
//   6. An int and an unsigned conversion in countSegments(): folded early. Then 28 forms: the number through a reference
//      (2148 to 2188 bytes, or calls that stay), and a second helper inside the first (16 forms, all 2136 bytes).
//   Not tried: the second helper together with other limits of the inliner. By the count above it adds the two names.
// Round 40 (w03), three of four attempts, single probes only; the text is unchanged and the two words remain.
//   Correction of round 39: the names that the first VRP pass gives do not decide the copies. Attempt 2 gave Z 203, X 478,
//   Y 198, exactly as simulated, and the bytes stayed the same. GCC emits the constants of an edge in the reverse order of
//   the PHI nodes, and the VRP pass creates these nodes in the ascending order of the old names. Only the names from the
//   early SRA count (Z 25, X 316, Y 320), as the line "Open" says: X < Z < Y is needed for the outer loop.
//   1. A second helper inside countSegments(), with inline-unit-growth=28 instead of 27. With 27 the call of the second
//      helper stays, because 557 instructions exceed the limit of 553. With 28 the size is 2180 again. But
//      countSegments() itself is then expanded early, so it adds no name.
//   2. A helper that makes the triangle and holds the layer as unsigned char: the two names appear behind 477, see above.
//   3. PHYSIC_VECTOR_ARRAY: the parts get the same numbers.
//   4. Not used. In a simulation of the stack of the early SRA no shift and no single removal (up to 12 names) turns the copies
//      while the eight PHI nodes of each part stay. Only names below 25 before the one of X do, or three high names at two
//      places, and no source form is known for either. With one to three more PHI nodes for each part, 9 to 12 names fewer
//      would do; they are addresses that the constructors and assignments of the quick form leave. Not built.

// Picks a triangle of a material whose centre lies between two distances from the origin, or else the one closest to the
// middle of that band. The quick form looks at one random segment only.
vector3df PhysicAttributes::GetRandomDestination(unsigned short material, TriangleUID &triangle, const vector3df &origin,
                                                 float minimum, float maximum, bool quick)
{
    minimum *= minimum;
    maximum *= maximum;
    const float middle = (minimum + maximum) * 0.5f;
    vector3df best;
    best = vector3df(0.0f, 0.0f, 0.0f);
    float bestDistance = 3.40282347e+38f;
    if (!quick) {
        TriangleList found;
        for (int i = 0; i < gPhysicMgr.segments.size(); ++i) {
            for (int j = 0; j < gPhysicMgr.segments[i].layers.size(); ++j) {
                if (j != gPhysicMgr.segments[i].materials[material])
                    continue;
                for (unsigned int k = 0; k < gPhysicMgr.segments[i].layers[j].triangles.size(); ++k) {
                    const TriangleUID candidate(i, j, k);
                    vector3df center;
                    center = GetTriCenter(candidate);
                    const float distance = center.getDistanceFromSQ(origin);
                    if (minimum <= distance) {
                        if (maximum >= distance) {
                            found.push_back(candidate);
                            continue;
                        }
                    }
                    const float difference = fabsf(distance - middle);
                    if (bestDistance > difference) {
                        triangle = candidate;
                        best = center;
                        bestDistance = difference;
                    }
                }
            }
        }
        if (found.begin().base() != found.end().base()) {
            shuffle(found.begin().base(), found.end().base());
            triangle = found[0];
            return GetTriCenter(triangle);
        }
    } else {
        const int segmentCount = countSegments(gPhysicMgr);
        IntList segments;
        int segment;
        for (segment = 0; segment < segmentCount; ++segment) {
            const unsigned char layer = gPhysicMgr.segments[segment].materials[material];
            if (layer != 254) {
                vector3df center;
                center = GetTriCenter(randomTriangle(segment, layer));
                if (isInsideWorld(center))
                    segments.push_back(segment);
            }
        }
        std::random_shuffle(segments.begin(), segments.end());
        segment = segments[0];
        const unsigned char layer = gPhysicMgr.segments[segment].materials[material];
        const int count = gPhysicMgr.segments[segment].layers[layer].triangles.size();
        const int first = lrand48() % count;
        int index = first;
        for (int i = 0; i < count; ++i, index = (first + i) % count) {
            vector3df center;
            center = GetTriCenter(TriangleUID(segment, layer, index));
            const float distance = center.getDistanceFromSQ(origin);
            if (minimum <= distance && maximum >= distance) {
                triangle = TriangleUID(segment, layer, index);
                return center;
            }
            if (isCloser(distance, middle, bestDistance)) {
                triangle = TriangleUID(segment, layer, index);
                best = center;
                bestDistance = fabsf(distance - middle);
            }
        }
    }
    return best;
}
