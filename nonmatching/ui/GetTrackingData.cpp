// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 2724 bytes against 2740, with the same helper calls and mostly the same stack slots.
// Sections (retail address: state):
//   5a71d0-5a72ac  list of the places, setup      retail keeps the icon and the address of the list on the stack from
//                                                 the start (first difference at +0xc)
//   5a72b0-5a7320  tests of the icon              order exact, other registers
//   5a7328-5a7434, 5a74cc-5a74f4  "Exit" test     order exact with the two copies of the release, other registers
//   5a7438-5a74c8  release of the lists           other order
//   5a74f8-5a765c  entry for the menu             exact except four registers
//   5a7660-5a76a4  badge                          other registers
//   5a76a8-5a7878  search in the shown scripts    retail does not copy the comparison after std::find into the exits
//   5a787c-5a7ae8  checkpoint and variable tests  order exact, other registers
// Tried: do, while and for loops over the commands, nested tests instead of continue, seven forms of the "Exit" test
// with a helper, a flag or a temporary string, plain pointers as iterators, four forms of the test of std::find,
// six forms of the setup of the list, a reference to the list, -O2, -fno-tree-pre, -fno-early-inlining and four
// growth limits.
// Partial layouts; the names are inferred where the binary has none.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *a, const void *b, size_t size);
}
void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int tag);
void CustomFree(void *memory, int hint);

inline void *operator new(size_t size, const char *file, int line, int tag)
{
    return CustomAlloc(size, file, line, tag);
}
// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

inline void *operator new(size_t, void *place) throw() { return place; }

template <class T>
class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

// The parts of libstdc++ 4.4.3 that this file uses.
namespace std {

template <class T>
class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};


void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits {
    static bool eq(const T &a, const T &b) { return a == b; }
    static int compare(const T *a, const T *b, size_t size) { return memcmp(a, b, size); }
    static size_t length(const T *text) { return strlen(text); }
};

