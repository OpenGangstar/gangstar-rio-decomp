// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// The deleting destructor matches. D1 and D2 have the right size, but 16 of 288 words differ from
// +0x1dc: the five cold blocks that free a string after the atomic decrement are in reverse order.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
#include "../../src/game/world/GameObjectManager.h"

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

__attribute__((used)) static void setText(String &text, const String &value)
{
    text = value;
}
