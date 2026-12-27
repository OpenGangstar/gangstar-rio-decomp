// FLAGS: -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/input/OnFootControlHandler.cpp.
// Rio routes most buttons to Player and has consumables, sliders and scripted
// interactions. Slots and members that are not named in retail are placeholders.

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
}

namespace vox {

class EmitterExternState;

class EmitterHandle {
public:
    EmitterHandle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~EmitterHandle();

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

}

class Item;

class IEvent {
public:
    explicit IEvent(int type) : type(type) {}
    virtual ~IEvent() {}
    virtual int getType() const;

private:
    int type;
};

class EvAcceleration : public IEvent {
public:
    float z;
};

class EvStickMove : public IEvent {
public:
    float angle;
    float strength;
};

class EvVirtualButton : public IEvent {
public:
    enum State {
        PRESSED = 0,
        HELD = 1,
        RELEASED = 2,
        CANCELLED = 3
    };

    EvVirtualButton(int state, int button) : IEvent(13), state(state), button(button), value(-1), item(0) {}
    virtual ~EvVirtualButton() {}

    int state;
    int button;
    int value; // The selected slider entry.
    Item *item;
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent *event, const class EventManager *manager);
};

class EventManager {
public:
    EventManager();
    ~EventManager();
    // Retail also keeps an out-of-line copy for other users in this unit.
    __attribute__((used)) static EventManager *getInstance()
    {
        static EventManager s_eventManager;
        return &s_eventManager;
    }
    bool attach(int type, IEventReceiver *receiver);
    bool detach(int type, IEventReceiver *receiver);
    void raise(const IEvent &event);

private:
    unsigned char unknown_00[1]; // The size is unknown.
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }
    void walking();
    void pokeCash();
    void deactivateScreen();
    void lock();

private:
    unsigned char unknown_00[1]; // The size is unknown.
};

class Character;
struct WeaponInfos;

class Weapon {
public:
    int getAmmoType() const;
    void stopShootSound(glitch::core::vector3d<float> position, Character *owner);

    unsigned char unknown_00[156];
    int clip;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    int getAmmo(int type, WeaponInfos &infos);
};

class Vehicle;
class Player;

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual ~LevelObject();
    virtual void slot8();
    virtual int getProperty(int property) const;
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void Stop();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void show(bool instant);
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void setWeapon(int weapon);
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void slot87();
    virtual void slot88();
    virtual Weapon *getWeapon() const;
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96();
    virtual void slot97();
    virtual void slot98();
    virtual void move(float angle, float strength);
    virtual void slot100();
    virtual void slot101();
    virtual void slot102();
    virtual void slot103();
    virtual void slot104();
    virtual void slot105();
    virtual void slot106();
    virtual void slot107();
    virtual void slot108();
    virtual void slot109();
    virtual void slot110();
    virtual void slot111();
    virtual void slot112();
    virtual void slot113();
    virtual void slot114();
    virtual void slot115();
    virtual void slot116();
    virtual void slot117();
    virtual void slot118();
    virtual void slot119();
    virtual void slot120();
    virtual void triggerEnterVehicle(bool unknown, Vehicle *vehicle, bool changeCamera);
    virtual void slot122();
    virtual void slot123();
    virtual void slot124();
    virtual void slot125();
    virtual void slot126();
    virtual void slot127();
    virtual void slot128();
    virtual void slot129();
    virtual void slot130();
    virtual void toggleInCover();
};

class Item : public LevelObject {
public:
    void pickup(bool unknown);
};

class Character : public LevelObject {
public:
    bool isWeaponClipFull() const;
    void reloadWeapon();
    void startSprinting();
    void stopSprinting();

