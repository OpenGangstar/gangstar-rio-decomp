// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void *operator new(unsigned int size);
void operator delete(void *) throw();

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);

inline void *operator new(unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

class Rtti;
class StateMachine;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const = 0;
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

    static bool s_isMissionIntro;
};

class TouchScreenBase {
public:
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    void SetDrawAll(bool enabled);

    static Application *s_application;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(const char *name, float fadeTime);
    float getSfxVolume() const;
    void setSfxVolume(float volume);
    void playPriorityAudio(const char *name, bool loop);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void resume();
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void show();
    void deactivateScreen();
};

class InGameTextLayout {
public:
    void clearAllText();
};

class MissionIntroLayout {
public:
    MissionIntroLayout();
    virtual ~MissionIntroLayout();
    virtual void Update(int time);
    virtual void Render();

private:
    unsigned char unknown_04[8];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    void createMissionIntroLayout()
    {
        inGameText->clearAllText();
        if (!missionIntro)
            missionIntro = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1196, 1) MissionIntroLayout;
    }

    void deleteMissionIntroLayout()
    {
        delete missionIntro;
        missionIntro = 0;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[28];
    MissionIntroLayout *missionIntro;
};

class GSMissionIntro : public StateBase {
public:
    GSMissionIntro();
    virtual ~GSMissionIntro();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

    void setTitle(int text);
    int getTitle();

    static const Rtti sRtti;

private:
    float savedSfxVolume;
    int title;
};

const Rtti *GSMissionIntro::GetRtti() const
{
    return &sRtti;
}

GSMissionIntro::GSMissionIntro() : savedSfxVolume(0.0f)
{
    TouchScreenBase::s_touchScreenBase->clear();
    CHudManager::getInstance()->hide();
    CHudManager::getInstance()->deactivateScreen();
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->clearAllText();
    MenuMgr::getInstance()->createMissionIntroLayout();
    StateMachine::s_isMissionIntro = true;
}

GSMissionIntro::~GSMissionIntro()
{
    CHudManager::getInstance()->show();
    ScriptManager::getInstance()->resume();
    MenuMgr::getInstance()->deleteMissionIntroLayout();
    Application::GetInstance()->SetDrawAll(true);
    StateMachine::s_isMissionIntro = false;
}

// The effects stay silent while the mission start sound plays.
void GSMissionIntro::ctor(const StateMachine *)
{
    SoundManager *sounds = SoundManager::getInstance();
    sounds->stop("mission_end", 0.0f);
    sounds->stop("mission_start", 0.0f);
    savedSfxVolume = sounds->getSfxVolume();
    sounds->setSfxVolume(0.0f);
    SoundManager::getInstance()->playPriorityAudio("mission_start", false);
}

void GSMissionIntro::dtor(const StateMachine *)
{
    SoundManager::getInstance()->setSfxVolume(savedSfxVolume);
}

void GSMissionIntro::update(StateMachine *)
{
    MenuMgr::getInstance()->missionIntro->Update((int)StateMachine::getInstance()->getTimeStamp());
}

void GSMissionIntro::draw(const StateMachine *)
{
}

void GSMissionIntro::draw2d(const StateMachine *)
{
    MenuMgr::getInstance()->missionIntro->Render();
}

void GSMissionIntro::setTitle(int text)
{
    title = text;
}

int GSMissionIntro::getTitle()
{
    return title;
}
