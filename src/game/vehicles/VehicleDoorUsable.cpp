// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::isDoorUsable decides whether a character may use a door and logs why not.

#define VEHICLE_CALLS_FACTIONS_MANAGER
#include "Vehicle.h"

bool Vehicle::isDoorUsable(const Character *character, int door) const
{
    if (isDoorLocked(door)) {
        if (logDoorUsers)
            glf::Console::Println("\tdoor %i locked\n", door);
        return false;
    }
    if (character->isCurrentPlayer() && (door < 0 || door > 1)) {
        if (logDoorUsers)
            glf::Console::Println("\tdoor %i unusable for player\n", door);
        return false;
    }
    if (character->hasState(0x800000) && door != getSeatFirstDoor(0) && door != getSeatDoor(0)) {
        if (logDoorUsers)
            glf::Console::Println("\tdoor %i unusable for driving\n", door);
        return false;
    }
    if (!character->isCurrentPlayer() && (character->characterFlags & 0x100)
        && (door != 0 || isInWater() || isAirborne())) {
        if (logDoorUsers)
            glf::Console::Println("\tdoor %i unusable for arresting\n", door);
        return false;
    }
    const Character *const occupant = getSeatOccupant(getDoorSeat(door));
    if (occupant && occupant != character) {
        if ((character->isCurrentPlayer() && (character->characterFlags & 2)) || (character->characterFlags & 0x100)
            || (GameObjectManager::isJetpack(metaType) && (character->characterFlags & 0x10))) {
            if (!occupant->unknown_621
                && !FactionsManager::getInstance()->isFriendly(character->faction, occupant->faction)) {
                if (logDoorUsers)
                    glf::Console::Println("\tdoor %i user cannot be hijacked\n", door);
                return false;
            }
        } else if (occupant->seat == getDoorSeat(door)) {
            if (logDoorUsers)
                glf::Console::Println("\tdoor %i seat already in use\n", door);
            return false;
        }
    }
    const Character *const user = getDoorUser(door);
    if (user && user != character) {
        if (isDoorOpening(door) || isDoorClosing(door)) {
            if (logDoorUsers)
                glf::Console::Println("\tdoor %i already in use\n", door);
            return false;
        }
        if (door == 0 && getDriver() && getDriver()->unknown_61c
            && FactionsManager::getInstance()->isFriendly(character->faction, getDriver()->faction)) {
            if (logDoorUsers)
                glf::Console::Println("\tdoor %i used by designated driver\n", door);
            return false;
        }
        if (static_cast<const LevelObject *>(this) == user->assignedVehicle
            && (user->hasState(0x80000000ULL) || user->hasState(0x100000000ULL)
                || ((user->characterFlags & 2) && user->isActor()))) {
            if (logDoorUsers)
                glf::Console::Println("\tdoor %i unusable for entering\n", door);
            return false;
        }
    }
    b2Fixture *fixture = 0;
    if (!isDoorClear(door, character, &fixture, false)) {
        if (logDoorUsers)
            glf::Console::Println("\tdoor %i blocked\n", door);
        return false;
    }
    return true;
}
