// FLAGS: --param large-unit-insns=100 --param inline-unit-growth=27 -O3 -fno-strict-aliasing
// The two limits of the inliner are fitted: retail's file is larger and has reached its limit here, so that one size() and one
// destructor of the list stay calls.
#define PHYSIC_DISTANCE_INLINED
#define PHYSIC_LIBRARY_VECTOR
#include "PhysicAttributes.h"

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

// Stand-in, as above. Retail has this symbol too.
namespace glitch {
namespace core {
// Stand-ins for uses elsewhere in the retail file, here and below: without the first PhysicAttributes::GetRandomDestination
// has 2188 bytes in place of 2180.
template float vector3d<float>::getDistanceFromSQ(const vector3d<float> &) const;
} // namespace core
} // namespace glitch

// Stand-in and fitted: a template with an explicit instance, so that the number of segments is a call for the estimates. Retail has no
// symbol for it.
template <class Manager>
inline int countSegments(const Manager &manager)
{
    return manager.segments.size();
}
template int countSegments<PhysicMgr>(const PhysicMgr &);

// The compiler numbers the parts of `best` with the numbers that its earlier passes have freed, and these numbers decide the order in
// which the parts are cleared in front of the loop over the segments (0x868). The two helpers for the counts, the local for the layer of
// the material, the comparison of the iterators and the call of set() are needed together for that order.
static inline unsigned int countLayers(int segment)
{
    return gPhysicMgr.segments[segment].layers.size();
}

static inline unsigned int countTriangles(int segment, int layer)
{
    return gPhysicMgr.segments[segment].layers[layer].triangles.size();
}

static inline TriangleUID randomTriangle(const int &segment, unsigned char layer)
{
    return TriangleUID(segment, layer, lrand48() % gPhysicMgr.segments[segment].layers[layer].triangles.size());
}

static inline bool isInsideWorld(const vector3df &center)
{
    return fabsf(center.v[0]) < 98000.0f && fabsf(center.v[1]) < 98000.0f;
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
            for (int j = 0; j < countLayers(i); ++j) {
                const int layer = gPhysicMgr.segments[i].materials[material];
                if (j != layer)
                    continue;
                for (unsigned int k = 0; k < countTriangles(i, j); ++k) {
                    const TriangleUID candidate(i, j, k);
                    vector3df center;
                    center = GetTriCenter(candidate);
                    const float distance = center.getDistanceFromSQ(origin);
                    if (minimum <= distance && maximum >= distance) {
                        found.push_back(candidate);
                        continue;
                    }
                    const float difference = fabsf(distance - middle);
                    if (bestDistance > difference) {
                        triangle = candidate;
                        best.set(center.v[0], center.v[1], center.v[2]);
                        bestDistance = difference;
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
                best.set(center.v[0], center.v[1], center.v[2]);
                bestDistance = fabsf(distance - middle);
            }
        }
    }
    return best;
}
