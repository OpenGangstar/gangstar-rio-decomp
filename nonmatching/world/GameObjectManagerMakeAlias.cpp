// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// MakeAlias has 1224 bytes against 1024: retail calls the destructor of the alias name in the
// vector growth and _Rep::_M_dispose for the two strings after the loop; this build inlines them.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_GROWTH
#include "../../src/game/world/GameObjectManager.h"

extern bool gDebugAliasAssignment;

void GameObjectManager::MakeAlias(const char *name, LevelObject *object)
{
    int i = 0;
    while (i < aliases.size()) {
        if (aliases[i].name.compare(name) == 0) {
            aliases[i] = aliases.back();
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
