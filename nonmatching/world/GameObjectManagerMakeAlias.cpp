// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-early-inlining --param large-unit-insns=100 --param inline-unit-growth=18
// MakeAlias has the retail size and the retail calls, but 200 words differ from +0x8: other registers
// and stack slots, and another block order.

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
