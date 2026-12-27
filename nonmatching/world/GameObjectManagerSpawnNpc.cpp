// FLAGS: -O2 -fstack-protector -fno-strict-aliasing -fsigned-char
// Creation of a pedestrian of a random kind.
// Not matching: 4 of 327 words. Retail loads the end of the metatypes before their start, at +0x74
// and +0x228; this source loads the start first. -fno-tree-ter gives the retail order, but then swaps
// the operands of the cmp at +0x288 and of the add at +0x458.

#define GAME_LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#include "../../src/game/world/GameObjectManager.h"

extern "C" long lrand48();

namespace Metatype {
enum Enum { UNKNOWN_0 };
}

namespace std {

template <class T>
inline void iter_swap(T *a, T *b)
{
    T value = *a;
    *a = *b;
    *b = value;
}

template <class Iterator>
inline void random_shuffle(Iterator first, Iterator last)
{
    if (first != last)
        for (Iterator i = first + 1; i != last; ++i)
            std::iter_swap(&*i, &*(first + (lrand48() % ((i - first) + 1))));
}

}

namespace Structs {
inline GameObjectBasic::GameObjectBasic() {}
}

NPC *GameObjectManager::spawnNPC(int metatype, int unknown, int chance)
{
    if (metatype == -1) {
        if (unknown == -1)
            unknown = lrand48() % 2;
        if (chance == -1)
            chance = lrand48() % 100;
        std::vector<Metatype::Enum> candidates;
        for (unsigned int i = 0; i < metatypes.size(); ++i) {
            if (metatypes[i].type == 10) {
                BufferStream buffer(1, metatypes[i].size, metatypes[i].data);
                DataStream stream(buffer, DataStream::LittleEndian);
                Structs::NPC npc;
                npc.Read(stream);
                if (npc.unknown_00 == 10 && !npc.unknown_64 && npc.unknown_a4 == 1 && npc.unknown_ac == unknown)
                    candidates.push_back(Metatype::Enum(i));
            }
        }
        std::random_shuffle(candidates.begin(), candidates.end());
        for (unsigned int i = 0; i < candidates.size(); ++i) {
            LevelObject *object = SpawnGameObject(candidates[i]);
            if (object)
                return reinterpret_cast<NPC *>(object);
        }
    }
    return 0;
}