    unsigned char unknown_004[1567];
    bool unknown_623;
    bool unknown_624;
    unsigned char unknown_625[75];
    unsigned int controlFlags; // 2 = walking to a vehicle, 4 = in cover; inferred.
    unsigned char unknown_674[140];
    WeaponInfos *weaponInfos;
    unsigned char unknown_704[116];
    void *unknown_778;
    unsigned char unknown_77c[2];
    bool isKnockedDown; // Name inferred: only the get-up button works while set.
    unsigned char unknown_77f[261];
    void *unknown_884;
    unsigned char unknown_888[48];
    unsigned long long unknown_8b8;
    bool hasFlags(unsigned long long mask) const { return (unknown_8b8 & mask) == mask; }
    unsigned char unknown_8c0[72];
    int getUpProgress; // Name inferred.
    unsigned char unknown_90c[416];
    bool unknown_aac;
    bool unknown_aad;
    bool unknown_aae;
    unsigned char unknown_aaf[225];
};

// The slots before use() are not observed here.
class UsableItem {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void use(Player *player);
};

class Shop {
public:
    void trigger(bool enter);
};

namespace ConsumableType {
enum Enum {
    NONE
};
}

class Player : public Character {
public:
    static Player *s_player;

    void attackPressed();
    void attackHeld();
    void attackReleased();
    void grenadePressed();
    void grenadeHeld();
    void grenadeReleased();
    void clearGotoVehicle();
    void setConsumable(ConsumableType::Enum type);
    void switchConsumable(int direction, bool unknown);
    void switchWeapon(int direction, bool unknown);
    void useCurrentConsumable();
    void triggerInteraction();

    Shop *closestShop;
    unsigned char unknown_b94[4];
    UsableItem *closestItem;
    unsigned char unknown_b9c[8];
    bool inCover;
};

class ScriptManager;

class Script {
public:
    enum eType {
        TYPE_0
    };

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class StateBase {
public:
    virtual ~StateBase();
};

class GSMinisave : public StateBase {
public:
    GSMinisave();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State> void pushState()
    {
        _pushState(new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) State);
    }

    static bool s_isInMainMenu;

private:
    void _pushState(StateBase *state);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void updateUpVector(float angle);
    bool hasEntered() const;
    void enterMode(int mode, LevelObject *target, float duration, int unknown);
};

class CControlManager {
public:
    bool isLocked() const;

    unsigned char unknown_00[34];
    bool sniping;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97012];
    CControlManager *controlManager;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[222];
    bool unknown_de;
};

class SoundManager {
public:
    typedef void (*StateCallback)(vox::EmitterHandle &, void *, vox::EmitterExternState);

    static SoundManager *getInstance();
    static bool isSuspended();
    void pauseAllSounds();
    vox::EmitterHandle playEx(const char *name, const glitch::core::vector3d<float> *position, bool loop,
                              float volume, float fadeTime, bool unknown, float pitch, StateCallback callback);

    unsigned char unknown_000[316];
    bool playingMenuSound; // Name inferred: set only around playEx().
};

// Marks the manager while a menu sound starts.
class MenuSoundScope {
public:
    explicit MenuSoundScope(SoundManager *manager) : manager(manager) { manager->playingMenuSound = true; }
    ~MenuSoundScope() { manager->playingMenuSound = false; }

private:
    SoundManager *manager;
};

// Retail keeps this helper without a name.
static __attribute__((noinline)) vox::EmitterHandle playMenuSound(SoundManager *manager, const char *name)
{
    if (SoundManager::isSuspended())
        return vox::EmitterHandle();
    MenuSoundScope scope(manager);
    return manager->playEx(name, 0, false, 1.0f, 0.0f, true, 1.0f, 0);
}

extern bool isPlayerDie;
extern bool isGotoVehicle;

class IControlHandler : public IEventReceiver {
public:
    virtual ~IControlHandler() {}
    virtual void enter(float blend) = 0;
    virtual void exit() = 0;
    virtual bool entering() = 0;
    virtual bool exiting() = 0;
    virtual void activate() = 0;
    virtual void deactivate() = 0;
    virtual void setTarget(LevelObject *target) = 0;
};

