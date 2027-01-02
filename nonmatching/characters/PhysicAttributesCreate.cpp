// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/characters/PhysicAttributes.h"

typedef std::vector<int, GameAllocator<int> > IntList;
namespace std {
template <> void vector<int, GameAllocator<int> >::push_back(const int &value);
template <class Iterator> void random_shuffle(Iterator first, Iterator last);
}
namespace glitch { namespace core {
template <> vector3d<float> vector3d<float>::crossProduct(const vector3df &) const;
template <> vector3d<float> vector3d<float>::operator*(float) const;
template <> vector3d<float> vector3d<float>::operator+(const vector3df &) const;
} }
namespace glf { namespace Console { void Println(const char *format, ...); } }
extern "C" float fabsf(float);

static inline TriangleUID randomTriangle(const int &segment, unsigned char layer)
{
    return TriangleUID(segment, layer, lrand48() % gPhysicMgr.segments[segment].layers[layer].triangles.size());
}

// NONMATCHING: 4 of 170 words differ at +0x188. Retail increments the loop index in r1 and copies it to r3; here the
// two registers are exchanged. Retail joins the incremented index with the index of the segment lookup and copies it
// for the path without a layer; here the join goes the other way. Tried 143 forms, among them: every loop form, a
// scoped index, postfix increment, a switch, accessors, -O2, no VRP.
// Round 10, one attempt with 32 forms of the inlining limits and of the index: no effect.
// Round 11, two attempts with 96 forms: helpers for the layer, named tests, the next index or a copy of the index as a local:
// no effect or more differences.
// Round 12, two attempts (24 and 48 forms) with -fno-unit-at-a-time, no effect: other bodies of vector::operator[] and of the
// segment access, other forms of randomTriangle() and of the test. In one file with the whole class the same 4 words remain.
vector3df PhysicAttributes::GetRandomDestination(unsigned short material, TriangleUID &triangle)
{
    IntList segments;
    const int count = gPhysicMgr.segments.size();
    vector3df position(0.0f, 0.0f, 0.0f);
    int i;
    for (i = 0; i < count; i++) {
        const unsigned char layer = gPhysicMgr.segments[i].materials[material];
        if (layer != 254) {
            triangle = randomTriangle(i, layer);
            position = GetTriCenter(triangle);
            const bool inside = fabsf(position.X) < 98000.0f && fabsf(position.Y) < 98000.0f;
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

// NONMATCHING: 696 bytes, retail 724. Retail computes the number of triangles again after each call; here GCC reuses
// the difference. 48 variants of the loops and accessors were tried, and in round 8 one attempt with 24 more: "used"
// accessors, unsigned indices, a helper for the flag test, single passes switched off (684 to 760 bytes).
// Round 10, one attempt with 32 forms of the inlining limits and of the index: no effect.
void PhysicAttributes::CreateStaticCollisions()
{
    const int bodyCount = s_world->GetBodyCount();
    int count = 0;
    for (int i = 0; i < gPhysicMgr.segments.size(); i++) {
        for (int j = 0; j < gPhysicMgr.segments[i].layers.size(); j++) {
            for (int k = 0; k < gPhysicMgr.segments[i].layers[j].triangles.size(); k++) {
                const TriangleUID triangle(i, j, k);
                const NeighborsFlag *flags = triangle.getFlags();
                if (flags->unknown_1 && !flags->unknown_2) {
                    CreateCollisionForTri(triangle);
                    ++count;
                }
            }
        }
    }
    glf::Console::Println("CreateCollisionForTri called: %d\n", count);
    glf::Console::Println("collisions created: %d\n", s_world->GetBodyCount() - bodyCount);
}

static inline vector3df minus(const vector3df &a, const vector3df &b)
{
    vector3df result(a);
    result.X -= b.X;
    result.Y -= b.Y;
    result.Z -= b.Z;
    return result;
}

static inline float dot(const vector3df &a, const vector3df &b)
{
    return a.X * b.X + a.Y * b.Y + a.Z * b.Z;
}
static inline vector3df cross(const vector3df &a, const vector3df &b)
{
    return vector3df(a.Y * b.Z - a.Z * b.Y, a.Z * b.X - a.X * b.Z, a.X * b.Y - a.Y * b.X);
}
