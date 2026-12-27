// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/ui/GSBlockingTutorial.cpp; logic follows Rio.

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
    void closeTutorial();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void ApplyPostEffect();

    int unknown_00;
    InGameTextLayout *m_textLayout;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void pauseAllSfx();
    void resumeAllSfx();
    void beginCutscene();
    void endCutscene();
};

class GSBlockingTutorial : public StateBase {
public:
    GSBlockingTutorial();
    virtual ~GSBlockingTutorial();
    __attribute__((used)) virtual const Rtti *GetRtti() const { return &sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);

    static const Rtti sRtti;
};

GSBlockingTutorial::GSBlockingTutorial()
{
    SoundManager::getInstance()->pauseAllSfx();
}

GSBlockingTutorial::~GSBlockingTutorial()
{
    SoundManager::getInstance()->resumeAllSfx();
}

void GSBlockingTutorial::ctor(const StateMachine *)
{
    if (gPhonePerf && gPhonePerf->unknown_10e)
        MenuMgr::getInstance()->ApplyPostEffect();

    TouchScreenBase *touchScreen = TouchScreenBase::s_touchScreenBase;
    StateMachine::s_isInBlockingtuto = true;
    touchScreen->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->lock();
    if (MenuMgr::getInstance()->m_textLayout)
        MenuMgr::getInstance()->m_textLayout->closeTutorial();
    SoundManager::getInstance()->beginCutscene();
}

void GSBlockingTutorial::dtor(const StateMachine *)
{
    StateMachine::s_isInBlockingtuto = false;
    SoundManager::getInstance()->endCutscene();
    CHudManager::getInstance()->unlock();
    ScriptManager::getInstance()->resume();
}

void GSBlockingTutorial::update(StateMachine *)
{
}
