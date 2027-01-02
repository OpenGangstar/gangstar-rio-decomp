// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define SINGLETONS_OUT_OF_LINE
#include "CharacterInternal.h"

void Character::reloadWeaponImmediately()
{
    if (!getWeapon()->hasAmmo(weaponInfos))
        return;
    if (!IsVisible()) {
        getWeapon()->reload(weaponInfos);
        getWeapon()->playReloadSound(this);
    } else if (!isCurrentMainAnimation(144)) {
        if (getWeapon() && getWeapon()->isGrenade()) {
            getWeapon()->reload(weaponInfos);
            getWeapon()->reloadProjectile(weaponInfos);
            setAimingTimer();
        } else if (AnimationManager::getInstance()->getAnimation(animations, 144) > 0) {
            unknown_555 = true;
            setAnimation(144, 1.0f, 0, onAnimationEnd, false);
            getWeapon()->playReloadSound(this);
        }
    }
}
