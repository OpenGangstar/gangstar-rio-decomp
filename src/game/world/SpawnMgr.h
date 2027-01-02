#ifndef RIO_WORLD_SPAWNMGR_H
#define RIO_WORLD_SPAWNMGR_H

// Partial layouts of the spawn system. Members without a name in the binary
// are named after their use.

#include "LevelObject.h"

class SpawnPoint;
class SpawnZone;
class Vehicle;

extern "C" void *memmove(void *destination, const void *source, size_t size);

inline void *operator new(size_t, void *place) throw() { return place; }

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
    bool operator!=(const __normal_iterator &other) const { return current != other.current; }
    bool operator==(const __normal_iterator &other) const { return current == other.current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right);
}

namespace Metatype {
enum Enum { UNKNOWN_0 };
}

namespace std {
// The parts of libstdc++'s vector that are used here, in the shape of GCC 4.4:
// the storage base class and the empty destruction loops affect the code. The
// general template of LevelObject.h lacks them.
template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}
        void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
        void destroy(T *place) { place->~T(); }

        T *start;
        T *finish;
        T *endOfStorage;
    } impl;

    ~_Vector_base() { release(impl.start, impl.endOfStorage - impl.start); }
    void release(T *memory, size_t count)
    {
        if (memory)
            impl.deallocate(memory, count);
    }
    void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            impl.destroy(&*first);
    }
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    static T *copy(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            construct(result, *first);
        return result;
    }
    static T *allocate(size_t count)
    {
        return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
    }
    // The end of _M_insert_aux: moves the elements to new storage.
    void insertGrown(T *const &position, const T &value, size_t length, size_t before)
    {
        T *newStart = allocate(length);
        construct(newStart + before, value);
        T *newFinish = copy(impl.start, position, newStart);
        ++newFinish;
        newFinish = copy(position, impl.finish, newFinish);
        destroy(impl.start, impl.finish);
        release(impl.start, impl.endOfStorage - impl.start);
        impl.start = newStart;
        impl.finish = newFinish;
        impl.endOfStorage = newStart + length;
    }
};

template <class From, class To>
To copy_backward(From first, From last, To result);

