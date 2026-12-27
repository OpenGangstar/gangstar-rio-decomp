// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=200
// NONMATCHING: 0x4c6298, 1792 bytes, as retail. 4 words differ, the first at +0x3b8: the operands of the two comparisons of
// a height in the sort are exchanged ("next < value" in retail, "value > next" here).
// The parameter is a last resort. Without it GCC keeps the start and the end of the list that the test of the limit has
// read over the end of the loop (1880 bytes). Retail reads both again, because the way out of the loop counts as cold
// there. Its estimated frequency is 39 of 10000 here and would have to be below 10.
// Tried for the comparison: ten forms of operator<, a copy constructor, forms of the insertion loop, explicit instances of
// the sort helpers, -fno-early-inlining, comparisons through a helper with references, named heights in both orders. __builtin_expect on the limit instead of the parameter leaves 33 words.
// Why: GCC puts the SSA name with the lower number first. Here the height of "value" is the name of the load in the copy
// T(*i) (158, found again by the redundancy pass), and that of *next comes later (166). In retail the height of the copy
// must have the higher number, so the copy of the offset was expanded after operator<. That did not follow from: explicit
// or used copy constructors of vector3d, one outside the class, -O2, a constructor of PossibleSpawn outside the class,
// implicit copies of vector3d, a plain struct, three floats or an array for the offset (the last four change the size).
// "used" copies or explicit instances of 15 small functions, alone and together, do not change the four words either.
// SpawnZone::Spawn for a whole zone: finds the points where an object may appear, and tries them in the order of their
// height. Partial layouts; members without a retail accessor have inferred names.
#include <stddef.h>

extern "C" long lrand48();

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};

struct quaternion {
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    float X, Y, Z, W;
};
}

namespace os {
class Randomizer {
public:
    static int rand();
};
}
}

typedef glitch::core::vector3d<float> vector3df;

template <class T> class GameAllocator {};

namespace __gnu_cxx {
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    __normal_iterator() : current() {}
    explicit __normal_iterator(const Iterator &position) : current(position) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator &operator--()
    {
        --current;
        return *this;
    }
    __normal_iterator operator+(const difference_type &count) const { return __normal_iterator(current + count); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline bool operator==(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() == right.base();
}

template <typename Iterator, typename Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

template <typename Iterator, typename Container>
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}
}

namespace std {
// The parts of libstdc++'s vector that are used here, in the shape of GCC 4.4.
template <class T, class Alloc = GameAllocator<T> >
class vector : private Alloc {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    size_t size() const { return finish - start; }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    T &operator[](size_t index) { return start[index]; }
    T &back() { return *(finish - 1); }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(start + count);
        else
            insertCopies(end(), count - size(), value);
    }
    void _M_erase_at_end(T *position)
    {
        for (T *place = position; place != finish; ++place)
            place->~T();
        finish = position;
    }

private:
    // Unnamed in retail: _M_fill_insert, compiled for the only list that uses it.
    static void insertCopies(iterator position, size_t count, const T &value);

    T *start;
    T *finish;
    T *endOfStorage;
};

template <typename Iterator, typename Size>
void __introsort_loop(Iterator first, Iterator last, Size depthLimit);

template <typename Iterator>
void __insertion_sort(Iterator first, Iterator last);

template <typename Iterator, typename T>
inline void __unguarded_linear_insert(Iterator last, T value)
{
    Iterator next = last;
    --next;
    while (value < *next) {
        *last = *next;
        last = next;
        --next;
    }
    *last = value;
}

template <typename Iterator, typename T>
inline void __unguarded_insertion_sort(Iterator first, Iterator last, T *)
{
    for (Iterator i = first; i != last; ++i)
        std::__unguarded_linear_insert(i, T(*i));
}

template <typename Iterator>
inline void __final_insertion_sort(Iterator first, Iterator last)
{
    if (last - first > 16) {
        std::__insertion_sort(first, first + 16);
        std::__unguarded_insertion_sort(first + 16, last, &*first);
    } else {
        std::__insertion_sort(first, last);
    }
}

inline int __lg(int value)
{
    return sizeof(int) * 8 - 1 - __builtin_clz(value);
}

template <typename Iterator>
inline void sort(Iterator first, Iterator last)
{
    if (first != last) {
        std::__introsort_loop(first, last, std::__lg(last - first) * 2);
        std::__final_insertion_sort(first, last);
    }
}
}

struct Rtti;
class Vehicle;

