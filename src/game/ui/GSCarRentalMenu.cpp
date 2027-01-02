// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The state follows gangstar-mv-decomp, src/game/ui/GSCarRentalMenu.cpp.
// StateBase's virtuals are declared here but defined in StateBase's own file.
// Class views are partial; unknown slots follow the retail vtables.
void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

template <class T> class GameAllocator;

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;

template <class T> class auto_ptr {
public:
    explicit auto_ptr(T *object = 0) : object(object) {}
    ~auto_ptr() { delete object; }
    T *operator->() const { return object; }
    void reset(T *other)
    {
        if (other != object) {
            delete object;
            object = other;
        }
    }

private:
    T *object;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

class StateMachine {
public:
    static StateMachine *getInstance();
    double getTimeStamp() const;
    void popState();

    static bool s_isInShopMenu;
    static bool s_isInCarRentalMenu;
    static bool s_isInRepairShop;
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

class Vehicle {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void Update(int elapsed);
    virtual void Stop();

    void repair(bool unknown);

    unsigned char unknownData_04[932];
    int trackingId;
};

class CarRentalShop {
public:
    explicit CarRentalShop(const String &name);
    virtual ~CarRentalShop();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void loadStock();

    unsigned char unknownData_04[20];
    Vehicle *previewedVehicle;
    int unknown_1c;
};

class ShopManager {
public:
    CarRentalShop *openCarRentalShop(const String &name)
    {
        return shop = new ("../../sources/Game/World/ShopManager.h", 32, 1) CarRentalShop(name);
    }

    unsigned char unknown_00[16];
    CarRentalShop *shop;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    void SetDrawAll(bool enable);

    static Application *s_application;

    unsigned char unknown_00[97008];
    ShopManager *shopManager;
};

class Player {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc(bool enable);
    virtual void unknown_e0(bool enable);
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual Vehicle *getVehicle() const;

    int getCash();
    void subCash(int amount);

    static Player *s_player;

    unsigned char unknownData_04[1656];
    int repairCount;
};

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(const char *name, float fadeOut);
    vox::EmitterHandle playMenuSound(const char *name, bool looping); // not named in retail
};

class Script {
public:
    enum eType { TYPE_0 = 0 };
    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void pause();
    void resume();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void show();
    void hide();
    void lock();
    void unlock();
    void activateScreen();
    void deactivateScreen();
};

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;
    void clear();
};

class DayTime {
public:
    static DayTime *Get();
    void setTime(int hour, int minute);

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void update(double elapsed);

    int unknownData_04[3];
    long long time;
    unsigned char unknown_18[28];
    bool unknown_34;
};

class InGameTextLayout {
public:
    void clearAllText();
    void showBribeBox(int message, int cost);
};

class InGameMenuLayout {
public:
    void setCamera();
};

class CarRentalShopLayout {
public:
    CarRentalShopLayout();
    virtual ~CarRentalShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();

private:
    int unknown_04[2];
};

class MenuMgr {
public:
    enum Answer { ANSWER_NONE = 0, ANSWER_YES = 2 };

    static MenuMgr *getInstance();
    void EnterShopMenu(bool enter);
    void RemoveUnusedTexture();
    void openCarRentalShop()
    {
        inGameText->clearAllText();
        if (!carRentalShop)
            carRentalShop = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1106, 1) CarRentalShopLayout;
    }
    void closeCarRentalShop()
    {
        delete carRentalShop;
        carRentalShop = 0;
    }
    void clearAnswer()
    {
        answered = false;
        answer = ANSWER_NONE;
        unknown_f8 = false;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[16];
    InGameMenuLayout *inGameMenu;
    unsigned char unknown_1c[12];
    CarRentalShopLayout *carRentalShop;
    unsigned char unknown_2c[138];
    bool isShopOpen;
    unsigned char unknown_b7[5];
    bool answered;
    int answer;
    unsigned char unknown_c4[4];
    bool returnsToMenu;
    unsigned char unknown_c9[27];
    int unknown_e4;
    unsigned char unknown_e8[16];
    bool unknown_f8;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordRepair(int cost);
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    void trackRepair(int event, int vehicle, int count, int cost, int cash); // not named in retail
};
}

extern bool g_openWithIgm;

// The menu of a car rental shop, or the box that offers a repair.
class GSCarRentalMenu : public StateBase {
public:
    GSCarRentalMenu();
    virtual ~GSCarRentalMenu();
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    void setShop(bool isRentalShop, const String &name);
    void LoadStock(const String &name);
    void askForClosing();

    static Rtti sRtti;
    static bool s_firstBuy;

private:
    std::auto_ptr<CarRentalShop> shop;
    bool isRentalShop;
    int repairCost;
    long long savedTime;
    Vehicle *vehicle;
    int unknown_1c;
    bool closing;
};

const Rtti &GSCarRentalMenu::GetRtti() const
{
    return sRtti;
}

GSCarRentalMenu::GSCarRentalMenu() : repairCost(0), unknown_1c(0), closing(false)
{
}

GSCarRentalMenu::~GSCarRentalMenu()
{
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->clearAllText();
}

void GSCarRentalMenu::LoadStock(const String &)
{
    closing = false;
    shop->loadStock();
}

