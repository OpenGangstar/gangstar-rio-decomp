// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::getNearestDoor(const Character &) is 720 bytes, retail 724. The block order differs: retail keeps
// the check of the driver inline.

#include "../../src/game/vehicles/Vehicle.h"

int Vehicle::getNearestDoor(const Character &character)
{
    int nearest = -1;
    float distance = 0.0f;
    vector3df point = character.GetPosition();
    point.Z = 0.0f;
    for (int i = 0; i < doorCount; ++i) {
        if (character.hasState(0x800000) && !(seatCount > 0 && (i == seats[0].unknown_08 || i == seats[0].door)))
            continue;
        if (i == 0) {
            Character *driver = getSeatOccupant(0);
            if (driver && driver->unknown_61c && FactionsManager::getInstance()->isFriendly(character.faction, getSeatOccupant(0)->faction))
                continue;
        }
        if (seats[(i < doorCount ? doors[i].seat : -1)].occupant && !seats[(i < doorCount ? doors[i].seat : -1)].occupant->unknown_621)
            continue;
        b2Fixture *fixture = 0;
        if (!isDoorClear(i, &character, &fixture, false) || !doors[i].dummy)
            continue;
        vector3df position = doors[i].dummy->getAbsolutePosition();
        const float candidate = (point - vector3df(position.X, position.Y, 0.0f)).getLengthSQ();
        if (nearest == -1 || candidate < distance) {
            nearest = i;
            distance = candidate;
        }
    }
    return nearest;
}
