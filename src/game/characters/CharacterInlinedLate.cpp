// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// Character functions in which the retail compiler inlined functions that it
// calls out of line in Character.cpp. The retail build compiled them together
// and reached its limit for inlining part of the way through.
// -fno-early-inlining: see CharacterLateInline.cpp.
#include "CharacterInternal.h"

namespace glitch {

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (__sync_sub_and_fetch(&object->value, 1) == 0) {
        object->onLastRelease();
        delete object;
    }
}

}

inline ScriptManager *ScriptManager::getInstance()
{
    static ScriptManager s_scriptManager;
    return &s_scriptManager;
}

inline WeaponManager *WeaponManager::getInstance()
{
    static WeaponManager s_weaponManager;
    return &s_weaponManager;
}

namespace std {

// Out of line in retail.
template <>
basic_string<char, char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >::~basic_string();

template <typename T, typename Allocator>
inline size_t vector<T, Allocator>::size() const
{
    return finish - start;
}

}

bool Character::isCurrentMainAnimationSkippable() const
{
    return !ScriptManager::getInstance()->isInCinematic() && AnimationManager::canBeFrameSkipped(mainAnimation.clip.action, mainAnimation.clip.id, animations);
}
