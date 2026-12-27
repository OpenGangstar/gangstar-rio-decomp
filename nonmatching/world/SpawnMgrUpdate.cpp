// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// 0x4bf168: 1712 bytes, retail 1716. The calls, constants and conditions equal retail; the registers, the
// stack slots of the counters and the place where the loop reloads the zones differ.
//
// SpawnMgr::Update, apart from SpawnMgr.cpp because it needs the classes below. The names of the
// members are inferred.

#include "../../src/game/world/SpawnMgr.h"

extern "C" long lrand48();
extern "C" void *memset(void *, int, size_t);

namespace std {
template <typename T>
inline void iter_swap(T *left, T *right)
{
    T value = *left;
    *left = *right;
    *right = value;
}

template <typename Iterator>
inline void random_shuffle(Iterator first, Iterator last)
{
    if (first != last) {
        for (Iterator i = first + 1; i != last; ++i)
            iter_swap(&*i, &*(first + (lrand48() % ((i.base() - first.base()) + 1))));
    }
}
}

// What Count finds; the first two numbers are the police officers and the police cars.
struct SpawnStats {
    SpawnStats() { memset(this, 0, sizeof(*this)); }

    int getTotal() const { return people + cars + others; }
    int getCount(int type) const
    {
        if (type == SpawnType::CIVILIAN)
            return people;
        if (type == SpawnType::UNKNOWN_2)
            return others;
        if (type == SpawnType::CAR)
            return cars;
        if (type == SpawnType::UNKNOWN_5)
            return cops;
        return 0;
    }

    int cops;
    int copCars;
    int people;
    int cars;
    int others;
    int ignored;
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    int getLevel() const { return level; }

private:
    unsigned char unknown_00[4];
    int level;
};

class DayTime {
public:
    DayTime();
    ~DayTime();
    bool isDay() const;

    static DayTime *Get()
    {
        static DayTime s_dayTime;
        return &s_dayTime;
    }

private:
    int unknown_00;
};

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
};

class StateMachine {
public:
    static bool s_isInInGameMenu;
};

struct PhonePerf {
    unsigned char unknown_00[140];
    int maxObjects;
    int maxPeople;
    int maxOthers;
    int maxCars;
};

extern PhonePerf *gPhonePerf;
extern bool g_debugSpawnPointParkedCars;
extern bool g_debugSpawnPointParkedBoats;
extern bool g_debugSpawnPointParkedPlanes;
extern bool gUseSpawn;
extern bool gDebugSelectedSpawnZoneIndex;
extern int gSelectedSpawnZoneIndex;

inline int atLeastZero(int value) { return value > 0 ? value : 0; }

void SpawnMgr::Update(int elapsed)
{
    if (g_debugSpawnPointParkedCars)
        debugSpawnPoint(2, 1);
    if (g_debugSpawnPointParkedBoats)
        debugSpawnPoint(2, 2);
    if (g_debugSpawnPointParkedPlanes)
        debugSpawnPoint(2, 4);

    if (!unknown_e121 && (StateMachine::s_isInInGameMenu || isPaused))
        return;
    UpdateSpawnCenters(elapsed);
    if (!gUseSpawn || !isSpawning)
        return;
    if (gDebugSelectedSpawnZoneIndex)
        zones[gSelectedSpawnZoneIndex]->debug();
    UpdateSpawnZones(elapsed);
    UpdateGarbageCollector(elapsed);
    if (unknown_e10c != -1) {
        SpawnPoint::markSpawned(SpawnPoint::spawn(unknown_e10c));
        unknown_e10c = -1;
    }

    SpawnStats stats;
    Count(stats);
    CheckDelayed();
    if (!GS3DStuff::IsAllStreamingDone())
        return;

    const int total = stats.cars + stats.people + stats.others;
    unknown_e11c += elapsed;
    const int maximum = gPhonePerf->maxObjects;
    if (maximum <= total)
        return;
    canSpawnRandomEncounters = true;

    const int level = WantedLevelManager::getInstance()->getLevel();
    const int copCounts[6] = {0, 2, 3, 4, 4, 5};
    float copShare = 0.75f, copCarShare = 0.25f;
    if (Player::s_player->getVehicle()) {
        copShare = 0.25f;
        copCarShare = 0.75f;
    }
    const int copCount = copCounts[level];
    const int cops = stats.cops;
    const int copCars = stats.copCars;
    const int people = stats.people;
    const int cars = stats.cars;
    const int others = stats.others;
    const int maxPeople = gPhonePerf->maxPeople;
    const int maxCars = gPhonePerf->maxCars;
    const int maxOthers = gPhonePerf->maxOthers;

    std::random_shuffle(visibleZones.begin(), visibleZones.end());

    const bool isDay = DayTime::Get()->isDay();
    int missingPeople = maxPeople - people;
    int missingCars = maxCars - cars;
    int missingOthers = maxOthers - others;
    int missingCops = static_cast<int>(copShare * copCount + 0.5f) - cops;
    int missingCopCars = static_cast<int>(copCarShare * copCount + 0.5f) - copCars;
    missingPeople = atLeastZero(missingPeople);
    missingCars = atLeastZero(missingCars);
    missingOthers = atLeastZero(missingOthers);
    missingCops = atLeastZero(missingCops);
    missingCopCars = atLeastZero(missingCopCars);
    int spawned = total;
    for (size_t i = 0; i < visibleZones.size(); ++i) {
        SpawnZone *const zone = visibleZones[i];
        const unsigned int count = stats.getCount(zone->spawnType);
        if (isDay) {
            if (count > zone->dayLimit)
                continue;
        } else {
            if (count > zone->nightLimit)
                continue;
        }
        if (spawned >= maximum)
            return;
        zone->UpdateVisiblePoints();
        if (zone->spawnType == SpawnType::CIVILIAN) {
            if (missingCops && zone->Spawn(SpawnType::CIVILIAN, true)) {
                ++spawned;
                --missingCops;
            }
            if (missingPeople > 0 && zone->Spawn(SpawnType::CIVILIAN, false)) {
                ++spawned;
                --missingPeople;
            }
        } else if (zone->spawnType == SpawnType::UNKNOWN_5) {
            if (missingCops && zone->Spawn(SpawnType::UNKNOWN_5, true)) {
                ++spawned;
                --missingCops;
            }
        } else if (zone->spawnType == SpawnType::CAR) {
            if (unknown_e11c >= 250) {
                if (missingCopCars && zone->Spawn(SpawnType::CAR, true)) {
                    spawned += 2;
                    --missingPeople;
                    --missingCopCars;
                    unknown_e11c = 0;
                }
                if (missingCars && zone->Spawn(SpawnType::CAR, false)) {
                    spawned += 2;
                    --missingPeople;
                    --missingCars;
                    unknown_e11c = 0;
                }
            }
        } else if (zone->spawnType == SpawnType::UNKNOWN_2) {
            if (missingOthers && zone->Spawn(SpawnType::UNKNOWN_2, false)) {
                ++spawned;
                --missingOthers;
            }
        }
    }
}
