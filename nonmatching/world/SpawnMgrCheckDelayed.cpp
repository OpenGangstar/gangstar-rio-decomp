// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=1
// NONMATCHING: CheckDelayed: 2432 of 2420 bytes in this file. The text below MATCHES in the merged file
// nonmatching/world/SpawnMgrUnit.cpp; only the decisions of the inliner are still wrong here. The notes up to round 15
// describe an older text with 2428 bytes.
// The calls, conditions and stored values equal retail.
//
//   section                                        state
//   lock, test for a finished task                 same instructions
//   take over of the finished object               same order of blocks, PostLoad and gToDelete behind the function
//   search for a loaded metatype                   same shape, other stack slots and registers
//   erase and push_front                           same shape; the block that grows the deque has frequency 10,
//                                                  retail multiplies with "mul", so it has less than 10
//   count of streamed types, new task              same order of blocks, other registers
//   removal of the other objects                   ours moves the mask 2 in front of the loop and keeps the
//                                                  offset of sGom on the stack, retail has it in fp; std::find
//                                                  steps another pointer
//
// Round 8, 3 attempts: a sweep of 48 forms (the type as local, reference or global, a constructor of
// DelayedSpawn, the object as reference, the size test, the loop test) gives 2424 to 2504 bytes, none
// closer; explicit instances of six deque members and four sets of flags do not help either.
// Round 9, 8 attempts by hand:
// - std::find in a helper with a named result: 2436 bytes, not closer.
// - Two nested tests for the finished task instead of one "&&" chain: 2424 bytes. The chain made a block that
//   joins the results, which kept the frequency of PostLoad too high to move it behind the function.
// - gToDelete first, then the pool; pop_front first, then the new task: both as in retail.
// - The second condition: two tests and "||" inside 2440, three nested tests 2436, one chain 2424 bytes.
//   "!empty" outside and the rest inside puts IsAllStreamingDone where retail has it: 2424 bytes.
// - The plain new task first, then the count: 2448 bytes, and retail's order of blocks.
//
// Round 14, 6 attempts (about 180 forms). Table (retail's instructions, ours, same shape, exact):
//   +000 finished object 99, 99, 95, 82      +18c second test 11, 12, 11, 11     +1b8 removal loop 78, 80, 64, 44
//   +2f0 menu state      32, 34, 30, 23      +370 erase       98, 97, 89, 43     +4f8 new task     74, 74, 67, 42
//   +620 type count      36, 36, 35, 25      +6b0 copy        34, 34, 25, 6      +738 loop's rest  47, 42, 40, 20
//   +7f4 despawn         11, 10, 7, 4        +820 rest        85, 89, 58, 45
// - The unnamed functions at 0x51d900, 0x51d960 and 0x51e584 are GCC's own copies of pop_front, reset and
//   _M_reallocate_map for the constant object. pop_front and reset have no caller outside this function, so the
//   earlier "noinline" was wrong: it also forbids GCC 4.4 to make these copies. In the retail unit the calls stay
//   because the growth limit of the unit is reached.
// - DIAGNOSTIC ONLY, not for src/game: the two --param flags are FITTED to this small file. They stand for the size of the retail unit, which is above
//   large-unit-insns. Growth 1 or 2 gives retail's calls; 0 loses the copy of _M_reallocate_map, 3 inlines reset.
// - _M_reallocate_map needs its other callers, else GCC inlines it as a function called once.
// - First difference (+048): retail loads the finish first and into r1, ours the start first and the finish into r2.
// - Largest difference (+1b8): in retail the result of std::find shares the register of the first pointer, and the
//   masks of the 64-bit type flags are set inside the loop. Ours has a register for each, moves the mask 2 in front
//   of the loop and so has none left for the offset of sGom. Without effect: four forms of the use of find, two loops,
//   operator- and the comparisons of the iterator as free functions as in the library. "end() == find()" gives 2420
//   bytes, but by chance: its blocks stand further from retail's. -fno-early-inlining is far off.
//
// Round 15, a merged file of SpawnMgr and SpawnMetatype (44 functions in retail's order, over the library's own
// headers, with -fno-toplevel-reorder; 8 builds). Without the --param flags the file is too small for the growth limit:
// this function gets 3768 bytes. With large-unit-insns=0 as a diagnostic and a growth of 15, 20 or 22, GCC makes all
// five of retail's copies without the two functions below: pop_front, reset, _M_reallocate_map and both reserve
// functions of Grab. It also makes one of _M_reserve_map_at_front, which retail has not. Sizes at growth 20: 2456 bytes
// here, Grab 820 of 860, UpdateSpawnZones 2280 of 2308, GetValidPosition 1328 of 1340, Update 1780 of 1716.
//
// Round 16, merged file: what made it match, in this order.
// - DelayedSpawn has no constructor. With one it is no POD, and GCC copies it without its tail padding.
// - __deque_buf_size is called with one more size in the unit, else GCC makes a copy of it for 12 and expands it.
// - Growth 28 to 32: _M_reserve_map_at_front is expanded, 2424 bytes.
// - "iterator spawn; for (spawn = begin(); ...)" instead of an initialized iterator: 14 of 605 words left. This gave the
//   early load of the finish, and with it the registers of the whole function, the masks in the removal loop included.
// - Two nested "if" for the finished task: the block of PostLoad moves behind the others. Match.
//
// SpawnMgr::CheckDelayed, apart from SpawnMgr.cpp because it expands the library's deque in line.
// The deque follows libstdc++ 4.4.3. The names of the members are inferred.

