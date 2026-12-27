// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: setSpawnType: 10 of 56 words, the blocks of case 5 and the default are exchanged
//   Tried without effect: 18 orders and forms of the switch, in line and in a helper, and 24 flags.
// The other functions here match and live in src/game; they are kept so the file compiles.
//
// Adapted in part from the matched Miami Vindication SpawnPoint.cpp.

#include "../../src/game/world/SpawnMgr.h"

SpawnPoint::SpawnPoint(bool unknown) : LevelObject(unknown), rotation(0.0f, 0.0f, 0.0f, 1.0f), info(0)
{
    gSpawnMgr.Add(this);
}

SpawnPoint::SpawnPoint(bool, bool unknown) : LevelObject(unknown), rotation(0.0f, 0.0f, 0.0f, 1.0f), info(0)
{
}

SpawnPoint *SpawnPoint::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) SpawnPoint(unknown);
}

SpawnPoint *SpawnPoint::NewAndLoad(const Structs::SpawnPoint &data, bool unknown)
{
    SpawnPoint *point = New(unknown);
    point->Load(data);
    point->WarmUp();
    return point;
}

void SpawnPoint::Release()
{
    gSpawnMgr.Remove(this);
    LevelObject::Release();
}

void SpawnPoint::setSpawnType(int type, int unknown)
{
    unknown_8c = unknown;
    spawnType = type;
    info = getSpawnInfo(type);
    constants = info->constants;
}

const SpawnConstants *SpawnPoint::getCst() const
{
    return constants;
}

void SpawnPoint::notifyInRange()
{
}

void SpawnPoint::notifyOutOfRange()
{
}

const Vector3 &SpawnPoint::GetOuterSpawnCenter() const
{
    return info->outerCenter;
}

float SpawnPoint::GetOuterRadiusSQSpawn() const
{
    return info->outerRadiusSQ;
}

// The object type that all metatypes of this point share, or 43.
int SpawnPoint::getGameObjectType() const
{
    const std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &metatypes = gSpawnMgr.spawns[metatype].metatypes;
    int count = metatypes.size();
    if (!count)
        return 43;
    int type = GameObjectManager::sGom.getType(metatypes[0]);
    int i = 0;
    while (++i != count) {
        const int other = GameObjectManager::sGom.getType(metatypes[i]);
        if (type == other || type == 43)
            type = other;
    }
    return type;
}
