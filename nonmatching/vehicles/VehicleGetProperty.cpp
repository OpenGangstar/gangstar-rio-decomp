// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 440 of 440 bytes. The shared `return 0` of cases 167 and 170 stands before the
// code of case 167 instead of after it; the rest is equal. With `fireNode && isDead()` and a separate `return 0` in
// case 170 it moves behind case 169 instead (frequency 379 against 769).
#include "../../src/game/vehicles/Vehicle.h"

int Vehicle::getProperty(int property) const
{
    switch (property) {
    case 5:
        return attacked;
    case 6:
        return targetingCharacter != 0;
    case 63:
        return (vehicleFlags >> 27) & 1;
    case 167:
        if (fireNode)
            isDead();
        return fireNode ? isDead() : 0;
    case 121:
        return isDead();
    case 162:
        return hasDoors;
    case 163:
        return unknown_7d9;
    case 165:
        return getDriver() != 0;
    case 166:
        getSpeed();
        return static_cast<int>(getSpeed());
    case 168:
        return 0;
    case 169:
        isOnWater();
        return isOnWater();
    case 170:
        if (collisionFlags & 1)
            getSpeed();
        return !immobilized && (collisionFlags & 1) && getSpeed() > 0.0f;
    default:
        return LevelObject::getProperty(property);
    }
}
