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
//
// Round 19, three attempts (111 variants), started again from retail. This draft now uses getSeatFirstDoor() and getSeatDoor(), a
// separate if for the friendship and early continues. It has 720 bytes instead of 724, but the two copies of the seat pointer
// and the update of the nearest door out of line agree with retail (87 instead of 83 percent of the mnemonics in order).
// Left: the friendship test is in line here, the first door seat is a conditional sequence where retail has a branch, and two
// stack slots and two loads are exchanged. The previous form, with a local for the driver, had 724 bytes and 119 different words.

#include "../../src/game/vehicles/Vehicle.h"

int Vehicle::getNearestDoor(const Character &character)
{
    int nearest = -1;
    float distance = 0.0f;
    vector3df point = character.GetPosition();
    point.Z = 0.0f;
    for (int i = 0; i < doorCount; ++i) {
        if (character.hasState(0x800000) && i != getSeatFirstDoor(0) && i != getSeatDoor(0))
            continue;
        if (i == 0) {
            if (getDriver() && getDriver()->unknown_61c) {
                if (FactionsManager::getInstance()->isFriendly(character.faction, getDriver()->faction))
                    continue;
            }
        }
        if (seats[getDoorSeat(i)].occupant && !seats[getDoorSeat(i)].occupant->unknown_621)
            continue;
        b2Fixture *fixture = 0;
        if (!isDoorClear(i, &character, &fixture, false))
            continue;
        if (!doors[i].dummy)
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
