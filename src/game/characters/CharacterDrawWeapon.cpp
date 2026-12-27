// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Name inferred.
static inline bool isPlayingKick(Character *character)
{
    return character->isCurrentMainAnimation(119) && !character->isMainAnimationEnded();
}

void Character::drawWeapon()
{
    int animation = -1;
    // The hint puts the invalid animation first, as in retail.
    if (!__builtin_expect((isCurrentAnimation(144, isCovered()) && !isAnimationEnded(isCovered())) || isPlayingKick(this), true)) {
        if (isInAVehicle() || enterVehicleInstantly) {
            if (WeaponManager::getInstance()->isWeaponUsable(*this, getWeapon()))
                animation = getAimAnimation();
        } else if (!hasState(STATE_ENTERING_VEHICLE) && !hasState(STATE_EXITING_VEHICLE)) {
            if (canMelee(0) && (!isCurrentPlayer() || !g_throwGrenadeStarted))
                animation = 142;
            else
                animation = getAimAnimation();
        }
    }
    if (isAnimationValid(animation))
        setAnimation(animation, 1.0f, 125, onAnimationEnd, false);
}

void Character::roundCorner(const Vector3 &corner)
{
    if (cornerOffset == Vector3(0.0f, 0.0f, 0.0f)) {
        cornerOffset = corner;
        return;
    }
    cornerOffset += corner;
    const Vector3 position = GetPosition();
    Vector3 destination = cornerOffset;
    destination *= 500.0f;
    destination += position;
    setDestination(destination, 100, true, false, false);
}
