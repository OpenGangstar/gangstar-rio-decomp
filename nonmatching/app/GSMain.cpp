// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING: MainMenu::MainMenu: 892 of 904 bytes, other registers are kept across the function
// The other functions here match and live in src/game; they are kept so the file compiles.
// The state of the main menu and its two inner states. Class views are partial;
// members without a name in the binary are named after their use.
extern "C" {
int strcmp(const char *left, const char *right);
char *strcpy(char *destination, const char *source);
}

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *memory, int pool);

inline void *operator new(unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

// Unnamed in the retail symbol table: returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class C> struct char_traits;

// The parts of the libstdc++ copy-on-write string that are used here. The names
// with a leading underscore are fixed by retail symbols.
template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        C *characters() { return reinterpret_cast<C *>(this + 1); }

        void dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    Allocator().deallocate(reinterpret_cast<C *>(this), 0);
            }
        }
    };

public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}
    basic_string(const basic_string &other);
    ~basic_string() { rep()->dispose(Allocator()); }

    const C *c_str() const { return data; }
private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class T, class Allocator>
class vector {
public:
    vector() : first(0), last(0), capacityEnd(0) {}
    ~vector()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

    T *begin() { return first; }
    T *end() { return last; }
    bool empty() const { return first == last; }
    T &front() { return *first; }
    void push_back(const T &value);
    void pop_back() { --last; }

private:
    T *first;
    T *last;
    T *capacityEnd;
};

template <class T>
inline void reverse(T *first, T *last)
{
    if (first == last)
        return;
    --last;
    while (first < last) {
        const T value = *first;
        *first = *last;
        *last = value;
        ++first;
        --last;
    }
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X, Y, Z;
};
}
}

namespace glf {
void AndroidGetGangster4ButtonSwitch();
void AndroidSendGameTracking();

template <class T>
class Singleton {
public:
    static T *GetInstance();
};
}

class StateMachine;

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *);
    virtual void dtor(const StateMachine *);
    virtual void pause(const StateMachine *);
    virtual void resume(const StateMachine *);
    virtual void update(StateMachine *);
    virtual void draw(const StateMachine *);
    virtual void draw2d(const StateMachine *);
    virtual void sleep(const StateMachine *);
    virtual void wakeup(const StateMachine *);
    virtual bool isDrawable();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    void popState();

    static bool s_isInLoadingMenu;
    static bool s_isInMainMenu;
    static bool s_isInSplashScreen;
};

class LevelObject;

class Player {
public:
    enum eContext { ContextNone = -1 };

    static LevelObject *s_player;
};

class Script {
public:
    enum eType { TYPE_0 = 0 };
    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void freezeRunningScripts(const Script *except, Player::eContext context, int mission);
    void unlockFrozenScripts();
    Script *getScriptFromName(const char *name, Script::eType type) const;

    static bool s_isInMenu;
    static int s_fadeTime;
    static int s_fadeIntensity;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void show();
    void hide();
    void lock();
    void unlock();
    void activateScreen();
    void deactivateScreen();
};

class TouchScreenBase {
public:
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void enterMode(int mode, LevelObject *target, float unknown, int duration);

    unsigned char unknown_00[55];
    bool touchScreenInputs;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void stopLowFpsMusic();
    void playLowFpsMusic(const char *name, bool looping);
    void resumeLowFpsMusic();
    bool isLowFpsMusicPlaying();
    float getSfxOptionVolume() const;
    float getVfxOptionVolume() const;
    float getMusicOptionVolume() const;
    void setSfxVolume(float volume);
    void setVfxVolume(float volume);
    void setMusicVolume(float volume);
    void setListenerPos(const glitch::core::vector3d<float> &position, const glitch::core::vector3d<float> &up,
                        const glitch::core::vector3d<float> &forward);
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void missionResumeFadeOut();
};

class StringManager {
public:
    static bool haveToShowLanguageSelectionScreen();
};

class GS3DStuff {
public:
    static int load(int state, int &progress);
    static void streamingInit();
};

class Application {
public:
    void SetDrawAll(bool drawAll);
    void startSoundThread();

    static Application *s_application;
    static bool s_isInLoadingAll;

    unsigned char unknown_00[97056];
    bool unknown_17b20;
};

class GameDataFilesMgr {
public:
    unsigned char unknown_00[20];
    bool unknown_14;
};

class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual unsigned int getTime() const;
};

class IrrlichtDevice {
public:
    unsigned char unknown_00[28];
    ITimer *timer;
};

IrrlichtDevice *GetDevice();

