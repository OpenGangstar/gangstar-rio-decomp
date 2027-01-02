// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=1300
//
// 0x3c4378: 8808 bytes, retail 8912. The calls, the events and their arguments equal retail.
// Retail places several cold blocks (the exit countdown and the main menu that is closing)
// elsewhere, and other registers and spill slots follow from the block order.
//
// What retail implies about the block frequencies. The five string destructors of the device
// information are inlined in retail and are calls here: the block runs with a frequency of 0.04
// of the function, and GCC leaves calls below 0.10 out of line, so the frequency in retail is
// between 0.10 and 0.20 (the destructors of the string arguments, at half of it, are calls in
// both). The eight stack bytes of each inlined destructor account for the larger frame. The
// block with the preferences must have at least 0.20, because retail keeps it in line. Both
// follow if the tests of unknown_0e and g_gameLaunched are predicted at 50% and not at 29%, the
// value for a branch that starts with a call. The stack slots show that the branch for the push
// notification is the first one in the source, although retail places the other one first.
//
// Without effect on this draft: an explicit instance of std::queue<glot::CollectedEvent *>::push, which gives
// GSWeaponShopMenu::dtor its spill slots, the same for push_back and for the string destructor, and an implicit
// destructor of DeviceInfo. A second user of DeviceInfo moves the size away from retail (8772 bytes).
//
// Round 10: attempts used up (nine sets of variants, 51 builds, where the limit is six). Sections of 400 bytes in
// percent, "registers" counts instructions that differ only in registers or stack offsets:
//   offset           equal   registers  different  content
//   0x0              67      10         23         alerts, preferences
//   0x190            54      7          39         inner state, update message
//   0x320            39      24         37         start of the first event
//   0x4b0 to 0xaf0   50-76   23-30      0-26       arguments of the first event
//   0xc80 to 0xfa0   51-80   13-37      0-12       rest of the first event
//   0x1130 to 0x1db0 0       0          100        second event, which stands at another place here
//   0x1f40 to 0x2260 19-47   4-34       3-45       end of the second event, cold blocks
// The frame is 1444 bytes, retail 1476. Retail stores unknown_0c before unknown_0d; here GCC reverses them.
// The 29% come from GCC's call heuristic, which reads only the first block of the branch. With a marker test in front
// of the preferences (a diagnosis, not a source form) 1649 instructions instead of 808 are equal and the second event
// stands where retail has it. A marker at g_gameLaunched too gives 50%: the five destructors are then expanded, but
// the test of the exit countdown moves and only 533 are equal. So the first prediction is settled, the second is not.
// Without gain: helpers for the block of g_gameLaunched and for the preferences block (early return or nested), also
// with -fno-early-inlining, which gives the frame of retail but 475 equal; labels and scope objects before the calls;
// a used destructor of DeviceInfo; the other order of the push branch.
//
// Round 11 (six sets, attempts used up): the inline predicate isFirstUpdate() inside "&&" goes through a temporary, so
// both of its tests get 50% and the preferences block 0.29 of the function. This natural form gives 1637 equal, 355
// registers and 234 different instructions (before: 808, 299 and 1119). It replaces the marker test of round 10, and the
// tables above describe the older source. A local bool or a predicate for the whole condition gives the same code.
// The first 400 bytes are now equal but for two instructions. Left: the destructors of the strings in DeviceInfo, which
// retail expands, the stack slots that follow from them (frame 1444, retail 1476), and the end of the second event.
// A higher frequency does not explain these destructors: with 50% for either test the block of g_gameLaunched
// leaves retail's place and only 420 to 525 instructions are equal. They may be expanded inside ~DeviceInfo first, and
// that one later; 11 forms of the two destructors, helpers with an early return and -fno-early-inlining did not give it.
// Helpers for the event block with -fno-early-inlining give retail's frame, but at most 511 equal instructions.
//
// Round 12 (six sets, attempts used up). The two events go through the short overloads of AddEvent in
// GSMainTracking.h, so the device string is copied twice per event, as in retail (the draft copied it once).
// The source as it stands gives 1608 equal, 399 registers and 219 different instructions (before: 1637, 355 and 234);
// it is kept because retail's second copy of the string proves it.
// Diagnosis, not a source form: with "--param hot-bb-frequency-fraction=1300", which lowers GCC's limit for unlikely
// calls from 0.100 to 0.077, GCC expands the five string destructors of DeviceInfo at their present frequency of 0.084.
// The frame is then retail's (1472 + 4 bytes), and 2064 instructions are equal, 14 differ in registers and 148 differ.
// So ~DeviceInfo needs no special form: its block needs a frequency of at least 0.10. Sections of that build:
//   exact            0x0, 0x320 to 0x4b0, 0x7d0 to 0xe10, 0x12c0 to 0x1db0
//   0x190            80 equal, 15 different: literal pool, order of the first push branch
//   0x640            74 equal, 26 different: literal pool only
//   0xfa0, 0x1130    96 and 48 equal: retail has the release of the device information here, this build at 0x1f94
//   0x1f40 to 0x2260 the same block, and the cold blocks behind it in another order
// Natural forms that reach 0.10 move the second event away: a bool for the whole condition followed by a null test
// gives retail's frame and 1220 equal; a null test behind g_gameLaunched gives the frame and 1098. Also without gain:
// early returns in a helper for the preferences (727), and other forms of the source and session time in the events.
// The inverted test of g_sessionCounter for the minutes is exact in the diagnosis.
//
// GSMain::update, apart from src/game/app/GSMain.cpp because the event tracker needs the strings of the
// standard library. The class views are partial; the parameters of the events are named after
// the values that are passed.

#include "../../src/game/app/GSMainTracking.h"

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
    ~DeviceInfo() {}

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
    if (menu->isMusicAllowed && g_NewVersionAvailable && !Application::s_application->unknown_17b20 && !unknown_0d) {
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
            ++g_sessionCounter;
            g_sessionStartTime = Application::getTime();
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
