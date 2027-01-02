// FLAGS: -O2 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining reproduces the order in which the temporaries of the inlined string copies get stack slots.
#include <stddef.h>

// Partial declarations; the layouts hold only what is used here. The members called unknown_ have no known meaning.

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void CustomFree(void *memory, int type);

inline void *operator new(size_t size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

template <typename T>
class GameAllocator {
};

namespace __gnu_cxx {
int __exchange_and_add_dispatch(int *value, int change);
}

namespace std {

template <typename Char>
struct char_traits {
};

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *_M_grab(const Alloc &allocator, const Alloc &other);
        void _M_dispose(const Alloc &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Alloc(), Alloc())) {}
    ~basic_string() { rep()->_M_dispose(Alloc()); }

private:
    Char *data;
};

template <typename T, typename Alloc>
class vector {
public:
    vector() : first(0), last(0), end_of_storage(0) {}
    ~vector();
    void push_back(const T &value);
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *end_of_storage;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    long long unknown_00[5];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    // Unnamed in retail; the meaning of the last parameter is unknown.
    vox::EmitterHandle play(const char *name, int unknown);
    void stop(const char *name, float fadeTime);
};

class InGameMenuLayout {
public:
    void setCamera();
};

// The names of the last two virtual functions are inferred from their callers.
class CashShopLayout {
public:
    CashShopLayout();
    virtual ~CashShopLayout();
    virtual void update(int time);
    virtual void draw();

private:
    int unknown_04[2];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void EnterShopMenu(bool enter);

    void createCashShop()
    {
        if (!cashShop)
            cashShop = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1227, 1) CashShopLayout;
    }
    void destroyCashShop()
    {
        delete cashShop;
        cashShop = 0;
    }

    unsigned char unknown_00[24];
    InGameMenuLayout *inGameMenu;
    unsigned char unknown_1c[20];
    CashShopLayout *cashShop;
    unsigned char unknown_34[130];
    bool isInShop; // inferred: the shop state ends once this is false
    unsigned char unknown_b7[45];
    int unknown_e4;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int getReputation(int level) const;
};

class Player {
public:
    static Player *s_player;
    int getReputation();
};

struct Rtti;

class StateMachine {
public:
    static StateMachine *getInstance();
    void popState();
    double getTimeStamp() const;
    template <typename State>
    State *getStateT();

    static bool s_isInShopMenu;
    static bool s_isInCashShopMenu;
    static bool s_isInBoostShopMenu;
};

class GSInGameMenu {
public:
    void askForClosing();

    unsigned char unknown_00[129];
    bool unknown_81;
    bool unknown_82;
    bool unknown_83;
    bool unknown_84;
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

typedef void (*CheatFunction)(bool active);

struct DevPayToCheat {
    DevPayToCheat(int id, GameString name, GameString description, bool isSwitch, CheatFunction function)
        : id(id), name(name), description(description), isSwitch(isSwitch), isActive(false), function(function)
    {
    }

    int id;
    GameString name;
    GameString description;
    bool isSwitch; // inferred: true for the cheats that stay active
    bool isActive;
    CheatFunction function;
};

struct PayToCheat {
    unsigned char unknown_00[28];
    int price; // inferred from GetBestCheat
    int level;
};

extern bool g_devCheat;
extern bool g_openWithIgm;

void godMode(bool active);
void infiniteAmmo(bool active);
void InfiniteMoney(bool active);
void allWeapons(bool active);
void allCloths(bool active);
void increaseCaracterSpeed(bool active);
void decreaseCaracterSpeed(bool active);
void fullLife(bool active);
void giveCash(bool active);
void oneLevel(bool active);
void nextCheckpoint(bool active);
void genCrashReport(bool active);
void reviewPopup(bool active);
void showHideFPS(bool active);
void playerPosition(bool active);
void increaseWantedLevel(bool active);
void decreaseWantedLevel(bool active);
void DeletePreferences(bool active);
void SpawnABoat(bool active);
void SpawnATank(bool active);

class GSCashShopMenu : public StateBase {
public:
    GSCashShopMenu();
    virtual ~GSCashShopMenu();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

    void BuyDevCheat(int index, bool);
    void askForClosing();
    int GetBestCheat(int reputation, int cash);

