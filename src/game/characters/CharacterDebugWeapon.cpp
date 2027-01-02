// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0
// The inlining limit is fitted and stands for the size of retail's larger source file: without it
// Character::debugWeaponAdd() has 1888 bytes in place of 676.
//
// Retail reached the unit growth limit here: it calls push_back for the first list
// and expands it for the second one. The limit reproduces that.
#define GAME_VECTOR_GROWTH
#define LIBRARY_CONTAINERS
#include "CharacterInternal.h"

namespace std {
template <>
size_t vector<Vector3, GameAllocator<Vector3> >::size() const;
}

void Character::debugWeaponAdd(Vector3 start, Vector3 end, LevelObject *object)
{
    debugWeaponStarts.push_back(start);
    debugWeaponEnds.push_back(end);
    if (object)
        debugWeaponColors.push_back(glitch::video::SColor(255, 0, 0, 255));
    else
        debugWeaponColors.push_back(glitch::video::SColor(255, 255, 255, 255));
}
