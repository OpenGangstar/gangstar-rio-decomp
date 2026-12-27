// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// SetInteraction has 792 bytes against 796. The code agrees up to +0x20c, where retail keeps the insert
// position for the second copy loop and this build computes it again from the end of the first loop.
// addListener had the same difference and matches with -fno-tree-copy-prop, but that flag changes the
// first loop here. -fno-tree-vrp gives the retail size with 7 different words,
// the first at +0xb8. Also tried: other loop counters and forms, a named argument, pairs of flags.

#define GAME_LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#include "../../src/game/world/GameObjectManager.h"

namespace std {

// Retail calls the shared copies.
template <>
size_t vector<Interaction>::_M_check_len(size_t count, const char *message) const;
template <>
void vector<Interaction>::resize(size_t count, Interaction value);

}

void GameObjectManager::SetInteraction(LevelObject *object, int a, int b, int c, int d, float value)
{
    for (int i = 0; i < interactions.size(); ++i) {
        Interaction &interaction = interactions[i];
        if (interaction.object == object) {
            interaction = interactions[interactions.size() - 1];
            interactions.resize(interactions.size() - 1);
            --i;
        }
    }
    if (a >= 0)
        interactions.push_back(Interaction(object, a, b, c, d, value));
}
