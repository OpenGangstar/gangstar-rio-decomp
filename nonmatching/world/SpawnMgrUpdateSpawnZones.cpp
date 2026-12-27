// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// 0x4bff44: 2352 bytes, retail 2308. The calls, the conditions and the order of the blocks equal retail.
// Retail keeps the iterator that std::find returns apart from its loop pointer and computes the
// address of each metatype from the index; GCC merges the first and strength-reduces the second.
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
        for (size_t i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i)
            if (GameObjectManager::sGom.hasLevel(i, level))
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Grab(0);
        for (size_t i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i)
            if (GameObjectManager::sGom.hasLevel(i, wantedLevel))
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Drop();
        wantedLevel = level;
    }
}
