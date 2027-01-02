// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Positions and types of the map's tracking spots with one icon.
// Does not match yet: retail's 2740 bytes with the same calls and stack frame. Left are the place of three blocks (the copy of one
// character at 5a7b44, the release at 5a7bc8 and the error at 5a7c20), the order of two stack words, and the operands of
// one comparison in the search loop (5a73f8).
// The library strings release their text through _M_destroy(allocator), which retail calls with a second argument.
// "used" on GameString::find() is a stand-in for other callers in retail's unit: GCC then expands it after the branch
// estimates, which gives the place of the search loop. That it has other callers there is inferred.
// Round 10, six attempts: the first version (2692 bytes); the name as a variable of its own (2712); 8 forms of find() with a
// copy of the allocator in the destructor (to 2728); 12 flags and limits; _M_destroy() as a call (2740); 22 combinations of
// -fno-early-inlining, the limits, std::find() and the search loop (no better).
// Round 11, four attempts: the iterator of the second loop starts before the result is created, as the load at 5a722c shows
// (7 forms); the first loop in a member of MenuMgr, as in NativeStartMission, which gives retail's compares there (16 forms);
// 13 sets of string instances with and without "used" on find(); 16 forms of the two "continue" tests. The two words of the
// frame are no missing object: they hold the icon and the address of the list, which ours keeps in registers.
// Round 16, five attempts: a reference to the spot for the first tests, and the item in a variable of its own before
// getInstance(), give retail's registers in the first tests; the point as a named variable gives the order of the two
// map coordinates on the stack. Using the reference (or a pointer to the object) in the whole loop gives the frame of 228
// bytes, but retail reads the spot again after unlocked(). No change: the library's two layers of std::find(), 18 helpers
// that are expanded late, alone and combined. The merged file of the Native functions has the same differences here.
// Round 17, four attempts: compare() takes five arguments, as the two words stored at 5a7ae0 show; they are the 8 bytes that the
// frame lacked, so the remark of round 11 on the frame is wrong. The result of find("_CXM02") in a variable gives the
// test at 5a7a74. Both tests of the search loop in one condition put the table of globals in r7. An allocator without
// constructors and destructor puts the icon on the stack, but is not better together with that condition.
// Round 18, six attempts: std::find() as in SpawnMgrCheckDelayed.cpp, with the distance expanded late, and push_back() over
// _M_insert() with the position by value, give retail's code for both; the second "used" find() gives the order of three stack
// words, and two separate tests of the level and the item that of one more. About 20 forms of the search loop, 17 late string
// members and their pairs, and about 30 forms of the command loop and the outer tests do not move the blocks. The block at 5a7b44 stands
// between blocks of the command loop, so retail probably weighs that loop more than GCC does here; the cause is not known.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *first, const void *second, size_t size);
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
    static int compare(const C *first, const C *second, size_t count) { return __builtin_memcmp(first, second, count); }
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
    size_t size() const { return _M_rep()->length; }
    __attribute__((used)) size_t find(const C *searched, size_t position, size_t count) const
    {
        const size_t size = this->size();
        const C *text = _M_data();
        if (count == 0)
            return position <= size ? position : npos;
        if (count <= size) {
            for (; position <= size - count; ++position)
                if (text[position] == searched[0] && Traits::compare(text + position + 1, searched + 1, count - 1) == 0)
                    return position;
        }
        return npos;
    }
    // "used" stands in for the other callers in retail's unit, as above.
    __attribute__((used)) size_t find(const C *searched, size_t position = 0) const
    {
        return this->find(searched, position, Traits::length(searched));
    }

private:
    C *_M_data() const { return plus.data; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }

    // The other string functions of the retail unit call this one too, so GCC expands it late: that gives the order of
    // the two branches.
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
        if (__builtin_expect(isNullPointer(first) && first != last, 0))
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
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(this->start); }
    iterator end() { return iterator(this->finish); }
    void push_back(const T &value);
};

