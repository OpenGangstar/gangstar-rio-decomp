// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::getNearestDoor finds the usable door that is nearest to a character.
//
// The switch on the occupant of the seat is inferred from the code: with an "if" GCC compares the index with the number of doors
// in the opposite order in both calls of getDoorSeat() (10 of 181 words). The friendship is stored in a bool first, which
// makes its test the unlikely arm.

#define VEHICLE_CALLS_FACTIONS_MANAGER
#include "Vehicle.h"

// FactionsManager::getInstance() is a function of retail. "used" keeps its own copy and makes GCC expand it late, so that
// the branches around it are predicted while it is still a call.
inline __attribute__((used)) FactionsManager *FactionsManager::getInstance()
{
    if (!s_factionsManager) {
        s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54) FactionsManager();
        s_factionsManager->init();
    }
    return s_factionsManager;
}

int Vehicle::getNearestDoor(const Character &character)
{
    int nearest = -1;
    float distance = 0.0f;
    vector3df point = character.GetPosition();
    point.Z = 0.0f;
    for (int i = 0; i < doorCount; ++i) {
        if (character.hasState(0x800000) && i != getSeatFirstDoor(0) && i != getSeatDoor(0))
            continue;
        const bool friendly = i == 0 && seatCount > 0 && seats[0].occupant && seats[0].occupant->unknown_61c
            && FactionsManager::getInstance()->isFriendly(character.faction, getDriver()->faction);
        if (friendly)
            continue;
        switch (seats[getDoorSeat(i)].occupant && !seats[getDoorSeat(i)].occupant->unknown_621 ? 1 : 0) {
        case 1:
            continue;
        }
        b2Fixture *fixture = 0;
        if (isDoorClear(i, &character, &fixture, false) && doors[i].dummy) {
            vector3df position = doors[i].dummy->getAbsolutePosition();
            const float x = point.X - position.X;
            const float y = point.Y - position.Y;
            const float candidate = x * x + y * y + point.Z * point.Z;
            if (nearest == -1 || distance > candidate) {
                nearest = i;
                distance = candidate;
            }
        }
    }
    return nearest;
}
