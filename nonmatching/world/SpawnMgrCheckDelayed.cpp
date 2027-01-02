// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: CheckDelayed: 2432 of 2420 bytes, first difference at +0x8 (registers).
// The calls, conditions and stored values equal retail. Open: retail puts the call of PostLoad
// behind the function, keeps gSpawnMgr in fp, and holds the position of std::find in the register
// of the loop pointer; the copies of the deque iterators have other stack slots.
//
//   section                                        state
//   lock, test for a finished task                 same shape, other registers
//   take over of the finished object               different: retail has PostLoad and gToDelete behind the function
//   search for a loaded metatype                   same shape, other stack slots
//   erase and push_front                           same shape, other stack slots
//   count of streamed types, new task              same shape, other block order
//   removal of the other objects                   same shape, other registers
//
// Round 8, 3 attempts: a sweep of 48 forms (the type as local, reference or global, a constructor of
// DelayedSpawn, the object as reference, the size test, the loop test) gives 2424 to 2504 bytes, none
// closer; explicit instances of six deque members and four sets of flags do not help either.
//
// "noinline" stands for the other callers of pop_front and reset in the retail unit.
//
// SpawnMgr::CheckDelayed, apart from SpawnMgr.cpp because it expands the library's deque in line.
// The deque follows libstdc++ 4.4.3. The names of the members are inferred.

#include "../../src/game/world/SpawnMgr.h"

namespace std {

size_t __deque_buf_size(size_t size);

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
    _Deque_iterator &operator+=(difference_type count);
    _Deque_iterator &operator++()
    {
        ++_M_cur;
        if (_M_cur == _M_last) {
            _M_set_node(_M_node + 1);
            _M_cur = _M_first;
        }
        return *this;
    }
    _Deque_iterator operator-(difference_type count) const
    {
        _Deque_iterator result = *this;
        return result -= count;
    }
    _Deque_iterator &operator-=(difference_type count) { return *this += -count; }
    // Kept with "used", for the other callers in the retail unit.
    __attribute__((used)) _Deque_iterator operator+(difference_type count) const
    {
        _Deque_iterator result = *this;
        return result += count;
    }
    void _M_set_node(_Map_pointer node);

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    _Map_pointer _M_node;
};

template <class T, class Reference, class Pointer>
typename _Deque_iterator<T, Reference, Pointer>::difference_type
operator-(const _Deque_iterator<T, Reference, Pointer> &left, const _Deque_iterator<T, Reference, Pointer> &right);

template <class T, class Reference, class Pointer>
inline bool operator==(const _Deque_iterator<T, Reference, Pointer> &left,
                       const _Deque_iterator<T, Reference, Pointer> &right)
{
    return left._M_cur == right._M_cur;
}

template <class T, class Reference, class Pointer>
inline bool operator!=(const _Deque_iterator<T, Reference, Pointer> &left,
                       const _Deque_iterator<T, Reference, Pointer> &right)
{
    return !(left == right);
}

template <class T, class Alloc> class _Deque_base {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;

protected:
    struct _Deque_impl : Alloc {
        T **_M_map;
        size_t _M_map_size;
        iterator _M_start;
        iterator _M_finish;
    };

    T *_M_allocate_node() { return static_cast<T *>(CustomAlloc(__deque_buf_size(sizeof(T)) * sizeof(T))); }
    void _M_deallocate_node(T *node) { deallocate(node, __deque_buf_size(sizeof(T))); }
    static void deallocate(void *memory, size_t) { CustomFree(memory, 0); }
    _Deque_impl _M_impl;
};