class TimedScope {
public:
    TimedScope(const char *name, bool unknown);
    ~TimedScope();
    unsigned int getTime() const;

private:
    int unknown_00[3];
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

class Stream {
public:
    virtual ~Stream() {}
};

class ResStream : public Stream {
public:
    ResStream(const char *filename, int unknown);
    virtual ~ResStream();

private:
    unsigned char unknown_04[1052];
};

class DataStream : public Stream {
public:
    enum endian { ENDIAN_0 = 0 };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    void Skip(int count);
    int ReadInt();
    void ReadString(GameString &text);

private:
    int unknown_04[3];
};

class InGameTextLayout {
public:
    void clearAllText();
    void resume();
};

class MainMenuLayout {
public:
    MainMenuLayout();
    virtual ~MainMenuLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    bool isUpdateMessage();
    bool isAlertVisible();
    void showAlert(int alert);

private:
    int unknown_04[2];
};

class InGameMenuLayout {
public:
    virtual ~InGameMenuLayout();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void RemoveUnusedTexture();
    void openMainMenu()
    {
        if (inGameText)
            inGameText->clearAllText();
        if (!mainMenu)
            mainMenu = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1064, 1) MainMenuLayout;
    }
    void closeMainMenu()
    {
        delete mainMenu;
        mainMenu = 0;
    }
    void closeInGameMenu()
    {
        if (inGameText)
            inGameText->resume();
        delete inGameMenu;
        inGameMenu = 0;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[8];
    MainMenuLayout *mainMenu;
    int unknown_14;
    InGameMenuLayout *inGameMenu;
    unsigned char unknown_1c[152];
    bool isClosingMainMenu;
    bool isMusicAllowed;
};

bool isInGLLive();
void setDisableKey();
void GenerateVersionNumber(char *version);

extern const char *gLoadStates[];
extern unsigned int gLoadStateTimes[];
extern unsigned int gStartLoadTime;
extern char g_versionLastPlayed[];

class GSMain : public StateBase {
public:
    class IntraState {
    public:
        __attribute__((used)) virtual ~IntraState() {}
        virtual void update(GSMain *state) = 0;
    };

    class LoadingMenu : public IntraState {
    public:
        LoadingMenu();
        virtual ~LoadingMenu();
        virtual void update(GSMain *state);

    private:
        int loadState;
        int progress;
        bool isDone;
    };

    class MainMenu : public IntraState {
    public:
        MainMenu();
        virtual ~MainMenu();
        virtual void update(GSMain *state);

    private:
        int unknown_04;
        int unknown_08;
        int unknown_0c;
        std::vector<int, GameAllocator<int> > alerts;
    };

