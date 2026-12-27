// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The state follows src/game/ui/GSCarRentalMenu.cpp. Class views are partial;
// unknown slots follow the retail vtables.
extern "C" {
int memcmp(const void *left, const void *right, unsigned int size);
}

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *memory, int pool);

inline void *operator new(unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

// Unnamed in the retail symbol table: returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class C> struct char_traits {
    static int compare(const C *left, const C *right, unsigned int count) { return memcmp(left, right, count); }
};

template <class T> inline const T &min(const T &a, const T &b) { return b < a ? b : a; }

// The parts of the libstdc++ copy-on-write string that are used here. The names
// with a leading underscore are fixed by retail symbols.
template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        C *characters() { return reinterpret_cast<C *>(this + 1); }
        C *_M_grab(const Allocator &allocator, const Allocator &other);

        void dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    Allocator().deallocate(reinterpret_cast<C *>(this), 0);
            }
        }
    };

public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->dispose(Allocator()); }

    const C *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }

    int compare(const basic_string &other) const
    {
        const unsigned int size = this->size();
        const unsigned int otherSize = other.size();
        const int result = Traits::compare(data, other.data, min(size, otherSize));
        return result ? result : int(size - otherSize);
    }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &left, const basic_string<C, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

template <class T, class Allocator>
class vector {
public:
    vector() : first(0), last(0), capacityEnd(0) {}
    ~vector()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

private:
    T *first;
    T *last;
    T *capacityEnd;
};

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

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class CustomItem {
public:
    int GetBodyPart();
};

class Player;

class StateMachine {
public:
    static StateMachine *getInstance();
    double getTimeStamp() const;
    void popState();

    static bool s_isInShopMenu;
    static bool s_isInClothesShop;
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

namespace ShopItemType {
enum Enum { TYPE_1 = 1 };
}

typedef std::vector<int, GameAllocator<int> > ItemList;

class ShopItemManager {
public:
    enum BodyPart { BODY_HEAD, BODY_TORSO, BODY_LEGS, BODY_3 };

    bool Unequip(BodyPart part);

    unsigned char unknown_00[24];
    ItemList headItems;
    ItemList torsoItems;
    ItemList legsItems;
    unsigned char unknown_3c[24];
    GameString head;
    GameString legs;
    GameString torso;
};

class CustomShop;

class ShopManager {
public:
    enum ShopIDType { SHOP_3 = 3, SHOP_4 = 4 };

    CustomShop *openCustomShop(const GameString &name);

    unsigned char unknown_00[16];
    CustomShop *shop;
};

class CommonShop {
public:
    CommonShop(ShopItemType::Enum itemType, ShopManager::ShopIDType shopId);
    virtual ~CommonShop();
    virtual bool Buy(int item, Player *player);
    virtual bool Buy(const GameString &item, Player *player);
    virtual void LoadStock(const GameString &name) = 0;

    ShopItemType::Enum itemType;
    ShopManager::ShopIDType shopId;
};

class CustomShop : public CommonShop {
public:
    explicit CustomShop(const GameString &name);
    virtual ~CustomShop();
    virtual bool Buy(int item, Player *player);
    virtual void LoadStock(const GameString &name);

private:
    ItemList unknown_0c;
    ItemList unknown_18;
    ItemList unknown_24;
    int unknown_30;
};

inline CustomShop *ShopManager::openCustomShop(const GameString &name)
{
    return shop = new ("../../sources/Game/World/ShopManager.h", 32, 1) CustomShop(name);
}

class Application {
public:
    static Application *GetInstance() { return s_application; }
    void SetDrawAll(bool enable);

    static Application *s_application;

    unsigned char unknown_00[97004];
    ShopItemManager *shopItemManager;
    ShopManager *shopManager;
};

class Weapon {
public:
    int getWeaponType() const;
};

class PlayerCustoms {
public:
    unsigned char unknown_00[16];
    CustomItem *current[3];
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
    virtual void setWeapon(int type);
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual Weapon *getWeapon() const;

    PlayerCustoms *getCustoms() const;

    static Player *s_player;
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
};

class InGameMenuLayout {
public:
    void setCamera();
};

class CustomShopLayout {
public:
    CustomShopLayout();
    virtual ~CustomShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();

private:
    int unknown_04[3];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void EnterShopMenu(bool enter);
    void RemoveUnusedTexture();
    void openCustomShop()
    {
        inGameText->clearAllText();
        if (!customShop)
            customShop = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1085, 1) CustomShopLayout;
    }
    void closeCustomShop()
    {
        delete customShop;
        customShop = 0;
    }
    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[12];
    CustomShopLayout *customShop;
    InGameMenuLayout *inGameMenu;
    unsigned char unknown_1c[154];
    bool isShopOpen;
    unsigned char unknown_b7[17];
    bool returnsToMenu;
    unsigned char unknown_c9[27];
    int unknown_e4;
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

extern bool g_openWithIgm;
extern bool is_playsound;

// The menu of a clothes shop.
class GSCustomShopMenu : public StateBase {
public:
    GSCustomShopMenu();
    virtual ~GSCustomShopMenu();
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    void setShop(bool isClothesShop, const GameString &name);
    void LoadStock(const GameString &name);
    void SetBackUpCustomItem(CustomItem *item);
    CustomItem *GetBackUpCustomItem(ShopItemManager::BodyPart part);
    void CurrentCustomListLoadInFlash(const GameString &module);
    void askForClosing();