// The library's find() for random access iterators, four elements at a time.
template <class Iterator> inline int distanceOf(const Iterator &last, const Iterator &first)
{
    return last.base() - first.base();
}

template <class Iterator, class T>
Iterator findUnrolled(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    int trips = distanceOf(last, first) >> 2;
    for (; trips > 0; --trips) {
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
    switch (distanceOf(last, first)) {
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

template <class Iterator, class T> inline Iterator find(Iterator first, Iterator last, const T &value)
{
    return findUnrolled(first, last, value, random_access_iterator_tag());
}

struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;
};

template <class T> struct _List_node : _List_node_base {
    T data;
};

template <class T> struct _List_iterator {
    explicit _List_iterator(_List_node_base *node) : node(node) {}
    T &operator*() const { return static_cast<_List_node<T> *>(node)->data; }
    T *operator->() const { return &static_cast<_List_node<T> *>(node)->data; }
    _List_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const _List_iterator &other) const { return node == other.node; }
    bool operator!=(const _List_iterator &other) const { return node != other.node; }

    _List_node_base *node;
};

}

// Unnamed in the retail symbol table: the library's _List_node_base::hook().
void hookNode(std::_List_node_base *node, std::_List_node_base *position);

namespace std {

template <class T, class Allocator> class list {
public:
    typedef _List_iterator<T> iterator;

    list()
    {
        node.next = &node;
        node.previous = &node;
    }
    ~list()
    {
        _List_node<T> *current = static_cast<_List_node<T> *>(node.next);
        while (current != &node) {
            _List_node<T> *const old = current;
            current = static_cast<_List_node<T> *>(current->next);
            CustomFree(old, 0);
        }
    }
    iterator begin() { return iterator(node.next); }
    iterator end() { return iterator(&node); }
    bool empty() const { return node.next == &node; }
    void push_back(const T &value) { this->_M_insert(end(), value); }

protected:
    _List_node<T> *_M_create_node(const T &value)
    {
        _List_node<T> *const created = static_cast<_List_node<T> *>(CustomAlloc(sizeof(_List_node<T>)));
        ::new (static_cast<void *>(&created->data)) T(value);
        return created;
    }
    void _M_insert(iterator position, const T &value)
    {
        _List_node<T> *const created = _M_create_node(value);
        hookNode(created, position.node);
    }

private:
    _List_node_base node;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
// The constructor has other callers in the retail unit, so its own copy stays and GCC expands it late.
template GameString::basic_string(const char *, const GameAllocator<char> &);


// The string of the C++ library with its own allocator. Its functions have no names in the retail symbol table, so the
// names here are inferred.
class LibraryString {
    struct Allocator {
        Allocator() {}
        Allocator(const Allocator &) {}
        ~Allocator() {}
    };
    struct Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t empty[];
        void destroy(const Allocator &allocator) throw();
        void dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != reinterpret_cast<Rep *>(&empty), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    destroy(allocator);
        }
    };

public:
    static const size_t npos = static_cast<size_t>(-1);

    LibraryString(const char *text, const Allocator &allocator = Allocator());
    ~LibraryString() { rep()->dispose(this->get_allocator()); }
    Allocator get_allocator() const { return plus; }
    size_t find(const char *searched, size_t position = 0) const { return find(searched, position, __builtin_strlen(searched)); }
    size_t find(const char *searched, size_t position, size_t count) const;
    int compare(size_t position, size_t count, const LibraryString &other, size_t otherPosition, size_t otherCount) const;

private:
    // The library derives the pointer to the text from the allocator.
    struct Hider : Allocator {
        char *data;
    };
    Rep *rep() const { return reinterpret_cast<Rep *>(plus.data) - 1; }

    Hider plus;
};

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);

}

