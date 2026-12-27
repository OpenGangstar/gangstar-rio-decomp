// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// 0x4bff44: 2304 bytes, retail 2308; about 450 of 577 instructions have retail's shape. Sections:
//   004bff44 clear and GetVisibleSpawnZones: same shape, other registers and order
//   004bff94 notifyInRange loop:             same shape, other registers
//   004c00d8 notifyOutOfRange loop:          different, retail saves no copy of the vector start
//   004c0250 vector assignment:              exact but for registers
//   004c02dc wanted level instance:          exact
//   004c0308 Grab loop:                      different, retail keeps the call in line
//   004c0554 Drop loop:                      different, same reason
// Retail searches with the loop pointer itself; GCC keeps the start of the vector in a second register
// (movle/moveq after each trip count). Tried: both inlining settings, O2, the search as in
// SpawnZoneRemove.cpp, signed and unsigned indices, early continue, a switch.
// Also a contains() helper, the level by value and "used" on both helpers, with and without
// -fno-early-inlining and -fno-tree-copy-prop: 2236 to 2320 bytes, none closer.
// Round 8 (one sweep of 32 forms: search with difference_type operator-, the element passed directly, a
// named result, "end == find", early continue, each with and without early inlining): 2252 to 2396 bytes,
// none closer. Cause of the first two sections (-fdump-tree-optimized): in retail the three stepped
// pointers of the first trip have variables of their own, so their addresses stay [start, #4]. Here they
// share one with the result of the search, which gives "ldr r0, [r1, #4]!". In SpawnMgr::Remove, which
// matches, the result shares its variable with the start of the vector instead.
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

// Whether the metatype appears at a wanted level.
static inline bool hasLevel(int metatype, const int &level)
{
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &levels = const_cast<MetatypeInfo &>(GameObjectManager::sGom.getMetatype(metatype)).variants;
    if (levels.end() != std::find(levels.begin(), levels.end(), level))
        return true;
    return false;
}

void SpawnMgr::UpdateSpawnZones(int)
{
    if (visibleZones.size())
        visibleZones.clear();
    GetVisibleSpawnZones(visibleZones);
    for (size_t i = 0; i < visibleZones.size(); ++i)
    {
        SpawnZone *const zone = visibleZones[i];
        if (std::find(zonesInRange.begin(), zonesInRange.end(), zone) == zonesInRange.end())
            zone->notifyInRange();
    }
    for (size_t i = 0; i < zonesInRange.size(); ++i)
    {
        SpawnZone *const zone = zonesInRange[i];
        if (std::find(visibleZones.begin(), visibleZones.end(), zone) == visibleZones.end())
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
