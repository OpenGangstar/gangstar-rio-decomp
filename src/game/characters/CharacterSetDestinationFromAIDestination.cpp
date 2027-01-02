// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Names inferred. "used" makes GCC expand the two helpers only after it has estimated the branches.
// Stand-ins for callers elsewhere in the retail file, here and below: without used Character::setDestinationFromAIDestination
// has 364 bytes in place of 368.
__attribute__((used)) inline bool isNoPresentVehicle(LevelObject *object)
{
    return !object->isVehicle() || !object->getSceneNode();
}

__attribute__((used)) inline bool isAtTheWheel(const Character *character)
{
    return character->hasState(Character::STATE_IN_VEHICLE) && character->hasState(Character::STATE_DRIVING);
}

void Character::setDestinationFromAIDestination()
{
    LevelObject *object = aiDestination;
    if (!object)
        return;
    if (!isNoPresentVehicle(object)) {
        if (isAtTheWheel(this)) {
            setDestination(object->GetPosition(), destinationRadius, true, false, false);
        } else {
            Vehicle *car = static_cast<Vehicle *>(object);
            setAssignedVehicleDoor(-2, car);
            if (hasAssignedVehicleDoor(car) && car->getDoorDummy(assignedVehicleDoor))
                setDestination(car->getDoorPosition(assignedVehicleDoor), destinationRadius, true, false, false);
        }
    } else {
        if (object->isHuman()) {
            if (!object->getSceneNode())
                return;
        }
        setDestination(object->GetPosition(), destinationRadius, true, false, false);
    }
}
