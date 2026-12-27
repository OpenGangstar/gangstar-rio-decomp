// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is a fitted flag: without it the function is 8 bytes longer than retail.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp; offsets and logic follow Rio.

#include "CollisionMesh.h"

// Whether the end of the segment lies in the box. The __builtin_expect is a hint: it gives the last
// comparison the branch probability that makes GCC load the start before the branch, as retail does.
static inline bool isEndInside(const glitch::core::aabbox3d<float> &box, const Vector3 &end)
{
    return end.X >= box.MinEdge.X && end.X <= box.MaxEdge.X && end.Y >= box.MinEdge.Y && end.Y <= box.MaxEdge.Y
        && end.Z >= box.MinEdge.Z && __builtin_expect(end.Z <= box.MaxEdge.Z, false);
}

// The bounds test, with the two ends tested apart: aabbox3d::intersectsWithSegment
// joins them, which changes the order of the blocks.
static inline bool mayCross(const glitch::core::aabbox3d<float> &box, const glitch::core::line3d<float> &line)
{
    if (box.isPointInside(line.start))
        return true;
    if (isEndInside(box, line.end))
        return true;
    float first = 0;
    float last = 1;
    return box.intersectsWithLine_impl_1d(box.MinEdge.X, box.MaxEdge.X, line.start.X, line.end.X, first, last)
        && box.intersectsWithLine_impl_1d(box.MinEdge.Y, box.MaxEdge.Y, line.start.Y, line.end.Y, first, last)
        && box.intersectsWithLine_impl_1d(box.MinEdge.Z, box.MaxEdge.Z, line.start.Z, line.end.Z, first, last);
}

// Casts the segment as a ray against every triangle; the nearest hit inside the segment wins.
bool CollisionMesh::intersectLine(const glitch::core::line3d<float> &line, float &position, Vector3 &hit,
                                  Vector3 *normal) const
{
    float t = FLT_MAX;
    position = 1.0f;
    if (!mayCross(box, line))
        return false;
    Vector3 direction;
    direction = line.end - line.start;
    Vector3 point;
    Vector3 pointNormal;
    bool found = false;
    for (unsigned int i = 0; i < triangles.size(); ++i) {
        if (intersectRayTriangle(line.start, direction, i, t, point, &pointNormal) && t > 0.0f && t < position) {
            position = t;
            hit = point;
            if (normal)
                *normal = pointNormal;
            found = true;
        }
    }
    return found;
}