template <class T, class Alloc> class deque : protected _Deque_base<T, Alloc> {
    typedef _Deque_base<T, Alloc> _Base;
    using _Base::_M_impl;

public:
    typedef typename _Base::iterator iterator;
    typedef typename iterator::difference_type difference_type;

    iterator begin() { return _M_impl._M_start; }
    iterator end() { return _M_impl._M_finish; }
    size_t size() const { return _M_impl._M_finish - _M_impl._M_start; }
    bool empty() const { return _M_impl._M_finish == _M_impl._M_start; }
    T &front() { return *begin(); }
    void push_front(const T &value)
    {
        if (_M_impl._M_start._M_cur != _M_impl._M_start._M_first) {
            new (static_cast<void *>(_M_impl._M_start._M_cur - 1)) T(value);
            --_M_impl._M_start._M_cur;
        } else {
            _M_push_front_aux(value);
        }
    }
    __attribute__((noinline)) void pop_front()
    {
        if (_M_impl._M_start._M_cur != _M_impl._M_start._M_last - 1)
            ++_M_impl._M_start._M_cur;
        else
            _M_pop_front_aux();
    }
    void pop_back()
    {
        if (_M_impl._M_finish._M_cur != _M_impl._M_finish._M_first)
            --_M_impl._M_finish._M_cur;
        else
            _M_pop_back_aux();
    }
    iterator erase(iterator position)
    {
        iterator next = position;
        ++next;
        const difference_type index = position - begin();
        if (index < size() >> 1) {
            if (position != begin())
                copy_backward(begin(), position, next);
            pop_front();
        } else {
            if (next != end())
                copy(next, end(), position);
            pop_back();
        }
        return begin() + index;
    }

private:
    void _M_push_front_aux(const T &value)
    {
        const T copied = value;
        _M_reserve_map_at_front();
        *(_M_impl._M_start._M_node - 1) = this->_M_allocate_node();
        _M_impl._M_start._M_set_node(_M_impl._M_start._M_node - 1);
        _M_impl._M_start._M_cur = _M_impl._M_start._M_last - 1;
        new (static_cast<void *>(_M_impl._M_start._M_cur)) T(copied);
    }
    void _M_pop_front_aux()
    {
        this->_M_deallocate_node(_M_impl._M_start._M_first);
        _M_impl._M_start._M_set_node(_M_impl._M_start._M_node + 1);
        _M_impl._M_start._M_cur = _M_impl._M_start._M_first;
    }
    void _M_pop_back_aux()
    {
        this->_M_deallocate_node(_M_impl._M_finish._M_first);
        _M_impl._M_finish._M_set_node(_M_impl._M_finish._M_node - 1);
        _M_impl._M_finish._M_cur = _M_impl._M_finish._M_last - 1;
    }
    void _M_reallocate_map(size_t nodesToAdd, bool atFront);
    void _M_reserve_map_at_front(size_t nodesToAdd = 1)
    {
        if (nodesToAdd > size_t(_M_impl._M_start._M_node - _M_impl._M_map))
            _M_reallocate_map(nodesToAdd, true);
    }
};

template <class T>
_Deque_iterator<T, T &, T *> copy(_Deque_iterator<T, T &, T *> first, _Deque_iterator<T, T &, T *> last,
                                  _Deque_iterator<T, T &, T *> result);
template <class T>
_Deque_iterator<T, T &, T *> copy_backward(_Deque_iterator<T, T &, T *> first, _Deque_iterator<T, T &, T *> last,
                                           _Deque_iterator<T, T &, T *> result);
}

// Both stay out of line in retail.
namespace boost {
template <> intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(glitch::scene::ISceneNode *pointer);
template <> intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};

class Console {
public:
    static void Println(const char *format, ...);
};
}

// A spawn that waits until its objects are loaded.
struct DelayedSpawn {
    SpawnZone *zone;
    int type;
    bool isPreloading;
};

// The thread that creates the object of gCurrentDelayedSpawn.
class DelayedSpawnTask {
public:
    DelayedSpawnTask();
    virtual ~DelayedSpawnTask();
    virtual void start();

    unsigned char unknown_04[49];
    bool isFinished;
};

template <class T> class ScopedPointer {
public:
    __attribute__((noinline)) void reset(T *other)
    {
        if (pointer != other) {
            delete pointer;
            pointer = other;
        }
    }
    T *get() const { return pointer; }

    T *pointer;
};

extern std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> > gDelayedSpawns;
extern glf::Mutex gDelayedSpawnMutex;
extern ScopedPointer<DelayedSpawnTask> gDelayedSpawnTask;
extern DelayedSpawn gCurrentDelayedSpawn;
extern LevelObject *gDelayedSpawnResult;

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

struct PhonePerf {
    unsigned char unknown_00[156];
    int maxStreamedTypes;
};

extern PhonePerf *gPhonePerf;

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
};

class GameState {
public:
    virtual ~GameState();
    virtual const glf::Rtti *GetRtti() const;
};

class GSInGameMenu : public GameState {
public:
    static const glf::Rtti sRtti;

    unsigned char unknown_04[124];
    bool areSpawnsReady;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    GameState *getCurrentState() const { return states.size() ? states.back() : 0; }

    struct States {
        size_t size() const { return finish - start; }
        GameState *back() const { return finish[-1]; }

        GameState **start;
        GameState **finish;
    };

    unsigned char unknown_00[16];
    States states;
};

