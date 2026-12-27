// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-ter
//
// Character::steerTowardDeepWater: turns a boat toward the side where the water
// is deeper. -fno-tree-ter is fitted; it keeps the address of the wheel position
// in a register across the bounding box call, as in the retail code.
#include "CharacterInternal.h"

void Character::steerTowardDeepWater()
{
    Vehicle *boat = vehicle;
    PhysicAttributes *attributes;
    if (getDrivingManeuver() != CHASE_7)
        boat->accelerate(hasState(STATE_BOATING) ? 1.0f : 0.5f);
    attributes = physicAttributes;
    const float left = attributes->GetHeight(boat->getWheel(0)->getPosition(), boxHeight(getBoundingBox()), 0, 0.0f);
    attributes = physicAttributes;
    const float right = attributes->GetHeight(boat->getWheel(1)->getPosition(), boxHeight(getBoundingBox()), 0, 0.0f);
    boat->turn(!(left < right), right / 250.0f + 1.0f);
}
