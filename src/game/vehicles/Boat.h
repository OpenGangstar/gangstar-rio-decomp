#ifndef GANGSTAR_RIO_VEHICLES_BOAT_H
#define GANGSTAR_RIO_VEHICLES_BOAT_H

#include "../world/GameObject.h"
#include "../world/GameObjectType.h"

// Partial layouts. Members named unknown_ have no confirmed use; the other names follow the Miami Vindication
// reconstruction or their use.

struct Box2DUserInfo;
class Vehicle;

namespace vox {
// The vtable pointer is stored after these members, so they belong to a base class without virtual functions.
// The name of the base class is not known.
class Handle {
public:
    Handle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public Handle {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);
};
} // namespace vox

namespace Structs {
struct Vehicle : GameObjectBasic {
    ~Vehicle();
    void Read(DataStream &stream);

    int unknown_64[14];
    std::vector<int, GameAllocator<int> > unknown_9c;
    int unknown_a8[11];
    GameString unknown_d4;
    int unknown_d8[11];
    GameString unknown_104;
    int unknown_108[7];
    GameString unknown_124;
    int unknown_128[16];
};

struct Boat : Vehicle {
    void Read(DataStream &stream);

    int unknown_168;
    bool unknown_16c;
    int maximumPropellerSpeed; // Meaning inferred.
    int unknown_174;
};
} // namespace Structs

// A contact point of a vehicle; boats use four around the hull.
struct VehicleWheel {
    VehicleWheel()
        : node(0), unknown_04(0), unknown_08(false), position(0.0f, 0.0f, 0.0f), offset(0.0f, 0.0f, 0.0f),
          unknown_24(0.0f, 0.0f, 0.0f), unknown_30(0.0f), isOnGround(false), unknown_38(0.0f, 0.0f, 0.0f),
          unknown_44(0), unknown_48(false), unknown_4c(0.0f)
    {
    }
    void reset()
    {
        node = 0;
        unknown_04 = 0;
        unknown_08 = false;
        position.X = 0.0f;
        position.Y = 0.0f;
        position.Z = 0.0f;
        offset.X = 0.0f;
        offset.Y = 0.0f;
        offset.Z = 0.0f;
        unknown_24.X = 0.0f;
        unknown_24.Y = 0.0f;
        unknown_24.Z = 0.0f;
        unknown_30 = 0.0f;
        isOnGround = false;
        unknown_38.Z = 0.0f;
        unknown_38.Y = 0.0f;
        unknown_38.X = 0.0f;
        unknown_44 = 0;
        unknown_48 = false;
        unknown_4c = 0.0f;
    }

    glitch::scene::ISceneNode *node;
    int unknown_04;
    bool unknown_08;
    glitch::core::vector3d<float> position; // 0x0c
    glitch::core::vector3d<float> offset;   // 0x18
    glitch::core::vector3d<float> unknown_24;
    float unknown_30;
    bool isOnGround;
    glitch::core::vector3d<float> unknown_38;
    int unknown_44;
    bool unknown_48;
    float unknown_4c;
};

// Order of the virtual functions as in the retail table; signatures of unused ones are simplified.
class Vehicle : public LevelObject {
public:
    Vehicle(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getHighlightOffset() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual void hide(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual SunOcclusion *getSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void UpdateCarSounds();
    virtual void menuCleanup();
    virtual void crush(Vehicle *other);
    virtual void Load(const Structs::Vehicle &data);
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int gear);
    virtual void spinWheels(float elapsed);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo *info);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual float GetTireGrip() const;
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual bool turningRight() const;
    virtual float GetBraking();
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int elapsed);
    virtual void _setFire(int);
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion() = 0;
    virtual void loadExplosion(const char *name);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void UpdatePhysic(float elapsed) = 0;
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual void getTrails() const;
    virtual void getTireSmoke() const;
    virtual void setCollisionParams(glitch::core::vector3d<float>, glitch::core::vector3d<float>, int, Vehicle *);
    virtual bool mustProcessCollision() const;
    virtual void collision(float);
    virtual int getImpactSound(float, int, Vehicle *) const;
    virtual void respondToCollision(const glitch::core::vector3d<float> &normal, float force) = 0;
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, const Character *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(const Character *);
    virtual void removeGlow();

    bool isPlayerInCar() const;
    bool isAirborne() const;
    bool hasAWheelDown() const;
    void resetPreviousPos();
    void enableBackfaceCulling(bool enabled);
    void _adjustEnginePitch(unsigned int gear);

