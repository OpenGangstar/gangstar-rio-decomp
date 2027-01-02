// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Names inferred. These read the type through LevelObject, not through Vehicle, so that GCC loads it
// again in the function. "used" makes GCC expand isMotorbike only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used Character::startEjectVehicle does not match.
__attribute__((used)) inline bool isMotorbike(const LevelObject *object)
{
    return GameObjectManager::sGom.groups[object->metatype].kind == 5 || object->metatype == 5;
}

inline bool isBoat(const LevelObject *object)
{
    return GameObjectManager::sGom.groups[object->metatype].kind == 6;
}

inline bool isHelicopter(const LevelObject *object)
{
    return GameObjectManager::sGom.groups[object->metatype].kind == 7;
}

inline bool isAirplane(const LevelObject *object)
{
    return GameObjectManager::isAirplane(object->metatype);
}

// Vehicle::getDoorSeat with a branch hint, the only one in this file. The hint just reproduces
// retail's block order: without it the result -1 stands before the two assertions, not after them.
inline int getDoorSeat(const Vehicle *vehicle, int door)
{
    if (door < 0 || __builtin_expect(door >= vehicle->doorCount, false))
        return -1;
    return vehicle->doors[door].seat;
}

void Character::startEjectVehicle(Vehicle *car)
{
    setVehicle(car);
    if (shield > 0 && (isMotorbike(car) || GameObjectManager::isJetpack(car->metatype) || car->metatype == 408)) {
        shieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
        secondShieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    }
    int door;
    const int current = vehicleDoor;
    if (car->isTurretDoor(current)) {
        door = 1;
    } else {
        setAssignedVehicleDoor(hasAssignedVehicleDoor(car) ? assignedVehicleDoor : getDoorSeat(car, current), car);
        door = assignedVehicleDoor;
    }
    stateFlags |= 0x200000000ULL;
    stateFlags &= ~0x500000000ULL;
    glitch::scene::ISceneNode *dummy = car->getDoorDummy(door);
    if (dummy)
        reparentNodeAndInheritOrientation(dummy);
    reparentToWorld(true);
    if (car->metatype != 286)
        resetCollisions();
    glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
    transform[14] = car->GetPosition().Z;
    if (isBoat(car))
        transform[14] += 50.0f;
    sceneNode->setAbsoluteTransformation(transform);
    physicAttributes->SetPhysicInfo(*car->physicAttributes, 0, 0);
    const int animation = car->getEjectAnimation(door);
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
    if (!(isMotorbike(vehicle) && vehicle->metatype != 5)
        && !((isAirplane(vehicle) || isHelicopter(vehicle)) && vehicle->isAirborne())
        && vehicle->metatype != 36)
        fallDown();
    if (spawner) {
        vehicle->showHighlight(-1);
        setHighlightVisible(true);
    }
    vehicle->unknown_350 = false;
    setVehicle(0);
}
