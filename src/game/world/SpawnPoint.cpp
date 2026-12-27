// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Adapted in part from the matched Miami Vindication SpawnPoint.cpp.

#include "SpawnMgr.h"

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

static inline const SpawnInfo *spawnInfoOf(int type)
{
    switch (type) {
    case 0:
        // Indexing with type instead of 0 merges this case with the default
        // case only after branch probabilities are set, as in retail: the
        // default code then comes first.
        return &gSpawnInfos[type];
    case 1:
        return &gSpawnInfos[1];
    case 2:
        return &gSpawnInfos[2];
    case 3:
        return &gSpawnInfos[3];
    case 4:
        return &gSpawnInfos[4];
    case 5:
        return &gSpawnInfos[5];
    default:
        return &gSpawnInfos[0];
    }
}

void SpawnPoint::setSpawnType(int type, int unknown)
{
    unknown_8c = unknown;
    spawnType = type;
    info = spawnInfoOf(type);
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

inline const LevelObject *SpawnPoint::getDriver(const LevelObject *object)
{
    if (object && view(object)->metatypeInfo->isVehicle)
        return reinterpret_cast<const VehicleSeats *>(object)->getDriver();
    return 0;
}

bool SpawnPoint::hasCloseNeighbors(const Vector3 &position, SpawnType::Enum type, const LevelObject *object) const
{
    float radii[6] = {160000.0f, 250000.0f, 250000.0f, 250000.0f, 250000.0f};
    float radiusSQ = radii[type];
    const LevelObject *driver = getDriver(object);
    const LevelObject *vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->getSpeed() >= 75.0f)
        radiusSQ = 1000000.0f;
    const float x = position.X;
    const float y = position.Y;
    for (LevelObject *other = GameObjectManager::sGom.GetFirst(0); other; other = getNext(other)) {
        if ((view(other)->metatypeInfo->isVehicle || (view(other)->metatypeInfo->typeFlags & 2))
            && (view(other)->flags & FLAG_ENABLED) && other != object && other != driver) {
            Vector3 otherPosition = other->GetPosition();
            otherPosition.Z = 0.0f;
            if (Vector3(otherPosition.X - x, otherPosition.Y - y, 0.0f).getLengthSQ() < radiusSQ)
                return true;
        }
    }
    return false;
}

LevelObject *SpawnPoint::getCloseNeighbors(const Vector3 &position, SpawnType::Enum type,
                                           const LevelObject *object) const
{
    float radii[6] = {160000.0f, 250000.0f, 250000.0f, 250000.0f, 250000.0f};
    float radiusSQ = radii[type];
    const LevelObject *driver = getDriver(object);
    const LevelObject *vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->getSpeed() >= 75.0f)
        radiusSQ = 1000000.0f;
    const float x = position.X;
    const float y = position.Y;
    for (LevelObject *other = GameObjectManager::sGom.GetFirst(0); other; other = getNext(other)) {
        if ((view(other)->metatypeInfo->isVehicle || (view(other)->metatypeInfo->typeFlags & 2))
            && (view(other)->flags & FLAG_ENABLED) && other != object && other != driver) {
            Vector3 otherPosition = other->GetPosition();
            otherPosition.Z = 0.0f;
            if (Vector3(otherPosition.X - x, otherPosition.Y - y, 0.0f).getLengthSQ() < radiusSQ)
                return other;
        }
    }
    return 0;
}

void SpawnPoint::releaseSpawnObject(LevelObject *object)
{
    if (!object || !(view(object)->flags & 0x100))
        return;
    const int metatype = view(object)->metatype;
    if (gSpawnMgr.spawns[metatype].unknown_2c > 0) {
        object->clean();
        gSpawnMgr.spawns[metatype].pool.push_back(object);
    } else {
        object->OnDespawn();
        gToDelete.push_back(object);
    }
}

// Takes a retired object of the metatype or creates one.
LevelObject *SpawnPoint::getSpawnObject(Metatype::Enum metatype)
{
    LevelObject *object = 0;
    if (!gSpawnMgr.spawns[metatype].pool.empty()) {
        object = gSpawnMgr.spawns[metatype].pool.back();
        gSpawnMgr.spawns[metatype].pool.pop_back();
    }
    if (!object) {
        if (GameObjectManager::sGom.isVehicle(metatype) && gSpawnMgr.spawns[metatype].vehicleCount == 0)
            return object;
        if (GameObjectManager::sGom.getType(metatype) != 10)
            return object;
        object = GameObjectManager::sGom.CreateGameObjectFromMetatype(metatype);
        object->loadSceneNode(true);
        object->SetName("");
        view(object)->flags |= 0x100;
        if (GameObjectManager::sGom.isVehicle(metatype))
            ++gSpawnMgr.spawns[metatype].vehicleCount;
    }
    GameObjectManager::sGom.Add(object, object->getFrameActions());
    return object;
}