void GSCarRentalMenu::setShop(bool rentalShop, const String &name)
{
    isRentalShop = rentalShop;
    if (rentalShop) {
        MenuMgr::getInstance()->EnterShopMenu(true);
        StateMachine::s_isInCarRentalMenu = true;
        StateMachine::s_isInShopMenu = true;
        shop.reset(Application::GetInstance()->shopManager->openCarRentalShop(name));
        Application::GetInstance()->SetDrawAll(false);
        MenuMgr::getInstance()->openCarRentalShop();
        LoadStock(name);
    } else {
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->showBribeBox(12326, repairCost);
        vehicle = Player::s_player->getVehicle();
        if (vehicle)
            vehicle->Stop();
    }
}

void GSCarRentalMenu::ctor(const StateMachine *)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->hide();
    CHudManager::getInstance()->deactivateScreen();
    DayTime *dayTime = DayTime::Get();
    savedTime = dayTime->time;
    dayTime->unknown_34 = false;
    if (!g_openWithIgm)
        SoundManager::getInstance()->playMenuSound("shop", true);
    s_firstBuy = true;
}

void GSCarRentalMenu::dtor(const StateMachine *)
{
    StateMachine::s_isInShopMenu = false;
    StateMachine::s_isInCarRentalMenu = false;
    StateMachine::s_isInRepairShop = false;
    if (isRentalShop) {
        DayTime::Get()->time = savedTime;
        MenuMgr::getInstance()->closeCarRentalShop();
        MenuMgr::getInstance()->RemoveUnusedTexture();
    }
    ScriptManager::getInstance()->resume();
    SoundManager::getInstance()->stop("shop", 0.0f);
    SoundManager::getInstance()->playMenuSound("menu_back", false);
}

void GSCarRentalMenu::update(StateMachine *machine)
{
    if (isRentalShop) {
        Vehicle *previewed = Application::GetInstance()->shopManager->shop->previewedVehicle;
        if (previewed)
            previewed->Update((int)machine->getTimeStamp());
        // The shop is always shown at noon.
        DayTime::Get()->setTime(12, 0);
        DayTime::Get()->update(StateMachine::getInstance()->getTimeStamp());
        MenuMgr::getInstance()->carRentalShop->Update((int)machine->getTimeStamp());
        if (MenuMgr::getInstance()->returnsToMenu) {
            Script *script = ScriptManager::getInstance()->getScriptFromName("CloseShopCarRental", Script::TYPE_0);
            script->run();
            script->update(0);
            script = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0);
            script->run();
            script->update(0);
            MenuMgr::getInstance()->unknown_e4 = 4;
        }
        if (MenuMgr::getInstance()->isShopOpen)
            return;
        if (!MenuMgr::getInstance()->returnsToMenu) {
            CHudManager::getInstance()->show();
            CHudManager::getInstance()->activateScreen();
            CHudManager::getInstance()->unlock();
            TouchScreenBase::s_touchScreenBase->clear();
            Player::s_player->unknown_e0(false);
            Application::GetInstance()->SetDrawAll(true);
        } else {
            CHudManager::getInstance()->hide();
            CHudManager::getInstance()->lock();
            CHudManager::getInstance()->deactivateScreen();
            TouchScreenBase::s_touchScreenBase->clear();
            Player::s_player->unknown_dc(false);
        }
        if (closing) {
            closing = false;
            StateMachine::getInstance()->popState();
        }
        StateMachine::getInstance()->popState();
        if (g_openWithIgm)
            MenuMgr::getInstance()->inGameMenu->setCamera();
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
        g_openWithIgm = false;
    } else {
        if (!MenuMgr::getInstance()->answered)
            return;
        if (MenuMgr::getInstance()->answer == MenuMgr::ANSWER_YES) {
            SoundManager::getInstance()->playMenuSound("menu_repair", false);
            AchievementManager::getInstance()->recordRepair(repairCost);
            Player::s_player->subCash(repairCost);
            vehicle->repair(false);
            glot::TrackingManager::GetInstance()->trackRepair(9015, vehicle->trackingId,
                                                              Player::s_player->repairCount + 1, repairCost,
                                                              Player::s_player->getCash());
        } else {
            SoundManager::getInstance()->playMenuSound("menu_back", false);
        }
        CHudManager::getInstance()->show();
        CHudManager::getInstance()->activateScreen();
        CHudManager::getInstance()->unlock();
        TouchScreenBase::s_touchScreenBase->clear();
        Application::GetInstance()->SetDrawAll(true);
        StateMachine::getInstance()->popState();
        MenuMgr::getInstance()->clearAnswer();
    }
}

void GSCarRentalMenu::draw2d(const StateMachine *)
{
    if (isRentalShop)
        MenuMgr::getInstance()->carRentalShop->Render();
}

void GSCarRentalMenu::wakeup(const StateMachine *)
{
}

void GSCarRentalMenu::askForClosing()
{
    closing = true;
    MenuMgr::getInstance()->unknown_e4 = -1;
    MenuMgr::getInstance()->EnterShopMenu(false);
    g_openWithIgm = false;
}

bool GSCarRentalMenu::s_firstBuy = true;
