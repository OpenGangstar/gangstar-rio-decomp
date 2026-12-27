// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The state follows src/game/ui/GSCustomShopMenu.cpp. Class views are partial;
// unknown slots follow the retail vtables.
extern "C" {
void __assert2(const char *file, int line, const char *function, const char *condition);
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
template <class C> struct char_traits;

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
    basic_string(const basic_string &other);
    ~basic_string() { rep()->dispose(Allocator()); }

    const C *c_str() const { return data; }
private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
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

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X, Y, Z;
};
}

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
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
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void remove();
};

class CSceneManager {
public:
    const boost::intrusive_ptr<ISceneNode> &getRootSceneNode() const { return root; }

private:
    int unknown_00;
    boost::intrusive_ptr<ISceneNode> root;
};
}
}

class Item {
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
    virtual void SetPosition(const glitch::core::vector3d<float> &position);

    int unknownData_04;
    unsigned int flags;
    unsigned char unknownData_0c[24];
    glitch::scene::ISceneNode *sceneNode;
};

class Player;

class StateMachine;

struct Rtti {
    const char *name;
    const Rtti *parent;
};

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

class StateMachine {
public:
    static StateMachine *getInstance();
    double getTimeStamp() const;
    void popState();
    StateBase *getCurrentState() const { return size() ? last[-1] : 0; }

    static bool s_isInShopMenu;
    static bool s_isInWeaponShopMenu;

private:
    unsigned int size() const { return last - first; }

    unsigned char unknown_00[16];
    StateBase **first;
    StateBase **last;
};

class GSInGameMenu : public StateBase {
public:
    void askForClosing();

    static Rtti sRtti;
};

// Follows the parents of the state's type, as dynamic_cast would.
template <class T>
inline T *stateCast(StateBase *state)
{
    if (state) {
        for (const Rtti *rtti = &state->GetRtti(); rtti; rtti = rtti->parent) {
            if (rtti == &T::sRtti)
                return static_cast<T *>(state);
        }
    }
    return 0;
}

struct WeaponStock {
    WeaponStock(const WeaponStock &other);
    ~WeaponStock();

    int unknown_00;
};

class WeaponShop {
public:
    enum ShopIDType { SHOP_2 = 2 };

    explicit WeaponShop(const GameString &name);
    virtual ~WeaponShop();
    virtual bool Buy(int item, Player *player);
    virtual bool Buy(const GameString &item, Player *player);
    virtual void LoadStock(const GameString &name);
    WeaponStock getWeaponStock();

    int unknown_04;
    ShopIDType shopId;
    unsigned char unknown_0c[40];
};

class ShopManager {
public:
    WeaponShop *openWeaponShop(const GameString &name)
    {
        return weaponShop = new ("../../sources/Game/World/ShopManager.h", 32, 1) WeaponShop(name);
    }

private:
    unsigned char unknown_00[16];
    WeaponShop *weaponShop;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    void SetDrawAll(bool enable);

    static Application *s_application;
    static glitch::scene::CSceneManager *s_sceneManagerMenu;

    unsigned char unknown_00[97008];
    ShopManager *shopManager;
};

class Weapon {
public:
    unsigned char unknown_00[80];
    int metatype;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    int getStringIdFromMetatype(int metatype);
};

// The weapons that the player carries, one for each slot.
struct Inventory {
    unsigned char unknown_00[176];
    Weapon *weapons[6];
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
    virtual void unknown_dc();
    virtual void unknown_e0();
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

    static Player *s_player;

