// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// 0x4bf168: 1716 bytes as in retail, 109 of 429 words differ. Round 30 below has the state; the table and the next
// paragraphs describe the older form with 1724 bytes.
//
//   section                                    retail offset   state
//   debug switches, updates, statistics        0x000-0x178     exact
//   totals, police numbers                     0x178-0x274     exact
//   loads of the limits                        0x274-0x2c4     same loads, other order and stack slots
//   shuffle of the zones, test for the day     0x2c4-0x35c     same shape, the first zone in r1 instead of r3
//   missing numbers                            0x35c-0x3fc     same shape, other registers and one more move
//   loop over the zones                        0x3fc-0x6b4     same shape; two moves of the first zone too many
//
// Clamping each number in its own declaration is right: retail keeps a difference and its clamped value in
// one register, and that needs the difference to be expanded into the target of the MAX_EXPR. With a separate
// statement for the clamp the two get registers of their own.
// What is left are the two extra moves (-fdump-tree-optimized: "temp = D.7161"). The start of visibleZones
// has two equal PHI nodes at the top of the loop: loop header copying makes one for the start that size()
// loads, and PRE makes the other for the reload after the calls. Retail has one. FRE joins the load of
// visibleZones[i] with the one in size() before that, so the source must keep them apart in some way.
// Attempts in round 8: 6 (mask instead of MAX, limits first, clamps in place, one sweep of 20 forms of the
// loop and of the numbers, clamping at once, do-while and test inside the loop). Earlier rounds: 31 orders.
// Round 12, 5 attempts: the library's shuffle and iter_swap, without and with an explicit instance of the
// iterators' operator- (no change); the real <vector> and <algorithm> (the same 1724 bytes and both PHI nodes,
// so the partial vector is not the cause); 48 forms of the element, size, clamp and day test (std::max and the
// distance of iterators lose blocks); 48 forms with "continue", the exit test and getCount ("continue" gives
// 1716 bytes, but by chance: both PHI nodes stay and the calls of Spawn change); 16 forms with a copy of the
// numbers between the two loads (1944 bytes or no change).
// Round 13, 1 attempt: 48 forms with do-while or a test at the end. They have only one PHI node for the start,
// because the load in the body then has another memory state than the first test. But they are not retail's form:
// the end of the vector is loaded again where no zone spawned, and retail keeps it (1688 to 1772 bytes).
// Round 17, 3 attempts (96 compiles), all over 1724 bytes or farther from retail's order.
// - The numbers in the order people, cars, others, officers, police cars (now below) give 316 of 429 instructions in
//   retail's order instead of 307: retail clamps them in this order too. 35 orders were compared.
// - No change: the index or the zone declared before the loop, the zone through begin(), a reference or a const vector,
//   and "extern template" for size() and operator[]. Farther: the day test as a conditional expression.
// - 19 single passes switched off (FRE, PRE, loop header copying and others): none gives retail's loop.
// Round 18, 3 attempts (112 compiles), none nearer. One lead: size() expanded late (used) on a reference to
// visibleZones that is declared before the loop gives one PHI node, because GCC does not forward an address into a
// deeper loop, so FRE no longer joins the two loads. But then PRE does not keep the end and the start where no zone
// spawned (1660 bytes). Retail needs the opposite: size() on the member itself and the element through an address
// from outside the loop. operator[], helpers for the element and a helper for the reference are all expanded early
// and change nothing.
// Round 19, 4 attempts (200 compiles), draft unchanged. The cause of the two moves is now known, and two PHI nodes
// are not wrong by themselves. Pairs of equal cost are joined in the order of their name numbers when GCC leaves SSA
// form. The node of the loop header copying has number 1087 here and the one of PRE 1066, so the first load joins the
// second and the loop needs moves. In UpdateSpawnZones the order is the reverse, and there GCC needs no moves. Retail
// fits an order like that. PRE takes its numbers from the list of released names; getCount() with an unsigned result
// changes the number of PRE to 6, and "spawned" increased twice to 1070, but none of the forms made it larger than
// the other.
// Round 20, 5 attempts (196 compiles), draft unchanged, no form with the right order of the two numbers.
// - The node of the loop header copying gets the last new name of that pass (1087). PRE takes its name from the middle
//   of the released ones, about 10 names after they start to run down from 1072. Retail needs one of two things: at
//   least 15 more released names before the loop header copying, or some 60 fewer before PRE.
// - No change: the real library headers (316 of 429, as here), operator- and size() as extern templates, parts of the
//   function as inline members, unsigned numbers, other forms of the shuffle, of getCount() and of the clamp.
// - The missing numbers in a structure of their own are farther from retail (297 to 315 equal).
// An idea for later (w05): above about 1,000 estimated virtual operands the alias pass partitions the memory
// variables, and each variable outside the partition adds a merge name per block. The 15 or 60 names missing here have
// that order of size. -fdump-tree-alias-all shows the partitions.
// Round 26, 3 attempts (87 compiles, 31 of them failed because SpawnPoint::spawnType is private, so a getter for the
// type is not tried), none nearer. The two instructions too many are still the two moves of the first zone. No
// effect: a switch with one case for each type in getCount(), a local bool for each spawn, and small getters for the
// statistics and the limits of the phone (1,724 to 1,728 bytes). Farther: the day test as a bool or as a helper with
// two or three returns, and getters for the two limits of the zone (1,696 or 1,756 bytes), one switch in getCount(),
// and the function next to its real neighbours in SpawnMgrUnit.cpp (1,780 bytes).
// Round 30, 6 attempts (10, 31, 30, 40, 31 and 48 variants). The size is right now and all blocks and moves stand as in
// retail. The two instructions too many were the moves of the first zone at +0x404 (movcc r3, r1) and +0x4a0 (mov r1,
// r3).
// - The moves are gone if the node of PRE has a higher number than the one of the loop header copying (1039 and 1010
//   here, 1066 and 1087 before). An inline helper with references for the missing number and the sum changes that: the
//   numbers are in memory until it is expanded. It has to be used for three of the four simple blocks, with two nested
//   tests; for all four GCC merges the ends of the blocks (1592 bytes). With one condition in the helper the last block
//   but one is at another place.
// - Without effect: getters for the type of the zone, the statistics, the limits of the phone, the clamp and the list,
//   in all combinations (the two numbers always keep their distance of 21), a helper that only tests and spawns, and
//   swapped operands in the products, the sum and the comparisons.
// - Orders of the five missing numbers and of the two shares: 48, none better than police first, then people, cars and
//   others. Left are exchanged registers ("i" and "spawned" in r6 and r7, r1 and r2), the order in which the statistics
//   are loaded at +0x284, their stack slots and the operands of the two fmacs.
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

