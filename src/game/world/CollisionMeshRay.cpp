// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 26 of the 157 words of CollisionMesh::intersectRayTriangle() differ.
// CollisionMesh::intersectRayTriangle, apart from CollisionMesh.cpp because it matches only
// without early inlining. The other members are defined in CollisionMesh.cpp.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp; offsets and logic follow Rio.

#include "CollisionMesh.h"

// The direction of the ray times an edge, with the factors in the order of the retail code.
inline Vector3 crossRay(Vector3 edge, const Vector3 &direction)
{
    return Vector3(edge.Z * direction.Y - edge.Y * direction.Z, edge.X * direction.Z - edge.Z * direction.X,
                   edge.Y * direction.X - edge.X * direction.Y);
}

// One-sided Moller-Trumbore test of one triangle with a deferred division.
bool CollisionMesh::intersectRayTriangle(const Vector3 &origin, const Vector3 &direction, unsigned int triangle,
                                         float &t, Vector3 &hit, Vector3 *normal) const
{
    Vector3 edge2;
    Vector3 edge1;
    Vector3 offset;
    const Vector3 v0 = transformed[triangles[triangle].a];
    const Vector3 v1 = transformed[triangles[triangle].b];
    const Vector3 v2 = transformed[triangles[triangle].c];
    edge1 = v2 - v0;
    edge2 = v1 - v0;
    const Vector3 p = crossRay(edge1, direction);
    const float determinant = edge2.dotProduct(p);
    if (!(determinant > 0.000001f))
        return false;
    offset = origin - v0;
    const float u = offset.dotProduct(p);
    if (u < 0.0f || u > determinant)
        return false;
    const Vector3 q = offset.crossProduct(edge2);
    const float v = direction.dotProduct(q);
    if (v < 0.0f || u + v > determinant)
        return false;
    t = edge1.dotProduct(q) * (1.0f / determinant);
    hit = origin + direction * t;
    if (normal)
        *normal = edge2.crossProduct(edge1).normalize();
    return true;
}
