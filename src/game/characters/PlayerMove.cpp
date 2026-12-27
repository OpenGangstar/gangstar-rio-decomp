// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Separate from Player.cpp, where retail expanded the vector functions. Adapted from
// gangstar-mv-decomp src/game/characters/Player.cpp.

#define VECTOR_MATH_OUT_OF_LINE
#include "PlayerTypes.h"

void Player::move(float x, float y)
{
    if (Application::s_application->controlManager->isLocked())
        return;
    if (isInSnipingHUD()) {
        Character::move(0.0f, 0.0f);
        return;
    }
    if (y == 0.0f)
        stateFlags &= ~STATE_IDLE;
    destinationMoveX = x;
    unknown_ba4 = y >= 1.0f;
    if (hasDestination()) {
        if (y == 0.0f)
            return;
        const Vector3 direction = (driveDestination - GetPosition()).normalize();
        const Vector3 view =
            (CameraManager::getInstance()->getLookAt() - CameraManager::getInstance()->getPosition()).normalize();
        glitch::core::quaternion rotation;
        rotation = rotation.fromAngleAxis(x, Vector3(0.0f, 0.0f, 1.0f));
        if (gAutoDestinationCancelDot >= direction.dotProduct(rotation * view)) {
            const unsigned int time = Application::s_application->device->timer->getTime();
            if (destinationCancelTime) {
                if (gAutoDestinationCancelDebug)
                    glf::Console::Println(".....%i\n", time - destinationCancelTime);
                if (time >= destinationCancelTime + gAutoDestinationCancelTimer) {
                    if (vehicleFlags & GOTO_COVER)
                        toggleInCover();
                    if ((vehicleFlags & GOTO_VEHICLE) && !hasState(STATE_ENTERING_VEHICLE) && !hasState(STATE_EXITING_VEHICLE))
                        triggerEnterVehicle(false, 0, true);
                    if ((vehicleFlags & GOTO_VEHICLE) && !hasState(STATE_ENTERING_VEHICLE) && !hasState(STATE_EXITING_VEHICLE))
                        triggerEnterVehicle(false, 0, true);
                    destinationCancelTime = 0;
                }
            } else {
                if (gAutoDestinationCancelDebug)
                    glf::Console::Println("INITIALIZING AUTO DESTINATION CANCEL TIMER\n");
                destinationCancelTime = time;
            }
        } else {
            destinationCancelTime = 0;
        }
    } else {
        destinationCancelTime = 0;
    }
    if (!isDead())
        Character::move(x, y);
}

// Puts a rented vehicle on its place near the safehouse when the player comes near.
void Player::updateSafehouseVehicles()
{
    if (!rentedCar && lastRentMetatype != -1) {
        safehouseCarPlace = gSpawnMgr.GetClosestSafehouseSpawnCar(GetPosition());
        if (safehouseCarPlace) {
            const Vector3 place = safehouseCarPlace->GetPosition();
            const float radius = safehouseCarPlace->GetOuterRadiusSQSpawn();
            bool isParking = radius > (place - GetPosition()).getLengthSQ();
            if (rentedVehicle)
                isParking &= rentedVehicle->metatype != lastRentMetatype;
            if (isParking) {
                rentedCar = parkRentedVehicle(safehouseCarPlace, lastRentMetatype, Application::s_application->shopItemManager->rentedCarName);
                rentedCar->Stop();
            }
        }
    }
    if (!rentedBoat && unknown_ce4 != -1) {
        safehouseBoatPlace = gSpawnMgr.GetClosestSafehouseSpawnBoat(GetPosition());
        if (safehouseBoatPlace) {
            const Vector3 place = safehouseBoatPlace->GetPosition();
            const float radius = safehouseBoatPlace->GetOuterRadiusSQSpawn();
            bool isParking = radius > (place - GetPosition()).getLengthSQ();
            if (rentedVehicle)
                isParking &= rentedVehicle->metatype != unknown_ce4;
            if (isParking) {
                rentedBoat = parkRentedVehicle(safehouseBoatPlace, unknown_ce4, Application::s_application->shopItemManager->rentedBoatName);
                rentedBoat->Stop();
            }
        }
    }
    if (!rentedAircraft && unknown_ce8 != -1) {
        safehouseAirPlace = gSpawnMgr.GetClosestSafehouseSpawnAir(GetPosition());
        if (safehouseAirPlace) {
            const Vector3 place = safehouseAirPlace->GetPosition();
            const float radius = safehouseAirPlace->GetOuterRadiusSQSpawn();
            bool isParking = radius > (place - GetPosition()).getLengthSQ();
            if (rentedVehicle)
                isParking &= rentedVehicle->metatype != unknown_ce8;
            if (isParking) {
                rentedAircraft = parkRentedVehicle(safehouseAirPlace, unknown_ce8, Application::s_application->shopItemManager->rentedAirName);
                rentedAircraft->Stop();
            }
        }
    }
}
