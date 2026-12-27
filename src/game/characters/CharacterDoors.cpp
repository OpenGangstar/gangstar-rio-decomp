// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

void Character::reparentNodeAndInheritOrientation(glitch::scene::ISceneNode *parent)
{
    glitch::scene::ISceneNode *node = getSceneNode();
    // The hint keeps the early return in front, where retail has it.
    if (__builtin_expect(!node || !parent, true))
        return;
    parent->addChild(node);
    // Half a turn around the Z axis.
    glitch::core::CMatrix4<float> matrix(glitch::core::CMatrix4<float>::EM4CONST_IDENTITY);
    matrix[0] = -1.0f;
    matrix[5] = -1.0f;
    node->setRelativeTransformation(matrix);
    node->updateAbsolutePosition(false);
}

void Character::setInSeat()
{
    const int door = vehicleDoor;
    vehicle->setDoorUser(door, this);
    if (glitch::scene::ISceneNode *node = vehicle->getDoorNode(door))
        reparentNodeAndInheritOrientation(node);
    if (vehicle->isDoorTurret(door)) {
        setAnimation(79, 1.0f, 0, onAnimationEnd, false);
        setAnimation(89, 1.0f, 0, onAnimationEnd, false);
    } else if (door == 0) {
        setAnimation(177, 1.0f, 0, onAnimationEnd, false);
    } else {
        setAnimation(199, 1.0f, 0, onAnimationEnd, false);
    }
    assignedVehicleDoor = -1;
    lastVehicle = vehicle;
}

void Character::endPushOutOfVehicle(Vehicle *, int)
{
    if (!vehicle)
        return;
    int door = vehicle->getDoorCloseIndex(vehicleDoor);
    vehicle->setDoorUser(vehicleDoor, 0);
    vehicleDoor = 0;
    vehicle->setDoorUser(vehicleDoor, this);
    if (glitch::scene::ISceneNode *node = vehicle->getDoorNode(vehicleDoor))
        reparentNodeAndInheritOrientation(node);
    vehicle->closeDoor(door);
}
