// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Retail calls the getInstance functions out of line here; FlyingControlHandler.cpp needs them inline.
// Adapted from gangstar-mv-decomp, src/game/input/FlyingControlHandler.cpp.
// The class views are partial: only the fields and virtual slots used here are
// known. Slot names follow the retail vtables.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

#include "../scripting/EventManager.h"

extern "C" float atan2f(float y, float x);
extern "C" double sqrt(double value);

void operator delete(void *memory);

class LevelObject;
class Character;
class IEventReceiver;

class EvVirtualButton : public IEvent {
public:
    enum State { PRESSED = 1, RELEASED = 2, STATE_3 = 3 };

    EvVirtualButton(int state, int button) : IEvent(13), type(state), id(button), unknown_10(-1), unknown_14(0) {}
    virtual ~EvVirtualButton() {}

    int type;
    int id;
    int unknown_10;
    int unknown_14;
};

struct EvLeftRightStickMove {
    unsigned char unknown_00[8];
    bool released;
    float value;
};

struct EvWheelTurn {
    unsigned char unknown_00[8];
    bool released;
    float value;
};

struct EvUpDownStickMove {
    unsigned char unknown_00[8];
    bool down;
    float value;
};

struct EvStickMove {
    unsigned char unknown_00[8];
    float angle;
    float strength;
};

class EvAcceleration : public IEvent {
public:
    float x;
    float y;
    float z;
};

class DebugConsole {
public:
    static DebugConsole *getInstance();
    void activateProfile(int profile);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void updateUpVector(float angle);
    void enterMode(int mode, LevelObject *target, float blend, int flags);
};

class CControlManager {
public:
    bool isLocked() const;

    unsigned char unknown_00[34];
    bool changeCamera;
};

// Not named in retail; it holds the last accelerometer reading.
struct OrientationState {
    unsigned char unknown_00[72];
    float tilt;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    bool isLandscapeReversed() const;

    static Application *s_application;

    unsigned char unknown_00[96984];
    OrientationState *orientation;
    unsigned char unknown_17adc[24];
    CControlManager *controlManager;
};

namespace glf {
class App {
public:
    static App *GetInstance();
};
}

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
    vox::EmitterHandle playMenuSound(const char *name); // not named in retail
    void stopRadio();
    void playRadio(int station);
    void pauseAllSounds();
};

class StateMachine {
public:
    static bool s_isInMainMenu;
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
    bool isInCinematic() const;
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[222];
    bool unknown_de;
};

struct ObjectMetaData {
    enum Type { HELICOPTER = 7, AIRPLANE = 8 };

    unsigned char unknown_00[16];
    int type;
};

namespace glf {
class Rtti;
}

class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;

    int unknown_04;
    unsigned int flags; // bit 0: enabled
    unsigned char unknown_0c[64];
    ObjectMetaData *metaData;
};

class Vehicle : public LevelObject {
public:
    static bool s_radioOn;
    static int accelerometerLeanCenter;

    unsigned char unknown_50[64];
    float turn;
    float pitch;
};

class Helicopter : public Vehicle {
public:
    void tipRotorBlades(float angle, float strength);
};

class Airplane : public Vehicle {
public:
    void tilt(float angle, float strength);
};

class Weapon {
public:
    void checkSound(Character *owner);
};

class AIController;
class BoundingBox;
class Vector3;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class Character : public LevelObject {
public:
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Character();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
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
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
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
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float value);
    virtual void brake(float value) const;
    virtual void turn(bool released, float value);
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
    virtual void takeCover(bool unknown);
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
    virtual void addHealth(int amount, bool unknown);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float x, float y);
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
    virtual void triggerEnterVehicle(bool unknown1, Vehicle *vehicle, bool unknown2);
    virtual void triggerExitVehicle(bool, bool);

    void useWeapon();
    void stopShooting();
};

class Player : public Character {
public:
    static Player *s_player;
    void switchWeapon(int direction, bool immediate);

    unsigned char unknown_50[2152];
    unsigned long long stateFlags; // 0x800: flying controls
};

class RadioToggle {
public:
    bool isOn() const { return state & 1; }

private:
    unsigned char unknown_00[192];
    unsigned int state;
};

class CHudManager {
public:
    enum SteeringMode { SteeringModeFlying = 0x00800000 };

    static CHudManager *getInstance();
    void driving();
    void flying();
    void setSteeringMode(SteeringMode mode);
    void pokeCash();
    void deactivateScreen();
    void lock();

    unsigned char unknown_00[32];
    SteeringMode steeringMode;
    unsigned char unknown_24[128];
    RadioToggle *radioToggle;

private:
    CHudManager();
    ~CHudManager();

    unsigned char unknown_a8[112];
};

class IControlHandler : public IEventReceiver {
public:
    virtual ~IControlHandler() {}
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate() = 0;
    virtual void deactivate() = 0;
    virtual void setTarget(LevelObject *target);
};

class FlyingControlHandler : public IControlHandler {
public:
    FlyingControlHandler();
    virtual ~FlyingControlHandler();
    virtual void onEvent(const IEvent *event, const EventManager *manager);
    virtual void enter(float blend);
    virtual void exit();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject *target);

    void enableAccelerometer();
    void disableAccelerometer();
    void handleStickMove(const EvStickMove *event);
    void handleLeftRightStickMove(const EvLeftRightStickMove *event);
    void handleUpDownStickMove(const EvUpDownStickMove *event);
    void handleWheelTurn(const EvWheelTurn *event);
    void handleAcceleration(const EvAcceleration *event);
    void handleVirtualButton(const EvVirtualButton *button);
    void handleAttackButton(const EvVirtualButton *button);
    void handleSwitchWeaponButton(const EvVirtualButton *button, int direction);
    void handleSwitchWeaponSlider(const EvVirtualButton *button);
    void handleEnterCarButton(const EvVirtualButton *button);
    void handleMiniMapButton(const EvVirtualButton *button);
    void handleRadioToggleButton(const EvVirtualButton *button);
    void handleRadioButton(const EvVirtualButton *button);

private:
    void clearFilter()
    {
        for (int i = 0; i < 3; i++)
            filtered[i] = 0.0f;
        for (int i = 0; i < 3; i++)
            delta[i] = 0.0f;
    }

    Vehicle *target;
    bool accelerometerEnabled;
    float filtered[3]; // y, x, z
    float delta[3];
    CHudManager::SteeringMode savedSteeringMode;
};

extern int IsFlyBefore;
extern bool XPERIAisSTU;
extern bool isKeyEnabled;
extern bool isSlideChange;

void FlyingControlHandler::handleMiniMapButton(const EvVirtualButton *button)
{
    if (button->type == EvVirtualButton::RELEASED) {
        if (!MenuMgr::getInstance()->unknown_de) {
            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::RELEASED, 0));
            SoundManager::getInstance()->pauseAllSounds();
            CHudManager::getInstance()->deactivateScreen();
            CHudManager::getInstance()->lock();
            SoundManager::getInstance()->playMenuSound("menu_pause");
            Script *script = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0);
            script->run();
            script->update(0);
        }
    }
}
