// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::initDoorsAndSeats creates the seats and doors of a vehicle.

#include "Vehicle.h"

void Vehicle::initDoorsAndSeats(int index)
{
    const DoorsAndSeats::Configuration *const configuration = DoorsAndSeats::getInstance()->getDoorsAndSeats(index);
    doorsAndSeatsIndex = index;

    seatCount = configuration->seatDummies.size();
    seats = new (VEHICLE_FILE, 7551) Seat[seatCount];
    for (int i = 0; i < seatCount; ++i) {
        seats[i].firstDoor = configuration->seatDoors[i][0];
        seats[i].door = configuration->seatDoors[i][1];
        seats[i].withoutDoor = seats[i].firstDoor == -1 && seats[i].door == -1;
    }

    doorCount = configuration->doorDummies.size();
    doors = new (VEHICLE_FILE, 7561) Door[doorCount];
    for (int i = 0; i < doorCount; ++i) {
        doors[i].seat = configuration->doorSeats[i][0];
        doors[i].unknown_18 = configuration->doorSeats[i][1];
    }

    hasDoors = false;
    const int fileCount = configuration->animationFiles.size();
    for (int i = 0; i != fileCount; ++i) {
        if (!configuration->animationFiles[i].empty()) {
            hasDoors = true;
            break;
        }
    }
}
