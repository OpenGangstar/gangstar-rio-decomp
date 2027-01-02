// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=24 -fno-tree-copy-prop
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// GameObjectManager::MakeAlias() has 1152 bytes in place of 1024.
// -fno-tree-copy-prop is fitted and stands for something in retail's source that is not known: without it 1 of the 256
// words of GameObjectManager::MakeAlias() differs.
// Alias names of game objects.
// The inliner limits select which releases of the strings GCC expands, and -fno-tree-copy-prop the
// operand order of a pointer comparison in the growth of the vector.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_GROWTH
#include "GameObjectManager.h"

namespace std {

// As in the library's headers.
extern template class basic_string<char, std::char_traits<char>, std::allocator<char> >;

// Retail calls the shared copy.
template <>
size_t vector<GameObjectManager::Alias>::_M_check_len(size_t count, const char *message) const;

}

extern bool gDebugAliasAssignment;

void GameObjectManager::MakeAlias(const char *name, LevelObject *object)
{
    for (size_t i = 0; i < aliases.size();) {
        if (aliases[i].name.compare(name) == 0) {
            aliases[i] = aliases[aliases.size() - 1];
            aliases.resize(aliases.size() - 1);
            glf::Console::Println("WARNING: Alias %s already in use\n", name);
        } else {
            ++i;
        }
    }
    Alias alias(name, object);
    if (gDebugAliasAssignment)
        glf::Console::Println("ASSIGNED ALIAS [%s] TO [id: %i] [metatype: %s] [name: %s] \n", name, 0,
                              metatypes[object->metatype].name, object->name.data());
    aliases.push_back(alias);
    if (object->name.data() == "")
        object->SetName(name);
}
