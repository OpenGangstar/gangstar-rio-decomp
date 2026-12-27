// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fira-algorithm=priority
//
// The flag is fitted: with the default register allocator the function differs only
// by a swap of r5 and r6. There is no independent evidence for the option.

#define VEHICLE_CALLS_SOUND_MANAGER
#include "Vehicle.h"

void Vehicle::closeDoor(int door)
{
    if (door < 0 || door >= doorCount || !hasDoors)
        return;
    if (isDoorClosed(door))
        return;
    doors[door].state = DOOR_CLOSING;
    setDoorAnimation(door, doors[door].closeAnimation, closeDoorCallback);
    if (DoorsAndSeats::getInstance()->getCloseSoundName(doorsAndSeatsIndex))
        SoundManager::getInstance()->playSound(DoorsAndSeats::getInstance()->getCloseSoundName(doorsAndSeatsIndex),
                                               GetPosition(), false, 0.0f);
}
