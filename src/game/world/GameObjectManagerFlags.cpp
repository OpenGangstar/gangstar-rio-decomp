// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Collects the objects that carry given flags.

#define GAME_LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#include "GameObjectManager.h"

namespace __gnu_cxx {

// Retail calls the shared copies.
template <>
std::vector<LevelObject *>::iterator::difference_type
operator-(const std::vector<LevelObject *>::iterator &left, const std::vector<LevelObject *>::iterator &right);

}

namespace std {

template <>
size_t vector<LevelObject *>::_M_check_len(size_t count, const char *message) const;

}

static inline bool hasFlags(const LevelObject *object, int flags)
{
    return (object->flags & flags) != 0;
}

void GameObjectManager::GetGameObjectsWithThatFlag(std::vector<LevelObject *> &objects, int flags) const
{
    for (int list = 0; list < LIST_COUNT; ++list) {
        LevelObject *object = lists[list].GetFirst();
        if (object && hasFlags(object, flags))
            objects.push_back(object);
        for (int i = 1; i < lists[list].Size(); ++i) {
            object = object->next;
            if (object && hasFlags(object, flags))
                objects.push_back(object);
        }
    }
}
