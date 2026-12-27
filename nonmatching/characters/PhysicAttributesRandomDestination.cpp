// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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

// NONMATCHING: 2212 bytes, retail 2180. The block and register layout differ. Sections:
//   set-up of the band and the thorough search: same shape, other registers; retail puts the block that keeps the closest
//     triangle before the head of the inner loop and spills the layer count multiplier instead of building it again
//   growth of the list: same shape, other registers
//   shuffle and first return: exact shape, but retail places it before the quick form
//   quick form, choice of the segment: retail calls vector<Neighbor>::size() here and keeps it inline elsewhere
//   quick form, walk of the triangles: same shape; retail copies the best values in every round
// Needed: the difference to the middle as a value, and the range test of the thorough search written the other way round.
// Tried: walks that step the index itself, int and unsigned counters, both orders of the two forms, helpers for the range test, -fno-early-inlining.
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
                    if (minimum > distance || maximum < distance) {
                        const float difference = fabsf(distance - middle);
                        if (difference < bestDistance) {
                            triangle = candidate;
                            best = center;
                            bestDistance = difference;
                        }
                    } else {
                        found.push_back(candidate);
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
            if (minimum <= distance && maximum >= distance) {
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
