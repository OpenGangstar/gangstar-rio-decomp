// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::resumeGame, apart from Application.cpp because AddEvent is expanded in it. Member
// names are inferred from use; unknown_ members are named after their offset.

#include "ApplicationTracking.h"

extern "C" {
int puts(const char *text);
double floor(double value);
}

template <class T> class GameAllocator {};

namespace std {
template <class T>
class vector<T, GameAllocator<T> > {
public:
    unsigned int size() const;
    T &back() { return m_finish[-1]; }

private:
    T *m_start;
    T *m_finish;
    T *m_endOfStorage;
};
}

struct Rtti {
    const char *name; // Role inferred.
    const Rtti *base;
};

class StateMachine;

class StateBase {
public:
    virtual ~StateBase();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *);
    virtual void dtor(const StateMachine *);
    virtual void pause(const StateMachine *);
    virtual void resume(const StateMachine *);
};

class GS3DStuff : public StateBase {
public:
    static bool isInGame();
    static const Rtti sRtti;
};
class GSMain : public StateBase {
public:
    void playMainMenuMusic();
    static const Rtti sRtti;
};
class GSInGameMenu : public StateBase {
public:
    void playIgmMusic();
    static const Rtti sRtti;
};
class GSMoviePlayer : public StateBase { public: static const Rtti sRtti; };
class GSDisclaimer : public StateBase { public: static const Rtti sRtti; };
class GSFailure : public StateBase { public: static const Rtti sRtti; };
class GSBlockingTutorial : public StateBase { public: static const Rtti sRtti; };
class GSSideMissionMenu : public StateBase { public: static const Rtti sRtti; };
class GSMissionIntro : public StateBase { public: static const Rtti sRtti; };
class GSBustedMenu : public StateBase { public: static const Rtti sRtti; };

namespace glf {

template <class To, class From>
inline To *DynamicCast(From *object)
{
    if (!object)
        return 0;
    for (const Rtti *type = object->GetRtti(); type; type = type->base) {
        if (type == &To::sRtti)
            return static_cast<To *>(object);
    }
    return 0;
}
template <> GSMain *DynamicCast<GSMain, StateBase>(StateBase *object);
template <> GSInGameMenu *DynamicCast<GSInGameMenu, StateBase>(StateBase *object);

class App {
public:
    virtual ~App();

    int GetDisplayStatus(int display);
    void ConnectDisplay(int display);

private:
    unsigned char unknown_00004[96916];
};

}

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
    void wakeupCurrentState();
    template <class State> State *getStateT();
    template <class State> bool isState() { return glf::DynamicCast<State>(currentState()) != 0; }

    static bool s_isInClothesShop;
    static bool s_isInWeaponShopMenu;
    static bool s_isInCarRentalMenu;

private:
    StateBase *currentState() { return m_states.size() ? m_states.back() : 0; }

    int unknown_00[4];
    std::vector<StateBase *, GameAllocator<StateBase *> > m_states;
};
template <> bool StateMachine::isState<GS3DStuff>();

class Script {
public:
    enum eType {
        TYPE_0
    };

    void runNow();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    bool isInBdaeCinematic() const;
    void resume();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    static void signalBackFromInterrupt();
    void resumeAllSounds();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    void *unknown_04;
};

class Tracking {
public:
    static Tracking *getInstance();
    void loadAndApply();
};

class ITimer {
public:
    virtual void unknown_v00();
    virtual void unknown_v04();
    virtual void unknown_v08();
    virtual int getTime();
};

class IDevice {
public:
    ITimer *getTimer() const { return m_timer; }

private:
    int unknown_00[7];
    ITimer *m_timer;
};

extern bool gFirstFrame;
extern bool gIsSuspended;
extern bool g_wasInterrupted;
extern bool g_AllowDualScreen;
extern bool g_resumeFromPushNotification;
extern bool g_popUpPromoLink;
extern int g_sessionCounter;
extern double g_lastSessionTime;
extern double g_sessionStartTime;
extern unsigned int g_trakingCash;
extern unsigned int g_trakingRespectLevel;

