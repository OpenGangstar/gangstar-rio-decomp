// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 724 bytes, 119 of 181 words differ. Retail moves the friendship test of the driver and the update
// of the nearest door out of line, and keeps the end of the loop between them; here both stay in line.
// A helper that returns the driver test as a bool gives 732 bytes. Six variants tried.
// Round 10, two attempts: helpers for the driver test, the seat test, the door test and the distance, used or not, and
// 24 combinations of nested and joined tests. 119 words at best, other forms have 692 to 784 bytes.
//
// Vehicle::getNearestDoor finds the usable door that is nearest to a character.
//
// Round 14, one attempt (15 forms): joined tests for the driver, flags set in steps, separate tests for the seat, the negated
// comparison with continue and a late helper for it. They give 700 to 772 bytes, and 119 words at best.
//
// Round 16: in a merged file of the whole unit (0x617bb8 to 0x62e46c, -fno-unit-at-a-time, -finline-limit=300) the function
// has 728 bytes instead of 724. The calls that are expanded agree with retail, so the neighbours are not the cause.

#include "../../src/game/vehicles/Vehicle.h"

int Vehicle::getNearestDoor(const Character &character)
{
    int nearest = -1;
    float distance = 0.0f;
    vector3df point = character.GetPosition();
    point.Z = 0.0f;
    for (int i = 0; i < doorCount; ++i) {
        if (character.hasState(0x800000) && !(seatCount > 0 && (seats[0].firstDoor == i || seats[0].door == i)))
            continue;
        if (i == 0) {
            Character *driver = getDriver();
            if (driver && driver->unknown_61c && FactionsManager::getInstance()->isFriendly(character.faction, getDriver()->faction))
                continue;
        }
        if (seats[getDoorSeat(i)].occupant && !seats[getDoorSeat(i)].occupant->unknown_621)
            continue;
        b2Fixture *fixture = 0;
        if (isDoorClear(i, &character, &fixture, false) && doors[i].dummy) {
            vector3df position = doors[i].dummy->getAbsolutePosition();
            const float candidate = (point - vector3df(position.X, position.Y, 0.0f)).getLengthSQ();
            if (nearest == -1 || candidate < distance) {
                nearest = i;
                distance = candidate;
            }
        }
    }
    return nearest;
}
