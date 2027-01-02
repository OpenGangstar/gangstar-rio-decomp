// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Name inferred. "used" makes GCC expand it only after it has estimated the branches, so the arm of
// closeVehicleDoor that calls it counts as the less likely one, as in retail.
// Stand-in for callers elsewhere in the retail file: without used Character::closeVehicleDoor has 528 bytes in place of 532.
__attribute__((used)) inline void selectDrivingAnimations(Character *character, Vehicle *vehicle)
{
    AnimationManager::getInstance()->getDrivingAnimList(*character, *vehicle);
}

void Character::closeVehicleDoor(Vehicle *car)
{
    int door;
    if (enterVehicleInstantly) {
        door = car->getDoorSeat(vehicleDoor);
        if (car->isDoorClosed(door))
            door = car->getDoorCloseIndex(vehicleDoor);
        const int animation = car->getCloseDoorFromInsideAnimation(door);
        if (isAnimationValid(animation)) {
            setAnimationSet(211, animation, 1.0f, 0.0f);
            setAnimationToMonitor(211, false);
        }
    } else {
        door = assignedVehicleDoor;
        selectDrivingAnimations(this, car);
        const int animation = car->getCloseDoorFromOutsideAnimation(door);
        if (isAnimationValid(animation)) {
            setAnimationSet(211, animation, 1.0f, 125.0f);
            setAnimationToMonitor(211, false);
        }
        setNextAnimation(79, 1.0f, 125, onAnimationEnd);
        stateFlags &= ~STATE_THROWN_OUT;
        aiSetVehicle(0);
    }
    if (door != -1) {
        car->closeDoor(door);
        assignedVehicleDoor = -1;
    }
}