template <class T, class U> inline T *castTo(U *object)
{
    if (object) {
        const glf::Rtti *type = object->GetRtti();
        while (type) {
            if (type == &T::sRtti)
                return static_cast<T *>(object);
            type = type->parent;
        }
    }
    return 0;
}

inline bool isLoaded(const MetatypeInfo &info)
{
    return !info.variants.empty() && info.variants[0] >= 0;
}

class StreamedVehicle : public Player {
public:
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual void unknown_164();
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void unknown_178();
    virtual void unknown_17c();
    virtual void unknown_180();
    virtual void unknown_184();
    virtual void unknown_188();
    virtual void unknown_18c();
    virtual void unknown_190();
    virtual void unknown_194();
    virtual void unknown_198();
    virtual void unknown_19c();
    virtual void PostLoad(bool isStreamed); // Slot 0x1a0.
};


void SpawnMgr::CheckDelayed()
{
    gDelayedSpawnMutex.Lock();
    if (gDelayedSpawnTask.get() && gDelayedSpawnTask.get()->isFinished && gDelayedSpawns.size()) {
        LevelObject *object = gDelayedSpawnResult;
        World::sWorld.GetObjectRoot()->addChild(SpawnPoint::view(object)->sceneNode.get());
        if (SpawnPoint::view(object)->metatypeInfo->isVehicle)
            static_cast<StreamedVehicle *>(object)->PostLoad(true);
        const int type = gCurrentDelayedSpawn.type;
        if (gSpawnMgr.spawns[type].type == 10)
            glf::Console::Println("");
        gDelayedSpawnResult = 0;
        if (gSpawnMgr.spawns[type].unknown_2c) {
            gSpawnMgr.spawns[type].pool.push_back(object);
            ++gSpawnMgr.spawns[type].vehicleCount;
        } else {
            gToDelete.push_back(object);
        }
        gDelayedSpawns.pop_front();
        gDelayedSpawnTask.reset(0);
    }

    if (!gDelayedSpawns.empty() && !gDelayedSpawnTask.get() && (unknown_e121 || GS3DStuff::IsAllStreamingDone())) {
        for (std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> >::iterator spawn = gDelayedSpawns.begin();
             spawn != gDelayedSpawns.end(); ++spawn) {
            if (isLoaded(GameObjectManager::sGom.getMetatype((*spawn).type))) {
                const DelayedSpawn moved = *spawn;
                gDelayedSpawns.erase(spawn);
                gDelayedSpawns.push_front(moved);
                break;
            }
        }
        DelayedSpawn &next = gDelayedSpawns.front();
        const MetatypeInfo &info = GameObjectManager::sGom.getMetatype(next.type);
        if (info.isVehicle && !isLoaded(info)) {
            int streamedTypes = 0;
            for (int i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i) {
                if (GameObjectManager::sGom.getMetatype(spawns[i].metatype).isVehicle && spawns[i].vehicleCount > 0)
                    ++streamedTypes;
            }
            if (streamedTypes <= gPhonePerf->maxStreamedTypes) {
                gCurrentDelayedSpawn = next;
                gDelayedSpawnTask.reset(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 735, 1) DelayedSpawnTask);
                gDelayedSpawnTask.get()->start();
            } else {
                gDelayedSpawns.pop_front();
            }
        } else {
            gCurrentDelayedSpawn = next;
            gDelayedSpawnTask.reset(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 742, 1) DelayedSpawnTask);
            gDelayedSpawnTask.get()->start();
        }
    }

    if (unknown_e121 && !gDelayedSpawns.size() && !gDelayedSpawnTask.get()) {
        unknown_e121 = false;
        LevelObject *object = GameObjectManager::sGom.GetFirst(0);
        while (object) {
            LevelObject *const next = SpawnPoint::getNext(object);
            const MetatypeInfo *const info = SpawnPoint::view(object)->metatypeInfo;
            if ((info->isVehicle || (info->typeFlags & 2)
                 || (!(info->typeFlags & 0x200000) && SpawnPoint::view(object)->metatype != 247))) {
                const std::vector<LevelObject *, GameAllocator<LevelObject *> >::iterator position =
                    std::find(gToDelete.begin(), gToDelete.end(), object);
                if (position == gToDelete.end())
                    GameObjectManager::sGom.despawn(object);
            }
            object = next;
        }
        castTo<GSInGameMenu>(StateMachine::getInstance()->getCurrentState())->areSpawnsReady = true;
    }
    gDelayedSpawnMutex.Unlock();
}
