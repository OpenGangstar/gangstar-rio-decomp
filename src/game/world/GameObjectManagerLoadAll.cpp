// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Loader of the object manager.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_RESERVE
#include "GameObjectManager.h"

// Retail 0x5e29e4 has no name: the copy of vector<int>::resize for a value of zero. Name inferred.
void resizeZeroed(std::vector<int> &values, size_t count);

void GameObjectManager::Load()
{
    for (int i = 0; i < LIST_COUNT; ++i)
        lists[i].SetObjectFrameAction(i);
    LoadMetatypes();
    LoadLodDesc();
    resizeZeroed(unknown_1c, 43);
    for (int i = 0; i < unknown_1c.size(); ++i)
        unknown_1c[i] = 0;
    aliases.reserve(32);
}

// This library function is part of the retail unit. With it GCC orders the operands of the end test
// in the copy loop of reserve() as in retail.
template void std::vector<GameObjectManager::Alias>::resize(size_t count, GameObjectManager::Alias value);
