// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Names inferred. Both read the type through LevelObject, not through Vehicle, so that GCC loads it
// again in the function. "used" makes GCC expand isMotorbike only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used 6 of the 245 words of Character::startThrownOutVehicle
// differ.
__attribute__((used)) inline bool isMotorbike(const LevelObject *object)
{
    return GameObjectManager::sGom.groups[object->metatype].kind == 5 || object->metatype == 5;
}

inline bool isBoat(const LevelObject *object)
{
    return GameObjectManager::sGom.groups[object->metatype].kind == 6;
}

void Character::startThrownOutVehicle(Vehicle *car)
{
    setVehicle(car);
    const int door = assignedVehicleDoor;
    if (shield > 0 && (isMotorbike(car) || GameObjectManager::isJetpack(car->metatype) || car->metatype == 408)) {
        shieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
        secondShieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    }
    stateFlags |= 0x200000000ULL;
    stateFlags &= ~0x100000000ULL;
    reparentToWorld(true);
    glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
    transform[14] = car->GetPosition().Z;
    if (isBoat(car))
        transform[14] += 50.0f;
    sceneNode->setAbsoluteTransformation(transform);
    physicAttributes->SetPhysicInfo(*car->physicAttributes, 0, 0);
    int animation;
    if (hasState(0x2000000ULL))
        animation = car->getPushedOutAnimation(vehicleDoor);
    else
        animation = car->getThrownOutAnimation(door);
    if (isAnimationValid(animation) && !car->isOnWater()) {
        setAnimationSet(181, animation, 1.0f, 125.0f);
        setAnimationToMonitor(181, false);
    } else {
        SetPosition(vehicle->getDoorPosition(door));
        resetAnimationToMonitor();
    }
    vehicle->setDoorUser(vehicleDoor, 0);
    enterVehicleInstantly = false;
    assignedVehicleDoor = -1;
    if (vehicle->metatype != 36)
        fallDown();
    if (target)
        setAttacked(target, true);
    if (spawner) {
        vehicle->showHighlight(-1);
        setHighlightVisible(true);
    }
    assignedVehicleDoor = -1;
    vehicle->unknown_350 = false;
    setVehicle(0);
}
