// FLAGS: --param large-unit-insns=100 --param inline-unit-growth=5 -O3 -fno-strict-aliasing -fsigned-char
#define PHYSIC_DISTANCE_INLINED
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

template <>
inline void vector<TriangleUID, GameAllocator<TriangleUID> >::_M_insert_aux(
    __gnu_cxx::__normal_iterator<TriangleUID *, vector> position, const TriangleUID &value)
{
    const size_t length = _M_check_len(1, "vector::_M_insert_aux");
    const size_t before = position.base() - start;
    TriangleUID *const newStart = length != 0 ? static_cast<TriangleUID *>(CustomAlloc(length * sizeof(TriangleUID))) : 0;
    new (static_cast<void *>(newStart + before)) TriangleUID(value);
    TriangleUID *newFinish = copyItems(start, position.base(), newStart);
    ++newFinish;
    newFinish = copyItems(position.base(), finish, newFinish);
    if (start)
        CustomFree(start, 0);
    start = newStart;
    finish = newFinish;
    limit = newStart + length;
}
// Without the hint of the shared header.
template <>
inline void vector<TriangleUID, GameAllocator<TriangleUID> >::push_back(const TriangleUID &value)
{
    if (finish != limit) {
        new (static_cast<void *>(finish)) TriangleUID(value);
        ++finish;
    } else {
        _M_insert_aux(__gnu_cxx::__normal_iterator<TriangleUID *, vector>(finish), value);
    }
}
template vector<TriangleUID, GameAllocator<TriangleUID> >::~vector();
template unsigned int vector<Neighbor, GameAllocator<Neighbor> >::size() const;
} // namespace std

static inline TriangleUID randomTriangle(const int &segment, unsigned char layer)
{
    return TriangleUID(segment, layer, lrand48() % gPhysicMgr.segments[segment].layers[layer].triangles.size());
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

// Not matching: 2180 bytes as retail, 509 words differ because the blocks stand in another order. Sections, by retail offset:
//   0x000 set-up of the band and the thorough search      same shape, other registers
//   0x170 triangle outside the band, walk of a layer      retail puts the closest triangle before the head of the loop
//   0x304 shuffle and first return                        exact shape, but retail places it before the quick form
//   0x3ac growth of the list                              same shape, retail places it behind the first return
//   0x4ac quick form, choice of the segment               same shape
//   0x610 quick form, walk of the triangles               same shape since round 10
//   0x840 rare blocks                                     two of four at other places
// Attempts of round 10: 6 on the whole function (searches of 24, 24, 32, 22, 48 and 44 forms).
// The limits of the inliner are fitted: retail's file is larger and has reached its limit here, so that one size() and one
// destructor of the list stay calls. The explicit instances, which retail has too, are needed for the same reason.
// Open: which estimate makes the triangle inside the band the likely case in the thorough search.
static inline bool isBetween(float distance, float minimum, float maximum)
{
    return minimum <= distance && maximum >= distance;
}

// Picks a triangle of a material whose centre lies between two distances from the origin, or else the one closest to the
// middle of that band. The quick form looks at one random segment only.
vector3df PhysicAttributes::GetRandomDestination(unsigned short material, TriangleUID &triangle, const vector3df &origin,
                                                 float minimum, float maximum, bool quick)
{
    minimum *= minimum;
    maximum *= maximum;
    const float middle = (minimum + maximum) * 0.5f;
    vector3df best(0.0f, 0.0f, 0.0f);
    float bestDistance = 3.40282347e+38f;
    if (!quick) {
        TriangleList found;
        for (int i = 0; i < gPhysicMgr.segments.size(); ++i) {
            for (int j = 0; j < gPhysicMgr.segments[i].layers.size(); ++j) {
                if (j != gPhysicMgr.segments[i].materials[material])
                    continue;
                for (unsigned int k = 0; k < gPhysicMgr.segments[i].layers[j].triangles.size(); ++k) {
                    const TriangleUID candidate(i, j, k);
                    const vector3df center = GetTriCenter(candidate);
                    const float distance = center.getDistanceFromSQ(origin);
                    if (isBetween(distance, minimum, maximum)) {
                        found.push_back(candidate);
                    } else {
                        const float difference = fabsf(distance - middle);
                        if (difference < bestDistance) {
                            triangle = candidate;
                            best = center;
                            bestDistance = difference;
                        }
                    }
                }
            }
        }
        if (found.begin() != found.end()) {
            shuffle(found.begin().base(), found.end().base());
            triangle = found[0];
            return GetTriCenter(triangle);
        }
    } else {
        IntList segments;
        const int segmentCount = gPhysicMgr.segments.size();
        int segment;
        for (segment = 0; segment < segmentCount; ++segment) {
            const unsigned char layer = gPhysicMgr.segments[segment].materials[material];
            if (layer != 254) {
                const vector3df center = GetTriCenter(randomTriangle(segment, layer));
                if (fabsf(center.X) < 98000.0f && fabsf(center.Y) < 98000.0f)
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
            const vector3df center = GetTriCenter(TriangleUID(segment, layer, index));
            const float distance = center.getDistanceFromSQ(origin);
            if (isBetween(distance, minimum, maximum)) {
                triangle = TriangleUID(segment, layer, index);
                return center;
            }
            const float difference = fabsf(distance - middle);
            if (difference < bestDistance) {
                bestDistance = difference;
                best = center;
                triangle = TriangleUID(segment, layer, index);
            }
        }
    }
    return best;
}
