// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=18 -Ibuild/ndk-headers/libstdcxx -Ibuild/ndk-headers/libstdcxx-arm -Ibuild/ndk-headers/bionic
//
// 0x4bbe38: 860 of 860 bytes, 2 of 215 words differ, both the same test in operator-- of back(): retail
// "cmp r5, r6" (current, first), GCC "cmp r6, r5". The two calls of GCC's own clones (0x51e228 and
// 0x51e3a0, the reserve functions of the deque) are not named in the symbol table.
//
// This draft needs the library's own <deque> from build/ndk-headers, which is not in the repository. A match
// for src/game needs a partial deque with the same layers.
// Fitted: the two inlining limits. With inline-unit-growth 18 to 20 the two reserve functions stay calls and
// the rest is expanded, as in retail; 12 to 16 and 22 upwards give other calls. The explicit instances of
// operator+= and _M_set_node stand for the copies that retail shares; they replace the "noinline" of the
// older draft. std::max with the constant first gives the order of the loop test.
// Cause of the last difference: PRE makes the two values of the test, and GCC orders operands by SSA number,
// where recycled numbers are used. The instances of back() and operator-- give the same order.
// Round 12, 6 attempts: real deque with instances and two flag sets (20 forms), the growth (30), instances
// with six forms of the count (24), ways to reach the last element (10), growth for each instance (39), and
// early exits, arguments of resize and constructors (48 forms, 36 of them compiled).
// Round 13, 3 attempts: 48 forms of the loop, the writes and deallocate(), 48 of the flags, the manager and the
// count, and ten more explicit instances at five growths. None changes the order. In the PRE dump the two values
// get the numbers 488 (current) and 458 (first) from the list of free numbers, which goes on 440, 249, 500, 291, 927:
// three or five more numbers taken before them would give retail's order.
// Older partial deque, rounds up to 8: 844 bytes at best, with the count as conditional, max or test, back()
// through rbegin, end or a pointer, "used" on each helper, and each scalar pass switched off in turn.
//
// SpawnMetatype::Grab, apart from the other spawn code because it expands the resize of the library's deque
// in line. The names of the members are inferred.

#include <deque>
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
template <typename T> class GameAllocator : public std::allocator<T> {
public:
    template <typename U> struct rebind { typedef GameAllocator<U> other; };
    GameAllocator() {}
    template <typename U> GameAllocator(const GameAllocator<U> &) {}
    T *allocate(size_t n, const void * = 0) { return static_cast<T *>(CustomAlloc(n * sizeof(T))); }
    void deallocate(T *p, size_t) { CustomFree(p, 0); }
};
class SpawnZone;

// A spawn that waits until its objects are loaded.
struct DelayedSpawn {
    DelayedSpawn() : zone(0), type(0), isPreloading(false) {}

    SpawnZone *zone;
    int type;
    bool isPreloading;
};

template std::_Deque_iterator<DelayedSpawn, DelayedSpawn &, DelayedSpawn *> &std::_Deque_iterator<DelayedSpawn, DelayedSpawn &, DelayedSpawn *>::operator+=(difference_type);
template void std::_Deque_iterator<DelayedSpawn, DelayedSpawn &, DelayedSpawn *>::_M_set_node(_Map_pointer);
extern std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> > gDelayedSpawns;

class GameObjectManager {
public:
    // What the manager knows about one type of object.
    struct ObjectType {
        unsigned char unknown_00[32];
        bool isStreamed;
        unsigned char unknown_21[23];
    };

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    ObjectType *types;
};

class SpawnMetatype {
public:
    void Grab(SpawnZone *zone);

private:
    int type;
    int preloadCount;
    unsigned char unknown_08[36];
    int useCount;
};

void SpawnMetatype::Grab(SpawnZone *zone)
{
    if (GameObjectManager::sGom.types[type].isStreamed) {
        if (useCount++ == 0) {
            const int count = std::max(1, preloadCount);
            for (int i = 0; i < count; ++i) {
                gDelayedSpawns.resize(gDelayedSpawns.size() + 1);
                DelayedSpawn &spawn = gDelayedSpawns.back();
                spawn.zone = zone;
                spawn.type = type;
                spawn.isPreloading = true;
            }
        }
    }
}
