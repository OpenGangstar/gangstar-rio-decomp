// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// addListener has 452 bytes against 448: retail keeps the insert position for the second copy loop,
// this build computes it again from the end of the first loop (one extra add at +0x118).

#define GAME_LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#include "../../src/game/world/GameObjectManager.h"

namespace std {

// Retail calls the shared copy.
template <>
size_t vector<GameObjectManager::LevelObjectListenerInfo>::_M_check_len(size_t count, const char *message) const;

}

void GameObjectManager::addListener(LevelObjectListener *listener, LevelObject *object, int events)
{
    LevelObjectListenerInfo *info = findListener(listener, object);
    if (info) {
        info->events |= events;
    } else {
        LevelObjectListenerInfo added;
        added.listener = listener;
        added.object = object;
        added.events = events;
        listeners.push_back(added);
    }
}
