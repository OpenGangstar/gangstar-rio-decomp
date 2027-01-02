// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Creates a game object from its record. Adapted from gangstar-mv-decomp
// src/game/world/GameObjectManager.cpp; Rio adds the airplane, jetpack, train and marker kinds.
// Partial layouts: only the size, the base classes and the called virtual functions of an
// object are given. unknown_ members and slots have no proven meaning. The virtual functions of
// LevelObject, Player and Vehicle have retail names and parameters; their return types are inferred.

#define GAME_LIBRARY_CONTAINERS
#include "../core/StructsRecords.h"

#define GAME_OBJECT_MANAGER_FILE "../../project_vs2008/../sources_spec/Game/World/GameObjectManager.cpp"

// Unnamed in retail: vector<int>::resize() with the zero value folded in.
void resizeZeroed(std::vector<int> &values, size_t count);

namespace std {

// Retail calls the shared copies.
template <>
size_t vector<int>::size() const;

}

namespace glitch {
namespace collada {
class CColladaFactory;
}
}

class CLightFactory {
public:
    static glitch::collada::CColladaFactory *getInstance();
};

namespace Structs {

inline GameObjectBasic::GameObjectBasic() {}

struct Moto : Vehicle {
    void Read(DataStream &stream)
    {
        Vehicle::Read(stream);
        unknown_168 = stream.ReadInt();
        unknown_16c = stream.ReadInt();
    }

    int unknown_168;
    int unknown_16c;
};

struct Boat : Vehicle {
    void Read(DataStream &stream)
    {
        Vehicle::Read(stream);
        unknown_168 = stream.ReadInt();
        unknown_16c = stream.ReadBoolean();
        unknown_170 = stream.ReadInt();
        unknown_174 = stream.ReadInt();
    }

    int unknown_168;
    bool unknown_16c;
    int unknown_170;
    int unknown_174;
};

struct Helicopter : Vehicle {
    void Read(DataStream &stream)
    {
        Vehicle::Read(stream);
        stream.ReadString(unknown_168);
        stream.ReadString(unknown_16c);
    }

    String unknown_168;
    String unknown_16c;
};

struct Airplane : Vehicle {
    void Read(DataStream &stream)
    {
        Vehicle::Read(stream);
        unknown_168 = stream.ReadBoolean();
        unknown_16c = stream.ReadInt();
        unknown_170 = stream.ReadInt();
        stream.ReadString(unknown_174);
        stream.ReadString(unknown_178);
        unknown_17c = stream.ReadInt();
    }

    bool unknown_168;
    int unknown_16c;
    int unknown_170;
    String unknown_174;
    String unknown_178;
    int unknown_17c;
};

// The base class is proven by the order in which retail releases the strings.
struct Jetpack : Helicopter {
    void Read(DataStream &stream)
    {
        Helicopter::Read(stream);
        unknown_170 = stream.ReadInt();
    }

    int unknown_170;
};

struct Car : Vehicle {};

struct CheckpointShop : Checkpoint {};

struct CheckpointTeleport : Checkpoint {};

struct SceneCamera : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64 = stream.ReadBoolean();
        unknown_68 = stream.ReadFloat();
        unknown_6c = stream.ReadFloat();
        unknown_70 = stream.ReadFloat();
        unknown_74.Read(stream);
    }

    bool unknown_64;
    float unknown_68;
    float unknown_6c;
    float unknown_70;
    SVector3 unknown_74;
};

struct Marker : GameObjectBasic {};

struct Projectile : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64 = stream.ReadInt();
        unknown_68 = stream.ReadInt();
        unknown_6c = stream.ReadInt();
        unknown_70 = stream.ReadInt();
        stream.ReadString(unknown_74);
        unknown_78 = stream.ReadInt();
        unknown_7c = stream.ReadInt();
        unknown_80 = stream.ReadInt();
        unknown_84 = stream.ReadInt();
        unknown_88 = stream.ReadInt();
        unknown_8c = stream.ReadInt();
    }

    int unknown_64;
    int unknown_68;
    int unknown_6c;
    int unknown_70;
    String unknown_74;
    int unknown_78;
    int unknown_7c;
    int unknown_80;
    int unknown_84;
    int unknown_88;
    int unknown_8c;
};

