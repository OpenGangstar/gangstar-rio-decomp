// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// NONMATCHING: intersectLine: 3 of 241 words: retail loads two coordinates of the start under
// the condition that ends the bounds test, and here they are loaded after the branch.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp; offsets and logic follow Rio.

#include "../../src/game/world/CollisionMesh.h"

// The bounds test, with the two ends tested apart: aabbox3d::intersectsWithSegment
// joins them, which changes the order of the blocks.
static inline bool mayCross(const glitch::core::aabbox3d<float> &box, const glitch::core::line3d<float> &line)
{
    if (box.isPointInside(line.start))
        return true;
    if (box.isPointInside(line.end))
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
