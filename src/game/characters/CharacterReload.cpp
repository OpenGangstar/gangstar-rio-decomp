// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::reloadWeapon. Retail calls the vector sum and the getInstance()
// functions of the managers out of line here.
#define VECTOR_SUM_OUT_OF_LINE
#define SINGLETONS_OUT_OF_LINE
#include "CharacterInternal.h"

// Name inferred. Reading the timer through a function gives retail's order of
// the operands in the comparison below.
inline unsigned int reloadingTimerOf(const Character *character)
{
    return character->reloadingTimer;
}

void Character::reloadWeapon()
{
    IsVisible();
    if (isCurrentMainAnimation(144) || isCurrentSubAnimation(150) || isCurrentSubAnimation(169) || isInDeepWater())
        return;
    if (isInAVehicle() && getWeapon()) {
        const unsigned int timer = reloadingTimerOf(this);
        if (timer == 0) {
            setReloadingTimer();
        } else if (Application::getTime() + getWeapon()->reloadDelay < timer) {
            reloadingTimer = 0;
            getWeapon()->reload(weaponInfos);
            return;
        }
    }
    if (isCovered() && !isBehindCover() && !mainAnimation.clip.unknown_02 && !(getWeapon()->hasSpecialHUD() && isCurrentPlayer()))
        return;
    if (!isCovered() && !subAnimation.clip.unknown_02)
        return;
    if (isInSnipingHUD()) {
        unknown_a08 = true;
        unknown_9f4 = GetPosition() + CameraManager::getInstance()->camera->getDirection();
        Application::s_application->controls->exitSniping(true, false);
    } else if (AnimationManager::getInstance()->getAnimation(animations, 144) > 0) {
        unknown_555 = true;
        setAnimation(144, reloadSpeed, 0, onAnimationEnd, false);
        getWeapon()->playReloadSound(this);
    }
}
