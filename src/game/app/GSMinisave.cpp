// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace vox {
class EmitterHandle {
public:
    EmitterHandle();
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};
class EmitterExternState;
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
};
}
}

class Rtti;

class SoundManager {
public:
    static SoundManager *getInstance();
    // Unnamed in retail; the meaning of the last parameter is unknown.
    vox::EmitterHandle play(const char *name, int unknown);
};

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
    void hide();
    void show();
};

class InGameTextLayout {
public:
    void showConfirmBox(int textId);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    void *unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[180];
    bool confirmBoxClosed; // inferred: set once an answer is available
    int confirmBoxAnswer;
    unsigned char unknown_c4[52];
    bool unknown_f8;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    void popState();
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    void MiniSaveLoad();

private:
    unsigned char unknown_00[8];
};

class GS3DStuff {
public:
    static void streamingInit();
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const = 0;
    virtual void ctor(const StateMachine *machine) = 0;
    virtual void dtor(const StateMachine *machine) = 0;
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine) = 0;
    virtual void draw(const StateMachine *machine) = 0;
    virtual void draw2d(const StateMachine *machine) = 0;
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

class GSMinisave : public StateBase {
public:
    GSMinisave();
    virtual ~GSMinisave();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

    static Rtti sRtti;
};

const Rtti *GSMinisave::GetRtti() const
{
    return &sRtti;
}

GSMinisave::GSMinisave()
{
}

GSMinisave::~GSMinisave()
{
}

void GSMinisave::ctor(const StateMachine *)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->hide();
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->showConfirmBox(12626);
}

void GSMinisave::dtor(const StateMachine *)
{
    CHudManager::getInstance()->show();
    ScriptManager::getInstance()->resume();
}

void GSMinisave::update(StateMachine *)
{
    if (!MenuMgr::getInstance()->confirmBoxClosed)
        return;
    if (MenuMgr::getInstance()->confirmBoxAnswer == 2) {
        SoundManager::getInstance()->play("menu_ok", 0);
        SaveGame save;
        save.MiniSaveLoad();
        GS3DStuff::streamingInit();
    } else {
        SoundManager::getInstance()->play("menu_back", 0);
    }
    StateMachine::getInstance()->popState();
    MenuMgr *menus = MenuMgr::getInstance();
    menus->confirmBoxClosed = false;
    menus->confirmBoxAnswer = 0;
    menus->unknown_f8 = false;
}

void GSMinisave::draw(const StateMachine *)
{
}

void GSMinisave::draw2d(const StateMachine *)
{
}
