// FLAGS: -fno-strict-aliasing
struct Rtti {
    const char *m_name;
    const Rtti *m_parent;
};

class StateMachine;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    double getTimeStamp() const;
    void popState();

    static bool s_isInBlockingtuto;
};

struct PhonePerf {
    unsigned char unknown_000[270];
    bool unknown_10e;
};

extern PhonePerf *gPhonePerf;

class TouchScreenBase {
public:
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void pause();
    void resume();
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void lock();
    void unlock();
};

class InGameTextLayout {
public:
    virtual ~InGameTextLayout();
    virtual void Update(int elapsed);
    void hideReviewPopup();
    void clearAllText();
    void showReviewPopup();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void ApplyPostEffect();

    int unknown_00;
    InGameTextLayout *m_textLayout;
    unsigned char unknown_08[180];
    bool m_isReviewAnswered;
    int m_reviewAnswer;
    unsigned char unknown_c4[52];
    bool m_isReviewVisible; // name uncertain
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void pauseAllSfx();
    void resumeAllSfx();
    void beginCutscene();
    void endCutscene();
};

namespace glf {
void AndroidRateGame();
}

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    void trackEvent(int event, int value); // not named in retail
};
}

class Player {
public:
    static Player *s_player;

    unsigned char unknown_00[1660];
    int unknown_67c;
};

class GSBlockingReviewPopup : public StateBase {
public:
    GSBlockingReviewPopup();
    virtual ~GSBlockingReviewPopup();
    __attribute__((used)) virtual const Rtti *GetRtti() const { return &sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);

    static const Rtti sRtti;
};

GSBlockingReviewPopup::GSBlockingReviewPopup()
{
    SoundManager::getInstance()->pauseAllSfx();
}

GSBlockingReviewPopup::~GSBlockingReviewPopup()
{
    SoundManager::getInstance()->resumeAllSfx();
}

void GSBlockingReviewPopup::ctor(const StateMachine *)
{
    if (gPhonePerf && gPhonePerf->unknown_10e)
        MenuMgr::getInstance()->ApplyPostEffect();

    TouchScreenBase *touchScreen = TouchScreenBase::s_touchScreenBase;
    StateMachine::s_isInBlockingtuto = true;
    touchScreen->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->lock();
    if (MenuMgr::getInstance()->m_textLayout) {
        MenuMgr::getInstance()->m_textLayout->clearAllText();
        MenuMgr::getInstance()->m_textLayout->showReviewPopup();
    }
    SoundManager::getInstance()->beginCutscene();
}

void GSBlockingReviewPopup::dtor(const StateMachine *)
{
    StateMachine::s_isInBlockingtuto = false;
    SoundManager::getInstance()->endCutscene();
    CHudManager::getInstance()->unlock();
    ScriptManager::getInstance()->resume();
}

void GSBlockingReviewPopup::update(StateMachine *machine)
{
    if (MenuMgr::getInstance()->m_textLayout)
        MenuMgr::getInstance()->m_textLayout->Update((int)machine->getTimeStamp());
    if (!MenuMgr::getInstance()->m_isReviewAnswered)
        return;
    const int answer = MenuMgr::getInstance()->m_reviewAnswer;
    if (answer == 2) {
        glf::AndroidRateGame();
        glot::TrackingManager::GetInstance()->trackEvent(29589, Player::s_player->unknown_67c + 1);
    }
    if (answer == 1) {
        glot::TrackingManager::GetInstance()->trackEvent(29590, Player::s_player->unknown_67c + 1);
    }
    if (answer == 3) {
        glot::TrackingManager::GetInstance()->trackEvent(29591, Player::s_player->unknown_67c + 1);
    }
    if (MenuMgr::getInstance()->m_textLayout) {
        MenuMgr *const menu = MenuMgr::getInstance();
        menu->m_isReviewAnswered = false;
        menu->m_reviewAnswer = 0;
        menu->m_isReviewVisible = false;
        MenuMgr::getInstance()->m_textLayout->hideReviewPopup();
    }
    StateMachine::getInstance()->popState();
}