struct Path : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        resizeZeroed(values, stream.ReadInt());
        for (int i = 0; i < values.size(); ++i)
            values[i] = stream.ReadInt();
    }

    std::vector<int> values;
};

struct Item : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64 = stream.ReadInt();
        stream.ReadString(unknown_68);
        unknown_6c = stream.ReadInt();
        unknown_70 = stream.ReadInt();
        unknown_74 = stream.ReadInt();
    }

    int unknown_64;
    String unknown_68;
    int unknown_6c;
    int unknown_70;
    int unknown_74;
};

struct CoverObject : GameObjectBasic {};

struct Player : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64 = stream.ReadInt();
        unknown_68 = stream.ReadInt();
        unknown_6c = stream.ReadInt();
        unknown_70 = stream.ReadInt();
        unknown_74 = stream.ReadInt();
        unknown_78 = stream.ReadInt();
        unknown_7c = stream.ReadInt();
        unknown_80 = stream.ReadInt();
        unknown_84 = stream.ReadInt();
        unknown_88 = stream.ReadInt();
        unknown_8c = stream.ReadInt();
        unknown_90 = stream.ReadInt();
        unknown_94 = stream.ReadInt();
    }

    int unknown_64;
    int unknown_68;
    int unknown_6c;
    int unknown_70;
    int unknown_74;
    int unknown_78;
    int unknown_7c;
    int unknown_80;
    int unknown_84;
    int unknown_88;
    int unknown_8c;
    int unknown_90;
    int unknown_94;
};

struct TrainCar : GameObject {};

struct EngineCar : GameObject {};

struct PassengerCar : GameObject {};

struct CargoCar : GameObject {};

struct ExplosiveCar : GameObject {};

struct EnvZone : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64.Read(stream);
        stream.ReadString(unknown_74);
        stream.ReadString(unknown_78);
        stream.ReadString(unknown_7c);
        unknown_80.Read(stream);
        stream.ReadString(unknown_90);
        unknown_94.Read(stream);
        unknown_a0.Read(stream);
        stream.ReadString(unknown_ac);
        stream.ReadString(unknown_b0);
        unknown_b4.Read(stream);
        unknown_c4 = stream.ReadFloat();
    }

    SColor unknown_64;
    String unknown_74;
    String unknown_78;
    String unknown_7c;
    SColor unknown_80;
    String unknown_90;
    SVector3 unknown_94;
    SVector3 unknown_a0;
    String unknown_ac;
    String unknown_b0;
    SColor unknown_b4;
    float unknown_c4;
};

struct SpawnZone : SpawnPoint {
    void Read(DataStream &stream)
    {
        SpawnPoint::Read(stream);
        unknown_7c = stream.ReadInt();
        unknown_80 = stream.ReadInt();
        unknown_84.Read(stream);
        unknown_90.Read(stream);
    }

    int unknown_7c;
    int unknown_80;
    SVector3 unknown_84;
    SVector3 unknown_90;
};

struct JumpParentMarker : ParentMarker {
    void Read(DataStream &stream)
    {
        ParentMarker::Read(stream);
        unknown_70.Read(stream);
        unknown_7c.Read(stream);
    }

    SVector3 unknown_70;
    SVector3 unknown_7c;
};

}

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
template <typename T> class vector3d;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

class AIController;
class Box2DUserInfo;
class Character;
class Vehicle;
class LevelObject;
class Rtti;
class TireSmoke;
class Trail;
class b2Body;
struct b2Fixture;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

class LevelObject {
public:
    LevelObject(bool unknown);
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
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
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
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
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::GameObjectBasic &data, bool unknown);

    unsigned char unknown_04[80 - 4];
    int metatype;
    unsigned char unknown_54[108 - 84];
};

class GameObject : public LevelObject {
public:
    GameObject(bool unknown);
    virtual void CreateBody();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);

    unsigned char unknown_6c[156];
};

class VendingMachine : public GameObject {
public:
    VendingMachine(bool unknown);

    unsigned char unknown_108[32];
};

class Parrot : public GameObject {
public:
    Parrot(bool unknown);

    unsigned char unknown_108[56];
};

class GasTank : public GameObject {
public:
    GasTank(bool unknown);

