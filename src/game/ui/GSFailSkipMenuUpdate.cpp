// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// update is apart from the rest of the class because it needs other parts of the shared classes.
// StateBase's virtuals are declared here but defined in StateBase's own file.
// Class views are partial; the shared declarations follow src/game/ui/GSCarRentalMenu.cpp.
extern "C" int sprintf(char *text, const char *format, ...);

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

class StateMachine;
struct Rtti;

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
    void _pushState(StateBase *state);
    template <class T> T *pushState()
    {
        T *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) T;
        _pushState(state);
        return state;
    }

    static bool s_isInBlockingtuto;
};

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
    void stop(const char *name, float fadeOut);
    void pauseAllSounds();
    vox::EmitterHandle playMenuSound(const char *name, bool looping); // not named in retail
};

class Script {
public:
    enum eType { TYPE_0 = 0 };
    void run();
    void update(int elapsed);

    unsigned char unknown_00[41];
    bool unknown_29;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void pause();
    void resume();
    Script *getScriptFromName(const char *name, Script::eType type) const;

    unsigned char unknown_00[1399];
    bool unknown_577;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void show();
    void hide();
    void lock();
    void deactivateScreen();
};

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;
    void clear();
};

class InGameTextLayout {
public:
    void clearAllText();
    void showMissionSkipBox(const char *text);
};

class MenuMgr {
public:
    enum Answer { ANSWER_NONE = 0, ANSWER_YES = 2 };

    static MenuMgr *getInstance();
    void ApplyPostEffect();
    void clearAnswer()
    {
        answered = false;
        answer = ANSWER_NONE;
        unknown_f8 = false;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[180];
    bool answered;
    int answer;
    unsigned char unknown_c4[32];
    int unknown_e4;
    unsigned char unknown_e8[16];
    bool unknown_f8;
};

class Mission {
public:
    void decode();
    int getState() const;
    void restartLastFailedMission();

    static Script *s_lastFailedMissionScript;
    static int s_lastSkippedMission;

    unsigned char unknown_00[20];
    int id; // The name is a guess.
    unsigned char unknown_18[32];
    int freeSkips; // The name is a guess.
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *mission;
};

struct ShopItem {
    unsigned char unknown_00[8];
    int price;
    unsigned char unknown_0c[12];
    int trackingId;
};

class ShopItemManager {
public:
    ShopItem *getShopItemByName(int item);
};

class StringManager {
public:
    const char *getString(int id) const;
    const char *formatAmount(int amount, bool unknown, bool unknown2) const;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    static unsigned int getTime();

    static Application *s_application;

    unsigned char unknown_00[97000];
    StringManager *stringManager;
    ShopItemManager *shopItemManager;
};

class Player {
public:
    int getCash();
    void subCash(int amount);

    static Player *s_player;

    unsigned char unknown_000[1660];
    int level; // The name is a guess; -1 means not set.
};

struct PhonePerformance {
    unsigned char unknown_00[270];
    bool unknown_10e;
};

extern PhonePerformance *gPhonePerf;

class GS3DStuff {
public:
    static bool isInGame();
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    void trackSkip(int event, int item, int level, int cost, int cash); // not named in retail
};
}

// The box that offers to skip a mission after repeated failures.
class GSFailSkipMenu : public StateBase {
public:
    GSFailSkipMenu();
    virtual ~GSFailSkipMenu();
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

    static void update();
    static void addMissionFailedCount();
    static void resetMissionFailedCount(bool resetStep);
    static int getMissionFailedCount();

    static Rtti sRtti;
    static int s_step;
    static unsigned int s_timer;
    static int s_missionFailedCount;
    static bool s_goingToCashShop;

private:
    enum eOffer { OFFER_NONE = -1, OFFER_FREE = 0, OFFER_BUY = 1, OFFER_CASH_SHOP = 2 };
    enum { SKIP_ITEM = 12433, DELAY = 5000 };

    int offer;
};

// Runs the steps from the third failure to the restarted or skipped mission.
void GSFailSkipMenu::update()
{
    if (!GS3DStuff::isInGame() || (Player::s_player && Player::s_player->level == -1))
        return;
    switch (s_step) {
    case 0:
        if (StoryManager::getInstance()->mission->getState() == 0 && getMissionFailedCount() > 2
            && !s_goingToCashShop) {
            s_timer = Application::getTime();
            ++s_step;
        }
        break;
    case 1:
        if (StoryManager::getInstance()->mission->getState() == 0 && Application::getTime() >= s_timer + DELAY) {
            StateMachine::getInstance()->pushState<GSFailSkipMenu>();
            s_timer = 0;
            ++s_step;
        }
        break;
    case 2:
        break;
    case 3:
        StoryManager::getInstance()->mission->restartLastFailedMission();
        ++s_step;
        break;
    case 4:
        if (!s_timer || Application::getTime() >= s_timer + DELAY) {
            if (StoryManager::getInstance()->mission->getState() == 5) {
                Mission::s_lastSkippedMission = StoryManager::getInstance()->mission->id;
                Mission::s_lastFailedMissionScript->unknown_29 = true;
                ScriptManager::getInstance()->unknown_577 = true;
                s_step = 0;
            }
        }
        break;
    }
}