namespace gameswf {

class Player;
class ASValue;

// Partial layout of a 20-byte string that keeps short text inline.
class StringI {
public:
    StringI(const char *text);
    ~StringI()
    {
        if (isOnHeap())
            free_internal(value.heap.text, value.heap.capacity);
    }

private:
    bool isOnHeap() const { return value.local.length == -1; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    } value;
    int hash;
};

class RefCounted {
public:
    void addRef() const;
};

class ASObject : public RefCounted {
public:
    ASObject(Player *player);
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[56];
};

class ASArray : public ASObject {
public:
    ASArray(Player *player);
    void push(const ASValue &value);

private:
    unsigned char unknown_3c[36];
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(int from) : type(NUMBER), flags(0)
    {
        const double number = from;
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    ASValue(float from) : type(NUMBER), flags(0)
    {
        const double number = from;
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(ASObject *object_) : type(OBJECT), flags(0)
    {
        value.object = object_;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

}

void *operator new(size_t size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace glitch {
namespace core {

template <class T>
struct vector2d {
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    T X, Y;
};

template <class T>
struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};

}
}

struct MapIcons {
    // The names follow the members that the map receives.
    enum Enum {
        BADGE = 30,
        CAR_RENTAL = 31,
        RENTED_VEHICLE = 32,
        OBJECTIVE = 33,
        SNEAK_POINT = 34,
        RACE = 35,
        MAIN_MISSION = 36,
        REPAIR_SHOP = 37,
        TARGET = 38,
        WEAPON_SHOP = 40,
        SIDE_MISSION = 41,
        CLOTHING_SHOP = 43,
        SAFEHOUSE = 44,
        REPEAT_MISSION = 59
    };
};

class Map {
public:
    glitch::core::vector2d<int> getWorldPointInMapCoords(const glitch::core::vector2d<int> &point);
    static Map *s_map;
};

// Only the slots used below are known.
class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual glitch::core::vector3d<float> getPosition() const;

    unsigned char member_04[4];
    unsigned int flags;
    unsigned char member_0c[24];
    int member_24;
    unsigned char member_28[8];
    const char *name;
};

class Item : public LevelObject {
public:
    bool unlocked() const;
};

class Script;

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

class VarWait : public ScriptCommand {
public:
    int getVariableId() const;
};
}

enum { COMMAND_STORY_WAIT_CHECKPOINT = 207, COMMAND_VAR_WAIT = 261 };

class Script {
public:
    ScriptCommand *peekCommand(int index) const;
};

typedef std::vector<Script *, GameAllocator<Script *> > ScriptList;
// Other functions of the unit are taken to use this too, so GCC expands it late. This emits nothing.
extern template int std::distanceOf(const ScriptList::iterator &, const ScriptList::iterator &);

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void getAvailableRepeatableMissionScripts(ScriptList &scripts, bool unknown) const;
    static LevelObject *findObject(const GameString &name);
};

void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint) { return CustomAlloc(size, file, line, hint); }

class WantedLevelManager {
public:
    WantedLevelManager();
    static WantedLevelManager *getInstance()
    {
        if (!s_instance)
            s_instance = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager;
        return s_instance;
    }

    static WantedLevelManager *s_instance;

    int unknown_00;
    int level;
    unsigned char unknown_08[120];
};

// Partial layout.
struct TrackingSpot {
    LevelObject *object;
    int type;
    int unknown_08;
    Script *script;
};

typedef std::list<TrackingSpot *, GameAllocator<TrackingSpot *> > TrackingSpotList;

class MenuMgr {
public:
    static MenuMgr *getInstance();

    // Adds the spots that have this icon. Name inferred.
    void collectTrackingSpots(TrackingSpotList &found, int icon)
    {
        for (std::list<TrackingSpot, GameAllocator<TrackingSpot> >::iterator spot = trackingSpots.begin();
             spot != trackingSpots.end(); ++spot) {
            if (icon == spot->type)
                found.push_back(&*spot);
        }
    }

