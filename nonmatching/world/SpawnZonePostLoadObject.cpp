// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 0x4c5c40, 972 bytes, retail 952; the order of the blocks agrees. Retail keeps the start of the copied
// metatypes in one register; this version also spills a second copy of it, which adds five instructions and 8 bytes of stack.
// The second copy comes from the end of random_shuffle: GCC replaces the end of the list by the running position, which is
// equal there. Tried: 18 forms of the copy, 6 of random_shuffle, 7 of the size and 18 of the search loop.
// SpawnZone::PostLoad for one new object: gives it its place, its physics and, in a car, a driver. Partial layouts;
// members without a retail accessor have inferred names.
#include "../../src/game/world/LevelObject.h"

extern "C" long lrand48();

inline void *operator new(size_t, void *place) throw() { return place; }

class NPC;

namespace Metatype {
enum Enum { UNKNOWN_0 };
}

namespace __gnu_cxx {
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &position) : current(position) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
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

// Retail calls this function.
template <typename Iterator, typename Container>
typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right);
}

namespace std {
template <typename Iterator>
inline void iter_swap(Iterator a, Iterator b)
{
    const __typeof__(**(Iterator *)0) value = *a;
    *a = *b;
    *b = value;
}

template <typename Iterator>
inline void random_shuffle(Iterator first, Iterator last)
{
    if (first != last)
        for (Iterator i = first + 1; i != last; ++i)
            std::iter_swap(i, first + (lrand48() % ((i - first) + 1)));
}
}

// The parts of a vector of metatypes that are used here.
template <typename T>
class CopiedVector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, std::vector<T, GameAllocator<T> > > iterator;

    CopiedVector(const CopiedVector &other) : start(0), finish(0), endOfStorage(0)
    {
        const size_t count = other.size();
        start = allocate(count);
        finish = start;
        endOfStorage = start + count;
        finish = copy(other.start, other.finish, start);
    }
    ~CopiedVector()
    {
        if (start)
            CustomFree(start, 0);
    }
    size_t size() const { return finish - start; }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    T &operator[](size_t index) { return start[index]; }

private:
    static T *allocate(size_t count)
    {
        return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
    }
    static T *copy(const T *first, const T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            new (static_cast<void *>(result)) T(*first);
        return result;
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

typedef CopiedVector<int> MetatypeList;

typedef glitch::core::vector3d<float> Vector3;

struct SpawnPointInfo {
    int unknown_00;
    Vector3 position;
    glitch::core::quaternion rotation;
};

struct PhysicState {
    unsigned char unknown_00[88];
    unsigned short lane;
    unsigned short laneCount;
};

class PhysicAttributes {
public:
    void Init(const Vector3 &position, float height);

    unsigned char unknown_00[148];
    PhysicState *state;
};

class Vehicle : public LevelObject {
public:
    static const glf::Rtti sRtti;

    void setSpeed();

    unsigned char unknown_6c[224 - 108];
    glitch::scene::ISceneNode *bodyNode;
    unsigned char unknown_e4[644 - 228];
    MetatypeList driverMetatypes;
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    void spawnNPCInVehicle(Vehicle *vehicle, int metatype, NPC *npc);
};

class SpawnPoint : public LevelObject {
public:
    static NPC *getSpawnObject(Metatype::Enum metatype);

protected:
    Vector3 position;
    glitch::core::quaternion rotation;
    int spawnType;
};

class SpawnZone : public SpawnPoint {
public:
    void PostLoad(LevelObject *object, const SpawnPointInfo &info, const Vector3 &position, int lane, int laneCount,
                  NPC *driver);

private:
    // Gives access to the protected members of any object.
    static SpawnZone *view(LevelObject *object) { return static_cast<SpawnZone *>(object); }
};

// The empty string that all strings share, under its mangled name because the member is private in LevelObject.h.
extern "C" size_t _ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep20_S_empty_rep_storageE[];

// The string header with the operations that LevelObject.h leaves out.
struct StringRep {
    size_t length;
    size_t capacity;
    int references;

    static StringRep &empty()
    {
        return *reinterpret_cast<StringRep *>(_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep20_S_empty_rep_storageE);
    }
    static StringRep *of(char *text) { return reinterpret_cast<StringRep *>(text) - 1; }
    char *text() { return reinterpret_cast<char *>(this + 1); }
    void unleak()
    {
        if (references < 0)
            references = 0;
    }
};

// Exchanges the name with an empty string and releases the old text.
template <typename Name>
inline void clearName(Name &name)
{
    char *&text = reinterpret_cast<char *&>(name);
    char *other = StringRep::empty().text();
    StringRep::of(other)->unleak();
    StringRep::of(text)->unleak();
    char *const old = text;
    text = other;
    StringRep *const rep = StringRep::of(old);
    if (__builtin_expect(rep != &StringRep::empty(), false) && __gnu_cxx::__exchange_and_add(&rep->references, -1) <= 0)
        CustomFree(rep, 0);
}

inline bool isKindOf(const glf::Rtti *type, const glf::Rtti &wanted)
{
    for (; type; type = type->parent)
        if (type == &wanted)
            return true;
    return false;
}

template <typename Zone>
inline NPC *findDriver(Vehicle *vehicle)
{
    MetatypeList metatypes(vehicle->driverMetatypes);
    std::random_shuffle(metatypes.begin(), metatypes.end());
    NPC *driver = 0;
    for (int i = 0; i < metatypes.size(); ++i) {
        driver = Zone::getSpawnObject(static_cast<Metatype::Enum>(metatypes[i]));
        if (driver)
            break;
    }
    return driver;
}
template void clearName<GameString>(GameString &);
void SpawnZone::PostLoad(LevelObject *object, const SpawnPointInfo &info, const Vector3 &position, int lane,
                         int laneCount, NPC *driver)
{
    object->setSpawnType(spawnType);
    object->SetPosition(position);
    glitch::core::quaternion direction = info.rotation;
    if (spawnType != 2) {
        direction.X = -direction.X;
        direction.Y = -direction.Y;
        direction.Z = -direction.Z;
    }
    object->OnSpawn();
    object->SetRotation(direction);
    object->SetPosition(position);
    PhysicAttributes *const physics = view(object)->physics;
    const Vector3 place = object->GetPosition();
    const glitch::core::aabbox3d<float> &box = object->getBoundingBox();
    physics->Init(place, box.MaxEdge.Z - box.MinEdge.Z);
    view(object)->physics->state->lane = lane;
    view(object)->physics->state->laneCount = laneCount;
    object->SetPosition(position);
    if (isKindOf(object->GetRtti(), Vehicle::sRtti)) {
        Vehicle *const vehicle = static_cast<Vehicle *>(object);
        if (vehicle->bodyNode) {
            vehicle->bodyNode->setRotation(info.rotation);
            vehicle->bodyNode->setPosition(position);
        }
        if (spawnType == 1) {
            vehicle->setSpeed();
            view(object)->sceneNode.get()->updateAbsolutePosition(true);
            if (!driver) {
                driver = findDriver<SpawnPoint>(vehicle);
            }
            GameObjectManager::sGom.spawnNPCInVehicle(vehicle, -1, driver);
        }
    }
    clearName(view(object)->name);
}
