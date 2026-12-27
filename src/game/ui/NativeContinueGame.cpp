// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef unsigned int size_t;
void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace gameswf {
struct FunctionCall;
}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stopLowFpsMusic();
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

// Not named in retail.
void trackEvent(glot::TrackingManager *manager, int event, int value);

class GameDataFilesMgr {
public:
    unsigned char unknown_00[20];
    bool unknown_14;
};

namespace glf {
template <class T>
class Singleton {
public:
    static T *GetInstance();
};
}

class StoryManager {
public:
    static StoryManager *getInstance();
    bool gameLoad(bool unknown);
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class Application {
public:
    static Application *s_application;

    void cleanAllReleasedGamePadBtns();
    void GetScreenDimensions(int &width, int &height) const;
};

class Player {
public:
    enum eContext { CONTEXT_ANY = -1 };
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
    void showLoading();
    Script *getScriptFromName(const char *name, Script::eType type) const;
    void freezeRunningScripts(const Script *except, Player::eContext context, int unknown);
};

class InGameTextLayout {
public:
    InGameTextLayout();

private:
    int unknown_00[11];
};

class UnderlayLayout {
public:
    UnderlayLayout();

private:
    int unknown_00[3];
};

class MainMenuLayout {
public:
    void showAlert(int message);
};

#define NATIVE_MENU_MGR_FILE "../../sources_spec/game/menus/NativeMenuMgr.h"

class MenuMgr {
public:
    static MenuMgr *getInstance();

    void createUnderlay()
    {
        if (!m_underlay)
            m_underlay = new (NATIVE_MENU_MGR_FILE, 1022, 1) UnderlayLayout;
    }
    void createInGameText()
    {
        if (!m_inGameText)
            m_inGameText = new (NATIVE_MENU_MGR_FILE, 1040, 1) InGameTextLayout;
    }

    int unknown_00;
    InGameTextLayout *m_inGameText;
    int unknown_08;
    UnderlayLayout *m_underlay;
    MainMenuLayout *m_mainMenu;
    unsigned char unknown_14[160];
    bool unknown_b4;
};

extern int iWidth;
extern int iHeight;
extern bool g_Loading;
extern bool gIsStreamingEnabled;
extern bool gFromContinueGame;
extern int g_trakingRespectLevel;

// Loads the saved game, or reports the failure and returns to the menu script.
void NativeContinueGame(const gameswf::FunctionCall &)
{
    Application::s_application->cleanAllReleasedGamePadBtns();
    Application::s_application->GetScreenDimensions(iWidth, iHeight);
    if (glf::Singleton<GameDataFilesMgr>::GetInstance()->unknown_14)
        return;
    if (!StoryManager::getInstance()->gameLoad(false)) {
        MenuMgr::getInstance()->m_mainMenu->showAlert(16391);
        Script *script = ScriptManager::getInstance()->getScriptFromName("MainMenuLooping0_Script", Script::TYPE_0);
        if (script) {
            ScriptManager::getInstance()->freezeRunningScripts(0, Player::CONTEXT_ANY, -1);
            script->run();
            script->update(0);
        }
        return;
    }
        g_Loading = true;
        gIsStreamingEnabled = true;
        StateMachine::s_isInMainMenu = false;
        SoundManager::getInstance()->stopLowFpsMusic();
        trackEvent(glot::TrackingManager::GetInstance(), 8940, g_trakingRespectLevel);
        MenuMgr::getInstance()->createInGameText();
        MenuMgr::getInstance()->createUnderlay();
        MenuMgr::getInstance()->unknown_b4 = true;
        ScriptManager::getInstance()->showLoading();
        gFromContinueGame = true;
}
