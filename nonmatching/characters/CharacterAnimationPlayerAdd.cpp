// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-fre
// Difference: 1 of 123 words, at +0x120: the second copy loop of the vector growth compares its
// pointers in the other order (retail: cmp r0, r6). It needs the complete containers.
// -fno-tree-fre is fitted: it keeps a separate addition after the first copy loop.
// Tried: copy_backward for numbers, five forms of __uninitialized_copy_a and about 60 flag pairs.
// Round 9: the original headers of libstdc++ 4.4.3 give the same words as the partial classes here, so
// the layers of the library are right. Without -fno-tree-fre the size is 488; with -fno-tree-copy-prop
// alone it is 488 too, the comparison is right and only "add r6, r1, r3" is missing. The attempts are
// used up.
#define LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#include "../../src/game/characters/CharacterInternal.h"

// Retail calls the shared copy.
namespace std {
template <>
size_t vector<int, GameAllocator<int> >::_M_check_len(size_t count, const char *message) const;
}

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
