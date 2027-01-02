// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char --param large-function-insns=100
// --param large-function-insns=100 is fitted and stands for something in retail's source that is not known: without it
// GameObjectManager::RemoveAlias() has 524 bytes in place of 488.
// Removal of the alias names of a game object.
// The limit on the size of the function keeps one release of a string a call, as in retail.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#include "GameObjectManager.h"

namespace std {

// As in the library's headers.
extern template class basic_string<char, std::char_traits<char>, std::allocator<char> >;

}

extern bool gDebugAliasAssignment;

void GameObjectManager::RemoveAlias(const LevelObject *object)
{
    for (size_t i = 0; i < aliases.size();) {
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
