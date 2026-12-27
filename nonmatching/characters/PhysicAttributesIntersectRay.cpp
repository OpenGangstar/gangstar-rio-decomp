// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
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

// NONMATCHING: 3 of 161 words differ (9 without -fno-early-inlining): the factors of the products of the last dot
// product stand in the other order. The compiler puts the operand with the lower number first; the parts of q get their
// numbers when the vector is split, after those of edge2, and retail needs them before. Without -fno-early-inlining the
// last product is right, but nine earlier factors change places. About 250 positions of q, orders of the dot product and
// forms of the helpers did not give both.
bool PhysicAttributes::IntersectRayTriangle(const vector3df &origin, const vector3df &direction, const vector3df &v0,
                                            const vector3df &v1, const vector3df &v2, float *t, vector3df *point)
{
    const float epsilon = 0.000001f;
    const vector3df edge1 = minus(v1, v0);
    const vector3df edge2 = minus(v2, v0);
    const vector3df p = cross(direction, edge2);
    const float determinant = dot(edge1, p);
    vector3df q;
    if (determinant > epsilon) {
        const vector3df offset = minus(origin, v0);
        const float u = dot(offset, p);
        if (u < 0.0f || u > determinant)
            return false;
        q = offset.crossProduct(edge1);
        const float v = dot(direction, q);
        if (v < 0.0f || u + v > determinant)
            return false;
    } else if (determinant < -epsilon) {
        const vector3df offset = minus(origin, v0);
        const float u = dot(offset, p);
        if (u > 0.0f || u < determinant)
            return false;
        q = offset.crossProduct(edge1);
        const float v = dot(direction, q);
        if (v > 0.0f || u + v < determinant)
            return false;
    } else {
        return false;
    }
    const float distance = dot(edge2, q) * (1.0f / determinant);
    if (distance < 0.0f || distance > 1.0f)
        return false;
    *t = distance;
    if (point)
        *point = origin + direction * distance;
    return true;
}