    unsigned char unknown_00[252];
    std::list<TrackingSpot, GameAllocator<TrackingSpot> > trackingSpots;
};

// Gives the map the position and the type of every spot with this icon.
gameswf::ASArray *GetTrackingData(MapIcons::Enum icon)
{
    TrackingSpotList spots;
    MenuMgr::getInstance()->collectTrackingSpots(spots, icon);
    TrackingSpotList::iterator spot = spots.begin();
    gameswf::ASArray *result = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(0);
    ScriptManager *manager = ScriptManager::getInstance();
    ScriptList scripts;
    ScriptList used;
    if (!spots.empty())
        manager->getAvailableRepeatableMissionScripts(scripts, false);
    for (; spot != spots.end(); ++spot) {
        const TrackingSpot &current = **spot;
        if (!(current.object->flags & 0x20) && current.type != MapIcons::REPAIR_SHOP
            && current.type != MapIcons::SAFEHOUSE && current.type != MapIcons::CAR_RENTAL
            && current.type != MapIcons::CLOTHING_SHOP && current.type != MapIcons::WEAPON_SHOP
            && current.type != MapIcons::BADGE && current.type != MapIcons::REPEAT_MISSION
            && !current.object->member_24)
            continue;
        if (icon == MapIcons::BADGE) {
            const Item *const item = static_cast<Item *>((*spot)->object);
            if (WantedLevelManager::getInstance()->level <= 0)
                continue;
            if (!item->unlocked())
                continue;
        } else if (icon == MapIcons::REPEAT_MISSION) {
            bool found = false;
            for (ScriptList::iterator script = scripts.begin(); script != scripts.end(); ++script) {
                if (std::find(used.begin(), used.end(), *script) != used.end())
                    continue;
                int index = 0;
                ScriptCommand *command;
                do {
                    command = (*script)->peekCommand(index++);
                    if (command->getType() == COMMAND_STORY_WAIT_CHECKPOINT) {
                        const LevelObject *const object = ScriptManager::findObject(
                            static_cast<ScriptCommands::StoryWaitCheckpoint *>(command)->getCheckpointName());
                        LibraryString spotName((*spot)->object->name);
                        LibraryString name(object->name);
                        const size_t spotMission = spotName.find("_CXM");
                        const size_t mission = name.find("_CXM");
                        if (spotMission != LibraryString::npos && mission != LibraryString::npos
                            && spotName.compare(spotMission, 6, name, mission, 6) == 0) {
                            used.push_back(*script);
                            found = true;
                        }
                    } else if (command->getType() == COMMAND_VAR_WAIT) {
                        const int variable = static_cast<ScriptCommands::VarWait *>(command)->getVariableId();
                        LibraryString spotName((*spot)->object->name);
                        const size_t mission = spotName.find("_CXM02");
                        if (mission != LibraryString::npos && variable == 3) {
                            used.push_back(*script);
                            found = true;
                        }
                    }
                } while (command->getType() == COMMAND_STORY_WAIT_CHECKPOINT || command->getType() == COMMAND_VAR_WAIT);
            }
            if (!found)
                continue;
        }
        if ((*spot)->object->flags & 0x40000) {
            GameString name((*spot)->object->name);
            if (name.find("Exit") != GameString::npos)
                continue;
        }
        gameswf::ASArray *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(0);
        const glitch::core::vector3d<float> position = (*spot)->object->getPosition();
        const glitch::core::vector2d<int> point(static_cast<int>(position.X), static_cast<int>(position.Y));
        const glitch::core::vector2d<int> mapPosition = Map::s_map->getWorldPointInMapCoords(point);
        entry->push(gameswf::ASValue(mapPosition.X));
        entry->push(gameswf::ASValue(mapPosition.Y));
        entry->push(gameswf::ASValue((*spot)->unknown_08));
        result->push(gameswf::ASValue(entry));
    }
    return result;
}
