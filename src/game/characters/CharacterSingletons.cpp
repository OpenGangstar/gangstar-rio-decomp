// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character functions in which the retail compiler calls the getInstance()
// functions of the managers out of line. It inlined them in Character.cpp.
#define SINGLETONS_OUT_OF_LINE
#include "CharacterInternal.h"

void Character::useGrenade()
{
    if (!canAttack() && !isCurrentMainAnimation(119))
        return;
    if (unknown_554 && isCovered()) {
        setAnimationSet(150, 170, 1.0f, 125.0f);
        setAnimationToMonitor(150, false);
        if (coverFacingLeft)
            setNextAnimation(82, 1.0f, 125, onAnimationEnd);
        else
            setNextAnimation(84, 1.0f, 125, onAnimationEnd);
    } else {
        const int animation = getShootAnimation();
        if (animation >= 0 && AnimationManager::getInstance()->getAnimation(animations, animation) > 0) {
            setAnimationSet(150, animation, 1.0f, 125.0f);
            setAnimationToMonitor(150, false);
            setNextAnimation(169, 1.0f, 125, onAnimationEnd);
        } else {
            setAnimation(169, 1.0f, 125, onAnimationEnd, false);
        }
    }
}

float Character::setMoveAnimation(float speed, bool clockwise)
{
    if (isCurrentMainAnimation(148))
        return 1.0f;
    float scale = calculateScale(speed);
    int animation;
    unknown_97d = false;
    if (isInWater() && !isInTurret()) {
        if (speed > 0.0f) {
            unknown_97d = true;
            animation = !isSprinting ? 160 : 162;
        } else {
            animation = 161;
            scale = 1.0f;
        }
    } else if (isSprinting && speed > 0.0f) {
        stateFlags |= 0x100000ULL;
        scale = 1.0f;
        AnimationManager::getInstance()->switchAnimation(animations, 159, animations, 159);
        unknown_6ea = false;
        animation = 159;
    } else if (speed > 0.35000002f) {
        stateFlags &= ~0x280000ULL;
        if (clockwise) {
            stateFlags |= 0x100000ULL;
            if (aimingTimer && AnimationManager::getInstance()->getAnimation(animations, 5) > 0)
                animation = 5;
            else
                animation = 146;
        } else {
            stateFlags |= 0x400000ULL;
            if (aimingTimer && AnimationManager::getInstance()->getAnimation(animations, 2) > 0)
                animation = 2;
            else
                animation = 7;
        }
    } else if (speed > 0.0f) {
        stateFlags &= ~0x500000ULL;
        if (clockwise) {
            stateFlags |= 0x80000ULL;
            if (aimingTimer && AnimationManager::getInstance()->getAnimation(animations, 6) > 0)
                animation = 6;
            else
                animation = 212;
        } else {
            stateFlags |= 0x200000ULL;
            if (aimingTimer && AnimationManager::getInstance()->getAnimation(animations, 3) > 0)
                animation = 3;
            else
                animation = 9;
        }
    } else {
        stateFlags &= ~0x780000ULL;
        if (isSprinting)
            animation = 148;
        else if (aimingTimer && AnimationManager::getInstance()->getAnimation(animations, 4) > 0)
            animation = 4;
        else
            animation = 79;
        scale = 1.0f;
        isSprinting = false;
    }
    setAnimation(animation, scale, animationPlayerBlend, onAnimationEnd, false);
    animationPlayerBlend = 125;
    return scale;
}
