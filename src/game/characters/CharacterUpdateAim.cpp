// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::updateAim: turns a character that aims behind itself.
#include "CharacterInternal.h"

// Names inferred. "used" stands for other callers in retail's file: GCC then expands these two only after it has
// estimated the branches, which decides the order of the blocks.
__attribute__((used)) inline bool isAimingRight(const Character *character)
{
    return character->aimYaw > 1.57079637f;
}

__attribute__((used)) inline void turnAround(Character *character)
{
    if (!character->hasTurnTowardPoint)
        character->rotate(3.1415927f, !character->isInTurret());
}

void Character::updateAim()
{
    if (isCovered() || isCurrentMainAnimation(163)) {
        unknown_9b6 = false;
        return;
    }
    if (!aimingTimer)
        return;
    computeAim();
    if (aimYaw < -1.57079637f || isAimingRight(this)) {
        unknown_9b6 = true;
        if ((stateFlags & STATE_IDLE) != 0) {
            animationPlayerBlend = 1;
            unknown_550 = true;
            rotatesClockwise = !rotatesClockwise;
            if (rotatesClockwise) {
                if (hasState(0x200000ULL)) {
                    stateFlags &= ~0x200000ULL;
                    stateFlags |= 0x80000ULL;
                } else {
                    stateFlags &= ~0x400000ULL;
                    stateFlags |= 0x100000ULL;
                }
            } else if (hasState(0x80000ULL)) {
                stateFlags &= ~0x80000ULL;
                stateFlags |= 0x200000ULL;
            } else {
                stateFlags &= ~0x100000ULL;
                stateFlags |= 0x400000ULL;
            }
        }
        turnAround(this);
    } else {
        unknown_9b6 = false;
    }
    applyAim();
}