// Inferred from the number of SSA names, see round 30. Retail may use it at other places.
static inline void spawnMissing(SpawnZone *zone, SpawnType::Enum type, bool isCop, int &missing, int &spawned)
{
    if (missing > 0) {
        if (zone->Spawn(type, isCop)) {
            ++spawned;
            --missing;
        }
    }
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
    int missingCops = atLeastZero(static_cast<int>(copShare * copCount + 0.5f) - stats.cops);
    int missingCopCars = atLeastZero(static_cast<int>(copCarShare * copCount + 0.5f) - stats.copCars);
    int missingPeople = atLeastZero(gPhonePerf->maxPeople - stats.people);
    int missingCars = atLeastZero(gPhonePerf->maxCars - stats.cars);
    int missingOthers = atLeastZero(gPhonePerf->maxOthers - stats.others);

    std::random_shuffle(visibleZones.begin(), visibleZones.end());

    const bool isDay = DayTime::Get()->isDay();
    for (size_t i = 0; i < visibleZones.size(); ++i) {
        SpawnZone *const zone = visibleZones[i];
        const unsigned int count = stats.getCount(zone->spawnType);
        if ((isDay && count <= zone->dayLimit) || (!isDay && count <= zone->nightLimit)) {
            if (maximum <= spawned)
                return;
            zone->UpdateVisiblePoints();
            if (zone->spawnType == SpawnType::CIVILIAN) {
                spawnMissing(zone, SpawnType::CIVILIAN, true, missingCops, spawned);
                spawnMissing(zone, SpawnType::CIVILIAN, false, missingPeople, spawned);
            } else if (zone->spawnType == SpawnType::UNKNOWN_5) {
                spawnMissing(zone, SpawnType::UNKNOWN_5, true, missingCops, spawned);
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
                if (missingOthers > 0 && zone->Spawn(SpawnType::UNKNOWN_2, false)) {
                    ++spawned;
                    --missingOthers;
                }
            }
        }
    }
}
