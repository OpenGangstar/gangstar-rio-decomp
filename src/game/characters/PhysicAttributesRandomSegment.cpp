// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "PhysicAttributes.h"

typedef std::vector<int, GameAllocator<int> > IntList;
namespace std {
template <> void vector<int, GameAllocator<int> >::push_back(const int &value);
template <class Iterator> void random_shuffle(Iterator first, Iterator last);
}
extern "C" float fabsf(float);

static inline TriangleUID randomTriangle(const int &segment, unsigned char layer)
{
    return TriangleUID(segment, layer, lrand48() % gPhysicMgr.segments[segment].layers[layer].triangles.size());
}

// The layer of a material in a segment, or -1 when the segment does not have that material.
static inline int findLayer(int segment, unsigned short material)
{
    const unsigned char layer = gPhysicMgr.segments[segment].materials[material];
    if (layer != 254)
        return layer;
    return -1;
}

// Picks a random triangle of a material: first a segment that has the material and lies inside the map, then a triangle in it.
// The comparison with -1 matters: a plain flag would make GCC take the body of the loop for rare, and the addresses for
// push_back() would then get other stack slots.
vector3df PhysicAttributes::GetRandomDestination(unsigned short material, TriangleUID &triangle)
{
    IntList segments;
    const int count = gPhysicMgr.segments.size();
    vector3df position(0.0f, 0.0f, 0.0f);
    int i;
    for (i = 0; i < count; i++) {
        const int layer = findLayer(i, material);
        if (layer != -1) {
            triangle = randomTriangle(i, layer);
            position = GetTriCenter(triangle);
            const bool inside = fabsf(position.v[0]) < 98000.0f && fabsf(position.v[1]) < 98000.0f;
            if (inside)
                segments.push_back(i);
        }
    }
    if (segments.begin() != segments.end()) {
        std::random_shuffle(segments.begin(), segments.end());
        i = segments[0];
        const unsigned char layer = gPhysicMgr.segments[i].materials[material];
        triangle = randomTriangle(i, layer);
        position = GetTriCenter(triangle);
    }
    return position;
}
