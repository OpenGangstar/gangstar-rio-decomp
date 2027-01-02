// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Player::canDetect, apart from the rest of the class because it needs the factions and the HUD screen.
//
// GCC places the blocks and the copies of "return true" by frequency, and two forms decide it:
// - fighting is a named bool, so the test of isHuman does not guard a call on its other side;
// - both tests of isVisibleOnScreen are one condition, which makes the path to the distance test likelier.
#include "PlayerTypes.h"

// Whether the two characters aim at each other; the name is inferred.
// Fitted: "used" keeps it as a call until the late inliner, which decides where GCC places the blocks.
__attribute__((used)) static inline bool isFighting(const Character *character, const Character *other)
{
    if (!other)
        return false;
    if (character == other->getTarget())
        return true;
    return other == character->getTarget();
}

bool Player::canDetect(LevelObject *object)
{
    Character *character = static_cast<Character *>(object);
    if (isCurrentPlayer()) {
        if (object == getVehicle())
            return false;
        if (object->isHuman()) {
            if (object->isActor() && FactionsManager::getInstance()->isFriendly(faction, character->faction))
                return false;
            if (this == character->followTarget)
                return false;
            if ((character->isInsideVehicle() && !character->getVehicle()->isVisibleOnScreen())
                || !object->isVisibleOnScreen())
                return false;
            if ((!target || object == target) && character->attackTimer && character->getWeapon()->isMelee()
                && this == character->target)
                return true;
        }
        Vector3 position;
        if (!isInsideVehicle() && object->info->isVehicle && (object->objectFlags & 0x2000))
            position = getCoverDestination();
        else
            position = object->GetPosition();
        if (GetPosition().getDistanceFromSQ(position) > getWeaponRange(0) * getWeaponRange(0))
            return false;
        if (object == getTarget() && CHudManager::getInstance()->screen->isInsideScreenOuterZone(object))
            return true;
        if (CHudManager::getInstance()->screen->isInsideScreenInnerZone(object))
            return true;
        return canMelee(object);
    }
    if (followTarget) {
        bool fighting = false;
        if (followTarget->isHuman())
            fighting = isFighting(character, static_cast<Character *>(followTarget));
        if (fighting)
            return true;
        Vector3 offset = GetPosition() - object->GetPosition();
        if (getWeaponRange(0) * getWeaponRange(0) * 2 < offset.getLengthSQ())
            return false;
    }
    return Character::canDetect(object);
}
