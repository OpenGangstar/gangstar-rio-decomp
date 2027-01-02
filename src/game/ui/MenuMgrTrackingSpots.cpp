// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// MenuMgr::AssociateTrackingSpotAndScript, apart from the other MenuMgr functions because it needs the library classes.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
void *memcpy(void *destination, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
inline void *operator new(size_t, void *place) throw() { return place; }

// Unnamed in the retail symbol table: an atomic operation of the C++ library that
// returns the old value.
int exchangeAndAdd(volatile int *value, int amount);
// Also unnamed: report a string that would be too long and a null text.
void throwLengthError(const char *message) __attribute__((noreturn));
void throwLogicError(const char *message) __attribute__((noreturn));

template <class T> class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    template <class U> GameAllocator(const GameAllocator<U> &) throw() {}
    ~GameAllocator() throw() {}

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

template <class C> struct char_traits {
    static void assign(C &to, const C &from) { to = from; }
    static size_t length(const C *text) { return __builtin_strlen(text); }
    static C *copy(C *to, const C *from, size_t count)
    {
        return static_cast<C *>(__builtin_memcpy(to, from, count));
    }
};

struct input_iterator_tag {};
struct forward_iterator_tag : input_iterator_tag {};
struct random_access_iterator_tag : forward_iterator_tag {};
struct false_type {};

template <class Iterator>
inline ptrdiff_t distanceOf(Iterator first, Iterator last, random_access_iterator_tag)
{
    return last - first;
}

template <class Iterator>
inline ptrdiff_t distance(Iterator first, Iterator last)
{
    return distanceOf(first, last, random_access_iterator_tag());
}

// The functions and the calls between them follow libstdc++ 4.4.3: fewer layers number the temporaries in another way
// and change the order of the instructions before the loop.
template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep_base {
        size_t length;
        size_t capacity;
        int references;
    };

    struct _Rep : _Rep_base {
        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - sizeof(_Rep_base)) / sizeof(C) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        void setSharable() { this->references = 0; }
        void setLengthAndSharable(size_t count)
        {
            this->setSharable();
            this->length = count;
            Traits::assign(this->characters()[count], C());
        }
        C *characters() throw() { return reinterpret_cast<C *>(this + 1); }

        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator)
        {
            if (capacity > MAX_SIZE)
                throwLengthError("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeader = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            const size_t adjusted = size + mallocHeader;
            if (adjusted > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjusted % pageSize;
                capacity += extra / sizeof(C);
                if (capacity > MAX_SIZE)
                    capacity = MAX_SIZE;
                size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            }
            void *place = GameAllocator<char>(allocator).allocate(size);
            _Rep *rep = new (place) _Rep;
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->capacity + 1) * sizeof(C);
            GameAllocator<char>(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
    };

    // The library derives the pointer to the text from the allocator.
    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *data, const Allocator &allocator) : Allocator(allocator), data(data) {}
        C *data;
    };

public:
    static const size_t npos = static_cast<size_t>(-1);

    basic_string(const C *text, const Allocator &allocator = Allocator())
        : plus(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator), allocator)
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    Allocator get_allocator() const { return plus; }

private:
    C *_M_data() const { return plus.data; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }

    // The other string functions of the retail unit call this one too, so GCC expands it late: that gives the order of
    // the two branches.
    // Stand-in for callers elsewhere in the retail file: without used MenuMgr::AssociateTrackingSpotAndScript does not match.
    __attribute__((used)) static void _M_copy(C *to, const C *from, size_t count)
    {
        if (count == 1)
            Traits::assign(*to, *from);
        else
            Traits::copy(to, from, count);
    }
    static void _S_copy_chars(C *to, const C *first, const C *last) { _M_copy(to, first, last - first); }

    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator)
    {
        return _S_construct_aux(first, last, allocator, false_type());
    }
    template <class Iterator>
    static C *_S_construct_aux(Iterator first, Iterator last, const Allocator &allocator, false_type)
    {
        return _S_construct(first, last, allocator, random_access_iterator_tag());
    }
    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator, forward_iterator_tag)
    {
        if (first == last && allocator == Allocator())
            return _S_empty_rep().characters();
        if (isNullPointer(first) && first != last)
            throwLogicError("basic_string::_S_construct NULL not valid");
        const size_t length = static_cast<size_t>(distance(first, last));
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        _S_copy_chars(rep->characters(), first, last);
        rep->setLengthAndSharable(length);
        return rep->characters();
    }

    _Alloc_hider plus;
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
// The constructor has other callers in the retail unit, so its own copy stays and GCC expands it late.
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
