// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 196 of 196 bytes. The test for seat 3 stands before the code of seat 2's
// neighbour and branches to it, where retail branches past it to `return 0`.
// 15 of 49 words differ. Loops, a switch and joined conditions are worse. About 9 variants tried.
// Round 10, one attempt: helpers for the dummy, the vehicle type and the last seat and joined tests (15 variants) give
// 15 words at best.
#include "../../src/game/vehicles/Vehicle.h"

ISceneNode *Vehicle::getSeatedDummy(int seat)
{
    const int type = GameObjectManager::sGom.metaTypes[metaType].type;
    if (type == 5 || metaType == 5)
        seat = 0;
    else if (type == 6)
        seat = 0;
    if (seat == 0)
        return getDummyOfSeat(0);
    if (seat == 1)
        return getDummyOfSeat(1);
    if (seat == 2)
        return getDummyOfSeat(2);
    if (seat == 3)
        return getDummyOfSeat(3);
    return 0;
}
