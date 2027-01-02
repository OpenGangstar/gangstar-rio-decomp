// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" int strcmp(const char *left, const char *right);
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.
void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        void dispose()
        {
            if (__builtin_expect(this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }
    const Char *c_str() const { return data; }

private:
    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class MenuMgr {
public:
    static MenuMgr *getInstance();
};

class StringManager {
public:
    static int GetLanguagePackId(const GameString &name, bool unknown);
    const char *getString(int id) const;
    void loadPack(unsigned int pack);
    void switchPack(unsigned int pack);

    unsigned char unknown_00[0x1c];
    unsigned int language;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

namespace glitch {
namespace core {
template <typename T>
struct vector3d;
}
}

namespace vox {

enum EmitterExternState { EMITTER_STATE_0 };

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};

class EmitterHandle {
public:
    EmitterHandle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

}

class SoundManager {
public:
    typedef void (*EmitterCallback)(vox::EmitterHandle &emitter, void *data, vox::EmitterExternState state);

    explicit SoundManager(vox::VoxEngine &engine);

    static SoundManager *getInstance()
    {
        if (!s_soundManager) {
            vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }

    static bool isSuspended();
    void stop(const char *name, float fade_time);
    void setVolume(vox::EmitterHandle &emitter, float volume);
    vox::EmitterHandle playEx(const char *name, const glitch::core::vector3d<float> *position, bool loop,
                              float volume, float unknown_4, bool unknown_5, float unknown_6,
                              EmitterCallback callback);

    vox::EmitterHandle playInterfaceSound(const char *name, bool loop)
    {
        if (isSuspended())
            return vox::EmitterHandle();
        return playInterfaceSoundNow(name, loop);
    }

    vox::EmitterHandle playInterfaceSoundNow(const char *name, bool loop)
    {
        unknown_13c = true;
        vox::EmitterHandle emitter = playEx(name, 0, loop, 1.0f, 0.0f, true, 1.0f, 0);
        unknown_13c = false;
        return emitter;
    }

private:
    static SoundManager *s_soundManager;

    unsigned char unknown_000[0x13c];
    bool unknown_13c;
    unsigned char unknown_13d[27];
};

namespace glf {
class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

extern bool g_openWithIgm;
extern bool XPERIAisSTU;
extern bool isKeyEnabled;
extern int keyReleased_CtoF;
extern int s_MenuSelected;
extern int s_ItemSelected;

namespace gameswf {

struct PlayerContext;

void clearFonts(PlayerContext *context);

class RenderFX {
public:
    struct Cursor;
    struct Event;

    virtual ~RenderFX();
    virtual bool load(const char *file, PlayerContext *context);
    virtual void unload();
    virtual void update(int elapsed, bool unknown);
    virtual void updateCursor(Cursor &cursor, int index);

private:
    unsigned char unknown_004[232];
};

class RenderFXListener {
public:
    virtual ~RenderFXListener();
    virtual void onEvent(RenderFX::Event &event);
    virtual void onFSCommand(const char *command, const char *arguments);
    virtual bool canHandleEvent(RenderFX::Event &event);
};

class FlashFX : public RenderFX, public RenderFXListener {
public:
    struct KeyState;
    struct Data;
    // Partial layout.
    struct SoundEvent {
        const char *name;
        float volume;
        bool loop;
    };

    FlashFX();
    virtual ~FlashFX();
    virtual void unload();
    virtual void updateCursor(Cursor &cursor, int index);
    virtual bool startSound(const SoundEvent &event);
    virtual bool stopSound(const SoundEvent &event);
    virtual const char *getString(const char *name, const char *language);
    virtual bool setLanguage(const char *name);
    virtual bool getKeyState(const KeyState &state);
    virtual int getCursorState(int index);
    virtual bool getGameData(const char *name, Data &data);
    virtual bool setGameData(const char *name, Data &data);
    virtual void forceFlashInputBehavior(bool force);
    void sendKeyState(const KeyState &state);

private:
    unsigned char unknown_0f0[32];
};

}

class MenuFlash : public gameswf::FlashFX {
public:
    MenuFlash(MenuMgr &menu);
    MenuFlash(MenuMgr &menu, const char *name, const char *file);
    MenuFlash(const char *name, const char *file);
    virtual ~MenuFlash();
    virtual void unload();
    virtual void updateCursor(Cursor &cursor, int index);
    virtual bool startSound(const SoundEvent &event);
    virtual bool stopSound(const SoundEvent &event);
    virtual const char *getString(const char *name, const char *language);
    virtual bool setLanguage(const char *name);
    virtual bool getKeyState(const KeyState &state);
    virtual int getCursorState(int index);
    virtual bool getGameData(const char *name, gameswf::FlashFX::Data &data);
    virtual bool setGameData(const char *name, gameswf::FlashFX::Data &data);
    virtual void onEvent(Event &event);
    virtual void onFSCommand(const char *command, const char *arguments);
    virtual bool canHandleEvent(Event &event);
    virtual bool isXPERIA();
    virtual bool isKeyEnable();
    virtual void senKeyState_CtoF(const KeyState &state);
    virtual int keyReleased();
    virtual int MenuSelected();
    virtual int ItemSelected();
    bool Load(const char *name, const char *file);
    void Unload();

private:
    MenuMgr *menu;    // +0x110
    const char *name; // +0x114
};

// Two words differ: retail loads r0 before it stores the name at +0x114.
// Reason: the first scheduler takes the store first because the value of the name dies there. Retail's order needs a
// use of the name after the store, or one more instruction before the call of Unload. Tried: 11 forms of the body with
// four sets of flags, and the function at three places in MenuFlash.cpp.
// Read from -fdump-rtl-sched1: the call of Unload is issued together with the third parameter copy, so the store and
// "r0 = this" become ready in the same cycle and the store wins by its place in the source. With a fourth instruction
// before the call, "r0 = this" goes out in the cycle of the call, one cycle before the store may, which gives exactly
// retail's order. That fourth instruction is probably the "r0 = this" of Unload, which cse1 deletes here.
// Round 16, one attempt (35 forms: helpers expanded early and late, loops, references, pointers to members, a volatile
// store): none helps. The expansion also makes a copy of "this" for the virtual call, which does not depend on the call
// of Unload. It would be the fourth instruction if cse1 left it, and the register allocation would then remove it.
bool MenuFlash::Load(const char *name_, const char *file)
{
    Unload();
    name = name_;
    load(file, 0);
    return true;
}
