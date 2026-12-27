// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// AssociateTrackingSpotAndScript: 784 bytes as in retail; 13 instructions differ, all in the block before the loop.
// Retail computes the address of the list first and the address of the temporary name last, and uses r2 for the first;
// here the order is reversed. Everything after that block agrees. Proved: the explicit instance of the string constructor
// (it replaces -fno-early-inlining), the null test of _S_construct in a helper of its own without a hint, and the end of
// the text computed in each branch of the conditional. Tried without effect: other loops over the list and the scripts,
// named temporaries, the order of the locals, -O2.
// Round 10 (three attempts, 33 forms): the first scheduling pass decides it. It issues two instructions per cycle and
// takes ties in their original order. Here the hoisted address of the temporary name is the second hoisted value and fills
// the free slot of the cycle in which "finish" is loaded, before the load of the list; it then takes r2, and the reload of the list
// address gets r1. In retail another hoisted value (a constant without a register of its own later) must stand before
// the address. Tried: "used" on the iterator constructor, end(), both operator!= and the destructor of the vector; iterators
// without a constructor and a named end of the list (both copy the loop header, 796 to 820 bytes); the place of
// "changed" and "index", other loops over the commands, references instead of iterators and pointers.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
void *memcpy(void *destination, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
inline void *operator new(size_t, void *place) throw() { return place; }

// Unnamed in the retail symbol table: atomic operations of the C++ library. The
// first returns the old value.
int exchangeAndAdd(volatile int *value, int amount);
void atomicAdd(volatile int *value, int amount);
// Also unnamed: reports a string that would be too long.
void throwLengthError(const char *message) __attribute__((noreturn));

template <class T> class GameAllocator {
public:
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace __gnu_cxx {

template <class Iterator, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <class Iterator, class Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

}

// The parts of the libstdc++ string and vector that are used here.
namespace std {

template <class T>
inline bool isNullPointer(T *pointer)
{
    return pointer == 0;
}

template <class C> struct char_traits;

template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator)
        {
            const size_t maximum = 0x3ffffffc;
            if (capacity > maximum)
                throwLengthError("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeader = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = capacity + 1 + sizeof(_Rep);
            const size_t adjusted = size + mallocHeader;
            if (adjusted > pageSize && capacity > oldCapacity) {
                capacity += pageSize - adjusted % pageSize;
                if (capacity > maximum)
                    capacity = maximum;
                size = capacity + 1 + sizeof(_Rep);
            }
            _Rep *rep = new (GameAllocator<char>(allocator).allocate(size)) _Rep;
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }

        C *characters() { return reinterpret_cast<C *>(this + 1); }
        void setSharable() { references = 0; }
        void setLength(size_t count)
        {
            setSharable();
            length = count;
            characters()[count] = C();
        }
        C *share()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&references, 1);
            return characters();
        }
        C *_M_clone(const Allocator &allocator, size_t extra);
        C *_M_grab(const Allocator &allocator, const Allocator &)
        {
            return references >= 0 ? share() : _M_clone(allocator, 0);
        }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    Allocator(allocator).deallocate(reinterpret_cast<C *>(this), 0);
            }
        }
    };

public:
    basic_string(const C *text, const Allocator &allocator = Allocator())
        : data(_S_construct(text, text ? text + __builtin_strlen(text) : text + size_t(-1), allocator))
    {
    }
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    const C *c_str() const { return data; }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    static void copy(C *to, const C *from, size_t count)
    {
        if (count != 1)
            memcpy(to, from, count);
        else
            *to = *from;
    }

    static C *_S_construct(const C *first, const C *last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return _Rep::_S_empty_rep().characters();
        if (isNullPointer(first) && first != last)
            throwLengthError("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, 0, allocator);
        copy(rep->characters(), first, length);
        rep->setLength(length);
        return rep->characters();
    }

    C *data;
};

template <class T, class Allocator> struct _Vector_base {
    _Vector_base() : start(0), finish(0), end_of_storage(0) {}
    ~_Vector_base()
    {
        if (start)
            Allocator().deallocate(start, 0);
    }

    T *start;
    T *finish;
    T *end_of_storage;
};

