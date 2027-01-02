// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::grabDoor reserves a usable door for a character: the wanted one, the nearest one, or the first usable one.
//
// The branch hint in the search is fitted, and only the matching bytes support it. It tells GCC that the loop runs more
// often, so "this" has more weighted uses than the door and gets the first register. Without the hint the
// instructions are the same, but r5 and r6 are exchanged (14 words).

#include "Vehicle.h"

void Vehicle::grabDoor(Character *character, int door)
{
    bool usable = door != -2 && isDoorUsable(character, door);
    if (!usable) {
        door = getNearestDoor(character);
        usable = isDoorUsable(character, door);
        if (!usable) {
            for (int i = 0; i < doorCount; ++i) {
                if (i == door)
                    continue;
                usable = isDoorUsable(character, i);
                // Fitted hint, see above.
                if (__builtin_expect(usable, false)) {
                    door = i;
                    break;
                }
            }
        }
    }
    if (usable) {
        setDoorUser(character, door);
        character->setAssignedVehicleDoor(door, 0);
    }
}
