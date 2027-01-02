// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::getSeatedDummy returns the scene node that marks where a passenger sits. Vehicles of the types 5 and 6 and
// metatype 5 only have the first seat. The separate return for the first test and the assignment for type 6 both
// matter: they set the estimated frequencies that decide the order of the blocks.

#include "Vehicle.h"

ISceneNode *Vehicle::getSeatedDummy(int seat)
{
    const int type = GameObjectManager::sGom.metaTypes[metaType].type;
    if (type == 5 || metaType == 5)
        return getDummyOfSeat(0);
    if (type == 6)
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
