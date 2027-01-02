// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Name inferred. "used" makes GCC expand it only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used Character::Stop has 364 bytes in place of 360.
__attribute__((used)) inline bool isEnteringOrExitingVehicle(const Character *character)
{
    return character->hasState(Character::STATE_ENTERING_VEHICLE) || character->hasState(Character::STATE_EXITING_VEHICLE);
}

void Character::goToIdle()
{
    if (!isInAVehicle() && !isEnteringOrExitingVehicle(this) && !hasState(STATE_THROWN_OUT) && !isCurrentMainAnimation(79))
        setAnimation(79, 1.0f, 125, onAnimationEnd, false);
}

void Character::Stop()
{
    LevelObject::Stop();
    stateFlags >>= 8;
    stateFlags <<= 8;
    stateFlags &= ~STATE_IDLE;
    if (!isDead() && !isInAVehicle() && !isEnteringOrExitingVehicle(this) && !hasState(STATE_THROWN_OUT)
        && !isCurrentMainAnimation(109)) {
        stopSprinting();
        move(0.0f, 0.0f);
        return;
    }
    if (getVehicle())
        getVehicle()->Stop();
}