#include "../../src/game/world/SpawnMgr.h"

namespace std {

size_t __deque_buf_size(size_t size);
void __throw_length_error(const char *message);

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
    _Deque_iterator operator+(difference_type count) const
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

template <class T> T **copyNodes(T **first, T **last, T **result);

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
    void pop_front()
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

    iterator _M_reserve_elements_at_front(size_t count)
    {
        const size_t vacancies = _M_impl._M_start._M_cur - _M_impl._M_start._M_first;
        if (count > vacancies)
            _M_new_elements_at_front(count - vacancies);
        return _M_impl._M_start - difference_type(count);
    }
    iterator _M_reserve_elements_at_back(size_t count)
    {
        const size_t vacancies = (_M_impl._M_finish._M_last - _M_impl._M_finish._M_cur) - 1;
        if (count > vacancies)
            _M_new_elements_at_back(count - vacancies);
        return _M_impl._M_finish + difference_type(count);
    }

private:
    void _M_new_elements_at_front(size_t count)
    {
        if (size_t(0x15555555) - size() < count)
            __throw_length_error("deque::_M_new_elements_at_front");
        const size_t nodes = (count + __deque_buf_size(sizeof(T)) - 1) / __deque_buf_size(sizeof(T));
        _M_reserve_map_at_front(nodes);
        for (size_t i = 1; i <= nodes; ++i)
            *(_M_impl._M_start._M_node - i) = this->_M_allocate_node();
    }
    void _M_new_elements_at_back(size_t count)
    {
        if (size_t(0x15555555) - size() < count)
            __throw_length_error("deque::_M_new_elements_at_back");
        const size_t nodes = (count + __deque_buf_size(sizeof(T)) - 1) / __deque_buf_size(sizeof(T));
        if (nodes + 1 > _M_impl._M_map_size - (_M_impl._M_finish._M_node - _M_impl._M_map))
            _M_reallocate_map(nodes, false);
        for (size_t i = 1; i <= nodes; ++i)
            *(_M_impl._M_finish._M_node + i) = this->_M_allocate_node();
    }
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
    void _M_reallocate_map(size_t nodesToAdd, bool atFront)
    {
        const size_t oldNodes = _M_impl._M_finish._M_node - _M_impl._M_start._M_node + 1;
        const size_t newNodes = oldNodes + nodesToAdd;
        T **start;
        if (_M_impl._M_map_size > 2 * newNodes) {
            start = _M_impl._M_map + (_M_impl._M_map_size - newNodes) / 2 + (atFront ? nodesToAdd : 0);
            if (start < _M_impl._M_start._M_node)
                copyNodes(_M_impl._M_start._M_node, _M_impl._M_finish._M_node + 1, start);
            else {
                const size_t size = (_M_impl._M_finish._M_node + 1 - _M_impl._M_start._M_node) * sizeof(T *);
                memmove(reinterpret_cast<char *>(start + oldNodes) - size, _M_impl._M_start._M_node, size);
            }
        } else {
            const size_t size = _M_impl._M_map_size + (_M_impl._M_map_size < nodesToAdd ? nodesToAdd : _M_impl._M_map_size) + 2;
            T **const map = static_cast<T **>(CustomAlloc(size * sizeof(T *)));
            start = map + (size - newNodes) / 2 + (atFront ? nodesToAdd : 0);
            copyNodes(_M_impl._M_start._M_node, _M_impl._M_finish._M_node + 1, start);
            CustomFree(_M_impl._M_map, 0);
            _M_impl._M_map = map;
            _M_impl._M_map_size = size;
        }
        _M_impl._M_start._M_set_node(start);
        _M_impl._M_finish._M_set_node(start + oldNodes - 1);
    }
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
    void reset(T *other)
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


// DIAGNOSTIC ONLY, not for src/game. The next two functions stand for SpawnMetatype::Grab, whose insertions call these two members of the same list in retail (0x51e228 and
// 0x51e3a0). They are not functions of the game.
typedef std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> > DelayedSpawnList;

void reserveDelayedSpawnsAtFront(size_t count, DelayedSpawnList::iterator &position)
{
    position = gDelayedSpawns._M_reserve_elements_at_front(count);
}

void reserveDelayedSpawnsAtBack(size_t count, DelayedSpawnList::iterator &position)
{
    position = gDelayedSpawns._M_reserve_elements_at_back(count);
}

void SpawnMgr::CheckDelayed()
{
    gDelayedSpawnMutex.Lock();
    if (gDelayedSpawnTask.get()) {
        if (gDelayedSpawnTask.get()->isFinished) {
            if (gDelayedSpawns.size()) {
                LevelObject *object = gDelayedSpawnResult;
                World::sWorld.GetObjectRoot()->addChild(SpawnPoint::view(object)->sceneNode.get());
                if (SpawnPoint::view(object)->metatypeInfo->isVehicle)
                    static_cast<StreamedVehicle *>(object)->PostLoad(true);
                const int type = gCurrentDelayedSpawn.type;
                if (gSpawnMgr.spawns[type].type == 10)
                    glf::Console::Println("");
                gDelayedSpawnResult = 0;
                if (!gSpawnMgr.spawns[type].unknown_2c) {
                    gToDelete.push_back(object);
                } else {
                    gSpawnMgr.spawns[type].pool.push_back(object);
                    ++gSpawnMgr.spawns[type].vehicleCount;
                }
                gDelayedSpawns.pop_front();
                gDelayedSpawnTask.reset(0);
            }
        }
    }

    if (!gDelayedSpawns.empty()) {
        if (!gDelayedSpawnTask.get() && (unknown_e121 || GS3DStuff::IsAllStreamingDone())) {
            std::deque<DelayedSpawn, GameAllocator<DelayedSpawn> >::iterator spawn;
            for (spawn = gDelayedSpawns.begin(); spawn != gDelayedSpawns.end(); ++spawn) {
                if (isLoaded(GameObjectManager::sGom.getMetatype((*spawn).type))) {
                    const DelayedSpawn moved = *spawn;
                    gDelayedSpawns.erase(spawn);
                    gDelayedSpawns.push_front(moved);
                    break;
                }
            }
            DelayedSpawn &next = gDelayedSpawns.front();
            const MetatypeInfo &info = GameObjectManager::sGom.getMetatype(next.type);
            if (!info.isVehicle || isLoaded(info)) {
                gCurrentDelayedSpawn = next;
                gDelayedSpawnTask.reset(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 742, 1) DelayedSpawnTask);
                gDelayedSpawnTask.get()->start();
            } else {
                int streamedTypes = 0;
                for (int i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i) {
                    if (GameObjectManager::sGom.getMetatype(spawns[i].metatype).isVehicle && spawns[i].vehicleCount > 0)
                        ++streamedTypes;
                }
                if (streamedTypes > gPhonePerf->maxStreamedTypes) {
                    gDelayedSpawns.pop_front();
                } else {
                    gCurrentDelayedSpawn = next;
                    gDelayedSpawnTask.reset(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 735, 1) DelayedSpawnTask);
                    gDelayedSpawnTask.get()->start();
                }
            }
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
