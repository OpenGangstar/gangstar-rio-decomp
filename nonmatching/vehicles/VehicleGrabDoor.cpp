// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-pre
//
// Does not match yet: 3 of 46 words differ. Retail sets the last argument of isDoorUsable in the loop first,
// here it comes after the other two. -fno-tree-pre is fitted: without it the cold block of the found door becomes
// a conditional move (180 of 184 bytes).
#include "../../src/game/vehicles/Vehicle.h"

void Vehicle::grabDoor(Character *character, int door)
{
    int chosen = door;
    bool usable = chosen != -2 && isDoorUsable(character, chosen);
    if (!usable) {
        chosen = getNearestDoor(character);
        usable = isDoorUsable(character, chosen);
        for (int i = 0; !usable && i < getDoorCount(); ++i) {
            if (i != chosen && isDoorUsable(character, i)) {
                chosen = i;
                usable = true;
            }
        }
    }
    if (usable) {
        setDoorUser(character, chosen);
        character->setAssignedVehicleDoor(chosen, 0);
    }
}
