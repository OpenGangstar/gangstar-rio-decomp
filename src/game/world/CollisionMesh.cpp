// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp; offsets and logic follow Rio.

#include "CollisionMesh.h"

CollisionMesh::CollisionMesh()
{
}

CollisionMesh::~CollisionMesh()
{
}

const glitch::core::aabbox3d<float> &CollisionMesh::getAABB() const
{
    return box;
}

// Transforms every local vertex and rebuilds the bounding box from the results.
void CollisionMesh::transform(const glitch::core::CMatrix4<float> &matrix)
{
    box.reset();
    for (unsigned int i = 0; i < vertices.size(); ++i) {
        matrix.transformVect(transformed[i], vertices[i]);
        box.addInternalPoint(transformed[i]);
    }
}