template <>
class vector<Metatype::Enum, GameAllocator<Metatype::Enum> >
    : protected _Vector_base<Metatype::Enum, GameAllocator<Metatype::Enum> > {
public:
    typedef __gnu_cxx::__normal_iterator<Metatype::Enum *, vector> iterator;

    ~vector() { destroy(impl.start, impl.finish); }
    size_t size() const { return impl.finish - impl.start; }
    bool empty() const { return impl.start == impl.finish; }
    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
    Metatype::Enum &operator[](size_t index) { return impl.start[index]; }
    const Metatype::Enum &operator[](size_t index) const { return impl.start[index]; }
    void clear()
    {
        destroy(impl.start, impl.finish);
        impl.finish = impl.start;
    }
    void push_back(const Metatype::Enum &value)
    {
        if (impl.finish != impl.endOfStorage) {
            construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(impl.finish, value);
        }
    }
    // The same with iterators, whose difference is a function of its own in retail.
    void append(const Metatype::Enum &value)
    {
        if (impl.finish != impl.endOfStorage) {
            construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

    void resize(size_t count, Metatype::Enum value = Metatype::Enum())
    {
        if (count < size()) {
            destroy(impl.start + count, impl.finish);
            impl.finish = impl.start + count;
        } else {
            _M_fill_insert(end(), count - size(), value);
        }
    }

private:
    static void fillNew(Metatype::Enum *place, size_t count, const Metatype::Enum &value)
    {
        for (; count > 0; --count, ++place)
            construct(place, value);
    }
    static void fill(Metatype::Enum *first, Metatype::Enum *last, const Metatype::Enum &value)
    {
        const Metatype::Enum copied = value;
        for (; first != last; ++first)
            *first = copied;
    }
    void _M_fill_insert(iterator position, size_t count, const Metatype::Enum &value)
    {
        if (count == 0)
            return;
        if (size_t(impl.endOfStorage - impl.finish) >= count) {
            const Metatype::Enum copied = value;
            const size_t after = end() - position;
            Metatype::Enum *const oldFinish = impl.finish;
            if (after > count) {
                copy(impl.finish - count, impl.finish, impl.finish);
                impl.finish += count;
                copy_backward(position.base(), oldFinish - count, oldFinish);
                fill(position.base(), position.base() + count, copied);
            } else {
                fillNew(impl.finish, count - after, copied);
                impl.finish += count - after;
                copy(position.base(), oldFinish, impl.finish);
                impl.finish += after;
                fill(position.base(), oldFinish, copied);
            }
        } else {
            const size_t length = _M_check_len(count, "vector::_M_fill_insert");
            const size_t before = position - begin();
            Metatype::Enum *const newStart = allocate(length);
            fillNew(newStart + before, count, value);
            Metatype::Enum *newFinish = copy(impl.start, position.base(), newStart);
            newFinish += count;
            newFinish = copy(position.base(), impl.finish, newFinish);
            destroy(impl.start, impl.finish);
            release(impl.start, impl.endOfStorage - impl.start);
            impl.start = newStart;
            impl.finish = newFinish;
            impl.endOfStorage = newStart + length;
        }
    }
    void _M_insert_aux(iterator position, const Metatype::Enum &value)
    {
        if (impl.finish != impl.endOfStorage) {
            construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            const Metatype::Enum copied = value;
            memmove(position.base() + 1, position.base(),
                    (impl.finish - 2 - position.base()) * sizeof(Metatype::Enum));
            *position = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        insertGrown(position.base(), value, length, before);
    }
    size_t _M_check_len(size_t count, const char *message) const;
    void _M_insert_aux(Metatype::Enum *position, const Metatype::Enum &value)
    {
        if (impl.finish != impl.endOfStorage) {
            construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            const Metatype::Enum copied = value;
            memmove(position + 1, position, (impl.finish - 2 - position) * sizeof(Metatype::Enum));
            *position = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - impl.start;
        insertGrown(position, value, length, before);
    }
};

struct random_access_iterator_tag {};

template <bool IsMove, bool IsSimple, class Category>
struct __copy_move {
    template <class T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

// Functions that are only declared stay out of line in retail.
template <class T>
class vector<T *, GameAllocator<T *> > : protected _Vector_base<T *, GameAllocator<T *> > {
    typedef _Vector_base<T *, GameAllocator<T *> > Base;
    using Base::impl;
    using Base::release;
    using Base::destroy;

public:
    typedef __gnu_cxx::__normal_iterator<T **, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<T *const *, vector> const_iterator;

    ~vector() { destroy(impl.start, impl.finish); }
    vector &operator=(const vector &other)
    {
        if (&other != this) {
            const size_t length = other.size();
            if (length > capacity()) {
                T **const copied = allocateAndCopy(length, other.begin(), other.end());
                destroy(impl.start, impl.finish);
                release(impl.start, impl.endOfStorage - impl.start);
                impl.start = copied;
                impl.endOfStorage = impl.start + length;
            } else if (size() >= length) {
                destroyRange(assignRange(other.begin(), other.end(), begin()), end());
            } else {
                assign(other.impl.start, other.impl.start + size(), impl.start);
                copyNew(other.impl.start + size(), other.impl.finish, impl.finish);
            }
            impl.finish = impl.start + length;
        }
        return *this;
    }
    size_t size() const { return impl.finish - impl.start; }
    size_t capacity() const { return impl.endOfStorage - impl.start; }
    bool empty() const { return begin() == end(); }
    const_iterator begin() const { return const_iterator(impl.start); }
    const_iterator end() const { return const_iterator(impl.finish); }
    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
    T *&operator[](size_t index) { return impl.start[index]; }
    T *const &operator[](size_t index) const { return impl.start[index]; }
    T *&back() { return impl.finish[-1]; }
    void pop_back()
    {
        --impl.finish;
        impl.destroy(impl.finish);
    }
    void clear()
    {
        destroy(impl.start, impl.finish);
        impl.finish = impl.start;
    }
    iterator erase(iterator position)
    {
        if (position.base() + 1 != impl.finish)
            memmove(position.base(), position.base() + 1, (impl.finish - (position.base() + 1)) * sizeof(T *));
        --impl.finish;
        impl.destroy(impl.finish);
        return position;
    }
    // The library's resize() and its parts; the bodies are in SpawnMgrUpdateSpawnZones.cpp, their only user.
    void resize(size_t count, T *value = 0);
    static void fillNew(T **place, size_t count, T *const &value);
    static void fill(T **first, T **last, T *const &value);
    void _M_fill_insert(iterator position, size_t count, T *const &value);
    void push_back(T *const &value);
    // push_back and _M_insert_aux where retail inlined both.
    void append(T *const &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    // The ranges are passed as iterators, as in the library; the assignment in UpdateSpawnZones depends on it.
    template <class From>
    static T **copyNew(From first, From last, T **result)
    {
        T **current = result;
        for (; first != last; ++first, ++current)
            Base::construct(&*current, *first);
        return current;
    }
    static void destroyRange(iterator first, iterator last)
    {
        for (; first != last; ++first)
            ;
    }
    static iterator assignRange(const_iterator first, const_iterator last, iterator result)
    {
        return iterator(assign(first.base(), last.base(), result.base()));
    }
    T **allocateAndCopy(size_t length, const_iterator first, const_iterator last)
    {
        T **const result = this->allocate(length);
        copyNew(first, last, result);
        return result;
    }

    static T **assign(T *const *first, T *const *last, T **result)
    {
        return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
    }
    size_t _M_check_len(size_t count, const char *message) const;
    // The first branch is dead where append inlines this function, but it
    // affects how the compiler treats the rest.
    void _M_insert_aux(iterator position, T *const &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            T *const copied = value;
            memmove(position.base() + 1, position.base(), (impl.finish - 2 - position.base()) * sizeof(T *));
            *position = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        this->insertGrown(position.base(), value, length, before);
    }
};

template <class Iterator, class T>
inline Iterator __find(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    for (int trips = (last.base() - first.base()) >> 2; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last.base() - first.base()) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <class Iterator, class T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    return __find(first, last, value, random_access_iterator_tag());
}

}

namespace SpawnType {
enum Enum { CIVILIAN = 0, CAR = 1, UNKNOWN_2 = 2, UNKNOWN_5 = 5 };
}

typedef glitch::core::vector3d<float> Vector3;

inline Vector3 operator+(const Vector3 &left, const Vector3 &right)
{
    return Vector3(left.X + right.X, left.Y + right.Y, left.Z + right.Z);
}

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    int unknown_14;
    unsigned long long typeFlags;
    bool isVehicle;
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > variants;
    signed char unknown_30[2];
    unsigned char unknown_32;
    unsigned char unknown_33[5];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    LevelObject *GetFirst(int list) const;
    LevelObject *SpawnGameObject(int metatype);
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject *object, int actions);
    void Remove(LevelObject *object);
    void disable(LevelObject *object, bool unknown);
    void despawn(LevelObject *object);
    void printAlias() const;
    int getMetatypeCount() const { return metatypes.size(); }
    size_t getMetatypeSize() const; // As getMetatypeCount() without the conversion; name inferred.
    const MetatypeInfo &getMetatype(int metatype) const { return metatypes[metatype]; }
    int GetMetatypeFromName(const char *name);
    // Whether the metatype belongs to a wanted level; inferred from the search in UpdateSpawnZones.
    bool hasLevel(int metatype, const int &level)
    {
        std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &levels = metatypes[metatype].variants;
        return std::find(levels.begin(), levels.end(), level) != levels.end();
    }
    static bool isAirplane(int metatype);
    int getType(int metatype) const { return metatypes[metatype].type; }
    bool isVehicle(Metatype::Enum metatype) const { return metatypes[metatype].isVehicle; }
    bool isVehicle(int metatype) const { return metatypes[metatype].isVehicle; }

private:
    unsigned char unknown_00[16];
    std::vector<MetatypeInfo, GameAllocator<MetatypeInfo> > metatypes;
};

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class Player : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual LevelObject *getVehicle() const;

    static Player *s_player;
};

// The seats of a vehicle; the offsets are those of class Vehicle.
class VehicleSeats {
public:
    LevelObject *getDriver() const { return count > 0 ? const_cast<LevelObject *>(seats[0]) : 0; }

    unsigned char unknown_00[2000];
    int count;
    unsigned char unknown_7d4[8];
    const LevelObject **seats;
};

struct SpawnConstants {
    unsigned int color; // An SColor.
    bool followsSpeed; // Moves the circles ahead of a fast vehicle; name inferred.
    int unknown_08;
    int innerOffset; // Distance of the centres from the camera; names inferred.
    int unknown_10;
    int outerOffset;
    float innerRadiusSQ; // The radii before SpawnMgr::PostLoadAll takes their roots.
    float outerRadiusSQ;
};

// One circle around the player in which objects of one kind appear.
struct SpawnInfo {
    int unknown_00;
    int unknown_04;
    const SpawnConstants *constants;
    float innerRadius;
    float outerRadius;
    float innerRadiusSQ;
    float outerRadiusSQ;
    Vector3 innerCenter;
    Vector3 outerCenter;
};

extern SpawnInfo gSpawnInfos[];
extern SpawnConstants gSpawnCst[];

inline const SpawnInfo *getSpawnInfo(unsigned int type)
{
    switch (type) {
    default:
        return &gSpawnInfos[0];
    case 1:
        return &gSpawnInfos[1];
    case 2:
        return &gSpawnInfos[2];
    case 3:
        return &gSpawnInfos[3];
    case 4:
        return &gSpawnInfos[4];
    case 5:
        return &gSpawnInfos[5];
    }
}

// Retired objects of one metatype that can be used again.
struct MetatypeSpawns {
    int metatype;
    int unknown_04;
    std::vector<LevelObject *, GameAllocator<LevelObject *> > pool;
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > metatypes;
    const SpawnConstants *constants;
    int type;
    bool isParked; // Name inferred from the text that is searched for.
    int unknown_2c;
    bool hasVariants;
    int vehicleCount;
};

struct SpawnStats;

class SpawnMgr {
public:
    SpawnMgr();
    ~SpawnMgr();

    static SpawnMgr *Get();

    void Add(SpawnPoint *point);
    void Add(SpawnZone *zone);
    void Remove(LevelObject *object);
    void GetVisibleSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result);
    void GetAllSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result);
    bool IsForceRespawn();
    void SetChasedVehicle(Vehicle *vehicle);
    Vehicle *GetChasedVehicle();
    const Vector3 &GetInnerSpawnCenterCiv();
    const Vector3 &GetOuterSpawnCenterCiv();
    const Vector3 &GetInnerSpawnCenterCar();
    const Vector3 &GetOuterSpawnCenterCar();
    void IgnoreIgnoreSpawnRadius(float seconds);
    void EnableSpawns(bool enable);
    void Pause(bool pause);
    void Reserve(int cars, int people, int others);
    bool CanSpawnRandomEncounters() const;
    void UpdateGarbageCollector(int elapsed);
    void UpdateSpawnCenters(int elapsed);
    void CreateAllSpawnInstances();
    void ClearAllSpawnInstances();
    SpawnPoint *GetClosestSafehouseSpawnCar(const Vector3 &position);
    SpawnPoint *GetClosestSafehouseSpawnBoat(const Vector3 &position);
    SpawnPoint *GetClosestSafehouseSpawnAir(const Vector3 &position);
    SpawnPoint *GetClosestFreeSpawnPoint(const Vector3 &position, int type, int variant, bool removesActors) const;
    SpawnPoint *GetClosestSpawnPoint(const Vector3 &position, int type, int variant);
    void debugSpawnPoint(int type, int variant) const;
    void spawnAlliedZombiesFor(Character *owner);
    void spawnSingleAlliedZombieFor(Character *owner, const Vector3 &position, int unknown);
    void DbgDrawCircles();
    bool GetValidPosition(Vector3 &position, glitch::core::quaternion &rotation, const Vector3 &center,
                          SpawnType::Enum type, const LevelObject *object, bool unknown, bool canBeAnywhere);
    void Count(SpawnStats &stats);
    void PostLoadAll();
    void UpdateSpawnZones(int elapsed);
    void Update(int elapsed);
    void CheckDelayed();

    const std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &GetCopMetatypeArray(SpawnType::Enum type,
                                                                                            int level) const;

    LevelObject *takeFromPool(int metatype)
    {
        if (spawns[metatype].pool.empty())
            return 0;
        LevelObject *object = spawns[metatype].pool.back();
        spawns[metatype].pool.pop_back();
        return object;
    }
    bool canCreate(int metatype) const
    {
        return !GameObjectManager::sGom.isVehicle(metatype) || spawns[metatype].vehicleCount == 0;
    }
    void countVehicle(int metatype) { ++spawns[metatype].vehicleCount; }

    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > copCars[6];
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > cops[6];
    Vehicle *chasedVehicle;
    int unknown_94;
    int forceRespawnTimer; // Milliseconds.
    bool isSpawning;
    bool isPaused;
    MetatypeSpawns spawns[1024];
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zones;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > points;
    std::vector<LevelObject *, GameAllocator<LevelObject *> > unknown_e0b8;
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zonesInRange; // As of the last update.
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > visibleZones;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseCars;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseBoats;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseAircraft;
    bool drawsCircles;
    int wantedLevel; // The level whose metatypes are loaded.
    int unknown_e108;
    int unknown_e10c;
    int reservedCars;
    int reservedPeople;
    int reservedOthers;
    int unknown_e11c;
    bool canSpawnRandomEncounters;
    bool unknown_e121;
};

