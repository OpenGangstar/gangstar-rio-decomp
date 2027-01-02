// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#define GAME_VECTOR_FILL
#include "CharacterInternal.h"

// Retail calls the shared copy.
namespace std {
template <>
size_t vector<int, GameAllocator<int> >::_M_check_len(size_t count, const char *message) const;
}

// Retail has a shared copy of this member (0x453c28). Without the instance, GCC expands the copy helpers
// that push_back shares with it earlier, and then one addition is lost in the vector growth.
template void std::vector<int, GameAllocator<int> >::_M_fill_insert(iterator position, size_t count, const int &value);

void Character::animationPlayerAdd(int animation)
{
    if (AnimationManager::getInstance()->getAnimation(animations, animation) >= 0) {
        playerAnimations.push_back(animation);
        glf::Console::Println("Added ");
        glf::Console::Println("\n");
    } else {
        glf::Console::Println("Not added because this action has no animation: ");
        glf::Console::Println("\n");
    }
}
