// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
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
    unsigned int price;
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

const Rtti &GSFailSkipMenu::GetRtti() const
{
    return sRtti;
}

GSFailSkipMenu::GSFailSkipMenu() : offer(OFFER_NONE)
{
}

GSFailSkipMenu::~GSFailSkipMenu()
{
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->clearAllText();
}

void GSFailSkipMenu::ctor(const StateMachine *)
{
    if (gPhonePerf && gPhonePerf->unknown_10e)
        MenuMgr::getInstance()->ApplyPostEffect();
    StateMachine::s_isInBlockingtuto = true;
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->hide();
    if (MenuMgr::getInstance()->inGameText) {
        Mission *mission = StoryManager::getInstance()->mission;
        mission->decode();
        const int freeSkips = mission->freeSkips;
        const unsigned int price = Application::GetInstance()->shopItemManager->getShopItemByName(SKIP_ITEM)->price;
        char text[1080];
        if (freeSkips > 0) {
            offer = OFFER_FREE;
            sprintf(text, Application::GetInstance()->stringManager->getString(12866), freeSkips);
        } else if (Player::s_player->getCash() >= static_cast<int>(price)) {
            offer = OFFER_BUY;
            const char *format = Application::GetInstance()->stringManager->getString(12867);
            sprintf(text, format, Application::GetInstance()->stringManager->formatAmount(price, true, true));
        } else {
            offer = OFFER_CASH_SHOP;
            const char *format = Application::GetInstance()->stringManager->getString(12868);
            sprintf(text, format, Application::GetInstance()->stringManager->formatAmount(price, true, true));
        }
        MenuMgr::getInstance()->inGameText->showMissionSkipBox(text);
    }
}

void GSFailSkipMenu::dtor(const StateMachine *)
{
    StateMachine::s_isInBlockingtuto = false;
    ScriptManager::getInstance()->resume();
    CHudManager::getInstance()->show();
    if (s_goingToCashShop) {
        MenuMgr::getInstance()->unknown_e4 = 4;
        SoundManager::getInstance()->pauseAllSounds();
        CHudManager::getInstance()->deactivateScreen();
        CHudManager::getInstance()->lock();
        SoundManager::getInstance()->playMenuSound("menu_pause", false);
        Script *script = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0);
        script->run();
        script->update(0);
    }
}

void GSFailSkipMenu::update(StateMachine *)
{
    if (!MenuMgr::getInstance()->answered)
        return;
    if (MenuMgr::getInstance()->answer == MenuMgr::ANSWER_YES) {
        switch (offer) {
        case OFFER_FREE:
            ++s_step;
            break;
        case OFFER_BUY: {
            const int price = Application::GetInstance()->shopItemManager->getShopItemByName(SKIP_ITEM)->price;
            const int item = Application::GetInstance()->shopItemManager->getShopItemByName(SKIP_ITEM)->trackingId;
            Player::s_player->subCash(price);
            glot::TrackingManager::GetInstance()->trackSkip(9012, item, Player::s_player->level + 1, price,
                                                            Player::s_player->getCash());
            s_timer = Application::getTime();
            ++s_step;
            break;
        }
        case OFFER_CASH_SHOP:
            s_step = 0;
            s_goingToCashShop = true;
            break;
        }
        SoundManager::getInstance()->playMenuSound("menu_ok", false);
    } else {
        s_step = 0;
        SoundManager::getInstance()->playMenuSound("menu_back", false);
    }
    resetMissionFailedCount(false);
    MenuMgr::getInstance()->clearAnswer();
    StateMachine::getInstance()->popState();
}

void GSFailSkipMenu::draw(const StateMachine *)
{
}

void GSFailSkipMenu::draw2d(const StateMachine *)
{
}

void GSFailSkipMenu::addMissionFailedCount()
{
    if (Player::s_player && Player::s_player->level != -1)
        ++s_missionFailedCount;
}

void GSFailSkipMenu::resetMissionFailedCount(bool resetStep)
{
    s_missionFailedCount = 0;
    if (resetStep)
        s_step = 0;
}

int GSFailSkipMenu::getMissionFailedCount()
{
    return s_missionFailedCount;
}
