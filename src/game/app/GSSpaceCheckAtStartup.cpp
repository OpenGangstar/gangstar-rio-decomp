// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef __SIZE_TYPE__ size_t;

void *operator new(size_t size);
void operator delete(void *memory) throw();
void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

class StateMachine;
struct RttiInfo;

// Partial interface; the slot order is that of the retail vtable.
class StateBase {
public:
    virtual ~StateBase() {}
    virtual const RttiInfo &GetRtti() const;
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
    // The file name and lines are those retail passes to the allocator.
    template <class State>
    void switchState()
    {
        _switchState(new ("../../sources_spec/StateMachine/StateMachine.h", 89, 1) State());
    }
    template <class State>
    State *pushState()
    {
        State *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) State();
        _pushState(state);
        return state;
    }

private:
    void _switchState(StateBase *state);
    void _pushState(StateBase *state);
};

class GS3DStuff : public StateBase {
public:
    GS3DStuff();

private:
    unsigned char unknown_04[32];
};

class GSMain : public StateBase {
public:
    class SubState { // Name inferred.
    public:
        virtual ~SubState();
    };

    class LoadingMenu : public SubState {
    public:
        LoadingMenu();

    private:
        unsigned char unknown_04[12];
    };

    GSMain();
    void showLoadingMenu() // Name inferred.
    {
        delete subState;
        subState = new LoadingMenu();
    }

private:
    SubState *subState;
    unsigned char unknown_08[8];
};

class SoundManager {
public:
    static SoundManager *getInstance();
    float getMusicVolume() const;
    void setDefaultVolumesIfNotSet();
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    bool LoadBasicPreferences();

private:
    int unknown_00[2];
};

class GameDataFilesMgr {
public:
    long long getSpaceRequiredForGameFiles() const;
    long long getFreeSpace() const;

    unsigned char unknown_00[20];
    bool unknown_14;
};

namespace glf {
template <class T>
class Singleton {
public:
    static T *GetInstance();
};
}

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96920];
    bool unknown_17a98;
};

class GSSpaceCheckAtStartup : public StateBase {
public:
    GSSpaceCheckAtStartup();
    virtual ~GSSpaceCheckAtStartup();
    __attribute__((used)) virtual const RttiInfo &GetRtti() const { return sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    void doStartupCheck();

    static RttiInfo sRtti;

private:
    long long missingSpace; // Name inferred.
    bool hasPreferences;    // Name inferred.
};

GSSpaceCheckAtStartup::GSSpaceCheckAtStartup() : missingSpace(0), hasPreferences(false)
{
}

GSSpaceCheckAtStartup::~GSSpaceCheckAtStartup()
{
}

void GSSpaceCheckAtStartup::ctor(const StateMachine *)
{
    doStartupCheck();
}

void GSSpaceCheckAtStartup::dtor(const StateMachine *)
{
    if (!hasPreferences) {
        Preferences preferences;
        if (!preferences.LoadBasicPreferences())
            SoundManager::getInstance()->setDefaultVolumesIfNotSet();
    }
    SoundManager::getInstance()->getMusicVolume();
}

void GSSpaceCheckAtStartup::update(StateMachine *machine)
{
    machine->switchState<GS3DStuff>();
    machine->pushState<GSMain>()->showLoadingMenu();
}

void GSSpaceCheckAtStartup::draw2d(const StateMachine *)
{
}

void GSSpaceCheckAtStartup::doStartupCheck()
{
    missingSpace = 0;
    const long long required = glf::Singleton<GameDataFilesMgr>::GetInstance()->getSpaceRequiredForGameFiles();
    const long long available = glf::Singleton<GameDataFilesMgr>::GetInstance()->getFreeSpace();
    if (glf::Singleton<GameDataFilesMgr>::GetInstance()->unknown_14) {
        missingSpace = required - available;
    } else if (Application::s_application->unknown_17a98) {
        Preferences preferences;
        if (!preferences.LoadBasicPreferences())
            SoundManager::getInstance()->setDefaultVolumesIfNotSet();
        hasPreferences = true;
    }
}