class Application : public glf::App {
public:
    void resumeGame();
    static unsigned int getTime();

    static int g_sleepTimer;
    static bool s_inInterrupt;

private:
    unsigned char unknown_17a98[36];
    IDevice *m_device;
    unsigned char unknown_17ac0[72];
    int m_lastTime;
    unsigned char unknown_17b0c[10];
    bool m_displayConnected;
};

// Restores scripts, music and menus after an interruption and reports the new session.
void Application::resumeGame()
{
    if (!s_inInterrupt || gFirstFrame)
        return;
    SoundManager::signalBackFromInterrupt();
    if (StateMachine::getInstance()->isState<GS3DStuff>())
        glf::DynamicCast<GS3DStuff>(StateMachine::getInstance()->getState())->resume(0);
    m_lastTime = m_device->getTimer()->getTime() - 1;
    s_inInterrupt = false;
    g_wasInterrupted = true;
    g_sleepTimer = 0;
    gIsSuspended = false;

    const bool inCinematic = ScriptManager::getInstance()->isInCinematic() || ScriptManager::getInstance()->isInBdaeCinematic();
    if (inCinematic) {
        ScriptManager::getInstance()->isInCinematic();
        ScriptManager::getInstance()->isInBdaeCinematic();
        ScriptManager::getInstance()->resume();
    }

    if (!StateMachine::getInstance()->isState<GSMoviePlayer>()) {
        if (glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState())) {
            glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState())->playMainMenuMusic();
        } else if (!glf::DynamicCast<GSDisclaimer>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSFailure>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSBlockingTutorial>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSSideMissionMenu>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSMissionIntro>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSBustedMenu>(StateMachine::getInstance()->getState())) {
            void *const menu = MenuMgr::getInstance()->unknown_04;
            if (menu && !inCinematic) {
                if (!glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState())) {
                    const bool inGame = GS3DStuff::isInGame();
                    if (!StateMachine::s_isInClothesShop && !StateMachine::s_isInWeaponShopMenu && !StateMachine::s_isInCarRentalMenu && inGame)
                        ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0)->runNow();
                    else
                        StateMachine::getInstance()->wakeupCurrentState();
                }
            }
            if (inCinematic)
                SoundManager::getInstance()->resumeAllSounds();
        }
    }
    if (StateMachine::getInstance()->isState<GSInGameMenu>())
        StateMachine::getInstance()->getStateT<GSInGameMenu>()->playIgmMusic();

    g_AllowDualScreen = true;
    const int displayStatus = GetDisplayStatus(1);
    if (displayStatus == 0) {
        puts("DISPLAY UNAVAILABLE ON RESUME");
        m_displayConnected = false;
    } else if (displayStatus == 2) {
        puts("DISPLAY CONNECTED ON RESUME");
        ConnectDisplay(1);
    }

    Tracking::getInstance()->loadAndApply();
    const unsigned int now = getTime();
    double minutesAway = 0;
    if (++g_sessionCounter != 1 && now > g_lastSessionTime)
        minutesAway = floor((now - g_lastSessionTime) / 60000.0 + 0.5);
    if (g_resumeFromPushNotification) {
        int source = 20876;
        if (g_popUpPromoLink)
            source = 9195;
        glot::TrackingManager::GetInstance()->AddEvent(20972, glot::eventPriorityHigh, source,
            floor((getTime() - g_sessionStartTime) / 1000.0 + 0.5), minutesAway, g_trakingCash, g_trakingRespectLevel,
            g_sessionCounter, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
        g_resumeFromPushNotification = false;
    } else {
        glot::TrackingManager *const tracking = glot::TrackingManager::GetInstance();
        tracking->AddEvent(9173, glot::eventPriorityNormal,
            floor((getTime() - g_sessionStartTime) / 1000.0 + 0.5), g_trakingCash, g_trakingRespectLevel, minutesAway,
            g_sessionCounter, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    }
}
