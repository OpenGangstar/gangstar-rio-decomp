// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Separate from Player.cpp, where the release of a scene node is a call.

#include "PlayerTypes.h"

namespace glitch {
// Retail expanded the release of the last reference in the destructor.
inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (object->drop()) {
        const_cast<IReferenceCounted *>(object)->onDelete();
        delete object;
    }
}
}

Player::~Player()
{
}
