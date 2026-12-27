// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::canBeEntered matches with the default inlining limits; Vehicle.cpp needs lower ones.

#include "Vehicle.h"

bool Vehicle::canBeEntered(Character *character)
{
    if ((objectFlags8 & 0x20000) || isDead() || unknown_374)
        return false;
    if (unknown_4f4 && !isBoat())
        return false;
    if (getSpeed() > 30.0f || !isAnyDoorClear(character))
        return false;
    bool inside = false;
    int hostileCount = 0;
    for (int i = 0; i < seatCount; ++i) {
        Character *occupant = seats[i].occupant;
        if (!occupant)
            continue;
        if (character == occupant) {
            inside = true;
            continue;
        }
        if (FactionsManager::getInstance()->isFriendly(character->faction, seats[i].occupant->faction))
            continue;
        if (!seats[i].occupant->unknown_621)
            ++hostileCount;
        if (isBoat())
            return false;
    }
    if (hostileCount == seatCount)
        return false;
    // Comparing level objects gives the operand order of the retail code.
    return inside || getFreeSeat(-1) != -1 || static_cast<LevelObject *>(Player::s_player) == character;
}
