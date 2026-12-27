// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Player::triggerEnterVehicle, apart from Player.cpp because of its helper.
#include "PlayerTypes.h"

// Whether the driver's seat is taken by an active character. The name and the flag are inferred.
// The "used" is fitted: it delays the expansion of the helper until the branches have been
// estimated, and the lower frequency of the first store fixes the registers of the 64-bit flags.
// Only the matching bytes support it.
__attribute__((used)) static inline bool isManned(const Vehicle *vehicle)
{
    return vehicle->getOccupant(0) && vehicle->getOccupant(0)->unknown_61c[0];
}

void Player::triggerEnterVehicle(bool unknown1, Vehicle *vehicle, bool unknown2)
{
    isNeedClearGoto = true;
    if (vehicleFlags & GOTO_VEHICLE) {
        clearGotoVehicle();
        isNeedClearGoto = false;
        isGotoVehicle = false;
        return;
    }
    if (unknown2 && vehicleToEnter
        && !(isManned(vehicleToEnter)
             && FactionsManager::getInstance()->isFriendly(faction, vehicleToEnter->getOccupant(0)->faction)))
        stateFlags |= STATE_DRIVING;
    stateFlags |= 0x100000ULL;
    Character::triggerEnterVehicle(unknown1, vehicle, unknown2);
}
