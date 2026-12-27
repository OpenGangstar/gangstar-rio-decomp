// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "SpawnMgr.h"

namespace glitch {
namespace video {
class SColor;
}
}

class GS3DStuff {
public:
    static void drawCircle(const Vector3 &center, float radius, unsigned int segments,
                           const glitch::video::SColor &color);
};

SpawnMgr *SpawnMgr::Get()
{
    return &gSpawnMgr;
}

bool SpawnMgr::IsForceRespawn()
{
    return forceRespawnTimer > 0;
}

void SpawnMgr::Add(SpawnPoint *point)
{
    points.push_back(point);
}

void SpawnMgr::SetChasedVehicle(Vehicle *vehicle)
{
    chasedVehicle = vehicle;
}

Vehicle *SpawnMgr::GetChasedVehicle()
{
    return chasedVehicle;
}

const Vector3 &SpawnMgr::GetInnerSpawnCenterCiv()
{
    return gSpawnInfos[0].innerCenter;
}

const Vector3 &SpawnMgr::GetOuterSpawnCenterCiv()
{
    return gSpawnInfos[0].outerCenter;
}

const Vector3 &SpawnMgr::GetInnerSpawnCenterCar()
{
    return gSpawnInfos[1].innerCenter;
}

const Vector3 &SpawnMgr::GetOuterSpawnCenterCar()
{
    return gSpawnInfos[1].outerCenter;
}

void SpawnMgr::IgnoreIgnoreSpawnRadius(float seconds)
{
    forceRespawnTimer = static_cast<int>(seconds * 1000.0f);
}

void SpawnMgr::EnableSpawns(bool enable)
{
    isSpawning = enable;
}

void SpawnMgr::Pause(bool pause)
{
    isPaused = pause;
}

// Each limit only grows, except that zero always clears it.
void SpawnMgr::Reserve(int cars, int people, int others)
{
    if (reservedCars < cars || cars == 0)
        reservedCars = cars;
    if (reservedPeople < people || people == 0)
        reservedPeople = people;
    if (reservedOthers < others || others == 0)
        reservedOthers = others;
    canSpawnRandomEncounters = false;
}

bool SpawnMgr::CanSpawnRandomEncounters() const
{
    return canSpawnRandomEncounters;
}

void SpawnMgr::UpdateGarbageCollector(int)
{
    while (!gToDelete.empty()) {
        LevelObject *object = gToDelete.back();
        gToDelete.pop_back();
        if (object)
            object->Release();
    }
}

LevelObject *SpawnMgr::GetClosestSafehouseSpawnCar(const Vector3 &position)
{
    const int count = safehouseCars.size();
    if (!count)
        return 0;
    LevelObject *closest = safehouseCars[0];
    Vector3 best = closest->GetPosition() - position;
    int i = 0;
    do {
        Vector3 offset = safehouseCars[i]->GetPosition() - position;
        if (best.getLengthSQ() > offset.getLengthSQ()) {
            closest = safehouseCars[i];
            best = offset;
        }
        ++i;
    } while (i != count);
    return closest;
}

LevelObject *SpawnMgr::GetClosestSafehouseSpawnBoat(const Vector3 &position)
{
    const int count = safehouseBoats.size();
    if (!count)
        return 0;
    LevelObject *closest = safehouseBoats[0];
    Vector3 best = closest->GetPosition() - position;
    int i = 0;
    do {
        Vector3 offset = safehouseBoats[i]->GetPosition() - position;
        if (best.getLengthSQ() > offset.getLengthSQ()) {
            closest = safehouseBoats[i];
            best = offset;
        }
        ++i;
    } while (i != count);
    return closest;
}

LevelObject *SpawnMgr::GetClosestSafehouseSpawnAir(const Vector3 &position)
{
    const int count = safehouseAircraft.size();
    if (!count)
        return 0;
    LevelObject *closest = safehouseAircraft[0];
    Vector3 best = closest->GetPosition() - position;
    int i = 0;
    do {
        Vector3 offset = safehouseAircraft[i]->GetPosition() - position;
        if (best.getLengthSQ() > offset.getLengthSQ()) {
            closest = safehouseAircraft[i];
            best = offset;
        }
        ++i;
    } while (i != count);
    return closest;
}

static inline Vector3 scaled(const Vector3 &vector, float factor)
{
    return Vector3(vector.X * factor, vector.Y * factor, vector.Z * factor);
}

static inline Vector3 moved(const Vector3 &position, const Vector3 &offset)
{
    Vector3 result(position);
    result.X += offset.X;
    result.Y += offset.Y;
    result.Z += offset.Z;
    return result;
}

// One zombie in front of the character and one on each side.
void SpawnMgr::spawnAlliedZombiesFor(Character *character)
{
    LevelObject *owner = reinterpret_cast<LevelObject *>(character);
    Vector3 position = moved(owner->GetPosition(), scaled(owner->GetFront(), 120.0f));
    spawnSingleAlliedZombieFor(character, position, -1);
    position = moved(owner->GetPosition(), scaled(owner->GetRight(), 120.0f));
    spawnSingleAlliedZombieFor(character, position, -1);
    position = moved(owner->GetPosition(), scaled(owner->GetRight(), -120.0f));
    spawnSingleAlliedZombieFor(character, position, -1);
}

void SpawnMgr::DbgDrawCircles()
{
    if (!drawsCircles)
        return;
    for (unsigned int type = 0; __builtin_expect(type < 6, true); ++type) {
        const SpawnInfo *info = getSpawnInfo(type);
        GS3DStuff::drawCircle(info->innerCenter, info->innerRadius, 32,
                              *reinterpret_cast<const glitch::video::SColor *>(info->constants));
        GS3DStuff::drawCircle(info->outerCenter, info->outerRadius, 32,
                              *reinterpret_cast<const glitch::video::SColor *>(info->constants));
    }
}

inline float squared(const Vector3 &vector)
{
    return vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
}

LevelObject *SpawnMgr::GetClosestSpawnPoint(const Vector3 &position, int type, int variant)
{
    const unsigned int count = points.size();
    if (!count)
        return 0;
    LevelObject *closest = 0;
    Vector3 best;
    for (unsigned int i = 0; i < count; ++i) {
        if (points[i]->spawnType == type && (variant == -1 || points[i]->unknown_8c == variant)) {
            const Vector3 place = points[i]->GetPosition();
            Vector3 offset;
            offset.X = place.X - position.X;
            offset.Y = place.Y - position.Y;
            offset.Z = place.Z - position.Z;
            if (!closest || squared(best) > squared(offset)) {
                closest = points[i];
                best.X = offset.X;
                best.Y = offset.Y;
                best.Z = offset.Z;
            }
        }
    }
    return closest;
}
