// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 0x4bff44: 2292 bytes, retail 2308. Round 18, 6 attempts: 453 of 577 instructions are equal and in
// order. The start, both zone loops but for two instructions, the vector assignment and the wanted level instance are
// equal. What made them equal, in the order of the finds:
// - Named results of the searches. GCC leaves SSA form by joining only names of the same variable, so a named result
//   gives the separate stepped pointers of the zone loops and the joined ones of the level loops.
// - The difference of the zone iterators expanded late (extern template), that of the levels early.
// - An assignment whose ranges are iterators (SpawnMgr.h), and getInstance expanded late. These correct the registers
//   of both zone loops.
// - Levels are a list of int: comparing enumerations adds a cast, which moves the load before the step.
// - A reference to visibleZones at the start, which keeps its address alive across the test.
// - No -fno-early-inlining, which earlier rounds needed.
// Open: Grab and Drop differ in the registers of one pair. Retail keeps the start of the metatypes in r9 with a copy in
// r0, and the compared element in ip; here the start is in ip and the element in r9. Both loops have two equal PHI
// nodes for the start; the allocator joins them here. The copy also moves the whole Drop loop behind the other blocks,
// which accounts for most of the count. Without effect there: continue, a bool, pointers, enumerations with a negative
// value, a late getMetatype. A bool helper for the search is worse.
//
// SpawnMgr::UpdateSpawnZones, apart from SpawnMgr.cpp because it needs the classes below.

#include "../../src/game/world/SpawnMgr.h"

// The wanted levels of a metatype, a vector of int in retail.
class LevelList : protected std::_Vector_base<int, GameAllocator<int> > {
public:
    typedef __gnu_cxx::__normal_iterator<int *, LevelList> iterator;

    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
};

class WantedLevelManager {
public:
    WantedLevelManager();

    // used keeps it out of the early inliner, as other callers would in the retail unit.
    static __attribute__((used)) WantedLevelManager *getInstance()
    {
        if (!s_instance)
            s_instance = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return s_instance;
    }
    int getLevel() const { return level; }

private:
    static WantedLevelManager *s_instance;

    unsigned char unknown_00[4];
    int level;
    unsigned char unknown_08[120];
};

class SpawnMetatype {
public:
    void Grab(SpawnZone *zone);
    void Drop();
};

template <class Iterator> inline int distanceOf(const Iterator &last, const Iterator &first)
{
    return last.base() - first.base();
}

template <class Iterator, class T>
Iterator findUnrolled(Iterator first, Iterator last, const T &value, std::random_access_iterator_tag)
{
    int trips = distanceOf(last, first) >> 2;
    for (; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (distanceOf(last, first)) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <class Iterator, class T> inline Iterator findObject(Iterator first, Iterator last, const T &value)
{
    return findUnrolled(first, last, value, std::random_access_iterator_tag());
}

typedef std::vector<SpawnZone *, GameAllocator<SpawnZone *> > Zones;
typedef LevelList Levels;
// Keeps the difference of the zone iterators out of the early inliner; GCC still expands it later.
extern template int distanceOf(const Zones::iterator &, const Zones::iterator &);


void SpawnMgr::UpdateSpawnZones(int)
{
    Zones &zones = visibleZones;
    if (zones.size())
        zones.clear();
    GetVisibleSpawnZones(zones);
    for (size_t i = 0; i < visibleZones.size(); ++i) {
        SpawnZone *const zone = visibleZones[i];
        Zones::iterator found = findObject(zonesInRange.begin(), zonesInRange.end(), zone);
        if (found == zonesInRange.end())
            zone->notifyInRange();
    }
    for (size_t i = 0; i < zonesInRange.size(); ++i) {
        SpawnZone *const zone = zonesInRange[i];
        Zones::iterator found = findObject(visibleZones.begin(), visibleZones.end(), zone);
        if (found == visibleZones.end())
            zone->notifyOutOfRange();
    }
    zonesInRange = visibleZones;

    const int level = WantedLevelManager::getInstance()->getLevel();
    if (wantedLevel != level) {
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i) {
            Levels &levels = reinterpret_cast<Levels &>(const_cast<MetatypeInfo &>(
                GameObjectManager::sGom.getMetatype(i)).variants);
            Levels::iterator found = findObject(levels.begin(), levels.end(), level);
            if (levels.end() != found)
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Grab(0);
        }
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i) {
            Levels &levels = reinterpret_cast<Levels &>(const_cast<MetatypeInfo &>(
                GameObjectManager::sGom.getMetatype(i)).variants);
            Levels::iterator found = findObject(levels.begin(), levels.end(), wantedLevel);
            if (levels.end() != found)
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Drop();
        }
        wantedLevel = level;
    }
}
