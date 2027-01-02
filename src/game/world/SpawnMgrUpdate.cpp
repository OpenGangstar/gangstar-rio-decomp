// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// SpawnMgr::Update, apart from SpawnMgr.cpp because it needs the classes below. The names of the
// members are inferred.

#include "SpawnMgr.h"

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

// Inferred. Fitted in two points: no caller uses the result, and "cost" is 1 at all four calls. Without either the code
// differs. The unused result counts as the one branch hint of this function. The blocks for the cars do not use the
// helper, because the code with it is larger than retail.
static inline bool spawnMissing(SpawnZone *zone, SpawnType::Enum type, bool isCop, int &missing, int &spawned,
                                int cost)
{
    if (missing > 0) {
        if (zone->Spawn(type, isCop)) {
            --missing;
            spawned += cost;
            return true;
        }
    }
    return false;
}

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

    SpawnStats stats = {0};
    Count(stats);
    CheckDelayed();
    if (!GS3DStuff::IsAllStreamingDone())
        return;

    int spawned = stats.people + stats.cars + stats.others;
    const int maximum = gPhonePerf->maxObjects;
    unknown_e11c += elapsed;
    if (maximum <= spawned)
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
    const int wantedCopCars = static_cast<int>(copCount * copCarShare + 0.5f);
    const int wantedCops = static_cast<int>(copCount * copShare + 0.5f);
    // missingCars has to be declared before missingCopCars: equal weights, so the order decides their stack slots.
    int missingPeople, missingCars, missingOthers, missingCops, missingCopCars;
    missingCops = atLeastZero(wantedCops - stats.cops);
    missingCopCars = atLeastZero(wantedCopCars - stats.copCars);
    missingPeople = atLeastZero(gPhonePerf->maxPeople - stats.people);
    missingCars = atLeastZero(gPhonePerf->maxCars - stats.cars);
    missingOthers = atLeastZero(gPhonePerf->maxOthers - stats.others);

    std::random_shuffle(visibleZones.begin(), visibleZones.end());

    const bool isDay = DayTime::Get()->isDay();
    for (size_t i = 0; i < visibleZones.size(); ++i) {
        SpawnZone *const zone = visibleZones[i];
        const unsigned int count = stats.getCount(zone->spawnType);
        if ((isDay && count > zone->dayLimit) || (!isDay && count > zone->nightLimit))
            continue;
        if (maximum <= spawned)
            return;
        zone->UpdateVisiblePoints();
        if (zone->spawnType == SpawnType::CIVILIAN) {
            spawnMissing(zone, SpawnType::CIVILIAN, true, missingCops, spawned, 1);
            spawnMissing(zone, SpawnType::CIVILIAN, false, missingPeople, spawned, 1);
        } else if (zone->spawnType == SpawnType::UNKNOWN_5) {
            spawnMissing(zone, SpawnType::UNKNOWN_5, true, missingCops, spawned, 1);
        } else if (zone->spawnType == SpawnType::CAR) {
            if (unknown_e11c >= 250) {
                if (missingCopCars > 0 && zone->Spawn(SpawnType::CAR, true)) {
                    spawned += 2;
                    --missingPeople;
                    --missingCopCars;
                    unknown_e11c = 0;
                }
                if (missingCars > 0 && zone->Spawn(SpawnType::CAR, false)) {
                    spawned += 2;
                    --missingPeople;
                    --missingCars;
                    unknown_e11c = 0;
                }
            }
        } else if (zone->spawnType == SpawnType::UNKNOWN_2) {
            spawnMissing(zone, SpawnType::UNKNOWN_2, false, missingOthers, spawned, 1);
        }
    }
}
