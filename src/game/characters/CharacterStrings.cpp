// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character functions in which retail calls the release of a string out of line.
#define STRING_DISPOSE_OUT_OF_LINE
#include "CharacterInternal.h"

inline int meleeDamage(const Weapon *weapon)
{
    return weapon->damage + weapon->extraDamage;
}

void Character::meleeHit()
{
    if (isCovered() || (isCurrentPlayer() && Application::s_application->controls->isLocked())) {
        meleeReset();
        return;
    }
    if (!isCurrentMainAnimation(119) || mainAnimation.clip.unknown_02) {
        if (kicksLeft > 0 && kickState == -1) {
            --kicksLeft;
            kickState = 0;
        }
        AnimationManager::getInstance()->switchAnimation(animations, 119, animations, 126 + kickState);
        if (AnimationManager::getInstance()->getAnimation(animations, 119) > 0) {
            setAnimation(119, 1.0f, 1, onMeleeHitAnimationEnd, false);
            setAnimationToMonitor(119, false);
            if (getWeapon() && getWeapon()->metatype == 80) {
                getWeapon()->startChainsawSmokeParticles();
                getWeapon()->changeVxnState("cut");
            }
            if (target && isInMeleeRange(0)) {
                if (target && target->isHuman() && static_cast<Character *>(target)->unknown_554) {
                    static_cast<Character *>(target)->leaveCover(true);
                    static_cast<Character *>(target)->setTurnTowardPoint(GetPosition());
                }
                rushTarget();
                if (kickState == 2 && getWeapon()->hasMeleeAOE())
                    AOEDamage();
                else
                    target->applyDamage(-meleeDamage(getWeapon()), getWeapon()->unknown_e0, this, getWeapon()->metatype);
                if (kickState == 2)
                    kicksLeft = 0;
                if (getWeapon() && getWeapon()->metatype == 80 && target->isHuman())
                    getWeapon()->startChainsawBloodParticles();
            }
        }
    }
}
