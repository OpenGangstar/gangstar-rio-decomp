// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The functions of StoryManager where retail kept the singletons in line. They are
// calls in StoryManager.cpp.
#include "../../src/game/missions/StoryManager.h"

inline CHudManager *CHudManager::getInstance()
{
    static CHudManager s_hudManager;
    return &s_hudManager;
}

inline MenuMgr *MenuMgr::getInstance()
{
    static MenuMgr mgr;
    return &mgr;
}

// StoryManager::LockAllSafeHouses at 0x463de4: 7 of 127 words differ. Retail compares
// (house, end), GCC (end, house), and the registers r8 and sl are exchanged.
void StoryManager::LockAllSafeHouses() const
{
    ObjectList houses;
    GameObjectManager::sGom.GetGameObjectsWithThatFlag(houses, 0x40000);
    for (ObjectList::iterator house = houses.begin(); house != houses.end(); ++house) {
        if (*house == 0)
            continue;
        if ((*house)->isEnabled()) {
            CHudManager::getInstance()->deregisterForMapTracking(*house);
            MenuMgr::getInstance()->removeTrackingSpot(*house);
            GameObjectManager::sGom.disable(*house, true);
        }
    }
}
