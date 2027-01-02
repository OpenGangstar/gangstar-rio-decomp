// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-tree-copy-prop
// -fno-tree-copy-prop is fitted, a stand-in for a source form that is not known: without it GameObjectManager::addListener does not match.
// Registration of a listener for the events of one level object.

#define GAME_LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#include "GameObjectManager.h"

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
