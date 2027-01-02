// FLAGS: -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/input/OnFootControlHandler.cpp.
// Rio routes most buttons to Player and has consumables, sliders and scripted
// interactions. Slots and members that are not named in retail are placeholders.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// LevelObject also holds slots that retail adds in the derived classes.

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

class AIController;
class LevelObject;
namespace Structs {
class GameObjectBasic;
class Player;
}
namespace glf {
class Rtti;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
template <class T> class aabbox3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool instant);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float amount);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int weapon);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual bool takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int damage);
    virtual int damageAbsorbtion(int damage);
    virtual void notifyAttacked(LevelObject *attacker);
    virtual void addHealth(int amount, bool raiseMaximum);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float angle, float strength);
    virtual bool isTargetable();
    virtual bool canDetect(LevelObject *object);
    virtual float getThreatFactor(LevelObject *object);
    virtual void openVehicleDoor(Vehicle *car);
    virtual void closeVehicleDoor(Vehicle *car);
    virtual void forceVehicleDoor(Vehicle *target, int door);
    virtual void startEnterVehicle(Vehicle *vehicle, int door);
    virtual void endEnterVehicle(Vehicle *vehicle, int door);
    virtual void startExitVehicle(Vehicle *vehicle);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle *vehicle);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle *vehicle);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void endThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void startPushOutOfVehicle(Vehicle *car, int);
    virtual void endPushOutOfVehicle(Vehicle *, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle *vehicle, bool driving);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool unknown, Vehicle *vehicle, bool changeCamera);
    virtual void triggerExitVehicle(bool unknown1, bool unknown2);
    virtual void initializeEnterVehicle(bool unknown);
    virtual void finalizeEnterVehicle(bool unknown);
    virtual void initializeExitVehicle(bool unknown);
    virtual void finalizeExitVehicle(bool unknown);
    virtual void restoreWeapon();
    virtual void removeWeapon();
    virtual void setBusted(bool value);
    virtual void Load(const Structs::Player &data, glitch::collada::CColladaFactory *);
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

class Rtti;
class b2Body;
namespace Structs {
class GameObject;
}

// The slots before use() are not observed here.
class UsableItem {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~UsableItem();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &position);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void CreateBody();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void setMaxHealth(int amount);
    virtual void setHealth(int value);
    virtual void addHealth(int amount, bool raiseMaximum);
    virtual float isDestroyed() const;
    virtual float isPersistent() const;
    virtual int getThreatFactor() const;
    virtual LevelObject *getAttacker() const;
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
