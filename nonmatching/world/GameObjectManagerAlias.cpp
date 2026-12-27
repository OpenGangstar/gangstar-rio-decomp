// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-early-inlining --param large-unit-insns=100 --param inline-unit-growth=14
// RemoveAlias has the retail size; two blocks at +0x144 stand in the other order. Retail places the
// call of _M_fill_insert before the debug message, this build after it. GCC gives both blocks the
// same frequency (29% of the same path).

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#include "../../src/game/world/GameObjectManager.h"

// Other users of the string destructor in the retail unit. They emit no code here, but keep GCC from
// inlining the destructor everywhere.
extern inline __attribute__((gnu_inline, used)) void releaseText(String &text) { text.~String(); }
extern inline __attribute__((gnu_inline, used)) void releaseTexts(String &a, String &b) { a.~String(); b.~String(); }

namespace std {

template <>
inline void vector<GameObjectManager::Alias>::resize(size_t count, GameObjectManager::Alias value)
{
    if (count < size()) {
        GameObjectManager::Alias *const position = this->_M_impl._M_start + count;
        GameObjectManager::Alias *const last = this->_M_impl._M_finish;
        for (GameObjectManager::Alias *alias = position; alias != last; ++alias)
            alias->~Alias();
        this->_M_impl._M_finish = position;
    } else {
        insert(end(), count - size(), value);
    }
}

}

extern bool gDebugAliasAssignment;

void GameObjectManager::RemoveAlias(const LevelObject *object)
{
    int i = 0;
    while (i < aliases.size()) {
        if (aliases[i].object == object) {
            if (gDebugAliasAssignment)
                glf::Console::Println("REMOVED ALIAS [%s] FROM [id: %i] [metatype: %s] [name: %s] \n", aliases[i].name.data(),
                                      0, metatypes[object->metatype].name, object->name.data());
            aliases[i] = aliases[aliases.size() - 1];
            aliases.resize(aliases.size() - 1);
        } else {
            ++i;
        }
    }
}
