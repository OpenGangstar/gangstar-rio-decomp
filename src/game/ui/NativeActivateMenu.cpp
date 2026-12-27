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

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[10];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
};

// File-local in retail.
vox::EmitterHandle PlaySound(SoundManager *manager, const char *name);

class GameDataFilesMgr {
public:
    unsigned char unknown_00[20];
    bool unknown_14;
};

class StateBase;

namespace glf {

template <class T>
class Singleton {
public:
    static T *GetInstance();
};

template <class T, class U>
T *DynamicCast(U *object);

bool AndroidCheckAcceptPP();

}

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();

    static bool s_isInSplashScreen;
    static bool s_isBeforSplashScreen;
    static bool s_isDisclaimerPopup;
};

struct MainScreen {
    unsigned char unknown_00[183];
    bool unknown_b7;
};

class GSMain {
public:
    class MainMenu {
    public:
        MainMenu();
        virtual ~MainMenu();

    private:
        int unknown_04[6];
    };

    void setMenu(MainMenu *menu) { m_menu = menu; }

    int unknown_00;
    MainMenu *m_menu;
    MainScreen *m_screen;
};

class TouchScreenBase {
public:
    void disable();
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96980];
    TouchScreenBase *m_touchScreen;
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
    void showPopDisclaimer();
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
};

extern bool g_showNothingUntilFirstCinematicHasLoaded;
void setDisableKey();

void NativeActivateMenu(const gameswf::FunctionCall &)
{
    if (glf::Singleton<GameDataFilesMgr>::GetInstance()->unknown_14)
        return;
    setDisableKey();
    PlaySound(SoundManager::getInstance(), "menu_ok");
    glf::DynamicCast<GSMain, StateBase>(StateMachine::getInstance()->getState())->m_screen->unknown_b7 = true;
    GSMain *main = glf::DynamicCast<GSMain, StateBase>(StateMachine::getInstance()->getState());
    delete main->m_menu;
    main->m_menu = new GSMain::MainMenu;
    g_showNothingUntilFirstCinematicHasLoaded = true;
    Application::s_application->m_touchScreen->disable();
    if (!MenuMgr::getInstance()->m_inGameText)
        MenuMgr::getInstance()->createInGameText();
    if (!MenuMgr::getInstance()->m_underlay)
        MenuMgr::getInstance()->createUnderlay();
    StateMachine::s_isInSplashScreen = false;
    StateMachine::s_isBeforSplashScreen = false;
    if (!glf::AndroidCheckAcceptPP()) {
        StateMachine::s_isDisclaimerPopup = true;
        MenuMgr::getInstance()->m_mainMenu->showPopDisclaimer();
    }
}