protected:
    int unknown_6c[11];
    float speed; // 0x98
    int unknown_9c[16];
    glitch::scene::ISceneNode *skinMesh; // 0xdc
    int unknown_e0[9];
    bool wasAirborne; // 0x104
    int unknown_108[28];
    glitch::core::vector3d<float> bodyOffset; // 0x178
    b2Body *body;                             // 0x184
    int unknown_188[7];
    glitch::scene::ISceneNode *beaconNode; // 0x1a4
    int unknown_1a8[77];
    int wheelCount;       // 0x2dc
    VehicleWheel *wheels; // 0x2e0
    int unknown_2e4[36];
    int unknown_374;
    int unknown_378[68];
    int unknown_488;
    int unknown_48c[35];
    unsigned int driveFlags; // 0x518
    int unknown_51c[10];
    bool unknown_544;
    int unknown_548[90];
    glitch::scene::ISceneNode *explosionNode; // Holds a reference; // 0x6b0
    int unknown_6b4[4];
    float wheelAngle; // 0x6c4
    int unknown_6c8[3];
    float resetDistance; // 0x6d4
    int unknown_6d8[46];
    bool unknown_790;
    bool unknown_791;
    bool unknown_792[3];
    bool unknown_795;
    int unknown_798[14];
    int occupantCount; // 0x7d0; meaning inferred
    int unknown_7d4[2];
    Character **occupants; // 0x7dc
    int unknown_7e0[15];
};

class Boat : public Vehicle {
public:
    Boat(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual void dropSceneNode();
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual ~Boat() {}
    virtual int getProperty(int property) const;
    virtual void WarmUp();
    virtual bool isAlive() const;
    virtual glitch::scene::ISceneNode *getSkinMesh() { return skinMesh; }
    virtual void init();
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int gear);
    virtual void spinWheels(float elapsed);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo *info);
    virtual void ResetBodyPosition();
    virtual bool hasWheels() const { return false; }
    virtual void _handleDestruction(int elapsed);
    virtual void PostLoad(bool);
    virtual void loadExplosion()
    {
        glitch::scene::ISceneNode *const previous = explosionNode;
        explosionNode = 0;
        if (previous)
            glitch::intrusive_ptr_release(previous);
        unknown_6b4[0] = 0;
    }
    virtual void UpdatePhysic(float elapsed);
    virtual void respondToCollision(const glitch::core::vector3d<float> &normal, float force);
    virtual bool isDoorClear(int, const Character *, b2Fixture **, bool) const { return true; }
    virtual bool isAnyDoorClear(const Character *) { return true; }
    virtual void Load(const Structs::Boat &data);

    static Boat *New(bool unknown);
    static Boat *NewAndLoad(DataStream &stream, bool unknown);
    static Boat *NewAndLoad(const Structs::Boat &data, bool unknown);
    void initDynamicHeight();
    void _updateWaterSound();
    bool isDrivenByPlayer() const;
    void placeWheels();

    static const glf::Rtti sRtti;

    static boost::intrusive_ptr<glitch::video::CMaterial> m_waterClippingMat;

private:
    enum PropellerState { PROPELLER_STOPPED, PROPELLER_STARTING, PROPELLER_RUNNING, PROPELLER_STOPPING };

    glitch::scene::ISceneNode *hullNode; // 0x81c
    glitch::scene::ISceneNode *waterNode;
    glitch::scene::ISceneNode *propellerNode;
    glitch::scene::ISceneNode *wakeParents[2]; // 0x828
    glitch::scene::ISceneNode *wakeNodes[2];
    int wakePool; // 0x838
    bool unknown_83c;
    int unknown_840;
    float maximumPropellerSpeed; // 0x844
    int propellerState;
    float propellerSpeed;
    vox::EmitterHandle waterSound; // 0x850
    int beaconPool;                // 0x878
    float unknown_87c;
    static GameObjectType::Enum sType;
};

#endif