    unsigned char unknown_108[8];
};

class Jesus : public GameObject {
public:
    Jesus(bool unknown);
};

class TombDoor : public GameObject {
public:
    TombDoor(bool unknown);
};

class GhettoBlaster : public GameObject {
public:
    GhettoBlaster(bool unknown);

    unsigned char unknown_108[136];
};

class TrainCar : public LevelObject {
public:
    TrainCar(bool unknown);
    void Load(const Structs::TrainCar &data);

    unsigned char unknown_6c[236];
};

class EngineCar : public LevelObject {
public:
    EngineCar(bool unknown);
    void Load(const Structs::EngineCar &data);

    unsigned char unknown_6c[280];
};

class PassengerCar : public LevelObject {
public:
    PassengerCar(bool unknown);
    void Load(const Structs::PassengerCar &data);

    unsigned char unknown_6c[236];
};

class CargoCar : public LevelObject {
public:
    CargoCar(bool unknown);
    void Load(const Structs::CargoCar &data);

    unsigned char unknown_6c[236];
};

class ExplosiveCar : public LevelObject {
public:
    ExplosiveCar(bool unknown);
    void Load(const Structs::ExplosiveCar &data);

    unsigned char unknown_6c[356];
};

class Weapon : public LevelObject {
public:
    Weapon(bool unknown);
    void Load(const Structs::Weapon &data);

    unsigned char unknown_6c[308];
};

class NPC : public LevelObject {
public:
    NPC(bool unknown);
    void Load(const Structs::NPC &data, glitch::collada::CColladaFactory *factory);
    static NPC *NewAndLoad(DataStream &stream, bool unknown);
    static NPC *NewAndLoad(const Structs::NPC &data, bool unknown);

    unsigned char unknown_6c[2780];
};

class Checkpoint : public LevelObject {
public:
    Checkpoint(bool unknown);
    void Load(const Structs::Checkpoint &data);

    unsigned char unknown_6c[44];
};

class Shop : public LevelObject {
public:
    Shop(bool unknown);
    void Load(const Structs::CheckpointShop &data);

    unsigned char unknown_6c[56];
};

class Teleport : public LevelObject {
public:
    Teleport(bool unknown);
    void Load(const Structs::CheckpointTeleport &data);

    unsigned char unknown_6c[60];
};

class Projectile : public LevelObject {
public:
    Projectile(bool unknown);
    void Load(const Structs::Projectile &data);

    unsigned char unknown_6c[128];
};

class Item : public LevelObject {
public:
    Item(bool unknown);
    void Load(const Structs::Item &data);

    unsigned char unknown_6c[60];
};

class CoverObject : public LevelObject {
public:
    CoverObject(bool unknown);
    void Load(const Structs::CoverObject &data);

    unsigned char unknown_6c[4];
};

class EnvZone : public LevelObject {
public:
    EnvZone(bool unknown);
    void Load(const Structs::EnvZone &data);

    unsigned char unknown_6c[132];
};

class SpawnPoint : public LevelObject {
public:
    SpawnPoint(bool unknown);
    void Load(const Structs::SpawnPoint &data);

    unsigned char unknown_6c[44];
};

class Transformation : public LevelObject {
public:
    Transformation(bool unknown);
    void Load(const Structs::Marker &data, glitch::collada::CColladaFactory *factory);

    unsigned char unknown_6c[28];
};

class Path : public LevelObject {
public:
    Path(bool unknown);
    void Load(const Structs::Path &data, glitch::collada::CColladaFactory *factory);

    unsigned char unknown_6c[80];
};

class ParentMarker : public LevelObject {
public:
    ParentMarker(bool unknown);
    virtual void Load(const Structs::ParentMarker &data, glitch::collada::CColladaFactory *factory);

    unsigned char unknown_6c[48];
};

class JumpParentMarker : public LevelObject {
public:
    JumpParentMarker(bool unknown);
    virtual void Load(const Structs::ParentMarker &, glitch::collada::CColladaFactory *);
    virtual void Load(const Structs::JumpParentMarker &data, glitch::collada::CColladaFactory *factory);

    unsigned char unknown_6c[76];
};