template <class T, class Traits, class Allocator>
class basic_string {
public:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - 3 * sizeof(size_t)) / sizeof(T) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *text() { return reinterpret_cast<T *>(this + 1); }
        void setSharable() { references = 0; }
        void setLengthAndSharable(size_t size)
        {
            setSharable();
            length = size;
            text()[size] = 0;
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
        {
            if (capacity > MAX_SIZE)
                __throw_length_error("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeaderSize = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            const size_t adjustedSize = size + mallocHeaderSize;
            if (adjustedSize > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjustedSize % pageSize;
                capacity += extra / sizeof(T);
                if (capacity > MAX_SIZE)
                    capacity = MAX_SIZE;
                size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            }
            _Rep *rep = static_cast<_Rep *>(CustomAlloc(size));
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    static const size_t NPOS = static_cast<size_t>(-1);

    basic_string(const T *text, const Allocator &allocator = Allocator())
        : data(construct(text, text ? text + __builtin_strlen(text) : text + size_t(-1), allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Allocator()); }

public:
    static T *construct(const T *first, const T *last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return _Rep::empty().text();
        if (__builtin_expect(first == 0 && first != last, false))
            __throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        copy(rep->text(), first, length);
        rep->setLengthAndSharable(length);
        return rep->text();
    }
    static void copy(T *destination, const T *source, size_t count)
    {
        if (count != 1)
            __builtin_memcpy(destination, source, count);
        else
            *destination = *source;
    }
    const T *c_str() const { return data; }
    size_t size() const { return rep()->length; }
    size_t find(const T *text, size_t position = 0) const { return find(text, position, Traits::length(text)); }
    size_t find(const T *text, size_t position, size_t count) const;
    int compare(size_t position, size_t count, const basic_string &other, size_t otherPosition, size_t otherCount) const;
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

template <class T, class Traits, class Allocator>
size_t basic_string<T, Traits, Allocator>::find(const T *text, size_t position, size_t count) const
{
    const size_t length = size();
    if (count == 0)
        return position <= length ? position : NPOS;
    if (count <= length) {
        for (; position <= length - count; ++position)
            if (Traits::eq(data[position], text[0]) && Traits::compare(data + position + 1, text + 1, count - 1) == 0)
                return position;
    }
    return NPOS;
}

template <class T>
class __normal_iterator {
public:
    __normal_iterator() : current(0) {}
    explicit __normal_iterator(T *const &pointer) : current(pointer) {}
    T &operator*() const { return *current; }
    T *operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    T *const &base() const { return current; }

    T *current;
};
template <class T>
inline bool operator==(const __normal_iterator<T> &a, const __normal_iterator<T> &b) { return a.base() == b.base(); }
template <class T>
inline bool operator!=(const __normal_iterator<T> &a, const __normal_iterator<T> &b) { return a.base() != b.base(); }
template <class T>
inline int operator-(const __normal_iterator<T> &a, const __normal_iterator<T> &b) { return a.base() - b.base(); }

template <class T, class Allocator>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    typedef __normal_iterator<T> iterator;
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    void push_back(const T &value);

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

// The library compares four elements in each step.
template <class I, class T>
inline I __find(I first, I last, const T &value, int)
{
    for (int count = (last - first) >> 2; count > 0; --count) {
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
    switch (last - first) {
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

template <class I, class T>
inline I find(I first, I last, const T &value)
{
    return std::__find(first, last, value, 0);
}

// Follows libstdc++, whose link function is unnamed in retail.
struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position) throw();
};

template <typename T, typename Alloc>
class list {
    struct Node : _List_node_base {
        T data;
    };

public:
    struct iterator {
        explicit iterator(_List_node_base *node) : node(node) {}
        T &operator*() const { return static_cast<Node *>(node)->data; }
        T *operator->() const { return &static_cast<Node *>(node)->data; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    list()
    {
        header.next = &header;
        header.previous = &header;
    }
    ~list()
    {
        Node *node = static_cast<Node *>(header.next);
        while (node != &header) {
            Node *next = static_cast<Node *>(node->next);
            CustomFree(node, 0);
            node = next;
        }
    }
    iterator begin() { return iterator(header.next); }
    iterator end() { return iterator(&header); }
    void push_back(const T &value)
    {
        const iterator place = end();
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        new (&node->data) T(value);
        node->hook(place.node);
    }

private:
    _List_node_base header;
};

}

namespace std {
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace std {
template <>
inline void GameString::_Rep::_M_destroy(const GameAllocator<char> &) throw()
{
    CustomFree(this, 0);
}
}



// The helpers of the library's own string are compiled in the library.
namespace std {
template <>
string::basic_string(const char *text, const allocator<char> &allocator);
template <>
size_t string::find(const char *text, size_t position, size_t count) const;
}

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

class StringI;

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
    ASValue(ASObject *object_) : type(OBJECT), flags(0)
    {
        value.object = object_;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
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

struct quaternion;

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

    enum { ALWAYS_TRACKED = 0x20, MISSION_AREA = 0x40000 };  // Names inferred.

    int field_04;
    unsigned int flags;
    unsigned char fields_0c[24];
    void *activeScript;  // Name inferred.
    unsigned char fields_28[8];
    const char *name;
};

class Item : public LevelObject {
public:
    bool unlocked() const;
};

struct TrackingInfo {
    LevelObject *object;
    MapIcons::Enum icon;
    int color;  // Name inferred.
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xfc];
    std::list<TrackingInfo, GameAllocator<TrackingInfo> > trackingSpots;
};

class WantedLevelManager {
public:
    WantedLevelManager();
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }

    static WantedLevelManager *sWlm;

    int unknown_00;
    int level;
    unsigned char unknown_08[120];
};

class IScriptCommand {
public:
    enum Type { STORY_WAIT_CHECKPOINT = 207, VAR_WAIT = 261 };

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual int getType() const;
};

namespace ScriptCommands {

class StoryWaitCheckpoint : public IScriptCommand {
public:
    const char *getCheckpointName() const;
};

class VarWait : public IScriptCommand {
public:
    int getVariableId() const;
};

}

class Script {
public:
    IScriptCommand *peekCommand(int offset) const;
};

typedef std::vector<Script *, GameAllocator<Script *> > ScriptList;

class ScriptManager {
public:
    static ScriptManager *getInstance();
    static LevelObject *findObject(const GameString &name);
    void getAvailableRepeatableMissionScripts(ScriptList &scripts, bool unknown) const;
};

// Returns the places on the map that have an icon, each as an array of the position and the color.
gameswf::ASArray *GetTrackingData(MapIcons::Enum icon)
{
    typedef std::list<TrackingInfo, GameAllocator<TrackingInfo> > SpotList;
    typedef std::list<TrackingInfo *, GameAllocator<TrackingInfo *> > SpotPointerList;

    SpotPointerList spots;
    SpotList &tracked = MenuMgr::getInstance()->trackingSpots;
    for (SpotList::iterator spot = tracked.begin(); spot != tracked.end(); ++spot) {
        if (spot->icon == icon)
            spots.push_back(&*spot);
    }

    SpotPointerList::iterator spot = spots.begin();
    gameswf::ASArray *const result = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(0);
    ScriptManager *const scripts = ScriptManager::getInstance();
    ScriptList available;
    ScriptList shown;
    if (spots.begin() != spots.end())
        scripts->getAvailableRepeatableMissionScripts(available, false);

    for (; spot != spots.end(); ++spot) {
        if (!((*spot)->object->flags & LevelObject::ALWAYS_TRACKED) && (*spot)->icon != MapIcons::REPAIR_SHOP
            && (*spot)->icon != MapIcons::SAFEHOUSE && (*spot)->icon != MapIcons::CAR_RENTAL
            && (*spot)->icon != MapIcons::CLOTHING_SHOP && (*spot)->icon != MapIcons::WEAPON_SHOP
            && (*spot)->icon != MapIcons::BADGE && (*spot)->icon != MapIcons::REPEAT_MISSION
            && (*spot)->object->activeScript == 0)
            continue;
        if (icon == MapIcons::BADGE) {
            if (WantedLevelManager::getInstance()->level <= 0
                || !static_cast<const Item *>((*spot)->object)->unlocked())
                continue;
        } else if (icon == MapIcons::REPEAT_MISSION) {
            bool found = false;
            for (ScriptList::iterator script = available.begin(); script != available.end(); ++script) {
                if (std::find(shown.begin(), shown.end(), *script) != shown.end())
                    continue;
                int offset = 0;
                const IScriptCommand *command;
                for (;; ++offset) {
                    command = (*script)->peekCommand(offset);
                    if (command->getType() == IScriptCommand::STORY_WAIT_CHECKPOINT) {
                        const LevelObject *const checkpoint = ScriptManager::findObject(
                            static_cast<const ScriptCommands::StoryWaitCheckpoint *>(command)->getCheckpointName());
                        std::string spotName((*spot)->object->name);
                        std::string checkpointName(checkpoint->name);
                        const size_t spotMission = spotName.find("_CXM");
                        const size_t checkpointMission = checkpointName.find("_CXM");
                        if (spotMission != std::string::NPOS && checkpointMission != std::string::NPOS
                            && spotName.compare(spotMission, 6, checkpointName, checkpointMission, 6) == 0) {
                            shown.push_back(*script);
                            found = true;
                        }
                    } else if (command->getType() == IScriptCommand::VAR_WAIT) {
                        const int variable = static_cast<const ScriptCommands::VarWait *>(command)->getVariableId();
                        std::string spotName((*spot)->object->name);
                        const size_t mission = spotName.find("_CXM02");
                        if (variable == 3 && mission != std::string::NPOS) {
                            shown.push_back(*script);
                            found = true;
                        }
                    }
                    if (command->getType() != IScriptCommand::STORY_WAIT_CHECKPOINT
                        && command->getType() != IScriptCommand::VAR_WAIT)
                        break;
                }
            }
            if (!found)
                continue;
        }
        if ((*spot)->object->flags & LevelObject::MISSION_AREA) {
            const GameString name((*spot)->object->name);
            if (name.find("Exit") != GameString::NPOS)
                continue;
        }
        gameswf::ASArray *const entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(0);
        const glitch::core::vector3d<float> position = (*spot)->object->getPosition();
        const glitch::core::vector2d<int> point(static_cast<int>(position.X), static_cast<int>(position.Y));
        const glitch::core::vector2d<int> mapPosition = Map::s_map->getWorldPointInMapCoords(point);
        entry->push(gameswf::ASValue(mapPosition.X));
        entry->push(gameswf::ASValue(mapPosition.Y));
        entry->push(gameswf::ASValue((*spot)->color));
        result->push(gameswf::ASValue(entry));
    }
    return result;
}
