// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING Script::setUpCheats: 4 of 321 words differ: the stack slots of the address of "driving" and of the
// address of the last temporary string are exchanged. The explicit copy of the string constructor keeps GCC from expanding
// it early, as in retail. spendRest and changeLevel are inferred helpers: they give retail's order of comparisons. Tried
// without effect: other copies of the string functions, the test for an equal allocator, a helper for one skill.
// Script::setUpCheats needs the string constructor of the library, so it has its own file. Partial layouts; most member
// names are inferred from their use.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
void *memcpy(void *destination, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
inline void *operator new(size_t, void *place) throw() { return place; }
void CustomFree(void *memory, int type);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
};

template <class T> inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace std {

void __throw_logic_error(const char *message) __attribute__((noreturn));
void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
};

// The parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - 3 * sizeof(size_t)) / sizeof(T) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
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

        T *text() { return reinterpret_cast<T *>(this + 1); }
        void setSharable() { references = 0; }
        void setLengthAndSharable(size_t size)
        {
            setSharable();
            length = size;
            text()[size] = 0;
        }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(T *data, const Allocator &allocator) : Allocator(allocator), data(data) {}
        T *data;
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator())
        : start(construct(text, text ? text + Traits::length(text) : text + size_t(-1), allocator), allocator)
    {
    }
    ~basic_string() { rep()->_M_dispose(Allocator()); }

public:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(start.data) - 1; }
    static void copy(T *destination, const T *source, size_t length)
    {
        if (length == 1)
            *destination = *source;
        else
            memcpy(destination, source, length);
    }
    static T *construct(const T *first, const T *last, const Allocator &allocator)
    {
        if (first == last)
            return _Rep::empty().text();
        if (__builtin_expect(!first, false))
            __throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, 0, allocator);
        copy(rep->text(), first, length);
        rep->setLengthAndSharable(length);
        return rep->text();
    }

    _Alloc_hider start;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class StoryManager {
public:
    static StoryManager *getInstance();
    void LockAllShopItemWithLevel(int level);
    void LockAllSafeHousesWithLevel(int level) const;
};

class Skills {
public:
    void ResetSkills();
    void LevelUp();
    int GetAvailableSkillPoints();
    void UpgradeSkill(const GameString &name);
};

class Character {
public:
    void setNameStrID(int id);
};

class Player : public Character {
public:
    void setReputation(int reputation);
    void setLevel(int level, bool unknown_1);
    void ForceLevelUp(int level);

    unsigned char unknown_000[0x67c];
    int level;
    unsigned char unknown_680[0xb10 - 0x680];
    Skills skills;

    static Player *s_player;
};

class IScriptCommand {
public:
    virtual void setup();
    virtual void skip();
    virtual void skipInGame();
    virtual bool update(int elapsed);
    virtual void end();
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    virtual int getType() const;
};

namespace ScriptCommands {
class VarWait : public IScriptCommand {
public:
    void setVariableId();
};
}

class Script {
public:
    void setUpCheats();
    int getMinimumLevel() const;

public:
    enum { COMMAND_VAR_WAIT = 0x105 };

    int capacity;
    int count;
    int current;
    int timesPlayed;
    int type;
    IScriptCommand **commands;
};

static inline void spendRest()
{
    for (int i = 0; i < Player::s_player->skills.GetAvailableSkillPoints(); ++i)
        Player::s_player->skills.UpgradeSkill("health");
}

static inline void changeLevel(int minimumLevel)
{
    for (int level = 0; level < Player::s_player->level; ++level) {
        StoryManager::getInstance()->LockAllShopItemWithLevel(level);
        StoryManager::getInstance()->LockAllSafeHousesWithLevel(level);
    }
    Player::s_player->setReputation(0);
    Player::s_player->setLevel(0, true);
    Player::s_player->skills.ResetSkills();
    Player::s_player->ForceLevelUp(minimumLevel);
    Player::s_player->skills.LevelUp();
}

// Prepares the player for a script that a cheat starts: gives the level that the script needs and spends the skill
// points that come with it.
void Script::setUpCheats()
{
    for (int i = 0; i < count; ++i) {
        if (commands[i] && commands[i]->getType() == COMMAND_VAR_WAIT)
            static_cast<ScriptCommands::VarWait *>(commands[i])->setVariableId();
    }

    const int minimumLevel = getMinimumLevel();
    if (minimumLevel >= 0 && minimumLevel != Player::s_player->level) {
        changeLevel(minimumLevel);
    }

    const int points = Player::s_player->skills.GetAvailableSkillPoints();
    for (int i = 0; points != 0; ++i) {
        Player::s_player->skills.UpgradeSkill("health");
        Player::s_player->skills.UpgradeSkill("strength");
        Player::s_player->skills.UpgradeSkill("driving");
        Player::s_player->skills.UpgradeSkill("shooting");
        if (i + 1 >= points)
            break;
    }
    spendRest();
    Player::s_player->setNameStrID(Player::s_player->level >= 0 ? 0x3004 : 0x3003);
}

template GameString::basic_string(const char *, const GameAllocator<char> &);