// Only the called positions of the virtual table are known.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual void unknownSlot44();
    virtual void unknownSlot48();
    virtual void unknownSlot4c();
    virtual void unknownSlot50();
    virtual void unknownSlot54();
    virtual void unknownSlot58();
    virtual void unknownSlot5c();
    virtual void unknownSlot60();
    virtual void unknownSlot64();
    virtual void unknownSlot68();
    virtual vector3df getPosition() const;
    virtual void unknownSlot70();
    virtual void unknownSlot74();
    virtual vector3df getForward() const;
    virtual void unknownSlot7c();
    virtual void unknownSlot80();
    virtual void unknownSlot84();
    virtual void unknownSlot88();
    virtual void unknownSlot8c();
    virtual void unknownSlot90();
    virtual void unknownSlot94();
    virtual void unknownSlot98();
    virtual void unknownSlot9c();
    virtual float getSpeed() const;
    virtual void unknownSlota4();
    virtual void unknownSlota8();
    virtual void unknownSlotac();
    virtual void unknownSlotb0();
    virtual void unknownSlotb4();
    virtual void unknownSlotb8();
    virtual void unknownSlotbc();
    virtual void unknownSlotc0();
    virtual void unknownSlotc4();
    virtual void unknownSlotc8();
    virtual void unknownSlotcc();
    virtual void unknownSlotd0();
    virtual void unknownSlotd4();
    virtual void unknownSlotd8();
    virtual void unknownSlotdc();
    virtual void unknownSlote0();
    virtual void unknownSlote4();
    virtual void unknownSlote8();
    virtual void unknownSlotec();
    virtual void unknownSlotf0();
    virtual void unknownSlotf4();
    virtual void unknownSlotf8();
    virtual void unknownSlotfc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
    virtual Vehicle *getVehicle() const;

    unsigned char unknown_04[32];
    void *sceneNode;
    unsigned char unknown_28[40];
    int metatype;
    unsigned char unknown_54[52];
};


class Player : public LevelObject {
public:
    static Player *s_player;
};

// Names one triangle of the height map. All bits set means no triangle.
struct TriangleUID {
    TriangleUID() : value(-1) {}
    TriangleUID(const TriangleUID &other) : value(other.value) {}

    int value;
};

vector3df GetRandomPosInsideTriangle(const TriangleUID &triangle);

namespace SpawnType {
enum Enum { CIVILIAN = 0, CAR = 1 }; // the names are inferred
}

struct SpawnPointInfo {
    // The names are inferred from the way in which a place is found.
    enum { RANDOM = 1, SIDEWALK = 2, ROAD = 3 };

    unsigned char placement;
    vector3df position;
    glitch::core::quaternion rotation;
    LevelObject *owner;
    TriangleUID triangle;
    float area;
};

struct PossibleSpawn {
    PossibleSpawn() {}

    // Puts the highest place first.
    bool operator<(const PossibleSpawn &other) const { return other.offset.Z < offset.Z; }

    SpawnPointInfo info;
    vector3df position;
    vector3df offset; // From the player.
    int lane;
    int laneCount;
};

extern std::vector<PossibleSpawn> gPossibleSpawns;
extern unsigned int gMaxSpawnPossibilities;

class SpawnPoint : public LevelObject {
public:
    int kind;
    unsigned char unknown_8c[12];
};

class SpawnZone : public SpawnPoint {
public:
    int Spawn(SpawnType::Enum type, bool isCop);
    int Spawn(const SpawnPointInfo &info, const vector3df &position, int lane, int laneCount, bool isCop);
    bool canSpawn(const SpawnPointInfo &info, const vector3df &position, int lane, int laneCount) const;
    int ComputeLaneCount(TriangleUID triangle);
    vector3df GetMovingCarPos(const SpawnPointInfo &info, int lane);
    vector3df GetPedestrianPos(const SpawnPointInfo &info, float along, bool unknown);

private:
    float box[6];
    std::vector<const SpawnPointInfo *> visiblePoints;
};

int SpawnZone::Spawn(SpawnType::Enum type, bool isCop)
{
    if (kind != type)
        return 0;

    lrand48();
    const vector3df playerPosition = Player::s_player->getPosition();
    gPossibleSpawns.resize(0);
    for (size_t i = 0; i < visiblePoints.size(); ++i) {
        const SpawnPointInfo &info = *visiblePoints[i];
        vector3df position;
        int lane = 1;
        int laneCount = 1;
        if (info.placement == SpawnPointInfo::RANDOM) {
            position = GetRandomPosInsideTriangle(info.triangle);
        } else if (info.placement == SpawnPointInfo::ROAD) {
            laneCount = ComputeLaneCount(info.triangle);
            lane = glitch::os::Randomizer::rand() % laneCount + 1;
            position = GetMovingCarPos(info, lane);
        } else if (info.placement == SpawnPointInfo::SIDEWALK) {
            position = GetRandomPosInsideTriangle(info.triangle);
            position = GetPedestrianPos(info, lrand48() * (1.0f / 2147483648.0f), true);
        } else {
            position = info.position;
        }
        if (!canSpawn(info, position, lane, laneCount))
            continue;
        gPossibleSpawns.resize(gPossibleSpawns.size() + 1);
        PossibleSpawn &spawn = gPossibleSpawns.back();
        spawn.info = info;
        spawn.position = position;
        spawn.offset = vector3df(position.X - playerPosition.X, position.Y - playerPosition.Y,
                                 position.Z - playerPosition.Z);
        spawn.lane = lane;
        spawn.laneCount = laneCount;
        if (gPossibleSpawns.size() >= gMaxSpawnPossibilities)
            break;
    }

    std::sort(gPossibleSpawns.begin(), gPossibleSpawns.end());
    for (int i = 0; i < gPossibleSpawns.size(); ++i) {
        const PossibleSpawn &spawn = gPossibleSpawns[i];
        const int result = Spawn(spawn.info, spawn.position, spawn.lane, spawn.laneCount, isCop);
        if (result)
            return result;
    }
    return 0;
}
