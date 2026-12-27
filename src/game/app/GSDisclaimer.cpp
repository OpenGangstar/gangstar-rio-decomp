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

class GS3DStuff : public StateBase {
public:
    GS3DStuff();
    virtual const Rtti *GetRtti() const;

private:
    unsigned char unknown_04[32];
};

class GSMain : public StateBase {
public:
    class LoadingMenu {
    public:
        LoadingMenu();
        virtual ~LoadingMenu();

    private:
        unsigned char unknown_04[12];
    };

    GSMain();
    virtual const Rtti *GetRtti() const;

    void showLoadingMenu()
    {
        delete loadingMenu;
        loadingMenu = new LoadingMenu;
    }

private:
    LoadingMenu *loadingMenu;
    unsigned char unknown_08[8];
};

#define STATE_MACHINE_HEADER "../../sources_spec/StateMachine/StateMachine.h"

class StateMachine {
public:
    double getTimeStamp() const;

    template <class T> T *switchState()
    {
        T *state = new (STATE_MACHINE_HEADER, 89, 1) T;
        _switchState(state);
        return state;
    }

    template <class T> T *pushState()
    {
        T *state = new (STATE_MACHINE_HEADER, 95, 1) T;
        _pushState(state);
        return state;
    }

private:
    void _switchState(StateBase *state);
    void _pushState(StateBase *state);
};

class InGameTextLayout {
public:
    InGameTextLayout();

private:
    unsigned char unknown_00[44];
};

class UnderlayLayout {
public:
    UnderlayLayout();

private:
    unsigned char unknown_00[12];
};

#define MENU_MANAGER_HEADER "../../sources_spec/Game/Menus/NativeMenuMgr.h"

class MenuMgr {
public:
    static MenuMgr *getInstance();

    void createInGameTextLayout()
    {
        if (!inGameText)
            inGameText = new (MENU_MANAGER_HEADER, 1040, 1) InGameTextLayout;
    }

    void createUnderlayLayout()
    {
        if (!underlay)
            underlay = new (MENU_MANAGER_HEADER, 1022, 1) UnderlayLayout;
    }

private:
    int unknown_00;
    InGameTextLayout *inGameText;
    int unknown_08;
    UnderlayLayout *underlay;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void activateScreen();
    void deactivateScreen();
    void setMessage(int text, int duration);
};

class GSDisclaimer : public StateBase {
public:
    GSDisclaimer();
    virtual ~GSDisclaimer();
    __attribute__((used)) virtual const Rtti *GetRtti() const { return &sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

    static Rtti sRtti;

private:
    int elapsed;
    bool showMessage;
};

GSDisclaimer::GSDisclaimer()
    : elapsed(0), showMessage(true)
{
}

GSDisclaimer::~GSDisclaimer()
{
}

void GSDisclaimer::ctor(const StateMachine *)
{
    MenuMgr::getInstance()->createInGameTextLayout();
    MenuMgr::getInstance()->createUnderlayLayout();
    CHudManager::getInstance()->deactivateScreen();
}

void GSDisclaimer::dtor(const StateMachine *)
{
    CHudManager::getInstance();
}

void GSDisclaimer::update(StateMachine *machine)
{
    elapsed += machine->getTimeStamp();
    if (elapsed >= 3000) {
        CHudManager::getInstance();
        machine->switchState<GS3DStuff>();
        machine->pushState<GSMain>()->showLoadingMenu();
    }
}

void GSDisclaimer::draw2d(const StateMachine *)
{
    if (showMessage) {
        CHudManager::getInstance()->activateScreen();
        CHudManager::getInstance()->setMessage(0x4004, 3000);
        showMessage = false;
    }
}
