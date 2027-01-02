// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::moveToVehicle alone, because of the two templates below. The names of the helpers are inferred.
#include "CharacterInternal.h"

// The two templates stand for inline functions that other files of retail also instantiate. GCC expands them only after
// it has estimated the frequencies of this function, and that decides the order of the blocks: the loop over the seats
// no longer lowers the frequencies here, and the "return false" makes the second test in mayFreeSeat() more likely.
template <class T>
inline bool mayFreeSeat(const T *character, const Vehicle *car)
{
    if (!character->isCurrentPlayer())
        return character->isActor() && car;
    return false;
}
extern template bool mayFreeSeat<Character>(const Character *, const Vehicle *);

// Takes the seat of the first occupant who is neither the player nor an actor.
template <class T>
inline void freeAnySeat(T *car)
{
    for (int door = 0; door < car->doorCount; ++door) {
        if (!car->getSeatOccupant(door))
            break;
        if (!car->getSeatOccupant(door)->isCurrentPlayer()) {
            if (!car->getSeatOccupant(door)->isActor()) {
                const int seat = car->getFreeSeat(door);
                if (seat != -1)
                    car->swapSeats(door, seat, false);
                else
                    car->getSeatOccupant(door)->moveOutOfVehicle();
                break;
            }
        }
    }
}
extern template void freeAnySeat<Vehicle>(Vehicle *);

static inline int findTurretDoor(const Vehicle *vehicle)
{
    for (int door = 0; door < vehicle->doorCount; ++door) {
        if (vehicle->isTurretDoor(door))
            return door;
    }
    return -1;
}

void Character::moveToVehicle(Vehicle *car, bool drive)
{
    if (mayFreeSeat(this, car)) {
        bool freed = false;
        if (vehicleDoor != -1 && car->getSeatOccupant(vehicleDoor) && !car->getSeatOccupant(vehicleDoor)->isCurrentPlayer()
            && !car->getSeatOccupant(vehicleDoor)->isActor()) {
            const int seat = car->getFreeSeat(vehicleDoor);
            if (seat != -1)
                car->swapSeats(vehicleDoor, seat, false);
            else
                car->getSeatOccupant(vehicleDoor)->moveOutOfVehicle();
            freed = true;
        }
        if (!freed)
            freeAnySeat(car);
    }
    initializeEnterVehicle(true);
    if (!isInAVehicle()) {
        Stop();
        removeCollisions(false);
        AnimationManager::getInstance()->getDrivingAnimList(*this, *car);
    } else {
        vehicle->setDoorUser(vehicleDoor, 0);
    }
    if (drive && !isCurrentPlayer() && car->getDriver())
        drive = false;
    if (hasState(0x4000000ULL)) {
        vehicleDoor = findTurretDoor(car);
        stateFlags &= ~0x4000000ULL;
    } else if (drive) {
        vehicleDoor = 0;
    } else if (vehicleDoor == -1) {
        vehicleDoor = car->getFreeSeat(vehicleDoor);
    }
    enterVehicleInstantly = true;
    setVehicle(car);
    aiSetVehicle(car);
    setInSeat();
    if (spawner && (spawner->flags & 0x18) == 0x18)
        vehicle->showHighlight(highlight);
    vehicle->setDoorUser(vehicleDoor, this);
    stateFlags |= STATE_IN_VEHICLE;
    physicAttributes->SetPhysicInfo(*vehicle->physicAttributes, 0, 0);
    car->mobilize();
    finalizeEnterVehicle(true);
}