extern SpawnMgr gSpawnMgr;
extern std::vector<LevelObject *, GameAllocator<LevelObject *> > gToDelete;

namespace Structs {
struct SpawnPoint;
}
struct SpawnPointInfo;

class SpawnPoint : public LevelObject {
public:
    SpawnPoint(bool unknown);
    SpawnPoint(bool unknown1, bool unknown2);
    virtual __attribute__((used)) const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual __attribute__((used)) ~SpawnPoint() {}
    virtual void Release();
    virtual __attribute__((used)) Vector3 GetPosition() const { return position; }
    virtual __attribute__((used)) const glitch::core::quaternion &GetRotation() const { return rotation; }
    virtual __attribute__((used)) Vector3 GetFront() const { return rotation * Vector3(0.0f, -1.0f, 0.0f); }
    virtual __attribute__((used)) void SetPosition(const Vector3 &value) { position = value; }
    virtual void SetRotation(const Vector3 &degrees);
    virtual __attribute__((used)) void SetRotation(const glitch::core::quaternion &value) { rotation = value; }
    virtual void notifyInRange();
    virtual void notifyOutOfRange();

    static SpawnPoint *New(bool unknown);
    static SpawnPoint *NewAndLoad(const Structs::SpawnPoint &data, bool unknown);
    static SpawnPoint *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *spawn(int metatype);
    static void markSpawned(LevelObject *object) { view(object)->flags |= FLAG_SPAWNED; }
    LevelObject *spawnAtPlace(int metatype);
    int GetCopMetatype(const SpawnPointInfo &info, int level);
    LevelObject *SpawnCop(const SpawnPointInfo &info, int level);
    static LevelObject *getSpawnObject(Metatype::Enum metatype);
    static void releaseSpawnObject(LevelObject *object);
    void Load(const Structs::SpawnPoint &data);
    void setSpawnType(int type, int unknown);
    const SpawnConstants *getCst() const;
    int getGameObjectType() const;
    bool hasCloseNeighbors(const LevelObject *object) const;
    bool hasCloseNeighbors(const Vector3 &position, SpawnType::Enum type, const LevelObject *object) const;
    LevelObject *getCloseNeighbors(const Vector3 &position, SpawnType::Enum type, const LevelObject *object) const;
    const Vector3 &GetOuterSpawnCenter() const;
    float GetOuterRadiusSQSpawn() const;

