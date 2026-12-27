// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The functions of StoryManager where retail kept the singletons in line. They are
// calls in StoryManager.cpp.
#include "../../src/game/missions/StoryManager.h"

namespace std {
// The library destroys the elements in a loop, which stays empty for pointers. The names GCC frees
// with it decide the operand order of the comparison in LockAllSafeHouses.
template <>
inline void vector<LevelObject *, GameAllocator<LevelObject *> >::destroy(LevelObject **item, LevelObject **end)
{
    for (; item != end; ++item)
        ;
}
}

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

// StoryManager::LockAllSafeHouses at 0x463de4: 5 of 127 words differ, the first at +0x38. Retail keeps
// the offset of the CHudManager guard in r8 and that of the CHudManager in sl, GCC the opposite. About
// 30 forms of the loop, the list of tracking spots and the singletons did not change it.
// The allocator dump (-fdump-rtl-ira) gives the reason: registers are handed out by falling frequency,
// and the offset of the CHudManager has 970 (one use in the loop, one on the path that constructs it)
// against 900 for the guard (one use). Retail must have seen the guard at least as often.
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