    unsigned char unknownData_04[1788];
    Inventory *inventory;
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

class WeaponShopLayout {
public:
    WeaponShopLayout();
    virtual ~WeaponShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();

private:
    int unknown_04[3];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void EnterShopMenu(bool enter);
    void openWeaponShop()
    {
        inGameText->clearAllText();
        if (!weaponShop)
            weaponShop = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1155, 1) WeaponShopLayout;
    }
    void closeWeaponShop()
    {
        delete weaponShop;
        weaponShop = 0;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[16];
    InGameMenuLayout *inGameMenu;
    WeaponShopLayout *weaponShop;
    unsigned char unknown_20[150];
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

extern int itemOnEntry;

// The menu of a weapon shop.
class GSWeaponShopMenu : public StateBase {
public:
    GSWeaponShopMenu();
    virtual ~GSWeaponShopMenu();
    __attribute__((used)) virtual const Rtti &GetRtti() const { return sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    WeaponStock getWeaponStock();
    void LoadStock(const GameString &name);
    void setShop(bool isWeaponShop, const GameString &name);
    void setSelectedItem(Item *item);
    void clearSelectedItem();
    void enterShop();
    void exitShop();
    bool buy(int item);
    void askForClosing();

    static Rtti sRtti;

private:
    Item *selectedItem;
    GameString unknown_08;
    bool isWeaponShop;
    long long savedTime;
    std::auto_ptr<WeaponShop> shop;
    Weapon *savedWeapons[6];
    bool closing;
};

GSWeaponShopMenu::GSWeaponShopMenu() : selectedItem(0), isWeaponShop(false), closing(false)
{
    StateMachine::s_isInShopMenu = true;
}

GSWeaponShopMenu::~GSWeaponShopMenu()
{
    clearSelectedItem();
    StateMachine::s_isInShopMenu = false;
    MenuMgr::getInstance()->closeWeaponShop();
}

WeaponStock GSWeaponShopMenu::getWeaponStock()
{
    return shop->getWeaponStock();
}

void GSWeaponShopMenu::LoadStock(const GameString &name)
{
    closing = false;
    shop->LoadStock(name);
}

void GSWeaponShopMenu::setShop(bool weaponShop, const GameString &name)
{
    isWeaponShop = weaponShop;
    MenuMgr::getInstance()->openWeaponShop();
    shop.reset(Application::GetInstance()->shopManager->openWeaponShop(name));
    if (isWeaponShop)
        LoadStock(name);
    else
        shop->shopId = WeaponShop::SHOP_2;
}

void GSWeaponShopMenu::ctor(const StateMachine *)
{
    Player *const player = Player::s_player;
    itemOnEntry = WeaponManager::getInstance()->getStringIdFromMetatype(player->getWeapon()->metatype);
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->lock();
    CHudManager::getInstance()->hide();
    TouchScreenBase::s_touchScreenBase->clear();
    CHudManager::getInstance()->deactivateScreen();
    MenuMgr::getInstance()->EnterShopMenu(true);
    DayTime *dayTime = DayTime::Get();
    savedTime = dayTime->time;
    dayTime->unknown_34 = false;
    if (!g_openWithIgm)
        SoundManager::getInstance()->playMenuSound("shop", true);
    for (int slot = 0; slot < 6; ++slot)
        savedWeapons[slot] = Player::s_player->inventory->weapons[slot];
}

void GSWeaponShopMenu::update(StateMachine *machine)
{
    is_playsound = true;
    if (MenuMgr::getInstance()->weaponShop)
        MenuMgr::getInstance()->weaponShop->Update((int)machine->getTimeStamp());
    // The shop is always shown at noon.
    DayTime::Get()->setTime(12, 0);
    DayTime::Get()->update(StateMachine::getInstance()->getTimeStamp());
    if (MenuMgr::getInstance()->returnsToMenu) {
        Script *script = ScriptManager::getInstance()->getScriptFromName("CloseShopWeapon", Script::TYPE_0);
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
        Application::GetInstance()->SetDrawAll(true);
    } else {
        CHudManager::getInstance()->hide();
        CHudManager::getInstance()->lock();
        CHudManager::getInstance()->deactivateScreen();
        TouchScreenBase::s_touchScreenBase->clear();
    }
    StateMachine::getInstance()->popState();
    if (g_openWithIgm)
        MenuMgr::getInstance()->inGameMenu->setCamera();
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
    g_openWithIgm = false;
}

void GSWeaponShopMenu::draw(const StateMachine *)
{
}

void GSWeaponShopMenu::draw2d(const StateMachine *)
{
    MenuMgr::getInstance()->weaponShop->Render();
}

void GSWeaponShopMenu::setSelectedItem(Item *item)
{
    if (selectedItem == item)
        return;
    selectedItem = item;
    Application::s_sceneManagerMenu->getRootSceneNode()->addChild(selectedItem->sceneNode);
}

void GSWeaponShopMenu::clearSelectedItem()
{
    if (selectedItem) {
        selectedItem->sceneNode->remove();
        selectedItem->flags |= 2048;
        selectedItem->SetPosition(glitch::core::vector3d<float>(0.0f, 0.0f, -10.0f));
        selectedItem->flags |= 4096;
        selectedItem = 0;
    }
}

void GSWeaponShopMenu::enterShop()
{
    StateMachine::s_isInWeaponShopMenu = true;
}

void GSWeaponShopMenu::exitShop()
{
    clearSelectedItem();
    StateMachine::s_isInWeaponShopMenu = false;
}

bool GSWeaponShopMenu::buy(int)
{
    return false;
}

void GSWeaponShopMenu::askForClosing()
{
    closing = true;
    MenuMgr::getInstance()->unknown_e4 = -1;
    MenuMgr::getInstance()->EnterShopMenu(false);
    StateMachine::getInstance()->popState();
    stateCast<GSInGameMenu>(StateMachine::getInstance()->getCurrentState())->askForClosing();
    g_openWithIgm = false;
}