    static const glf::Rtti sRtti;

private:
    friend class SpawnMgr;

    // Gives access to the protected members of any object.
    static SpawnPoint *view(LevelObject *object) { return static_cast<SpawnPoint *>(object); }
    static const SpawnPoint *view(const LevelObject *object) { return static_cast<const SpawnPoint *>(object); }
    static LevelObject *getNext(const LevelObject *object)
    {
        return reinterpret_cast<LevelObject *>(view(object)->unknown_14);
    }
    static const LevelObject *getDriver(const LevelObject *object);

    Vector3 position;
    glitch::core::quaternion rotation;
    int spawnType;
    int unknown_8c;
    const SpawnInfo *info;
    const SpawnConstants *constants;
};

// Partial layout.
class SpawnZone : public SpawnPoint {
public:
    unsigned char unknown_98[40];
    // The vector of the points of the zone.
    SpawnPointInfo *firstInfo;
    SpawnPointInfo *lastInfo;
    SpawnPointInfo *infoCapacity;
    unsigned int dayLimit; // The zone rests while more objects than this exist; names inferred.
    unsigned int nightLimit;
    unsigned char unknown_d4[16];
    bool unknown_e4;

    void PostLoad();
    void UpdateVisiblePoints();
    bool Spawn(SpawnType::Enum type, bool isCop);
    void debug();
};

class TriangleUID;

class PhysicAttributes {
public:
    void Init(const Vector3 &position, float height);
    static TriangleUID GetTriangleFromPos(const Vector3 &position, float &height);
    static Vector3 GetRandomDestination(unsigned short flags, TriangleUID &triangle, const Vector3 &position,
                                        float minimum, float maximum, bool unknown);
};

// The empty string that all strings share, under its mangled name because the
// member is private in LevelObject.h.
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
inline void clearName(GameString &name)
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

#endif
