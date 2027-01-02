// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Name inferred. "used" makes GCC expand it only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used 64 of the 135 words of Character::setRandomDestination
// differ.
__attribute__((used)) inline bool isDriver(const Character *character)
{
    return character->hasState(Character::STATE_IN_VEHICLE) && character->hasState(Character::STATE_DRIVING);
}

void Character::setRandomDestination()
{
    const TriangleUID &current = physicAttributes->ground->triangle;
    if (current.value != -1
        && ((isDriver(this) && gPhysicMgr.segments[current.segment].layers[current.layer].hasIntersections)
            || (!isDriver(this) && gPhysicMgr.segments[current.segment].materials[1] != 254))) {
        const int layer = gPhysicMgr.segments[current.segment].materials[isDriver(this) ? 0 : 1];
        const int segment = current.segment;
        const int triangle = lrand48() % gPhysicMgr.segments[current.segment].layers[layer].getTriangleCount();
        destinationTriangle = TriangleUID(segment, layer, triangle);
        return;
    }
    // The position is not used. Keeping it in a variable gives retail's stack frame.
    const Vector3 destination = PhysicAttributes::GetRandomDestination(isDriver(this) ? 0 : 1, destinationTriangle);
}
