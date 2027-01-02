// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
class Checkpoint;
class Vehicle;

class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

// Partial interfaces. A slot without a known name carries its vtable offset.
class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();  virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp(); virtual void OnSpawn(); virtual void OnDespawn();
    virtual void setSpawnType(int type); virtual int getSpawnType(); virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const; virtual int GetTriUID() const; virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
};

class AIController;
class BoundingBox;
class Character;
class Vector3;
class Weapon;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace video {
class IVideoDriver;
}
}

class Character : public LevelObject {
public:
    virtual b2Body *getBody() const; virtual int getMaxHealth() const; virtual int getHealth() const;
    virtual bool isDead() const; virtual bool isAlive() const; virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const; virtual float getHeight() const; virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox(); virtual void Update(int elapsed); virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update); virtual void notifyDespawned(LevelObject *object); virtual void *getSunOcclusion();
    virtual float updateSunOcclusion(); virtual void onSetLod(unsigned char); virtual bool hasLod() const;
    virtual bool canDelete() const; virtual void addToDebugger(); virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed); virtual void updateSceneNode(int); virtual void updateVisibility();
    virtual void render(); virtual void updateState(); virtual void setVehicle(Vehicle *newVehicle);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const; virtual void pollForCover(); virtual void takeCover(bool unknown);
    virtual void leaveCover(bool unknown); virtual void debug() const; virtual void leaveCombat();
    virtual void fall(); virtual void land(); virtual Weapon *getWeapon() const;
    virtual void debug(); virtual int damageArmor(int damage); virtual int damageAbsorbtion(int damage);
    virtual void notifyAttacked(LevelObject *attacker);
    virtual void addHealth(int amount, bool unknown);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const; virtual bool isInSnipingHUD() const; virtual void rushTarget();
    virtual void move(float x, float y); virtual bool isTargetable(); virtual bool canDetect(LevelObject *object);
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
    virtual void endPushOutOfVehicle(Vehicle *, int); virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle *vehicle, bool immediately); // Argument name inferred.
    void aiSetDestination(LevelObject *destination);
};

class Vehicle : public LevelObject {
};

class Checkpoint : public LevelObject {
};

class Player : public Character {
public:
    static Player *s_player;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Checkpoint *getFirstAvailableCheckpoint() const;
    Vehicle *getVehicleToSteal() const;
    bool isInBdaeCinematic() const;
    bool isInCinematic() const;
    void skipCutscene();
};

class Race {
public:
    Checkpoint *getCheckpoint() const;
};

// Partial layout.
class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00[2];
    Race *race;
};

class GS3DStuff {
public:
    static void streamingInit();
};

class GSCashShopMenu {
public:
    void askForClosing();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State> State *getStateT();
};

// Debug command: takes the player to the next goal of the mission, or skips the cutscene.
void nextCheckpoint(bool)
{
    Checkpoint *checkpoint = ScriptManager::getInstance()->getFirstAvailableCheckpoint();
    Vehicle *vehicle = ScriptManager::getInstance()->getVehicleToSteal();
    Player *player = Player::s_player;

    if (checkpoint && player) {
        if (player->getVehicle()) {
            player->getVehicle()->moveTo(checkpoint);
        } else {
            player->moveTo(checkpoint);
            player->aiSetDestination(0);
        }
        GS3DStuff::streamingInit();
    } else if (vehicle && player) {
        player->moveToVehicle(vehicle, true);
        player->aiSetDestination(0);
        GS3DStuff::streamingInit();
    } else if (player && player->getVehicle() && StoryManager::getInstance()->race
               && StoryManager::getInstance()->race->getCheckpoint()) {
        player->getVehicle()->moveTo(StoryManager::getInstance()->race->getCheckpoint());
        GS3DStuff::streamingInit();
    } else if (ScriptManager::getInstance()->isInBdaeCinematic() || ScriptManager::getInstance()->isInCinematic()) {
        ScriptManager::getInstance()->skipCutscene();
    }
    StateMachine::getInstance()->getStateT<GSCashShopMenu>()->askForClosing();
}