class OnFootControlHandler : public IControlHandler {
public:
    OnFootControlHandler();
    virtual ~OnFootControlHandler();
    virtual void onEvent(const IEvent *event, const EventManager *manager);
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject *target);

    void handleAcceleration(const EvAcceleration *event);
    void handleStickMove(const EvStickMove *event);
    void handleStickReleased();
    void handleVirtualButton(const EvVirtualButton *event);
    void handleAttackButton(const EvVirtualButton *event);
    void handleGrenadeButton(const EvVirtualButton *event);
    void handleReloadWeapon(const EvVirtualButton *event);
    void handleSwitchWeaponSlider(const EvVirtualButton *event);
    void handleSwitchConsumableSlider(const EvVirtualButton *event);
    void handleSwitchWeaponButton(const EvVirtualButton *event, int direction);
    void handleSwitchConsumableButton(const EvVirtualButton *event, int direction);
    void handleUseConsumableButton(const EvVirtualButton *event);
    void handleMiniMapButton(const EvVirtualButton *event);
    void handleEnterCarButton(const EvVirtualButton *event);
    void handleTakeCoverButton(const EvVirtualButton *event);
    void handleGetupButton(const EvVirtualButton *event);
    void handleSprintButton(const EvVirtualButton *event);
    void handleEnterShopButton(const EvVirtualButton *event);
    void handleUseItemButton(const EvVirtualButton *event);
    void handleMiniSaveButton(const EvVirtualButton *event);
    void handleSwitchWeaponButton(const EvVirtualButton *event);
    void handleScriptedInteraction(const EvVirtualButton *event);

private:
    Character *character;
    float lastZ;
};

OnFootControlHandler::OnFootControlHandler()
    : lastZ(0.0f)
{
}

OnFootControlHandler::~OnFootControlHandler()
{
    character = 0;
    OnFootControlHandler::deactivate();
}

void OnFootControlHandler::enter(float blend)
{
    CameraManager::getInstance()->updateUpVector(0.0f);
    if (Application::s_application->controlManager->sniping)
        CameraManager::getInstance()->enterMode(0, Player::s_player, blend, 0);
    else if (!character->IsVisible())
        character->show(false);
    CHudManager::getInstance()->walking();
}

void OnFootControlHandler::exit()
{
    character->unknown_aac = false;
    character->unknown_aad = false;
    character->unknown_aae = false;
}

bool OnFootControlHandler::entering()
{
    return CameraManager::getInstance()->hasEntered();
}

bool OnFootControlHandler::exiting()
{
    return true;
}

void OnFootControlHandler::activate()
{
    EventManager *events = EventManager::getInstance();
    events->attach(7, this);
    events->attach(8, this);
    events->attach(13, this);
}

void OnFootControlHandler::deactivate()
{
    EventManager *events = EventManager::getInstance();
    events->detach(7, this);
    events->detach(8, this);
    events->detach(13, this);
}

void OnFootControlHandler::setTarget(LevelObject *target)
{
    character = static_cast<Character *>(target);
}

void OnFootControlHandler::onEvent(const IEvent *event, const EventManager *)
{
    if (event->getType() == 13 && static_cast<const EvVirtualButton *>(event)->button == 15) {
        // The pause button works even in cinematics.
        if (Application::s_application->controlManager->isLocked())
            return;
    } else {
        if (!character)
            return;
        if (Application::s_application->controlManager->isLocked()) {
            if (!Player::s_player->isKnockedDown)
                return;
        }
        if (ScriptManager::getInstance()->isInCinematic())
            return;
        if (StateMachine::s_isInMainMenu)
            return;
    }
    if (Player::s_player->isKnockedDown) {
        if (static_cast<const EvVirtualButton *>(event)->button == 21)
            handleGetupButton(static_cast<const EvVirtualButton *>(event));
        return;
    }
    switch (event->getType()) {
    case 7:
        handleStickMove(static_cast<const EvStickMove *>(event));
        break;
    case 8:
        handleStickReleased();
        break;
    case 13:
        handleVirtualButton(static_cast<const EvVirtualButton *>(event));
        break;
    }
}