    static Rtti sRtti;

private:
    std::vector<DevPayToCheat, GameAllocator<DevPayToCheat> > devCheats;
    bool isClosing;
    bool unknown_11;
    bool unknown_12;
    std::vector<PayToCheat, GameAllocator<PayToCheat> > cheats;
};

const Rtti *GSCashShopMenu::GetRtti() const
{
    return &sRtti;
}

GSCashShopMenu::GSCashShopMenu() : isClosing(false), unknown_11(false), unknown_12(false)
{
    StateMachine::s_isInShopMenu = true;
    StateMachine::s_isInCashShopMenu = true;
    devCheats.push_back(DevPayToCheat(0, "God mod", "invincibility", true, godMode));
    devCheats.push_back(DevPayToCheat(1, "Infinite Ammo", "Infinite Ammo", true, infiniteAmmo));
    devCheats.push_back(DevPayToCheat(2, "Infinite Money", "Infinite Money", true, InfiniteMoney));
    devCheats.push_back(DevPayToCheat(4, "All weapons", "unlock all weapons", false, allWeapons));
    devCheats.push_back(DevPayToCheat(5, "All cloths", "unlock all cloths", false, allCloths));
    devCheats.push_back(DevPayToCheat(8, "Increase caracter speed", "Increase caracter speed", false, increaseCaracterSpeed));
    devCheats.push_back(DevPayToCheat(9, "Decrease caracter speed", "Decrease caracter speed", false, decreaseCaracterSpeed));
    devCheats.push_back(DevPayToCheat(12, "Full life for player", "Full life for player", false, fullLife));
    devCheats.push_back(DevPayToCheat(13, "Give Cash", "Give Cash to the player", false, giveCash));
    devCheats.push_back(DevPayToCheat(14, "Level up", "Level up the playey", false, oneLevel));
    devCheats.push_back(DevPayToCheat(16, "Go to next checkpoint", "Go to next checkpoint", false, nextCheckpoint));
    devCheats.push_back(DevPayToCheat(17, "Generate crash log", "Generate crash log", false, genCrashReport));
    devCheats.push_back(DevPayToCheat(18, "Review popup", "Review popup", false, reviewPopup));
    devCheats.push_back(DevPayToCheat(6, "Show/Hide FPS", "Show/Hide FPS", true, showHideFPS));
    devCheats.push_back(DevPayToCheat(7, "Player position", "Draw player current position", true, playerPosition));
    devCheats.push_back(DevPayToCheat(10, "Increase wanted level", "Increase wanted level", false, increaseWantedLevel));
    devCheats.push_back(DevPayToCheat(11, "Decrease wanted level", "Decrease wanted level", false, decreaseWantedLevel));
    devCheats.push_back(DevPayToCheat(15, "Delete Preferences", "Delete preferences and achievemets", false, DeletePreferences));
    devCheats.push_back(DevPayToCheat(19, "Spawn a boat", "Spawn a boat", false, SpawnABoat));
    devCheats.push_back(DevPayToCheat(20, "Spawn a Tank", "Spawn a Tank", false, SpawnATank));
}

GSCashShopMenu::~GSCashShopMenu()
{
    StateMachine::s_isInShopMenu = false;
    StateMachine::s_isInCashShopMenu = false;
}

void GSCashShopMenu::ctor(const StateMachine *)
{
    StateMachine::s_isInBoostShopMenu = true;
    MenuMgr::getInstance()->createCashShop();
}

void GSCashShopMenu::dtor(const StateMachine *)
{
    StateMachine::s_isInBoostShopMenu = false;
    MenuMgr::getInstance()->destroyCashShop();
}

void GSCashShopMenu::update(StateMachine *machine)
{
    if (MenuMgr::getInstance()->cashShop && MenuMgr::getInstance()->isInShop)
        MenuMgr::getInstance()->cashShop->update(static_cast<int>(machine->getTimeStamp()));
    if (MenuMgr::getInstance()->isInShop)
        return;
    if (isClosing) {
        if (unknown_11) {
            StateMachine::getInstance()->popState();
            StateMachine::getInstance()->getStateT<GSInGameMenu>()->unknown_81 = true;
        } else {
            StateMachine::getInstance()->popState();
            StateMachine::getInstance()->getStateT<GSInGameMenu>()->unknown_84 = true;
        }
        StateMachine::getInstance()->getStateT<GSInGameMenu>()->unknown_82 = true;
        StateMachine::getInstance()->getStateT<GSInGameMenu>()->askForClosing();
    } else {
        StateMachine::getInstance()->popState();
        if (g_openWithIgm)
            MenuMgr::getInstance()->inGameMenu->setCamera();
        SoundManager::getInstance()->stop("shop", 0.0f);
        SoundManager::getInstance()->play("menu_back", 0);
    }
    g_openWithIgm = false;
}

void GSCashShopMenu::draw(const StateMachine *)
{
}

void GSCashShopMenu::draw2d(const StateMachine *)
{
    MenuMgr::getInstance()->cashShop->draw();
}

void GSCashShopMenu::BuyDevCheat(int index, bool)
{
    if (!g_devCheat)
        return;
    DevPayToCheat &cheat = devCheats[index];
    if (cheat.isActive)
        cheat.isActive = false;
    else
        cheat.isActive = true;
    cheat.function(cheat.isActive);
}

void GSCashShopMenu::askForClosing()
{
    MenuMgr::getInstance()->unknown_e4 = -1;
    MenuMgr::getInstance()->EnterShopMenu(false);
    isClosing = true;
}

// Returns the last cheat before the first one that the reputation or the cash does not allow.
int GSCashShopMenu::GetBestCheat(int reputation, int cash)
{
    int best = 0;
    if (Player::s_player->getReputation() >= reputation) {
        for (int i = 0; i < cheats.size(); ++i) {
            best = i;
            if (cheats[i].price > cash)
                i = cheats.size();
        }
    } else {
        for (int i = 0; i < cheats.size(); ++i) {
            best = i;
            StoryManager::getInstance()->getReputation(cheats[i].level);
            if (StoryManager::getInstance()->getReputation(cheats[i].level) >= reputation)
                i = cheats.size();
        }
    }
    return best;
}
