// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// StateBase's virtuals are declared here but defined in StateBase's own file.
// Class views are partial; the shared declarations follow src/game/ui/GSCarRentalMenu.cpp.
void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

class GSInGameMenu {
public:
    void askForClosing();

    unsigned char unknown_00[129];
    bool unknown_81;
    unsigned char unknown_82;
    bool unknown_83;
    bool unknown_84;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    double getTimeStamp() const;
    void popState();
    template <class T> T *getStateT();

    static bool s_isInShopMenu;
    static bool s_isInBoostShopMenu;
};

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

class InGameMenuLayout {
public:
    void setCamera();
};

class RespectShopLayout {
public:
    RespectShopLayout();
    virtual ~RespectShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();

private:
    int unknown_04[2];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void EnterShopMenu(bool enter);
    void openRespectShop()
    {
        if (!respectShop)
            respectShop = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1256, 1) RespectShopLayout;
    }
    void closeRespectShop()
    {
        delete respectShop;
        respectShop = 0;
    }

    unsigned char unknown_00[24];
    InGameMenuLayout *inGameMenu;
    unsigned char unknown_1c[16];
    RespectShopLayout *respectShop;
    unsigned char unknown_30[134];
    bool isShopOpen;
    unsigned char unknown_b7[45];
    int unknown_e4;
};

extern bool g_openWithIgm;

// The shop that sells boosts for respect.
class GSRespectShopMenu : public StateBase {
public:
    GSRespectShopMenu();
    virtual ~GSRespectShopMenu();
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    void askForClosing();

    static Rtti sRtti;

private:
    bool closing;
    bool unknown_05;
    bool unknown_06;
};

const Rtti &GSRespectShopMenu::GetRtti() const
{
    return sRtti;
}

GSRespectShopMenu::GSRespectShopMenu() : closing(false), unknown_05(false), unknown_06(false)
{
    StateMachine::s_isInShopMenu = true;
    StateMachine::s_isInBoostShopMenu = true;
}

GSRespectShopMenu::~GSRespectShopMenu()
{
    StateMachine::s_isInShopMenu = false;
    StateMachine::s_isInBoostShopMenu = false;
}

void GSRespectShopMenu::ctor(const StateMachine *)
{
    MenuMgr::getInstance()->openRespectShop();
}

void GSRespectShopMenu::dtor(const StateMachine *)
{
    MenuMgr::getInstance()->closeRespectShop();
}

void GSRespectShopMenu::update(StateMachine *machine)
{
    if (MenuMgr::getInstance()->respectShop)
        MenuMgr::getInstance()->respectShop->Update(static_cast<int>(machine->getTimeStamp()));
    if (MenuMgr::getInstance()->isShopOpen)
        return;
    if (closing) {
        if (unknown_05) {
            StateMachine::getInstance()->popState();
            StateMachine::getInstance()->getStateT<GSInGameMenu>()->unknown_81 = true;
        } else {
            StateMachine::getInstance()->popState();
            StateMachine::getInstance()->getStateT<GSInGameMenu>()->unknown_84 = true;
        }
        StateMachine::getInstance()->getStateT<GSInGameMenu>()->unknown_83 = true;
        StateMachine::getInstance()->getStateT<GSInGameMenu>()->askForClosing();
    } else {
        StateMachine::getInstance()->popState();
        if (g_openWithIgm)
            MenuMgr::getInstance()->inGameMenu->setCamera();
        SoundManager::getInstance()->stop("shop", 0.0f);
        SoundManager::getInstance()->playMenuSound("menu_back", false);
    }
    g_openWithIgm = false;
}

void GSRespectShopMenu::draw(const StateMachine *)
{
}

void GSRespectShopMenu::draw2d(const StateMachine *)
{
    MenuMgr::getInstance()->respectShop->Render();
}

void GSRespectShopMenu::askForClosing()
{
    MenuMgr::getInstance()->unknown_e4 = -1;
    MenuMgr::getInstance()->EnterShopMenu(false);
    closing = true;
}
