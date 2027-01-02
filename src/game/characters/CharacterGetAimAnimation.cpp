// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// The animation for the current pose and turn, or 0; name inferred. "used" makes GCC expand it only after it has
// estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used Character::getAimAnimation does not match.
__attribute__((used)) inline int getTurnAnimation(const Character *character)
{
    if (!character->hasState(Character::STATE_IDLE))
        return 4;
    if (character->hasState(0x400000ULL))
        return 2;
    if (character->hasState(0x200000ULL))
        return 3;
    if (character->hasState(0x80000ULL))
        return 6;
    if (character->hasState(0x100000ULL))
        return 5;
    return 0;
}

int Character::getAimAnimation() const
{
    if (isInAVehicle()) {
        if (isInTurret())
            return 4;
        if (hasState(STATE_IN_VEHICLE) && vehicleDoor == 0)
            return 178;
        return 205;
    }
    const int animation = getTurnAnimation(this);
    if (animation == 0)
        return 1;
    if (AnimationManager::getInstance()->getAnimation(animations, animation) >= 0)
        return animation;
    return 1;
}
