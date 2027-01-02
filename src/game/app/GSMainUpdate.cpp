// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=1300
//
// The last parameter is fitted and only the matching bytes support it. Every value from 1177 to 2325 gives the same code.
// It lowers GCC's limit for unlikely calls, so that the five string destructors of DeviceInfo are expanded as in retail
// (estimated frequency 0.084 of the function) and those of the event arguments (0.042) stay calls. The default limit is
// 0.100. No source form was found that raises the first estimate without moving other blocks.
//
// Forms that decide the block order:
// - isFirstUpdate() is an inline predicate inside "&&".
// - The first three conditions of the update message are in a local bool.
// - The events use the short overloads of AddEvent, which copy the string argument a second time.
//
// GSMain::update, apart from src/game/app/GSMain.cpp because the event tracker needs the strings of the
// standard library. The class views are partial; the parameters of the events are named after
// the values that are passed.

#include "GSMainTracking.h"

extern "C" {
void exit(int status) __attribute__((noreturn));
double floor(double value);
}

namespace glf {
template <class T>
class Singleton {
public:
    static T *GetInstance();
};
}

class StateMachine {
public:
    double getTimeStamp() const;

    static bool s_isInMainMenu;
};

class StateBase {
public:
    virtual ~StateBase();
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int level; // inferred: the shop reports it plus one
};

class Application {
public:
    static unsigned int getTime();

    static Application *s_application;
    static bool s_isCount;
    static int g_numLaunch;

    unsigned char unknown_00[97017];
    bool isAlertClosed; // inferred
    unsigned char unknown_17afa[38];
    bool unknown_17b20;
};

class GameDataFilesMgr {
public:
    unsigned char unknown_00[20];
    bool unknown_14;
};

class MainMenuLayout {
public:
    virtual ~MainMenuLayout();
    virtual void Update(int elapsed);
    void showAlert(int alert);
    void showUpdateMessage();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[16];
    MainMenuLayout *mainMenu;
    unsigned char unknown_14[160];
    bool isClosingMainMenu;
    bool isMusicAllowed;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    void LoadAndApply(bool unknown);

private:
    int unknown_00[2];
};

class Tracking {
public:
    static Tracking *getInstance();
    bool loadAndApply();
};

struct DeviceInfo {
    std::string model;
    std::string unknown_04;
    std::string unknown_08;
    std::string languages;
    std::string firmware;
};

DeviceInfo RetrieveDeviceInfo();

extern bool g_NewVersionAvailable;
extern bool g_NewVersionAvailableMsgShow;
extern bool g_gameLaunched;
extern bool g_startFromPushNotification;
extern bool g_popUpPromoLink;
extern int g_sessionCounter;
extern double g_sessionStartTime;
extern double g_lastSessionTime;
extern double g_lastSessionDuration;
extern unsigned int g_trakingCash;
extern unsigned int g_trakingRespectLevel;

class GSMain : public StateBase {
public:
    class IntraState {
    public:
        virtual ~IntraState();
        virtual void update(GSMain *state) = 0;
    };

    virtual ~GSMain();
    virtual void update(StateMachine *machine);

private:
    IntraState *state;
    MenuMgr *menu;
    bool unknown_0c;
    bool unknown_0d;
    bool isFirstUpdate() const { return !unknown_0e; } // inferred: no symbol

    bool unknown_0e;
};

// Reports the start of the game to the event tracker once and updates the menu and the inner state.
void GSMain::update(StateMachine *machine)
{
    if (menu->isMusicAllowed && Application::s_application->unknown_17b20) {
        if (!unknown_0d) {
            unknown_0d = true;
            unknown_0c = true;
            menu->mainMenu->showAlert(16391);
        } else if (Application::s_application->isAlertClosed) {
            exit(1);
        }
    }
    if (menu->isMusicAllowed && glf::Singleton<GameDataFilesMgr>::GetInstance()->unknown_14) {
        if (!unknown_0d) {
            unknown_0d = true;
            unknown_0c = true;
            menu->mainMenu->showAlert(16389);
        } else if (Application::s_application->isAlertClosed) {
            exit(1);
        }
    }
    const bool isUpdateAvailable = menu->isMusicAllowed && g_NewVersionAvailable && !Application::s_application->unknown_17b20;
    if (isUpdateAvailable && !unknown_0d) {
        MainMenuLayout *const mainMenu = MenuMgr::getInstance()->mainMenu;
        if (mainMenu && StateMachine::s_isInMainMenu && !g_NewVersionAvailableMsgShow) {
            mainMenu->showUpdateMessage();
            g_NewVersionAvailable = false;
            g_NewVersionAvailableMsgShow = true;
        }
    }
    if (menu->isMusicAllowed && isFirstUpdate()) {
        Preferences preferences;
        preferences.LoadAndApply(false);
        unknown_0e = true;
        if (!Application::s_isCount) {
            Application::s_isCount = true;
            ++Application::g_numLaunch;
        }
        if (g_gameLaunched) {
            Tracking::getInstance()->loadAndApply();
            g_sessionStartTime = Application::getTime();
            ++g_sessionCounter;
            double sinceLastSession = Application::getTime();
            if (sinceLastSession > g_lastSessionTime)
                sinceLastSession -= g_lastSessionTime;
            else
                sinceLastSession = 0;
            DeviceInfo info = RetrieveDeviceInfo();
            if (g_startFromPushNotification) {
                int source = 20876;
                if (g_popUpPromoLink)
                    source = 9195;
                if (g_sessionCounter == 1)
                    glot::TrackingManager::GetInstance()->AddEvent(20961, glot::eventPriorityNormal, 25532,
                        Player::s_player->level);
                glot::TrackingManager::GetInstance()->AddEvent(9181, glot::eventPriorityHigh, source,
                    g_lastSessionDuration, sinceLastSession, g_trakingCash, g_trakingRespectLevel, info.unknown_08,
                    g_sessionCounter);
                g_startFromPushNotification = false;
            } else {
                double minutes;
                if (g_sessionCounter != 1) {
                    minutes = floor(sinceLastSession / 60000.0 + 0.5);
                } else {
                    glot::TrackingManager::GetInstance()->AddEvent(20961, glot::eventPriorityNormal, 25532,
                        Player::s_player->level);
                    minutes = 0;
                }
                glot::TrackingManager::GetInstance()->AddEvent(9171, glot::eventPriorityNormal,
                    floor(g_lastSessionDuration / 1000.0 + 0.5), g_trakingCash, g_trakingRespectLevel, minutes,
                    info.unknown_08, g_sessionCounter);
            }
            g_gameLaunched = false;
        }
    }
    if (!menu->isClosingMainMenu)
        menu->mainMenu->Update((int)machine->getTimeStamp());
    if (state)
        state->update(this);
}