class SpawnZone : public LevelObject {
public:
    SpawnZone(bool unknown);
    virtual void notifyInRange();
    virtual void notifyOutOfRange();
    virtual void Load(const Structs::SpawnZone &data);

    unsigned char unknown_6c[124];
};

class Player : public LevelObject {
public:
    Player(bool unknown);
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool);
    virtual void leaveCover(bool);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int);
    virtual int damageAbsorbtion(int);
    virtual void notifyAttacked(LevelObject *);
    virtual void addHealth(int, bool);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float, float);
    virtual bool isTargetable();
    virtual bool canDetect(LevelObject *);
    virtual int getThreatFactor(LevelObject *);
    virtual void openVehicleDoor(Vehicle *);
    virtual void closeVehicleDoor(Vehicle *);
    virtual void forceVehicleDoor(Vehicle *, int);
    virtual void startEnterVehicle(Vehicle *, int);
    virtual void endEnterVehicle(Vehicle *, int);
    virtual void startExitVehicle(Vehicle *);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle *);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle *);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle *, int);
    virtual void endThrowOutOfVehicle(Vehicle *, int);
    virtual void startPushOutOfVehicle(Vehicle *, int);
    virtual void endPushOutOfVehicle(Vehicle *, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle *, bool);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool, Vehicle *, bool);
    virtual void triggerExitVehicle(bool, bool);
    virtual void initializeEnterVehicle(bool);
    virtual void finalizeEnterVehicle(bool);
    virtual void initializeExitVehicle(bool);
    virtual void finalizeExitVehicle(bool);
    virtual void restoreWeapon();
    virtual void removeWeapon();
    virtual void setBusted(bool);
    virtual void Load(const Structs::Player &data, glitch::collada::CColladaFactory *factory);

    unsigned char unknown_6c[3236];
};

class Vehicle : public LevelObject {
public:
    Vehicle(bool unknown);
    virtual void UpdateCarSounds();
    virtual void menuCleanup();
    virtual void crush(Vehicle *);
    virtual void Load(const Structs::Vehicle &);
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual void spinWheels(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo *);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual float GetTireGrip() const;
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual float turningRight() const;
    virtual float GetBraking();
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion();
    virtual void loadExplosion(char const *);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void UpdatePhysic(float);
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual Trail **getTrails() const;
    virtual TireSmoke **getTireSmoke() const;
    virtual void setCollisionParams(glitch::core::vector3d<float>, glitch::core::vector3d<float>, int, Vehicle *);
    virtual int mustProcessCollision() const;
    virtual void collision(float);
    virtual const char *getImpactSound(float, int, Vehicle *) const;
    virtual void respondToCollision(const glitch::core::vector3d<float> &, float);
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, Character const *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(Character const *);
    virtual void removeGlow();
};

class Car : public Vehicle {
public:
    Car(bool unknown);

    unsigned char unknown_6c[2036];
};

class Moto : public Vehicle {
public:
    Moto(bool unknown);
    virtual void Load(const Structs::Moto &data);

    unsigned char unknown_6c[2004];
};

class Boat : public Vehicle {
public:
    Boat(bool unknown);
    virtual void Load(const Structs::Boat &data);

    unsigned char unknown_6c[2068];
};

class Helicopter : public Vehicle {
public:
    Helicopter(bool unknown);
    virtual void Load(const Structs::Helicopter &data);

    unsigned char unknown_6c[2148];
};

class Airplane : public Vehicle {
public:
    Airplane(bool unknown);
    virtual void Load(const Structs::Airplane &data);

    unsigned char unknown_6c[2308];
};

class Jetpack : public Vehicle {
public:
    Jetpack(bool unknown);
    virtual void Load(const Structs::Jetpack &data);

    unsigned char unknown_6c[2228];
};

// The first base of a camera, whose class has no level object functions.
class CameraBase {
public:
    virtual ~CameraBase();

    unsigned char unknown_04[72 - 4];
};

class SceneCamera : public CameraBase, public LevelObject {
public:
    SceneCamera(bool unknown);
    void Load(const Structs::SceneCamera &data);

    unsigned char unknown_b4[248 - 180];
};

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

