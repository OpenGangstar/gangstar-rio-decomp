// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is a fitted flag: without it the function is larger than retail.
//
// SpawnMgr::Count, apart from SpawnMgr.cpp because it needs the queue of delayed spawns. The names
// of the members are inferred.

#include "SpawnMgr.h"

namespace std {

inline size_t __deque_buf_size(size_t size) { return size < 512 ? size_t(512 / size) : size_t(1); }

template <class T, class Reference, class Pointer> struct _Deque_iterator {
    typedef _Deque_iterator<T, T &, T *> iterator;
    typedef int difference_type;
    typedef T **_Map_pointer;

    static size_t _S_buffer_size() { return __deque_buf_size(sizeof(T)); }

    _Deque_iterator() : _M_cur(0), _M_first(0), _M_last(0), _M_node(0) {}
    _Deque_iterator(const iterator &other)
        : _M_cur(other._M_cur), _M_first(other._M_first), _M_last(other._M_last), _M_node(other._M_node)
    {
    }

    Reference operator*() const { return *_M_cur; }
    _Deque_iterator &operator--()
    {
        if (_M_cur == _M_first) {
            _M_set_node(_M_node - 1);
            _M_cur = _M_last;
        }
        --_M_cur;
        return *this;
    }
    _Deque_iterator &operator+=(difference_type count)
    {
        const difference_type offset = count + (_M_cur - _M_first);
        if (offset >= 0 && offset < difference_type(_S_buffer_size())) {
            _M_cur += count;
        } else {
            const difference_type nodeOffset = offset > 0 ? offset / difference_type(_S_buffer_size())
                                                          : -difference_type((-offset - 1) / _S_buffer_size()) - 1;
            _M_set_node(_M_node + nodeOffset);
            _M_cur = _M_first + (offset - nodeOffset * difference_type(_S_buffer_size()));
        }
        return *this;
    }
    _Deque_iterator operator-(difference_type count) const
    {
        _Deque_iterator result = *this;
        return result -= count;
    }
    _Deque_iterator &operator-=(difference_type count) { return *this += -count; }
    _Deque_iterator operator+(difference_type count) const
    {
        _Deque_iterator result = *this;
        return result += count;
    }
    void _M_set_node(_Map_pointer node)
    {
        _M_node = node;
        _M_first = *node;
        _M_last = _M_first + difference_type(_S_buffer_size());
    }

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    _Map_pointer _M_node;
};

template <class T, class Reference, class Pointer>
inline typename _Deque_iterator<T, Reference, Pointer>::difference_type
operator-(const _Deque_iterator<T, Reference, Pointer> &left, const _Deque_iterator<T, Reference, Pointer> &right)
{
    return typename _Deque_iterator<T, Reference, Pointer>::difference_type(
               _Deque_iterator<T, Reference, Pointer>::_S_buffer_size())
        * (left._M_node - right._M_node - 1)
        + (left._M_cur - left._M_first) + (right._M_last - right._M_cur);
}

template <class T, class Alloc> class deque {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;
    typedef typename iterator::difference_type difference_type;

    size_t size() const { return finish - start; }
    T &at(size_t index) { return (*this)[index]; }
    T &operator[](size_t index) { return *(start + difference_type(index)); }

private:
    T **map;
    size_t mapSize;
    iterator start;
    iterator finish;
};
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

// What the debugger shows about the spawned objects.
struct SpawnStats {
    int loadedPeople;
    int loadedCars;
    int people;
    int cars;
    int others;
    int ignored;
};

// A spawn that waits until its objects are loaded.
struct DelayedSpawn {
    SpawnZone *zone;
    int type;
    bool isPreloading;
};

extern std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> > gDelayedSpawns;
extern glf::Mutex gDelayedSpawnMutex;

// The part of the physics that tells how an object is simulated.
struct PhysicState {
    unsigned char unknown_00[248];
    int flags;
};

class Character : public Player {
public:
    static const glf::Rtti sRtti;

    int getPhysicFlags() const { return (*reinterpret_cast<PhysicState *const *>(reinterpret_cast<const char *>(this) + 36))->flags; }
};

class Vehicle : public LevelObject {
public:
    static const glf::Rtti sRtti;

    LevelObject *getDriver() const { return seatCount > 0 ? *seats : 0; }

private:
    // Partial layout. Names are inferred; the first seat is the driver's.
    unsigned char unknown_members[2000 - sizeof(LevelObject)];
    int seatCount;
    unsigned char unknown_7d4[8];
    LevelObject **seats;
};

// The object as a T, or null when its run-time type is not derived from T.
template <class T> inline T *castTo(LevelObject *object)
{
    T *const result = static_cast<T *>(object);
    bool isKind = false;
    for (const glf::Rtti *type = object->GetRtti(); type; type = type->parent) {
        if (type == &T::sRtti) {
            isKind = true;
            break;
        }
    }
    return isKind ? result : 0;
}

inline bool hasVariant(const MetatypeInfo &info)
{
    if (info.variants.empty())
        return false;
    return static_cast<int>(info.variants[0]) >= 0;
}

void SpawnMgr::Count(SpawnStats &stats)
{
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = SpawnPoint::getNext(object)) {
        if (SpawnPoint::view(object)->flags & 0x100000) {
            ++stats.ignored;
            continue;
        }
        {
            const bool isPreloaded = hasVariant(GameObjectManager::sGom.getMetatype(SpawnPoint::view(object)->metatype));
            Vector3 position = object->GetPosition();
            Vector3 playerPosition = Player::s_player->GetPosition();
            if (castTo<Character>(object)) {
                Character *character = castTo<Character>(object);
                const LevelObject *const vehicle = character->getVehicle();
                if (!vehicle || (character->getPhysicFlags() & 0x18) != 0x18) {
                    ++stats.people;
                    if (isPreloaded && !vehicle)
                        ++stats.loadedPeople;
                }
                continue;
            }
            if (castTo<Vehicle>(object)) {
                Vehicle *vehicle = castTo<Vehicle>(object);
                if (vehicle->getDriver()) {
                    ++stats.cars;
                    if (isPreloaded)
                        ++stats.loadedCars;
                } else {
                    ++stats.others;
                }
            }
        }
    }
    stats.people += reservedCars;
    stats.cars += reservedPeople;
    stats.others += reservedOthers;

    gDelayedSpawnMutex.Lock();
    for (int i = 0; i < gDelayedSpawns.size(); ++i) {
        const DelayedSpawn &spawn = gDelayedSpawns[i];
        if (spawn.zone) {
            const int type = spawn.zone->spawnType;
            if (type == 0) {
                ++stats.people;
                if (spawn.isPreloading)
                    ++stats.loadedPeople;
            } else if (type == 1) {
                ++stats.cars;
                ++stats.people;
                if (spawn.isPreloading)
                    ++stats.loadedCars;
            } else if (type == 5) {
                ++stats.people;
                if (spawn.isPreloading)
                    ++stats.loadedPeople;
            } else if (type == 2) {
                ++stats.others;
            }
        }
    }
    gDelayedSpawnMutex.Unlock();
}