void OnFootControlHandler::handleAcceleration(const EvAcceleration *event)
{
    event->getType();
    float z = event->z;
    float delta = z - lastZ;
    lastZ = z;
    if ((delta < -0.3f && Player::s_player->inCover)
        || (Player::s_player->controlFlags & 4)
        || Player::s_player->getProperty(147))
        character->startSprinting();
}

void OnFootControlHandler::handleStickMove(const EvStickMove *event)
{
    float strength = event->strength;
    if (strength > 0.0f)
        character->move(event->angle, strength);
}

void OnFootControlHandler::handleStickReleased()
{
    character->move(0.0f, 0.0f);
}

void OnFootControlHandler::handleVirtualButton(const EvVirtualButton *event)
{
    switch (event->button) {
    case 0:
        handleAttackButton(event);
        break;
    case 2:
        handleEnterCarButton(event);
        break;
    case 3:
        handleUseItemButton(event);
        break;
    case 4:
        handleEnterShopButton(event);
        break;
    case 7:
        handleSwitchWeaponSlider(event);
        break;
    case 8:
        handleSwitchConsumableSlider(event);
        break;
    case 9:
        handleReloadWeapon(event);
        break;
    case 10:
        handleUseConsumableButton(event);
        break;
    case 11:
        handleSwitchWeaponButton(event, 1);
        break;
    case 12:
        handleSwitchConsumableButton(event, 1);
        break;
    case 13:
        handleSwitchWeaponButton(event, -1);
        break;
    case 14:
        handleSwitchConsumableButton(event, -1);
        break;
    case 15:
        handleMiniMapButton(event);
        break;
    case 20:
        handleTakeCoverButton(event);
        break;
    case 21:
        handleGetupButton(event);
        break;
    case 22:
        handleGrenadeButton(event);
        break;
    case 25:
        handleSwitchWeaponButton(event);
        break;
    case 26:
        handleSprintButton(event);
        break;
    case 27:
        handleMiniSaveButton(event);
        break;
    case 28:
        handleScriptedInteraction(event);
        break;
    case 29:
        CHudManager::getInstance()->pokeCash();
        break;
    }
}

void OnFootControlHandler::handleAttackButton(const EvVirtualButton *event)
{
    if (Player::s_player->controlFlags & 2)
        Player::s_player->clearGotoVehicle();
    switch (event->state) {
    default:
        Player::s_player->attackPressed();
        // Fall through.
    case EvVirtualButton::HELD:
        Player::s_player->attackHeld();
        break;
    case EvVirtualButton::RELEASED:
    case EvVirtualButton::CANCELLED:
        Player::s_player->attackReleased();
        break;
    }
}

void OnFootControlHandler::handleGrenadeButton(const EvVirtualButton *event)
{
    if (Player::s_player->controlFlags & 2)
        Player::s_player->clearGotoVehicle();
    switch (event->state) {
    default:
        Player::s_player->grenadePressed();
        // Fall through.
    case EvVirtualButton::HELD:
        Player::s_player->grenadeHeld();
        break;
    case EvVirtualButton::RELEASED:
    case EvVirtualButton::CANCELLED:
        Player::s_player->grenadeReleased();
        break;
    }
}

void OnFootControlHandler::handleReloadWeapon(const EvVirtualButton *)
{
    if (Player::s_player->isWeaponClipFull())
        return;
    int ammo = WeaponManager::getInstance()->getAmmo(Player::s_player->getWeapon()->getAmmoType(),
                                                     *Player::s_player->weaponInfos);
    if (ammo > Player::s_player->getWeapon()->clip)
        Player::s_player->reloadWeapon();
}

void OnFootControlHandler::handleSwitchWeaponSlider(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED)
        Player::s_player->setWeapon(event->value);
}

