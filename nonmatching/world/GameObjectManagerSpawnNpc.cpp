// FLAGS: -O2 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-tree-ter -fno-tree-reassoc
// Creation of a pedestrian of a random kind.
// Not matching: 1 of 327 words. The cmp at +0x288, the end test of the shuffle loop, has its operands
// swapped. Without the two -fno flags that cmp is right, but the start of the metatypes is loaded
// before their end at +0x74 and +0x228 (4 words). Also tried: nine forms of
// the shuffle loop, helper functions around the parts, forms of the metatype loop, -O3 and inliner limits.

// Round 8: without the flags GCC replaces the temporary of the end (TER), but not that of the start, which the loop
// reads again; so the start is expanded first. -fno-tree-ter keeps the order of the statements. It also gives the
// cmp the order of its source operands (i, end). With the original headers of libstdc++ 4.4.3 the size is 1308 too and
// the cmp is right, but the frame differs and the start is again loaded first, with or without the flags.
// Two attempts in round 8.
// Round 9, six attempts: explicit instances of the members of both vectors, the metatype loop with iterators, references,
// pointers and helpers, and single optimization passes switched off. None changes the 4 words without the flags. With
// -O3 both loads of the metatypes have the order of retail, because the partial PRE gives the end a second use, so TER
// leaves it alone. But then the start and the record of the loop get two registers and the size is 1320.
// Round 11, five attempts: the matching files of this class all use -O3, so -O3 without the two -fno flags is probably
// right. There the shuffle loop and both loads are exact. The extra register comes from two equal PHIs for the start of
// the metatypes: FRE merges the load of metatypes[i] with the load in size(), so copying the loop header creates one PHI,
// and PRE inserts a second one for the reload at the end of the loop. Out-of-SSA keeps both and adds a copy on the back
// edge. Retail has one PHI. Forms of the element access, the count, the index and the shuffle do not change this.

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
