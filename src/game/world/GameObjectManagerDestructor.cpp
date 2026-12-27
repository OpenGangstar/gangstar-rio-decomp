// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char

#define GAME_LIBRARY_CONTAINERS
#define GAME_POINTER_DESTROY_LOOP
#define GAME_INLINE_STRING_RELEASE
#include "GameObjectManager.h"

namespace std {

// Retail calls the shared copy.
template <>
vector<GameObjectManager::Alias>::~vector();

}

namespace Structs {

inline GameObjectBasic::~GameObjectBasic()
{
}

inline LodDesc::~LodDesc()
{
}

}

GameObjectManager::~GameObjectManager()
{
}
