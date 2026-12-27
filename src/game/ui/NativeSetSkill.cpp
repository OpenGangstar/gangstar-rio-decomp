// FLAGS: -fno-strict-aliasing
namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        void _M_dispose(const Allocator &allocator);
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }

private:
    T *data;
};
}

template <class T> class GameAllocator {};
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(TYPE_BOOL), flags(0) { data.boolean = value; }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    double toNumber() const;
    int toInt() const { return static_cast<int>(toNumber()); }

private:
    enum { TYPE_BOOL = 1 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // an unaligned double
        void *object;
    } data;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return (*stack)[firstArgument - index]; }

    ASValue *result;
    void *thisPointer;
    void *environment;
    ASValue **stack;
    int argumentCount;
    int firstArgument;
};

}

namespace vox {
class EmitterHandle {
public:
    EmitterHandle();
    ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    unsigned char unknown_00[36];
    int unknown_24[2];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name); // unnamed in retail; the name is inferred
    bool isSoundPlaying(vox::EmitterHandle &handle);
    void stop(vox::EmitterHandle &handle, float fadeTime);
};

class Skills {
public:
    bool UpgradeSkill(const String &name);
    bool DowngradeSkill(const String &name);

private:
    int unknown_00;
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[2832];
    Skills skills;
};

// Moves one skill of the player up or down by one level. The result tells the menu whether the level changed.
void NativeSetSkill(const gameswf::FunctionCall &call)
{
    const int skill = call.arg(0).toInt();
    const int change = call.arg(1).toInt();
    *call.result = gameswf::ASValue(false);

    static vox::EmitterHandle sound;
    if (SoundManager::getInstance()->isSoundPlaying(sound))
        SoundManager::getInstance()->stop(sound, 0.0f);
    sound = SoundManager::getInstance()->play("sfx_menu_minus_plus");

    switch (skill) {
    case 0:
        if (change > 0)
            *call.result = gameswf::ASValue(Player::s_player->skills.UpgradeSkill("health"));
        else
            *call.result = gameswf::ASValue(Player::s_player->skills.DowngradeSkill("health"));
        break;
    case 1:
        if (change > 0)
            *call.result = gameswf::ASValue(Player::s_player->skills.UpgradeSkill("strength"));
        else
            *call.result = gameswf::ASValue(Player::s_player->skills.DowngradeSkill("strength"));
        break;
    case 2:
        if (change > 0)
            *call.result = gameswf::ASValue(Player::s_player->skills.UpgradeSkill("driving"));
        else
            *call.result = gameswf::ASValue(Player::s_player->skills.DowngradeSkill("driving"));
        break;
    case 3:
        if (change > 0)
            *call.result = gameswf::ASValue(Player::s_player->skills.UpgradeSkill("shooting"));
        else
            *call.result = gameswf::ASValue(Player::s_player->skills.DowngradeSkill("shooting"));
        break;
    }
}
