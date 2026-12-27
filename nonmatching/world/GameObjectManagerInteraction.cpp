// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// SetInteraction has 780 bytes against 796: retail keeps copies of the storage pointers in r1 and of
// the insert position in r7, this build loads or computes them again. First difference at +0x4c.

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
        if (interactions[i].object == object) {
            interactions[i] = interactions[interactions.size() - 1];
            interactions.resize(interactions.size() - 1);
            --i;
        }
    }
    if (a >= 0)
        interactions.push_back(Interaction(object, a, b, c, d, value));
}
