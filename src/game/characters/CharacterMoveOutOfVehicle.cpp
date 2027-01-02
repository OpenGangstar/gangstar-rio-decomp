// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Name inferred. "used" makes GCC expand it only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used 43 of the 146 words of Character::moveOutOfVehicle differ.
__attribute__((used)) inline bool isAtDoorOfVehicle(const Character *character)
{
    return character->vehicleDoor >= 0 && character->vehicleDoor < character->vehicle->doorCount;
}

void Character::moveOutOfVehicle()
{
    initializeExitVehicle(true);
    const int door = vehicle && isAtDoorOfVehicle(this) ? vehicle->doors[vehicleDoor].seat : -1;
    enterVehicleInstantly = false;
    reparentToWorld(true);
    show(false);
    if (vehicle && door != -1) {
        if (glitch::scene::ISceneNode *node = vehicle->getDoorDummy(door))
            teleport(node, true);
    }
    resetCollisions();
    if (vehicle && vehicleDoor != -1)
        vehicle->setDoorUser(vehicleDoor, 0);
    stateFlags &= ~STATE_IN_VEHICLE;
    if (hasState(STATE_DRIVING)) {
        stateFlags &= ~STATE_DRIVING;
        if (vehicle)
            vehicle->stopDriving();
    }
    assignedVehicleDoor = -1;
    if (vehicle)
        vehicle->closeAllDoors();
    resetAnimationToMonitor();
    setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    setAnimation(89, 1.0f, 125, onAnimationEnd, false);
    if (vehicle)
        vehicle->mobilize();
    setVehicle(0);
    aiSetVehicle(0);
    restoreWeapon();
    finalizeExitVehicle(true);
}
