// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Name inferred. It reads the type through LevelObject, not through Vehicle, so that GCC loads it again
// in the function. "used" makes GCC expand it only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used Character::endExitVehicle has 580 bytes in place of 584.
__attribute__((used)) inline bool isMotorbike(const LevelObject *object)
{
    return GameObjectManager::sGom.groups[object->metatype].kind == 5 || object->metatype == 5;
}

void Character::endExitVehicle()
{
    if (!vehicle)
        return;
    reparentToWorld(true);
    resetCollisions();
    if (shield > 0
        && !(isMotorbike(vehicle) || GameObjectManager::isJetpack(vehicle->metatype) || vehicle->metatype == 408))
        triggerShieldParticles();
    vehicleFlags &= ~4;
    vehicle->setDoorUser(vehicleDoor, 0);
    if (!vehicle->unknown_7d8 || vehicle->isOnWater())
        stateFlags &= ~STATE_THROWN_OUT;
    if (!hasState(STATE_THROWN_OUT)) {
        aiSetVehicle(0);
        assignedVehicleDoor = -1;
        restoreWeapon();
        if (vehicle->isOnWater()) {
            setAnimation(161, 1.0f, 125, onAnimationEnd, false);
        } else {
            setAnimation(79, 1.0f, 125, onAnimationEnd, false);
            setAnimation(89, 1.0f, 125, onAnimationEnd, false);
        }
    }
    vehicle->mobilize();
    if (spawner) {
        vehicle->showHighlight(-1);
        setHighlightVisible(true);
    }
    vehicle->unknown_350 = false;
    setVehicle(0);
}
