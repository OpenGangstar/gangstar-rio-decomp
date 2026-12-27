// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-guess-branch-probability
//
// The retail block order of these functions is the source order. The flag is
// fitted: it reproduces that order, but the original option is not known.

#define VEHICLE_CALLS_NODE_POINTER
#include "Vehicle.h"

void Vehicle::setCollisionParams(vector3df position, vector3df normal, int material, Vehicle *other)
{
    collisionPosition = position;
    collisionNormal = normal;
    collisionMaterial = material;
    collisionVehicle = other;
    if (!unknown_368 || !collisionVehicle || !collisionVehicle->unknown_369)
        pendingCollisions += 1;
}

__attribute__((used)) const glitch::core::aabbox3d<float> &Vehicle::getBoundingBox()
{
    if (collisionNode)
        return collisionMesh.getAABB();
    if (skinMesh)
        return skinMesh->getBoundingBox();
    return sceneNode->getBoundingBox();
}
