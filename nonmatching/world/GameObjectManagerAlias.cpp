// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=60
// RemoveAlias has 524 bytes against 488: retail calls _Rep::_M_dispose for the temporary alias at
// +0x128, this build inlines it.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#include "../../src/game/world/GameObjectManager.h"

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
