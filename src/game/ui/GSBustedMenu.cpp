// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Structure compared with gangstar-mv-decomp and gangstar-wch menu states.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

class IReferenceCounted;

void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            glitch::intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    void reset()
    {
        T *previous = px;
        px = 0;
        if (previous)
            glitch::intrusive_ptr_release(previous);
    }

    T *px;
};

}


namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    T X;
    T Y;
    T Z;
};

}

namespace scene {

class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};

class ICameraSceneNode : public ISceneNode {
};

class CSceneManager {
public:
    unsigned char unknown_00[216];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};

}

}

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    long long unknown_00[5];
};

}

struct Rtti;
class StateMachine;
class WeaponInfos;

struct Device {
    unsigned char unknown_00[24];
    glitch::scene::CSceneManager *sceneManager;
};

class Application {
public:
    static Application *s_application;

unsigned char unknown_00[96956];
Device *device;;
};

class World {
public:
    static World sWorld;

    void UpdateStreaming(glitch::core::vector3d<float> &position, float nearDistance, float farDistance);
};

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle playInterfaceSound(const char *name, int unknown); // unnamed in retail
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    void forceWantedLevel(int level);
};

class AIController;
class BoundingBox;
class Character;
class LevelObject;
class Vector3;
class Vehicle;
class Weapon;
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
}
namespace video {
class IVideoDriver;
}
}

class Player {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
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
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setControllable(bool controllable); // name uncertain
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
    virtual void triggerExitVehicle(bool unknown1, bool unknown2);
    virtual void initializeEnterVehicle(bool unknown);
    virtual void finalizeEnterVehicle(bool unknown);
    virtual void initializeExitVehicle(bool unknown);
    virtual void finalizeExitVehicle(bool unknown);
    virtual void restoreWeapon();
    virtual void removeWeapon();
    virtual void setBusted(bool busted); // name uncertain

    void Respawn(int reason, bool wasted);
    void clearGoto();
    void setArmor(int armor);

    static Player *s_player;

unsigned char unknown_04[1544];
int unknown_60c;;
unsigned char unknown_610[240];
WeaponInfos *weaponInfos;;
unsigned char unknown_704[1005];
bool unknown_af1;;
bool unknown_af2;;
};

struct PhonePerf {
    unsigned char unknown_00[212];
    int streamingNear; // both distances have inferred names
    unsigned char unknown_d8[12];
    int streamingFar;
    unsigned char unknown_e8[38];
    bool usesPostEffect; // name inferred from the call it guards
};

extern PhonePerf *gPhonePerf;

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;

    void clear();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void pause();
    void resume();

    static int s_failure;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void activateScreen();
    void show();
};

class InGameTextLayout {
public:
    void showBribeBox(int textId, int cost);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    static void ApplyPostEffect();

unsigned char unknown_00[4];
InGameTextLayout *textLayout;;
unsigned char unknown_08[180];
bool boxClosed;; // both box names inferred
int boxAnswer;;
unsigned char unknown_c4[52];
bool unknown_f8;;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    int getKeepWeaponsWhenBustedCost(Player *player);
    void lockWeaponInCarryingList(WeaponInfos &infos, bool locked);
};

class GSFailure {
public:
    static int s_fine;
    static int s_bustedFineTimer;
};

class GS3DStuff {
public:
    static void streamingInit();
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const;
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
    static StateMachine *getInstance();
    void popState();

    static bool s_isInBlockingtuto;
    static bool s_isBeingBusted;
    static bool s_wasArrested;
};

class GSBustedMenu : public StateBase {
public:
    static const Rtti sRtti;

    GSBustedMenu();
    virtual const Rtti *GetRtti() const;
    virtual ~GSBustedMenu();
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
};

const Rtti *GSBustedMenu::GetRtti() const
{
    return &sRtti;
}

GSBustedMenu::GSBustedMenu()
{
}

GSBustedMenu::~GSBustedMenu()
{
}

void GSBustedMenu::ctor(const StateMachine *)
{
    if (gPhonePerf && gPhonePerf->usesPostEffect) {
        MenuMgr::getInstance()->ApplyPostEffect();
    }
    StateMachine::s_isInBlockingtuto = true;
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->hide();
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->showBribeBox(
            12528, WeaponManager::getInstance()->getKeepWeaponsWhenBustedCost(Player::s_player) + GSFailure::s_fine);
    StateMachine::s_isBeingBusted = false;
    Player::s_player->clearGoto();
}

void GSBustedMenu::dtor(const StateMachine *)
{
    StateMachine::s_isInBlockingtuto = false;
    CHudManager::getInstance()->show();
    ScriptManager::getInstance()->resume();
    if (StateMachine::s_wasArrested) {
        Player::s_player->Respawn(387, false);
        GS3DStuff::streamingInit();
    }
    StateMachine::s_wasArrested = false;
}

void GSBustedMenu::update(StateMachine *)
{
    glitch::core::vector3d<float> position =
        Application::s_application->device->sceneManager->activeCamera->getAbsolutePosition();
    World::sWorld.UpdateStreaming(position, gPhonePerf->streamingNear, gPhonePerf->streamingFar);
    if (!MenuMgr::getInstance()->boxClosed)
        return;
    if (MenuMgr::getInstance()->boxAnswer == 2) {
        SoundManager::getInstance()->playInterfaceSound("menu_ok", 0);
        Player::s_player->setBusted(false);
        Player::s_player->unknown_af1 = false;
        WantedLevelManager::getInstance()->forceWantedLevel(0);
        GSFailure::s_bustedFineTimer = 2000;
    } else {
        SoundManager::getInstance()->playInterfaceSound("menu_back", 0);
        WeaponManager::getInstance()->lockWeaponInCarryingList(*Player::s_player->weaponInfos, false);
        Player::s_player->setArmor(0);
        Player::s_player->unknown_60c = 0;
        Player::s_player->setBusted(false);
        StateMachine::s_isBeingBusted = false;
        if (!StateMachine::s_wasArrested)
            Player::s_player->unknown_af2 = true;
        GSFailure::s_bustedFineTimer = -9999;
    }
    MenuMgr *menu = MenuMgr::getInstance();
    menu->boxClosed = false;
    menu->boxAnswer = 0;
    menu->unknown_f8 = false;
    ScriptManager::s_failure = 0;
    CHudManager::getInstance()->activateScreen();
    Player::s_player->setControllable(true);
    Player::s_player->Stop();
    StateMachine::getInstance()->popState();
}

void GSBustedMenu::draw(const StateMachine *)
{
}

void GSBustedMenu::draw2d(const StateMachine *)
{
}
