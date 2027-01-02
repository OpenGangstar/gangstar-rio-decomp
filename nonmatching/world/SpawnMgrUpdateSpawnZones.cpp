// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// DIAGNOSTIC ONLY, not for src/game: a whole unit compiled with -fno-early-inlining refuted it as a flag of retail.
// -fno-early-inlining is fitted: only the shape of the search loops and the other functions of this file support it.
// NONMATCHING: 0x4bff44: 2324 bytes, retail 2308; about 480 of 577 instructions have retail's shape. Sections:
//   004bff44 clear and GetVisibleSpawnZones: same shape, other registers and order
//   004bff94 notifyInRange loop:             same shape, other registers
//   004c00d8 notifyOutOfRange loop:          same shape but for one copy of the vector end
//   004c0250 vector assignment:              same shape, other registers and block order
//   004c02dc wanted level instance:          same shape, other registers
//   004c0308 Grab loop:                      different, see below
//   004c0554 Drop loop:                      different, see below
// Rounds 1 to 8 tried many forms of the search (both inlining settings, O2, signed and unsigned indices, early
// continue, a switch, "used" helpers, one sweep of 32 forms); do not repeat them.
// Round 9, by hand:
// - contains(), written as removeFrom in SpawnMgr::Remove with a named result, gives the first two loops
//   retail's separate stepped pointers ("ldr [r0, #4]; add r0, r0, #4"). Kept (1 attempt).
// - Grab and Drop: the same named result in hasLevel, with and without "used", 2364 bytes each: the stepped
//   pointers lose "ldr [r1, #4]!", which retail has there (2 attempts). So retail's levels use another form.
// - A scratch copy against the original headers of libstdc++ 4.4.3, with direct and with named results, and
//   with -fno-early-inlining: 2224, 2224 and 2272 bytes, none closer. The search itself is therefore right.
// - Without -fno-early-inlining the named results give 2288 bytes and retail's "mov r1, r0; cmp r0, r1" in
//   Grab, but the zone loops lose their separate pointers; an explicit instance of __find for zones does
//   not change that (1 attempt). So retail expands the search late for zones and early for levels.
// Open cause in Grab and Drop: when GCC leaves SSA form, retail joins the pointer of the last one to three
// elements with the start of the vector, and the stepped pointers with the result. Here that pointer joins
// the result, which costs "movle" and "moveq". The joins go by edge frequency.
// Round 10, by hand (2 attempts), both without the fitted flag and with two direct searches in the zone loops:
// 2268 bytes and 392 instructions of retail's shape; with a named result in hasLevel as well, 2288 and 415.
// This draft has 471, so neither was kept.
// Round 14, 5 attempts. Table (retail's instructions: same shape, exact): start 20: 7, 4; notifyInRange 81: 80, 27;
// notifyOutOfRange 94: 90, 39; assignment 35: 35, 22; wanted level 11: 11, 8; Grab 147: 124, 64; Drop 189: 133, 101.
// The start differs first: retail's frame has 8 bytes more, so two more values of the loops live on the stack.
// - findLevel(), a search through plain pointers that compares in the type of the elements: kept (465 to 480
//   instructions). With the iterators of std::find the same type gives 471.
// - Without the fitted flag: explicit instances of find, __find, begin and end, SpawnZone::Remove as a second real
//   caller of find, and a list of SpawnZone searched for a SpawnPoint or a LevelObject: 2268 or 2288 bytes and no
//   change of the zone loops. GCC expands the small members of the iterators early in any case, and only these
//   make the difference. SpawnZone::Remove needs the same flag in its own file.
// - A named result with the element type and without the flag gives retail's "mov r1, r0; cmp r0, r1" in Grab, where
//   a search that fails is not threaded past the test. Its stepped pointers still join the result.
//
// SpawnMgr::UpdateSpawnZones, apart from SpawnMgr.cpp because it needs the classes below.

#include "../../src/game/world/SpawnMgr.h"

class WantedLevelManager {
public:
    WantedLevelManager();

    static WantedLevelManager *getInstance()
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

static inline const Metatype::Enum *findLevel(const Metatype::Enum *first, const Metatype::Enum *last, const Metatype::Enum &value)
{
    for (int trips = (last - first) >> 2; trips > 0; --trips) {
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
    switch (last - first) {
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

static inline bool hasLevel(int metatype, const int &level)
{
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &levels = const_cast<MetatypeInfo &>(GameObjectManager::sGom.getMetatype(metatype)).variants;
    if (levels.end().base() != findLevel(levels.begin().base(), levels.end().base(), reinterpret_cast<const Metatype::Enum &>(level)))
        return true;
    return false;
}

// Written as the search in SpawnMgr::Remove.
template <class T>
static inline __attribute__((used)) bool contains(std::vector<T *, GameAllocator<T *> > &objects, T *const &object)
{
    typename std::vector<T *, GameAllocator<T *> >::iterator found = std::find(objects.begin(), objects.end(), object);
    const bool isFound = found != objects.end();
    return isFound;
}

void SpawnMgr::UpdateSpawnZones(int)
{
    if (visibleZones.size())
        visibleZones.clear();
    GetVisibleSpawnZones(visibleZones);
    for (size_t i = 0; i < visibleZones.size(); ++i)
    {
        SpawnZone *const zone = visibleZones[i];
        if (!contains(zonesInRange, zone))
            zone->notifyInRange();
    }
    for (size_t i = 0; i < zonesInRange.size(); ++i)
    {
        SpawnZone *const zone = zonesInRange[i];
        if (!contains(visibleZones, zone))
            zone->notifyOutOfRange();
    }
    zonesInRange = visibleZones;

    const int level = WantedLevelManager::getInstance()->getLevel();
    if (wantedLevel != level) {
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i)
            if (hasLevel(i, level))
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Grab(0);
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i)
            if (hasLevel(i, wantedLevel))
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Drop();
        wantedLevel = level;
    }
}
