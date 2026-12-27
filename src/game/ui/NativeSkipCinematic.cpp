// FLAGS: -fno-strict-aliasing
namespace gameswf { struct FunctionCall; }

namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
};
}
}

namespace vox {

class EmitterExternState;

class EmitterHandle {
public:
    EmitterHandle();
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};

}

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    void skipCutscene();

    unsigned char unknown_00[24];
    bool unknown_18;
};

class Application {
public:
    static Application *s_application;
    void SetDrawAll(bool drawAll);
};

extern bool gIsStreamingEnabled;

class SoundManager {
public:
    typedef void (*StateCallback)(vox::EmitterHandle &, void *, vox::EmitterExternState);

    static SoundManager *getInstance();
    static bool isSuspended();
    vox::EmitterHandle playEx(const char *name, const glitch::core::vector3d<float> *position, bool loop,
                              float volume, float fadeTime, bool unknown, float pitch, StateCallback callback);

    unsigned char unknown_000[316];
    bool playingMenuSound; // Name inferred: set only around playEx().
};

// Marks the manager while a menu sound starts.
class MenuSoundScope {
public:
    explicit MenuSoundScope(SoundManager *manager) : manager(manager) { manager->playingMenuSound = true; }
    ~MenuSoundScope() { manager->playingMenuSound = false; }

private:
    SoundManager *manager;
};

// Retail keeps this helper without a name.
static __attribute__((noinline)) vox::EmitterHandle playMenuSound(SoundManager *manager, const char *name)
{
    if (SoundManager::isSuspended())
        return vox::EmitterHandle();
    MenuSoundScope scope(manager);
    return manager->playEx(name, 0, false, 1.0f, 0.0f, true, 1.0f, 0);
}

void NativeSkipCinematic(const gameswf::FunctionCall &)
{
    if (ScriptManager::getInstance()->isInCinematic()) {
        ScriptManager::getInstance()->skipCutscene();
        ScriptManager::getInstance()->unknown_18 = false;
        Application::s_application->SetDrawAll(true);
        gIsStreamingEnabled = true;
        playMenuSound(SoundManager::getInstance(), "sfx_menu_cutscene_skip");
    }
}
