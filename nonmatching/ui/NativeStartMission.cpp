// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NativeStartMission: 1152 bytes as in retail, with the same instructions apart from registers. Retail puts the list
// header in r6 and the copy of the iterator in fp, and places the block that releases the name after both throws;
// here the release comes before the throw of the length error. Forms of the inner loop, of the string helpers, of
// getTopState and the use of __builtin_expect on the checkpoint test were tried without a closer result.
// Partial layouts; the names are inferred where the binary has none.
#include <stddef.h>

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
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

void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits;

template <class T, class Traits, class Allocator>
class basic_string {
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
        void _M_destroy() throw() { CustomFree(this, 0); }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator())
        : data(construct(text, text ? text + __builtin_strlen(text) : text + size_t(-1), allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Allocator()); }

private:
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
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

template <class T>
class vector {
public:
    size_t size() const { return finish - start; }
    T &back() const { return *(finish - 1); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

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
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        new (&node->data) T(value);
        node->hook(&header);
    }

private:
    _List_node_base header;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    // Arguments are pushed in reverse, so argument n is at firstArgument - n.
    const ASValue &argument(int index) const { return stack->values[firstArgument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argumentCount;
    int firstArgument;
};

}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[44];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
};

// File-local in retail at 0x5b5af8, so its real name is unknown.
vox::EmitterHandle playSound(SoundManager *manager, const char *name);

class LevelObject;

class StateBase {
public:
    virtual ~StateBase();
};

class GSInGameMenu : public StateBase {
public:
    void askForClosing();
    static void skipFadeIn();

    unsigned char unknown_04[44];
    int unknown_30;
};

namespace glf {
template <class To, class From>
To *DynamicCast(From *object);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
    StateBase *getTopState() const { return states.size() == 0 ? 0 : states.back(); } // Name inferred.

private:
    unsigned char unknown_00[16];
    std::vector<StateBase *> states;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void missionSkipFadeOut();
};

class GS3DStuff {
public:
    static void SwitchLocation(int location);
};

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
    virtual int getType(); // Name inferred.
};

namespace ScriptCommands {
class StoryWaitCheckpoint : public ScriptCommand {
public:
    enum { TYPE = 207 };

    const char *getCheckpointName() const;
};
}

class Script {
public:
    ScriptCommand *peekCommand(int index) const;
};

extern Script *g_missionHistory;

class ScriptManager {
public:
    static LevelObject *findObject(const String &name);
};

// Partial interface; only the slot that is called has a name.
class Player {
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
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void moveTo(LevelObject *object);
    void miniReset();

    static Player *s_player;
};

// An object that is shown on the map.
struct TrackingSpot {
    LevelObject *object;
    int icon;
    int index;
    Script *script; // Of the mission that starts at the object; inferred from its use.
};

typedef std::list<TrackingSpot *, GameAllocator<TrackingSpot *> > TrackingSpotPointers;

class MenuMgr {
public:
    static MenuMgr *getInstance();

    // Adds the spots that have the given icon. Name inferred.
    void collectTrackingSpots(TrackingSpotPointers &found, int icon)
    {
        for (TrackingSpotList::iterator it = trackingSpots.begin(); it != trackingSpots.end(); ++it) {
            if (it->icon == icon)
                found.push_back(&*it);
        }
    }

private:
    typedef std::list<TrackingSpot, GameAllocator<TrackingSpot> > TrackingSpotList;

    unsigned char unknown_00[252];
    TrackingSpotList trackingSpots;
};

enum { ICON_RACE = 35, ICON_MAIN_MISSION = 36, ICON_SIDE_MISSION = 41 };

// Commands that may come before the checkpoint at which the mission starts. Only the first has a known name.
enum { COMMAND_190 = 190, COMMAND_WAIT_CHECKPOINT = 207, COMMAND_212 = 212, COMMAND_261 = 261 };

// Takes the player to the start of the mission whose index the map menu passes.
void NativeStartMission(const gameswf::FunctionCall &call)
{
    GSInGameMenu *menu = glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getTopState());
    if (menu->unknown_30 == 2)
        return;
    playSound(SoundManager::getInstance(), "menu_ok");
    GS3DStuff::SwitchLocation(2);
    int index = static_cast<int>(call.argument(0).toNumber());
    TrackingSpotPointers spots;
    MenuMgr::getInstance()->collectTrackingSpots(spots, ICON_MAIN_MISSION);
    MenuMgr::getInstance()->collectTrackingSpots(spots, ICON_SIDE_MISSION);
    MenuMgr::getInstance()->collectTrackingSpots(spots, ICON_RACE);
    for (TrackingSpotPointers::iterator it = spots.begin(); it != spots.end(); ++it) {
        if (index == (*it)->index) {
            g_missionHistory = (*it)->script;
            int position = 0;
            ScriptCommand *command;
            do {
                command = g_missionHistory->peekCommand(position++);
                if (command->getType() == COMMAND_WAIT_CHECKPOINT) {
                    LevelObject *checkpoint = ScriptManager::findObject(
                        static_cast<ScriptCommands::StoryWaitCheckpoint *>(command)->getCheckpointName());
                    if (checkpoint) {
                        Player::s_player->miniReset();
                        Player::s_player->moveTo(checkpoint);
                        GSInGameMenu::skipFadeIn();
                        StoryManager::getInstance()->missionSkipFadeOut();
                        break;
                    }
                }
            } while (command->getType() == COMMAND_WAIT_CHECKPOINT || command->getType() == COMMAND_261 ||
                     command->getType() == COMMAND_212 || command->getType() == COMMAND_190);
        }
    }
    glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getTopState())->askForClosing();
}
