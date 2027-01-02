// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 724 bytes as in retail, 10 of 181 words differ. All blocks, registers and stack slots agree. Left is
// one operand order: retail compares the number of doors with the index ("cmp r1, r4") in both calls of getDoorSeat(),
// here the index comes first.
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
//
// Round 23 (w13), one probe of 13 forms and six searches of 30 to 48. What moved the blocks: getInstance() is marked as
// used, so GCC predicts the branches while it is still a call, and the friendship test becomes the unlikely arm; the whole
// driver test is stored in a bool; the door and its dummy are tested together in one if around the update. The occupant of
// the first seat is read directly in the tests and through getDriver() in the argument, which keeps the driver in a register
// instead of reading it again. The differences of the coordinates as locals settle the order of two loads.
// The order of the compare follows if the two door tests are separate or the seat test is nested, but then the function is
// 32 bytes longer or other blocks move.
//
// Round 24 (w13), six attempts (searches of 13 to 50 forms, some after up to 18 probes, most with the same code), none below 10 words. The
// compare follows the SSA numbers: the index needs a number above that of the count that PRE reads (the temporary
// "prephitmp.119", 197 to 223 here). The loop header copying gives the index the third or fourth name that dce1 released.
// These are 1 to 4, the values of the four joined tests, so it gets 1. With the whole state test in an inline helper the
// index gets 70 to 105, still too low. Seats written out in the test, or nested, turn the compare, but the code is 32
// bytes longer. Same code: helpers for each of the four tests, locals for the seat, the door, the dummy and the offset,
// the order of the declarations, and a while or for loop. Worse: a guarded do-while, the loop in an inline function of
// its own, and the update of the nearest door behind a bool.
//
// Round 25 (w13), three attempts (22, 35 and 29 forms), none below 10 words. Helpers marked as used, which are expanded late,
// for the state test, the friendship, the seat and the door. The state test as a late helper raises the name of the index
// from 6 to between 88 and 126, but the count keeps 195 to 208 (12 words). A guarded do-while lowers the count to between 63
// and 89, but the index gets 5 or 6 there, and the function has 744 bytes. No form had both. Matched loops over the
// doors in Vehicle.cpp are plain for loops as here.

#define VEHICLE_CALLS_FACTIONS_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

inline __attribute__((used)) FactionsManager *FactionsManager::getInstance()
{
    if (!s_factionsManager) {
        s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54) FactionsManager();
        s_factionsManager->init();
    }
    return s_factionsManager;
}

int Vehicle::getNearestDoor(const Character &character)
{
    int nearest = -1;
    float distance = 0.0f;
    vector3df point = character.GetPosition();
    point.Z = 0.0f;
    for (int i = 0; i < doorCount; ++i) {
        if (character.hasState(0x800000) && i != getSeatFirstDoor(0) && i != getSeatDoor(0))
            continue;
        const bool friendly = i == 0 && seatCount > 0 && seats[0].occupant && seats[0].occupant->unknown_61c && FactionsManager::getInstance()->isFriendly(character.faction, getDriver()->faction);
        if (friendly)
            continue;
        if (seats[getDoorSeat(i)].occupant && !seats[getDoorSeat(i)].occupant->unknown_621)
            continue;
        b2Fixture *fixture = 0;
        if (isDoorClear(i, &character, &fixture, false) && doors[i].dummy) {
            vector3df position = doors[i].dummy->getAbsolutePosition();
            const float x = point.X - position.X;
            const float y = point.Y - position.Y;
            const float candidate = x * x + y * y + point.Z * point.Z;
            if (nearest == -1 || distance > candidate) {
                nearest = i;
                distance = candidate;
            }
        }
    }
    return nearest;
}
