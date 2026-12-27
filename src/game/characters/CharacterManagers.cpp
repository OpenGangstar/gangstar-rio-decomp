// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character functions that show the retail compiler inlining the getInstance()
// functions of the managers late. It inlines a function early when it has only
// one caller in the source file, so this file needs two callers of each.
#include "CharacterInternal.h"

bool Character::isAnimationValid(int action) const
{
    return action != -1 && AnimationManager::getInstance()->getAnimation(animations, action) >= 0;
}

void Character::setAttacked(LevelObject *source, bool checkFaction)
{
    Character *character = 0;
    if (source)
        character = responsibleFor(source);
    bool attacked = false;
    if (character) {
        if (!checkFaction || !FactionsManager::getInstance()->isFriendly(faction, character->faction))
            attacked = true;
    }
    isAttacked = attacked;
}

void Character::openVehicleDoor(Vehicle *car)
{
    if (!car)
        return;
    AnimationManager::getInstance()->getDrivingAnimList(*this, *car);
    int door;
    int animation;
    if (!enterVehicleInstantly) {
        removeWeapon();
        door = assignedVehicleDoor;
        if (glitch::scene::ISceneNode *node = car->getDoorDummy(door))
            teleport(node, true);
        animation = car->getOpenDoorFromOutsideAnimation(door);
        const int seat = car->getSeatDoor(door);
        Character *occupant = car->getSeatOccupant(seat);
        if (occupant) {
            if (FactionsManager::getInstance()->isFriendly(faction, occupant->faction))
                car->swapSeats(seat);
        } else {
            vehicleFlags &= ~0x100;
        }
    } else {
        setAssignedVehicleDoor(hasAssignedVehicleDoor(car) ? assignedVehicleDoor : car->getDoorSeat(vehicleDoor), car);
        door = assignedVehicleDoor;
        animation = -1;
    }
    if (door == -1)
        return;
    if (isAnimationValid(animation))
        setAnimationSet(211, animation, 1.0f, 125.0f);
    car->openDoor(door);
}
