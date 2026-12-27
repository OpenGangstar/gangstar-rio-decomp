// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// Parks the vehicle that the player used last. -fno-early-inlining is fitted: it
// keeps the two tests below as separate branches.
#include "CharacterInternal.h"

// Names of the two helpers are inferred, and so are the meanings of the flags.
inline bool isParkingDisabled(const Vehicle *car)
{
    if (car->driveFlags & 0x10000)
        return true;
    return false;
}

inline bool canActorBeParked(const Vehicle *car)
{
    return (car->objectFlags & 0x800) != 0;
}

void Character::parkVehicle(const Vector3 &near, bool)
{
    Vehicle *car = Player::s_player->lastUsedVehicle;
    if (!isParkingDisabled(car) && car->IsVisible() && (!car->isActor() || canActorBeParked(car))) {
        Vector3 position;
        glitch::core::quaternion rotation;
        SpawnMgr::Get()->Update(1);
        if (gSpawnMgr.GetValidPosition(position, rotation, near, SpawnType::UNKNOWN_2, car, (car->driveFlags & 0x10000) != 0, GameObjectManager::sGom.groups[car->metatype].kind == 4)) {
            position.Z = car->physicAttributes->GetHeight(position, boxHeight(getBoundingBox()), 0, 0.0f);
            car->SetRotation(rotation);
            car->SetPosition(position);
            car->objectFlags &= ~0x20000;
            car->resetCollisions();
        } else {
            Player::s_player->setLastUsedVehicle(0);
            GameObjectManager::sGom.disable(car, false);
        }
    }
}