template <class T, class Allocator> class vector : private _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::start;
    using Base::finish;
    using Base::end_of_storage;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    ~vector() { destroy(start, finish); }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    void push_back(const T &value)
    {
        if (finish != end_of_storage) {
            ::new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    static void destroy(T *item, T *last)
    {
        for (; item != last; ++item)
            item->~T();
    }
    void _M_insert_aux(iterator position, const T &value);
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
template GameString::basic_string(const char *, const GameAllocator<char> &);

class Script;
class LevelObject;

class ScriptCommand {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual int getType() const; // Name inferred.
};

namespace ScriptCommands {
class StoryWaitCheckpoint : public ScriptCommand {
public:
    const char *getCheckpointName() const;
};
}

enum { COMMAND_STORY_WAIT_CHECKPOINT = 207, COMMAND_261 = 261 };

class Script {
public:
    ScriptCommand *peekCommand(int index) const;
    int getMissionID() const;
};

typedef std::vector<Script *, GameAllocator<Script *> > ScriptList;

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void getAvailableMissionScripts(ScriptList &scripts, bool unknown) const;
    static LevelObject *findObject(const GameString &name);
};

class MissionInfo {
public:
    unsigned char unknown_00[28];
    int category;
};

class Mission {
public:
    const MissionInfo *mission(int id) const;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *missions;
};

enum SpotType { SPOT_SECONDARY_MISSION = 35, SPOT_MISSION = 36, SPOT_SIDE_MISSION = 41 }; // Names inferred.

struct TrackingSpot {
    LevelObject *object;
    int type;
    int unknown_10;
    Script *script;
};

struct ListNodeBase {
    ListNodeBase *next;
    ListNodeBase *previous;
};

// The parts of the libstdc++ list that are used here.
template <class T> struct ListNode : ListNodeBase {
    T value;
};

template <class T> struct ListIterator {
    explicit ListIterator(ListNodeBase *node) : node(node) {}
    T &operator*() const { return static_cast<ListNode<T> *>(node)->value; }
    T *operator->() const { return &static_cast<ListNode<T> *>(node)->value; }
    ListIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    ListIterator operator++(int)
    {
        ListIterator old = *this;
        node = node->next;
        return old;
    }
    bool operator==(const ListIterator &other) const { return node == other.node; }
    bool operator!=(const ListIterator &other) const { return node != other.node; }

    ListNodeBase *node;
};

template <class T> class List {
public:
    typedef ListIterator<T> iterator;

    iterator begin() { return iterator(node.next); }
    iterator end() { return iterator(&node); }

private:
    ListNodeBase node;
};

class MenuMgr {
public:
    bool AssociateTrackingSpotAndScript();

private:
    unsigned char unknown_00[252];
    List<TrackingSpot> trackingSpots;
};

// Finds the script that waits at each mission spot on the map, and sets the kind of the spot from the mission.
bool MenuMgr::AssociateTrackingSpotAndScript()
{
    ScriptManager *manager = ScriptManager::getInstance();
    ScriptList scripts;
    manager->getAvailableMissionScripts(scripts, false);
    bool changed = false;
    for (List<TrackingSpot>::iterator spot = trackingSpots.begin(); spot != trackingSpots.end(); spot++) {
        if (spot->type != SPOT_MISSION && spot->type != SPOT_SIDE_MISSION && spot->type != SPOT_SECONDARY_MISSION)
            continue;
        {
            for (ScriptList::iterator script = scripts.begin(); script != scripts.end(); ++script) {
                int index = 0;
                ScriptCommand *command;
                do {
                    command = (*script)->peekCommand(index++);
                    if (command->getType() == COMMAND_STORY_WAIT_CHECKPOINT) {
                        const char *name = static_cast<ScriptCommands::StoryWaitCheckpoint *>(command)->getCheckpointName();
                        LevelObject *const object = ScriptManager::findObject(name);
                        if (object == spot->object) {
                            spot->script = *script;
                            const MissionInfo *mission =
                                StoryManager::getInstance()->missions->mission((*script)->getMissionID());
                            if (mission->category == 0)
                                spot->type = SPOT_MISSION;
                            if (mission->category == 1)
                                spot->type = SPOT_SIDE_MISSION;
                            if (mission->category == 2)
                                spot->type = SPOT_SECONDARY_MISSION;
                            changed = true;
                        }
                    }
                } while (command->getType() == COMMAND_STORY_WAIT_CHECKPOINT || command->getType() == COMMAND_261);
            }
        }
    }
    return changed;
}
