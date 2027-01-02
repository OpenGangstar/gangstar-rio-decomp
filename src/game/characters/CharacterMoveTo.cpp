// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Name inferred. The two nested tests, instead of one test of getDriver(), give retail's block frequencies.
static bool hasDriver(const Vehicle *vehicle)
{
    return vehicle->doorCount > 0 && vehicle->doors[0].user;
}

void Character::moveTo(LevelObject *object)
{
    aiSetDestination(0);
    if (aiVehicle || getVehicle()) {
        if (vehicleFlags & 2) {
            if (aiVehicle)
                moveToVehicle(static_cast<Vehicle *>(aiVehicle), true);
            else if (getVehicle())
                moveToVehicle(getVehicle(), true);
        } else if (vehicleFlags & 4) {
            moveOutOfVehicle();
        }
    }
    if (isInAVehicle()) {
        moveOutOfVehicle();
    } else {
        if (unknown_554)
            leaveCover(true);
        if (!object->isVehicle()) {
            if (unknown_778 || climbKind || isHurdling || isClimbing) {
                resetCollisions();
                setClimbing(false);
                if (attachNode)
                    attachNode->setPosition(Vector3(0.0f, 0.0f, 0.0f));
                setAnimation(79, 1.0f, 125, onAnimationEnd, false);
                setAnimation(89, 1.0f, 125, onAnimationEnd, false);
                unknown_520 = true;
                unknown_521 = true;
                unknown_65c = false;
                unknown_778 = 0;
                unknown_66a = false;
                unknown_660 = 0.0f;
                unknown_664 = 0.0f;
                unknown_640 = 0.0f;
                climbState.unknown_04 = 0.0f;
                climbState.height = 0.0f;
                unknown_64c = 0.0f;
                unknown_650 = 1;
                unknown_654 = true;
                unknown_658 = 5000.0f;
                climbKind = 0;
                isHurdling = false;
                unknown_6bc = 0.0f;
            }
        }
    }
    reparentToWorld(true);
    physicAttributes->ResetPlaneGrounds();
    if (object->isVehicle()) {
        Vehicle *car = static_cast<Vehicle *>(object);
        bool waiting = false;
        if (!hasDriver(car))
            waiting = !hasState(0x4000000ULL);
        moveToVehicle(car, waiting);
    } else {
        LevelObject::moveTo(object);
        setMoveAnimation(0.0f, true);
    }
}
