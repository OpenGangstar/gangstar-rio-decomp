// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-tree-copy-prop
// -fno-tree-copy-prop is fitted, a stand-in for a source form that is not known: without it GameObjectManager::SetInteraction does not match.
// Assigns, replaces or removes the interaction of one level object. A negative first value removes it.

#define GAME_COPY_ADVANCES_RESULT
#define GAME_LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#include "GameObjectManager.h"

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
