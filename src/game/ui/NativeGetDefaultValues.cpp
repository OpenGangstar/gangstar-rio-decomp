// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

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
    ASValue(bool from) : type(BOOLEAN), flags(0) { value.boolean = from; }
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
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

void EraseArray(gameswf::ASArray *array);
void *CustomAlloc(__SIZE_TYPE__ size, const char *file, int line, int type);
inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int type) { return CustomAlloc(size, file, line, type); }
void operator delete(void *pointer, const char *file, int line, int type);

namespace vox {
class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};
}

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance();
    static SoundManager *getInlineInstance()
    {
        if (s_soundManager == 0)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    float getSfxOptionVolume() const;
    float getVfxOptionVolume() const;
    float getMusicOptionVolume() const;
    int getPlaylistCount() const;
    void getPlaylistName(int index, char *name) const;
    int getPlaylist() const;
    void stop(const char *name, float fade_time);

    static SoundManager *s_soundManager;

private:
    unsigned char unknown_000[344];
};

class StringManager {
public:
    const char *getString(int id) const;
    const char *getPackString(int pack) const;

    unsigned char unknown_00[28];
    int currentPack;
};

class Application {
public:
    int GetOrientationSetting() const;

    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *strings;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int flags;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[92];
    int controlScheme;
    float controlSensitivity;
    unsigned char unknown_64[102];
    bool isWheelieEnabled;
    bool isGpsAutomatic;
};

namespace gameswf {

class FlashFX {
public:
    // Partial layout.
    struct SoundEvent {
        const char *name;
        float volume;
        bool loop;
    };
};

}

class MenuFlash {
public:
    bool stopSound(const gameswf::FlashFX::SoundEvent &event);
};

// The body of a caller that matches in MenuFlash.cpp. It emits no code here. As a second user of the inline access to
// the sound manager it keeps the compiler from expanding that access before it estimates how often each block runs,
// which decides the order of the blocks in the playlist loop below.
extern inline __attribute__((gnu_inline, used)) bool MenuFlash::stopSound(const gameswf::FlashFX::SoundEvent &event)
{
    SoundManager::getInlineInstance()->stop(event.name, 0.0f);
    return false;
}

static const int LANGUAGES = 10;

// Fills the options menu: the object takes the current settings, the arrays the playlists and the languages.
void NativeGetDefaultValues(const gameswf::FunctionCall &call)
{
    gameswf::ASObject *values = call.arg(0).toObject();
    StringManager *strings = Application::s_application->strings;
    const float sfxVolume = SoundManager::getInstance()->getSfxOptionVolume();
    values->setMember("Sound_sfx", sfxVolume);
    const float voiceVolume = SoundManager::getInstance()->getVfxOptionVolume();
    values->setMember("Sound_voice", voiceVolume);
    const float musicVolume = SoundManager::getInstance()->getMusicOptionVolume();
    values->setMember("Sound_music", musicVolume);

    gameswf::ASArray *playlists = static_cast<gameswf::ASArray *>(call.arg(1).toObject());
    EraseArray(playlists);
    const int playlistCount = SoundManager::getInstance()->getPlaylistCount();
    playlists->push(Application::s_application->strings->getString(4126));
    playlists->push(Application::s_application->strings->getString(4127));
    for (int i = 0; i < playlistCount; ++i) {
        char name[256];
        SoundManager::getInlineInstance()->getPlaylistName(i, name);
        playlists->push(name);
    }
    values->setMember("Sound_playlist_current", SoundManager::getInstance()->getPlaylist() + 2);

    MenuMgr *menu = MenuMgr::getInstance();
    values->setMember("Controls_control_current", menu->controlScheme);
    values->setMember("Controls_sensivity", menu->controlSensitivity * 0.5f);

    gameswf::ASArray *languages = static_cast<gameswf::ASArray *>(call.arg(2).toObject());
    for (int i = 0; i < LANGUAGES; ++i)
        languages->push(strings->getPackString(i));
    values->setMember("Language_language_current", strings->currentPack);

    values->setMember("Game_showTutorial", (StoryManager::getInstance()->flags & 1) != 0);
    values->setMember("Game_orientation", Application::s_application->GetOrientationSetting());
    values->setMember("Game_wheelie", menu->isWheelieEnabled);
    values->setMember("Game_Automatic_GPS", menu->isGpsAutomatic);
}
