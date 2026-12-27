// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/ui/GSMainMenu.cpp; offsets and logic follow Rio.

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
    static bool s_isInMainMenu;
};

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X, Y, Z;
};
}
}

class LevelObject;

class Player {
public:
    enum eContext {
        ContextNone = -1
    };

    static LevelObject *s_player;
};

class TouchScreenBase {
public:
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class Application {
public:
    void SetDrawAll(bool drawAll);

    static Application *s_application;
};

class Script {
public:
    enum eType {
        TypeDefault
    };

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void freezeRunningScripts(const Script *except, Player::eContext context, int mission);
    void unlockFrozenScripts();
    Script *getScriptFromName(const char *name, Script::eType type) const;

    static bool s_isInMenu;
    static int s_fadeTime;
    static int s_fadeIntensity;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void show();
    void lock();
    void unlock();
};

class CameraManager {
public:
    static CameraManager *getInstance();
    static void clean();
    void setTarget(LevelObject *target);

    unsigned char unknown_00[55];
    bool touchScreenInputs;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void setListenerPos(const glitch::core::vector3d<float> &position,
                        const glitch::core::vector3d<float> &up,
                        const glitch::core::vector3d<float> &forward);
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void missionResumeFadeOut();
};

class GS3DStuff {
public:
    static void streamingInit();
};

extern Script *pScriptMainMenu;

class GSMainMenu : public StateBase {
public:
    GSMainMenu();
    virtual ~GSMainMenu();
    __attribute__((used)) virtual const Rtti *GetRtti() const { return &sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

    static const Rtti sRtti;

private:
    int unknown_04;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
};

GSMainMenu::GSMainMenu() : unknown_04(0), unknown_08(0), unknown_0c(0), unknown_10(0)
{
}

GSMainMenu::~GSMainMenu()
{
}

// Freezes the running scripts, starts the main menu script, hides the HUD and
// moves the sound listener far away.
void GSMainMenu::ctor(const StateMachine *)
{
    TouchScreenBase::s_touchScreenBase->clear();
    Application::s_application->SetDrawAll(false);
    Application::s_application->SetDrawAll(true);
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::ContextNone, -1);

    Script *script = ScriptManager::getInstance()->getScriptFromName("MainMenuLooping0_Script", Script::TypeDefault);
    pScriptMainMenu = script;
    if (script) {
        script->run();
        script->update(0);
    }

    ScriptManager::s_isInMenu = true;
    CHudManager::getInstance()->hide();
    CHudManager::getInstance()->lock();
    StateMachine::s_isInMainMenu = true;
    CameraManager::getInstance()->touchScreenInputs = false;

    const glitch::core::vector3d<float> position(-1000000.0f, 1000000.0f, 0.0f);
    const glitch::core::vector3d<float> up(0.0f, 1.0f, 0.0f);
    const glitch::core::vector3d<float> forward(0.0f, 0.0f, 1.0f);
    SoundManager::getInstance()->setListenerPos(position, up, forward);
}

// Restores the camera target, drawing, scripts, fade values and HUD.
void GSMainMenu::dtor(const StateMachine *)
{
    CameraManager::clean();
    CameraManager::getInstance()->setTarget(Player::s_player);
    Application::s_application->SetDrawAll(false);
    Application::s_application->SetDrawAll(true);
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::ContextNone, -1);
    ScriptManager::s_isInMenu = false;
    ScriptManager::getInstance()->unlockFrozenScripts();
    ScriptManager::s_fadeTime = -999;
    ScriptManager::s_fadeIntensity = -999;
    StoryManager::getInstance()->missionResumeFadeOut();
    CHudManager::getInstance()->unlock();
    CHudManager::getInstance()->show();
    StateMachine::s_isInMainMenu = false;
    GS3DStuff::streamingInit();
    CameraManager::getInstance()->touchScreenInputs = true;
}

void GSMainMenu::update(StateMachine *)
{
}

void GSMainMenu::draw(const StateMachine *)
{
}

void GSMainMenu::draw2d(const StateMachine *)
{
}
