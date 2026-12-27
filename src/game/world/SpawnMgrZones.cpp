// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The functions of SpawnMgr that build, search and empty its containers.

#include "SpawnMgr.h"

// Partial layout.
class SpawnZoneTweaker {
public:
    SpawnZoneTweaker(SpawnMgr *manager);
    virtual ~SpawnZoneTweaker();

private:
    unsigned char unknown_04[92];
};

static SpawnZoneTweaker *sTweaker;

SpawnMgr::SpawnMgr()
    : chasedVehicle(0), forceRespawnTimer(0), isSpawning(true), isPaused(false), drawsCircles(false),
      unknown_e104(-1), unknown_e108(0), unknown_e10c(-1), unknown_e11c(0), canSpawnRandomEncounters(false),
      unknown_e121(false)
{
}

SpawnMgr::~SpawnMgr()
{
}

void SpawnMgr::Add(SpawnZone *zone)
{
    zones.append(zone);
}

const std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &SpawnMgr::GetCopMetatypeArray(SpawnType::Enum type,
                                                                                               int level) const
{
    if (type == SpawnType::CIVILIAN)
        return cops[level];
    if (type == SpawnType::CAR)
        return copCars[level];
    if (type == SpawnType::UNKNOWN_5)
        return cops[level];
    static std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > none;
    return none;
}

void SpawnMgr::ClearAllSpawnInstances()
{
    for (int i = 0; i < 1024; ++i) {
        spawns[i].constants = 0;
        if (spawns[i].metatypes.size())
            spawns[i].metatypes.clear();
        while (!spawns[i].pool.empty()) {
            spawns[i].pool.back()->Release();
            spawns[i].pool.pop_back();
        }
    }
    for (size_t i = 0; i < zones.size(); ++i)
        delete zones[i];
    for (size_t i = 0; i < points.size(); ++i)
        points[i]->Release();
    zones.clear();
    points.clear();
    chasedVehicle = 0;
    delete sTweaker;
    sTweaker = 0;
}

void SpawnMgr::GetVisibleSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result)
{
    for (std::vector<SpawnZone *, GameAllocator<SpawnZone *> >::iterator zone = zones.begin(); zone != zones.end();
         ++zone) {
        if ((*zone)->unknown_e4 && (*zone)->IsVisible())
            result.append(*zone);
    }
}