    GSMain();
    virtual ~GSMain();
    __attribute__((used)) virtual const Rtti &GetRtti() const { return sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    bool playMainMenuMusic();
    bool HandleSetSoundValue();
    bool handleIpodChange();

    static Rtti sRtti;

private:
    IntraState *state;
    MenuMgr *menu;
    bool unknown_0c;
    bool unknown_0d;
    bool unknown_0e;
};

GSMain::GSMain() : state(0), menu(MenuMgr::getInstance()), unknown_0c(false)
{
    menu->isClosingMainMenu = false;
}

GSMain::~GSMain()
{
}

void GSMain::ctor(const StateMachine *)
{
    glf::AndroidGetGangster4ButtonSwitch();
    menu->openMainMenu();
    unknown_0c = false;
    unknown_0d = false;
    unknown_0e = false;
}

void GSMain::dtor(const StateMachine *)
{
    MenuMgr::getInstance()->closeInGameMenu();
    MenuMgr::getInstance()->RemoveUnusedTexture();
    menu->closeMainMenu();
    MenuMgr::getInstance()->RemoveUnusedTexture();
    delete state;
}

void GSMain::draw2d(const StateMachine *)
{
    menu->mainMenu->Render();
}

bool GSMain::playMainMenuMusic()
{
    if (isInGLLive()) {
        SoundManager::getInstance()->stopLowFpsMusic();
        return false;
    }
    if (!menu->isMusicAllowed)
        return false;
    SoundManager::getInstance()->stopLowFpsMusic();
    SoundManager::getInstance()->playLowFpsMusic("menu", true);
    return true;
}

bool GSMain::HandleSetSoundValue()
{
    if (!SoundManager::getInstance()->isLowFpsMusicPlaying())
        SoundManager::getInstance()->playLowFpsMusic("menu", true);
    return true;
}

bool GSMain::handleIpodChange()
{
    return playMainMenuMusic();
}

GSMain::LoadingMenu::LoadingMenu() : loadState(0), progress(0), isDone(false)
{
    StateMachine::s_isInLoadingMenu = true;
    CHudManager::getInstance()->lock();
    CHudManager::getInstance()->hide();
    gStartLoadTime = GetDevice()->timer->getTime();
    glf::AndroidSendGameTracking();
}

GSMain::LoadingMenu::~LoadingMenu()
{
    TouchScreenBase::s_touchScreenBase->clear();
    StateMachine::s_isInLoadingMenu = false;
}

// Runs one loading step for each frame.
void GSMain::LoadingMenu::update(GSMain *state)
{
    if (StringManager::haveToShowLanguageSelectionScreen())
        return;
    if (loadState <= 16) {
        TimedScope scope(gLoadStates[loadState], true);
        const int current = loadState;
        loadState = GS3DStuff::load(current, progress);
        gLoadStateTimes[current] = scope.getTime();
    } else {
        ++loadState;
    }
    if (loadState == 17) {
        GetDevice()->timer->getTime();
        state->menu->isMusicAllowed = true;
        Application::s_isInLoadingAll = false;
        TouchScreenBase::s_touchScreenBase->clear();
        Application::s_application->startSoundThread();
        SoundManager::getInstance()->setSfxVolume(SoundManager::getInstance()->getSfxOptionVolume());
        SoundManager::getInstance()->setVfxVolume(SoundManager::getInstance()->getVfxOptionVolume());
        SoundManager::getInstance()->setMusicVolume(SoundManager::getInstance()->getMusicOptionVolume());
        state->playMainMenuMusic();
    } else if (loadState > 17 && !isDone) {
        isDone = true;
        StateMachine::s_isInSplashScreen = true;
        setDisableKey();
    }
}

GSMain::MainMenu::MainMenu() : unknown_04(0), unknown_08(0), unknown_0c(0)
{
    SoundManager::getInstance()->resumeLowFpsMusic();
    TouchScreenBase::s_touchScreenBase->clear();
    Application::s_application->SetDrawAll(false);
    Application::s_application->SetDrawAll(true);
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::ContextNone, -1);
    Script *const script = ScriptManager::getInstance()->getScriptFromName("MainMenuLooping0_Script", Script::TYPE_0);
    if (script) {
        script->run();
        script->update(0);
    }
    ScriptManager::s_isInMenu = true;
    CHudManager::getInstance()->hide();
    CHudManager::getInstance()->lock();
    StateMachine::s_isInMainMenu = true;
    CameraManager::getInstance()->touchScreenInputs = false;
    const glitch::core::vector3d<float> position(-1000000.0f, 1000000.0f, 0.0f);
    const glitch::core::vector3d<float> up(0.0f, 1.0f, 0.0f);
    const glitch::core::vector3d<float> forward(0.0f, 0.0f, 1.0f);
    SoundManager::getInstance()->setListenerPos(position, up, forward);

    // After an update, collect the alerts that are newer than the last version played.
    char version[16];
    GenerateVersionNumber(version);
    if (g_versionLastPlayed[0] && strcmp(g_versionLastPlayed, version) < 0
        && !glf::Singleton<GameDataFilesMgr>::GetInstance()->unknown_14
        && !Application::s_application->unknown_17b20) {
        ResStream file("./VersionAlert.gmap", 1);
        DataStream stream(file, DataStream::ENDIAN_0);
        const int count = stream.ReadInt();
        for (int i = 0; i < count; ++i) {
            GameString alertVersion;
            stream.Skip(4);
            const int alert = stream.ReadInt();
            stream.ReadString(alertVersion);
            if (strcmp(g_versionLastPlayed, alertVersion.c_str()) < 0)
                alerts.push_back(alert);
        }
        strcpy(g_versionLastPlayed, version);
    }
    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}

GSMain::MainMenu::~MainMenu()
{
    CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
    Application::s_application->SetDrawAll(false);
    Application::s_application->SetDrawAll(true);
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::ContextNone, -1);
    ScriptManager::s_isInMenu = false;
    ScriptManager::getInstance()->unlockFrozenScripts();
    ScriptManager::s_fadeTime = -999;
    ScriptManager::s_fadeIntensity = -999;
    StoryManager::getInstance()->missionResumeFadeOut();
    StateMachine::s_isInMainMenu = false;
    CHudManager::getInstance()->unlock();
    CHudManager::getInstance()->show();
    GS3DStuff::streamingInit();
    CameraManager::getInstance()->touchScreenInputs = true;
}

// Shows the pending alerts one after another, oldest first.
void GSMain::MainMenu::update(GSMain *state)
{
    MainMenuLayout *const layout = MenuMgr::getInstance()->mainMenu;
    if (!alerts.empty() && !layout->isUpdateMessage() && !layout->isAlertVisible()) {
        layout->showAlert(alerts.front());
        std::reverse(alerts.begin(), alerts.end());
        alerts.pop_back();
        std::reverse(alerts.begin(), alerts.end());
    }
    if (state->menu->isClosingMainMenu)
        StateMachine::getInstance()->popState();
}