    static Rtti sRtti;

private:
    ItemList unknown_04;
    ItemList unknown_10;
    ItemList unknown_1c;
    GameString unknown_28;
    int savedWeapon;
    long long savedTime;
    CustomItem *backUpItems[4]; // one for each body part
    ItemList *currentList;
    std::auto_ptr<CustomShop> shop;
    bool isClothesShop;
    bool closing;
};

const Rtti &GSCustomShopMenu::GetRtti() const
{
    return sRtti;
}

GSCustomShopMenu::GSCustomShopMenu() : savedWeapon(0), isClothesShop(false), closing(false)
{
    Application::GetInstance()->SetDrawAll(false);
}

GSCustomShopMenu::~GSCustomShopMenu()
{
}

void GSCustomShopMenu::LoadStock(const GameString &name)
{
    closing = false;
    shop->LoadStock(name);
    PlayerCustoms *const customs = Player::s_player->getCustoms();
    backUpItems[0] = customs->current[0];
    backUpItems[1] = customs->current[1];
    backUpItems[2] = customs->current[2];
}

void GSCustomShopMenu::setShop(bool clothesShop, const GameString &name)
{
    isClothesShop = clothesShop;
    MenuMgr::getInstance()->openCustomShop();
    shop.reset(Application::GetInstance()->shopManager->openCustomShop(name));
    if (isClothesShop)
        LoadStock(name);
    else
        shop->shopId = ShopManager::SHOP_4;
}

void GSCustomShopMenu::ctor(const StateMachine *)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->hide();
    CHudManager::getInstance()->deactivateScreen();
    MenuMgr::getInstance()->EnterShopMenu(true);
    StateMachine::s_isInShopMenu = true;
    StateMachine::s_isInClothesShop = true;
    savedWeapon = Player::s_player->getWeapon()->getWeaponType();
    Application::GetInstance()->shopItemManager->Unequip(ShopItemManager::BODY_3);
    DayTime *dayTime = DayTime::Get();
    savedTime = dayTime->time;
    dayTime->unknown_34 = false;
    if (!g_openWithIgm)
        SoundManager::getInstance()->playMenuSound("shop", true);
}

void GSCustomShopMenu::dtor(const StateMachine *)
{
    ScriptManager::getInstance()->resume();
    StateMachine::s_isInShopMenu = false;
    StateMachine::s_isInClothesShop = false;
    MenuMgr::getInstance()->closeCustomShop();
    MenuMgr::getInstance()->RemoveUnusedTexture();
    DayTime::Get()->time = savedTime;
    Player::s_player->setWeapon(savedWeapon);
    SoundManager::getInstance()->stop("shop", 0.0f);
    SoundManager::getInstance()->playMenuSound("menu_back", false);
}

void GSCustomShopMenu::update(StateMachine *machine)
{
    is_playsound = true;
    // The shop is always shown at noon.
    DayTime::Get()->setTime(12, 0);
    DayTime::Get()->update(StateMachine::getInstance()->getTimeStamp());
    MenuMgr::getInstance()->customShop->Update((int)machine->getTimeStamp());
    if (MenuMgr::getInstance()->returnsToMenu) {
        Script *script = ScriptManager::getInstance()->getScriptFromName("CloseShopClothes", Script::TYPE_0);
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
    g_openWithIgm = false;
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
}

void GSCustomShopMenu::draw(const StateMachine *)
{
}

void GSCustomShopMenu::draw2d(const StateMachine *)
{
    MenuMgr::getInstance()->customShop->Render();
}

void GSCustomShopMenu::SetBackUpCustomItem(CustomItem *item)
{
    if (item)
        backUpItems[item->GetBodyPart()] = item;
}

CustomItem *GSCustomShopMenu::GetBackUpCustomItem(ShopItemManager::BodyPart part)
{
    if (part <= ShopItemManager::BODY_3)
        return backUpItems[part];
    return 0;
}

void GSCustomShopMenu::CurrentCustomListLoadInFlash(const GameString &module)
{
    currentList = 0;
    ShopItemManager *const manager = Application::GetInstance()->shopItemManager;
    if (manager->head == module)
        currentList = &manager->headItems;
    if (manager->torso == module)
        currentList = &manager->torsoItems;
    if (manager->legs == module)
        currentList = &manager->legsItems;
}

void GSCustomShopMenu::askForClosing()
{
    closing = true;
    MenuMgr::getInstance()->unknown_e4 = -1;
    MenuMgr::getInstance()->EnterShopMenu(false);
    g_openWithIgm = false;
}
