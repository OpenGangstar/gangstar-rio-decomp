// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: GetClosestSpawnPoint: 2 of 138 words, see the function
//   Tried without effect: five forms of the loop test, five do/while forms, 23 flags.
// The other functions here match and live in src/game; they are kept so the file compiles.

#include "../../src/game/world/SpawnMgr.h"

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

inline float squared(const Vector3 &vector)
{
    return vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
}

// The bound is compared through references, as in the iterators of the standard library.
inline bool same(const int &left, const int &right)
{
    return left == right;
}

// Two comparisons of the counter have their operands exchanged in the copy of the
// loop for a given variant (2 of 138 words).
LevelObject *SpawnMgr::GetClosestSpawnPoint(const Vector3 &position, int type, int variant)
{
    const int count = points.size();
    if (!count)
        return 0;
    LevelObject *closest = 0;
    Vector3 best;
    for (int i = 0; !same(i, count); ++i) {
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
