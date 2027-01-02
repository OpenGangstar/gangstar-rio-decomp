// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 184 bytes, 14 of 46 words differ: r5 and r6 (this and the door) are swapped, instructions and
// order are the same. The register allocator ranks this at 29650, the character at 27590 and the door at 32430;
// retail needs the door between the other two. A local copy of the door ranks at 24370, which is too low.
// About 13 variants tried. Round 10, one attempt: helpers for the search, the first test and the last two calls, used or
// not (14 variants), give 14 or 23 words or 152 to 180 bytes.
//
// Vehicle::grabDoor reserves a usable door for a character.
//
// Round 14, four attempts (about 35 forms, still 14 words): retail ranks this above the door and the door above the
// character when registers are given out. For that the call of isDoorUsable() in the loop must run in about 90% of the rounds,
// or the door must have one use less. A separate local for the nearest door gives 13 words and was not adopted.

#include "../../src/game/vehicles/Vehicle.h"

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
                if (usable) {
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
