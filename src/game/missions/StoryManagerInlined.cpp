// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The functions of StoryManager where retail kept the singletons in line. They are
// calls in StoryManager.cpp.
#include "StoryManager.h"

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

// Both are emitted in any case, which keeps them calls while GCC estimates the branches. That gives the path
// that constructs a singleton retail's low frequency, and with it the order of the registers.
__attribute__((used)) inline CHudManager *CHudManager::getInstance()
{
    static CHudManager s_hudManager;
    return &s_hudManager;
}

__attribute__((used)) inline MenuMgr *MenuMgr::getInstance()
{
    static MenuMgr mgr;
    return &mgr;
}

// Takes every safe house off the map and disables it.
void StoryManager::LockAllSafeHouses() const
{
    ObjectList houses;
    GameObjectManager::sGom.GetGameObjectsWithThatFlag(houses, 0x40000);
    for (ObjectList::iterator house = houses.begin(); house != houses.end(); ++house) {
        if (*house && (*house)->isEnabled()) {
            CHudManager::getInstance()->deregisterForMapTracking(*house);
            MenuMgr::getInstance()->removeTrackingSpot(*house);
            GameObjectManager::sGom.disable(*house, true);
        }
    }
}