// Description of a kind of object, 56 bytes.
struct MetatypeInfo {
    unsigned char unknown_00[24];
    unsigned long long loadedTypes; // Name inferred: one bit for each record type.
    unsigned char unknown_20[24];
};

class GameObjectManager {
public:
    virtual ~GameObjectManager();
    LevelObject *LoadGameObject(DataStream &stream);

    std::vector<Structs::GameObjectBasic> unknown_04;
    std::vector<MetatypeInfo> metatypes;
};

LevelObject *GameObjectManager::LoadGameObject(DataStream &stream)
{
    LevelObject *object;
    const int type = stream.Peek4();
    if (type == 0) {
        Structs::GameObjectBasic data;
        data.Read(stream);
        object = new (GAME_OBJECT_MANAGER_FILE, 707, 1) LevelObject(true);
        object->Load(data, 0);
        object->WarmUp();
    } else if (type == 5) {
        Structs::Moto data;
        data.Read(stream);
        Moto *const moto = new (GAME_OBJECT_MANAGER_FILE, 708, 1) Moto(true);
        moto->Load(data);
        moto->WarmUp();
        object = moto;
    } else if (type == 6) {
        Structs::Boat data;
        data.Read(stream);
        Boat *const boat = new (GAME_OBJECT_MANAGER_FILE, 709, 1) Boat(true);
        boat->Load(data);
        boat->WarmUp();
        object = boat;
    } else if (type == 7) {
        Structs::Helicopter data;
        data.Read(stream);
        Helicopter *const helicopter = new (GAME_OBJECT_MANAGER_FILE, 710, 1) Helicopter(true);
        helicopter->Load(data);
        helicopter->WarmUp();
        object = helicopter;
    } else if (type == 8) {
        Structs::Airplane data;
        data.Read(stream);
        Airplane *const airplane = new (GAME_OBJECT_MANAGER_FILE, 711, 1) Airplane(true);
        airplane->Load(data);
        airplane->WarmUp();
        object = airplane;
    } else if (type == 4) {
        Structs::Car data;
        data.Read(stream);
        Car *const car = new (GAME_OBJECT_MANAGER_FILE, 712, 1) Car(true);
        car->Load(data);
        car->WarmUp();
        object = car;
    } else if (type == 9) {
        Structs::Weapon data;
        data.Read(stream);
        Weapon *const weapon = new (GAME_OBJECT_MANAGER_FILE, 713, 1) Weapon(true);
        weapon->Load(data);
        weapon->WarmUp();
        object = weapon;
    } else if (type == 10) {
        Structs::NPC data;
        data.Read(stream);
        NPC *const npc = new (GAME_OBJECT_MANAGER_FILE, 714, 1) NPC(true);
        npc->Load(data, 0);
        npc->WarmUp();
        object = npc;
    } else if (type == 11) {
        Structs::Checkpoint data;
        data.Read(stream);
        Checkpoint *const checkpoint = new (GAME_OBJECT_MANAGER_FILE, 715, 1) Checkpoint(true);
        checkpoint->Load(data);
        checkpoint->WarmUp();
        object = checkpoint;
    } else if (type == 21) {
        Structs::CheckpointShop data;
        data.Read(stream);
        Shop *const shop = new (GAME_OBJECT_MANAGER_FILE, 716, 1) Shop(true);
        shop->Load(data);
        shop->WarmUp();
        object = shop;
    } else if (type == 22) {
        Structs::CheckpointTeleport data;
        data.Read(stream);
        Teleport *const teleport = new (GAME_OBJECT_MANAGER_FILE, 717, 1) Teleport(true);
        teleport->Load(data);
        teleport->WarmUp();
        object = teleport;
    } else if (type == 12) {
        Structs::SceneCamera data;
        data.Read(stream);
        SceneCamera *const sceneCamera = new (GAME_OBJECT_MANAGER_FILE, 718, 1) SceneCamera(true);
        sceneCamera->Load(data);
        sceneCamera->WarmUp();
        object = sceneCamera;
    } else if (type == 16) {
        Structs::Marker data;
        data.Read(stream);
        Transformation *const transformation = new (GAME_OBJECT_MANAGER_FILE, 719, 1) Transformation(true);
        transformation->Load(data, CLightFactory::getInstance());
        transformation->WarmUp();
        object = transformation;
    } else if (type == 20) {
        Structs::Projectile data;
        data.Read(stream);
        Projectile *const projectile = new (GAME_OBJECT_MANAGER_FILE, 720, 1) Projectile(true);
        projectile->Load(data);
        projectile->WarmUp();
        object = projectile;
    } else if (type == 23) {
        Structs::Path data;
        data.Read(stream);
        Path *const path = new (GAME_OBJECT_MANAGER_FILE, 721, 1) Path(true);
        path->Load(data, CLightFactory::getInstance());
        path->WarmUp();
        object = path;
    } else if (type == 24) {
        Structs::Item data;
        data.Read(stream);
        Item *const item = new (GAME_OBJECT_MANAGER_FILE, 722, 1) Item(true);
        item->Load(data);
        item->WarmUp();
        object = item;
    } else if (type == 25) {
        Structs::CoverObject data;
        data.Read(stream);
        CoverObject *const coverObject = new (GAME_OBJECT_MANAGER_FILE, 723, 1) CoverObject(true);
        coverObject->Load(data);
        coverObject->WarmUp();
        object = coverObject;
    } else if (type == 13) {
        Structs::Player data;
        data.Read(stream);
        Player *const player = new (GAME_OBJECT_MANAGER_FILE, 724, 1) Player(true);
        player->Load(data, 0);
        player->WarmUp();
        object = player;
    } else if (type == 30) {
        Structs::TrainCar data;
        data.Read(stream);
        TrainCar *const trainCar = new (GAME_OBJECT_MANAGER_FILE, 725, 1) TrainCar(true);
        trainCar->Load(data);
        trainCar->WarmUp();
        object = trainCar;
    } else if (type == 31) {
        Structs::EngineCar data;
        data.Read(stream);
        EngineCar *const engineCar = new (GAME_OBJECT_MANAGER_FILE, 726, 1) EngineCar(true);
        engineCar->Load(data);
        engineCar->WarmUp();
        object = engineCar;
    } else if (type == 32) {
        Structs::PassengerCar data;
        data.Read(stream);
        PassengerCar *const passengerCar = new (GAME_OBJECT_MANAGER_FILE, 727, 1) PassengerCar(true);
        passengerCar->Load(data);
        passengerCar->WarmUp();
        object = passengerCar;
    } else if (type == 34) {
        Structs::CargoCar data;
        data.Read(stream);
        CargoCar *const cargoCar = new (GAME_OBJECT_MANAGER_FILE, 728, 1) CargoCar(true);
        cargoCar->Load(data);
        cargoCar->WarmUp();
        object = cargoCar;
    } else if (type == 33) {
        Structs::ExplosiveCar data;
        data.Read(stream);
        ExplosiveCar *const explosiveCar = new (GAME_OBJECT_MANAGER_FILE, 729, 1) ExplosiveCar(true);
        explosiveCar->Load(data);
        explosiveCar->WarmUp();
        object = explosiveCar;
    } else if (type == 27) {
        Structs::EnvZone data;
        data.Read(stream);
        EnvZone *const envZone = new (GAME_OBJECT_MANAGER_FILE, 730, 1) EnvZone(true);
        envZone->Load(data);
        envZone->WarmUp();
        object = envZone;
    } else if (type == 28) {
        Structs::ParentMarker data;
        data.Read(stream);
        ParentMarker *const parentMarker = new (GAME_OBJECT_MANAGER_FILE, 731, 1) ParentMarker(true);
        parentMarker->Load(data, CLightFactory::getInstance());
        parentMarker->WarmUp();
        object = parentMarker;
    } else if (type == 29) {
        Structs::Marker data;
        data.Read(stream);
        Transformation *const transformation = new (GAME_OBJECT_MANAGER_FILE, 732, 1) Transformation(true);
        transformation->Load(data, CLightFactory::getInstance());
        transformation->WarmUp();
        object = transformation;
    } else if (type == 35) {
        Structs::GameObject data;
        data.Read(stream);
        VendingMachine *const vendingMachine = new (GAME_OBJECT_MANAGER_FILE, 733, 1) VendingMachine(true);
        vendingMachine->Load(data, 0);
        vendingMachine->WarmUp();
        object = vendingMachine;
    } else if (type == 38) {
        Structs::GameObject data;
        data.Read(stream);
        Parrot *const parrot = new (GAME_OBJECT_MANAGER_FILE, 734, 1) Parrot(true);
        parrot->Load(data, 0);
        parrot->WarmUp();
        object = parrot;
    } else if (type == 36) {
        Structs::GameObject data;
        data.Read(stream);
        GasTank *const gasTank = new (GAME_OBJECT_MANAGER_FILE, 735, 1) GasTank(true);
        gasTank->Load(data, 0);
        gasTank->WarmUp();
        object = gasTank;
    } else if (type == 39) {
        Structs::GameObject data;
        data.Read(stream);
        Jesus *const jesus = new (GAME_OBJECT_MANAGER_FILE, 736, 1) Jesus(true);
        jesus->Load(data, 0);
        jesus->WarmUp();
        object = jesus;
    } else if (type == 42) {
        Structs::GameObject data;
        data.Read(stream);
        TombDoor *const tombDoor = new (GAME_OBJECT_MANAGER_FILE, 737, 1) TombDoor(true);
        tombDoor->Load(data, 0);
        tombDoor->WarmUp();
        object = tombDoor;
    } else if (type == 37) {
        Structs::GameObject data;
        data.Read(stream);
        GhettoBlaster *const ghettoBlaster = new (GAME_OBJECT_MANAGER_FILE, 738, 1) GhettoBlaster(true);
        ghettoBlaster->Load(data, 0);
        ghettoBlaster->WarmUp();
        object = ghettoBlaster;
    } else if (type == 3) {
        Structs::GameObject data;
        data.Read(stream);
        GameObject *const gameObject = new (GAME_OBJECT_MANAGER_FILE, 739, 1) GameObject(true);
        gameObject->Load(data, 0);
        gameObject->WarmUp();
        object = gameObject;
    } else if (type == 14) {
        Structs::SpawnPoint data;
        data.Read(stream);
        SpawnPoint *const spawnPoint = new (GAME_OBJECT_MANAGER_FILE, 740, 1) SpawnPoint(true);
        spawnPoint->Load(data);
        spawnPoint->WarmUp();
        object = spawnPoint;
    } else if (type == 15) {
        Structs::SpawnZone data;
        data.Read(stream);
        SpawnZone *const spawnZone = new (GAME_OBJECT_MANAGER_FILE, 741, 1) SpawnZone(true);
        spawnZone->Load(data);
        spawnZone->WarmUp();
        object = spawnZone;
    } else if (type == 40) {
        Structs::JumpParentMarker data;
        data.Read(stream);
        JumpParentMarker *const jumpParentMarker = new (GAME_OBJECT_MANAGER_FILE, 742, 1) JumpParentMarker(true);
        jumpParentMarker->Load(data, CLightFactory::getInstance());
        jumpParentMarker->WarmUp();
        object = jumpParentMarker;
    } else if (type == 41) {
        Structs::Jetpack data;
        data.Read(stream);
        Jetpack *const jetpack = new (GAME_OBJECT_MANAGER_FILE, 743, 1) Jetpack(true);
        jetpack->Load(data);
        jetpack->WarmUp();
        object = jetpack;
    } else {
        Structs::GameObjectBasic data;
        data.Read(stream);
        object = new (GAME_OBJECT_MANAGER_FILE, 744, 1) LevelObject(true);
        object->Load(data, 0);
        object->WarmUp();
    }
    metatypes[object->metatype].loadedTypes |= 1ULL << type;
    // The spawn manager keeps the spawn points.
    if (type == 14 || type == 15)
        object = 0;
    return object;
}

// The two functions below belong to other units; here only their bodies are visible and no code is
// emitted (gnu_inline). As second users of the constructor of GameObjectBasic and of the
// destructor of NPC they keep GCC from inlining these two early, which decides the block order
// and the stack slots of LoadGameObject().
extern inline __attribute__((gnu_inline, used)) LevelObject *LevelObject::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::GameObjectBasic data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

// Stand-in for callers elsewhere in the retail file: without used GameObjectManager::LoadGameObject does not match.
extern inline __attribute__((gnu_inline, used)) NPC *NPC::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::NPC data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}