void OnFootControlHandler::handleSwitchConsumableSlider(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED)
        Player::s_player->setConsumable(static_cast<ConsumableType::Enum>(event->value));
}

void OnFootControlHandler::handleSwitchWeaponButton(const EvVirtualButton *event, int direction)
{
    if (event->state == EvVirtualButton::RELEASED)
        Player::s_player->switchWeapon(direction, true);
}

void OnFootControlHandler::handleSwitchConsumableButton(const EvVirtualButton *event, int direction)
{
    if (event->state == EvVirtualButton::RELEASED)
        Player::s_player->switchConsumable(direction, true);
}

void OnFootControlHandler::handleUseConsumableButton(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED)
        Player::s_player->useCurrentConsumable();
}

void OnFootControlHandler::handleMiniMapButton(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED) {
        if (MenuMgr::getInstance()->unknown_de || isPlayerDie || isGotoVehicle)
            return;
        EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::RELEASED, 0));
        SoundManager::getInstance()->pauseAllSounds();
        CHudManager::getInstance()->deactivateScreen();
        CHudManager::getInstance()->lock();
        playMenuSound(SoundManager::getInstance(), "menu_pause");
        Script *script = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0);
        script->run();
        script->update(0);
    }
}

void OnFootControlHandler::handleEnterCarButton(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::HELD || event->state == EvVirtualButton::RELEASED
        || event->state == EvVirtualButton::CANCELLED)
        return;
    character->triggerEnterVehicle(true, 0, true);
}

void OnFootControlHandler::handleTakeCoverButton(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED)
        character->toggleInCover();
}

void OnFootControlHandler::handleGetupButton(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED)
        Player::s_player->getUpProgress += 500;
}

void OnFootControlHandler::handleSprintButton(const EvVirtualButton *event)
{
    switch (event->state) {
    case EvVirtualButton::HELD:
        character->startSprinting();
        break;
    case EvVirtualButton::RELEASED:
    case EvVirtualButton::CANCELLED:
        character->stopSprinting();
        break;
    }
}

void OnFootControlHandler::handleEnterShopButton(const EvVirtualButton *event)
{
    switch (event->state) {
    case EvVirtualButton::RELEASED: {
        Shop *shop = Player::s_player->closestShop;
        if (shop)
            shop->trigger(true);
        break;
    }
    case EvVirtualButton::HELD:
    case EvVirtualButton::CANCELLED:
        break;
    default: {
        Player *player = Player::s_player;
        const unsigned long long mask = 256;
        if (player->unknown_884 && player->hasFlags(mask)) {
            // Keep the action that is running.
        } else {
            if (!player->unknown_623 && !player->unknown_624 && !player->unknown_778)
                player->Stop();
        }
        character->stopSprinting();
        break;
    }
    }
}

void OnFootControlHandler::handleUseItemButton(const EvVirtualButton *event)
{
    switch (event->state) {
    case EvVirtualButton::RELEASED: {
        glf::Console::Println("Item Used\n");
        UsableItem *item = Player::s_player->closestItem;
        if (item)
            item->use(Player::s_player);
        break;
    }
    case EvVirtualButton::HELD:
    case EvVirtualButton::CANCELLED:
        break;
    default:
        character->stopSprinting();
        break;
    }
}

void OnFootControlHandler::handleMiniSaveButton(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED)
        StateMachine::getInstance()->pushState<GSMinisave>();
}

void OnFootControlHandler::handleSwitchWeaponButton(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED) {
        if (Player::s_player->getWeapon())
            Player::s_player->getWeapon()->stopShootSound(Player::s_player->GetPosition(), Player::s_player);
        event->item->pickup(true);
    }
}

void OnFootControlHandler::handleScriptedInteraction(const EvVirtualButton *event)
{
    if (event->state == EvVirtualButton::RELEASED)
        Player::s_player->triggerInteraction();
}
