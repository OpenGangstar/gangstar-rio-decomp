// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The constructors of Vehicle are kept apart from Vehicle.cpp because they need every member with its type.
// The types here follow the initial values: a member that the constructor clears as an integer can be a
// pointer, and three floats in a row can be a vector. Names come from Vehicle.h where the use is known.
void CustomFree(void *memory, int pool);
template <class T> class GameAllocator {};
namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(reinterpret_cast<T *>(_Rep::_S_empty_rep_storage) + 12) {}

private:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
    };

    T *data;
};
template <class T, class Allocator> class vector {
public:
    void push_back(const T &value);

private:
    T *first;
    T *last;
    T *capacityEnd;
};
}
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch { namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}

    T X;
    T Y;
    T Z;
};
} }
typedef glitch::core::vector3d<float> vector3df;

struct Rtti;
class LevelObject;

namespace vox {
class Handle {
public:
    Handle() : identifier(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~Handle();

protected:
    long long identifier;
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
};
}

class CollisionMesh {
public:
    CollisionMesh();

private:
    unsigned char unknown_00[60];
};

class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class IEventTarget {
public:
    virtual void notify(int event, LevelObject *source);
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct Vehicle;
}

class Box2DUserInfo;
class Character;
class TireSmoke;
class Trail;
class Vehicle;
class b2Body;
struct b2Fixture;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject : public ILevelObject, public IEventTarget {
public:
    struct AttachedParticleSystem {
        AttachedParticleSystem() : unknown_00(0), unknown_04(0), unknown_08(-1), unknown_0c(true) {}

        int unknown_00;
        int unknown_04;
        int unknown_08;
        bool unknown_0c;
    };

    LevelObject(bool unknown);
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

protected:
    unsigned char unknown_08[84];
    std::vector<AttachedParticleSystem *, GameAllocator<AttachedParticleSystem *> > attachedParticleSystems;
    int unknown_068;
};

class Vehicle : public LevelObject {
public:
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
    struct LightNodeInfo {
        LightNodeInfo();

        int unknown_00[12];
    };

    Vehicle(bool unknown);
    virtual const Rtti *GetRtti() const;

private:
    int unknown_06c;
    int unknown_070;
    int unknown_074;
    int unknown_078;
    int unknown_07c;
    int unknown_080;
    unsigned char unknown_084_[4];
    float unknown_088;
    float unknown_08c;
    float unknown_090;
    float unknown_094;
    float unknown_098;
    int unknown_09c;
    CollisionMesh unknown_0a0;
    int unknown_0dc;
    int unknown_0e0;
    int unknown_0e4;
    bool unknown_0e8;
    unsigned char unknown_0e9_[11];
    float unknown_0f4;
    unsigned char unknown_0f8_[4];
    bool unknown_0fc;
    unsigned char unknown_0fd_[3];
    float unknown_100;
    bool unknown_104;
    unsigned char unknown_105_[3];
    int unknown_108;
    int unknown_10c;
    bool unknown_110;
    unsigned char unknown_111_[3];
    float unknown_114;
    float unknown_118;
    float unknown_11c;
    int unknown_120;
    int unknown_124;
    int unknown_128;
    int unknown_12c;
    int unknown_130;
    unsigned char unknown_134_[4];
    float unknown_138;
    float unknown_13c;
    float unknown_140;
    float unknown_144;
    float unknown_148;
    float unknown_14c;
    int unknown_150;
    int unknown_154;
    int unknown_158;
    unsigned char unknown_15c_[16];
    float unknown_16c;
    float unknown_170;
    float unknown_174;
    float unknown_178;
    float unknown_17c;
    float unknown_180;
    int unknown_184;
    float unknown_188;
    float unknown_18c;
    float unknown_190;
    float unknown_194;
    float unknown_198;
    float unknown_19c;
    unsigned char unknown_1a0_[4];
    int unknown_1a4;
    bool unknown_1a8;
    bool unknown_1a9;
    bool unknown_1aa;
    bool unknown_1ab;
    unsigned char unknown_1ac_[12];
    float unknown_1b8;
    int spawnType;
    vox::EmitterHandle unknown_1c0;
    bool unknown_1e8;
    unsigned char unknown_1e9_[3];
    int effectsParent;
    bool unknown_1f0;
    unsigned char unknown_1f1_[3];
    LightNodeInfo frontLights;
    LightNodeInfo rearLights;
    LightNodeInfo sirenLights;
    int unknown_284;
    int unknown_288;
    int unknown_28c;
    float unknown_290;
    float unknown_294;
    float unknown_298;
    float basisYX;
    float basisYY;
    float basisYZ;
    float basisXX;
    float basisXY;
    float basisXZ;
    float basisZX;
    float basisZY;
    float basisZZ;
    unsigned char unknown_2c0_[4];
    int unknown_2c4;
    int unknown_2c8;
    float unknown_2cc;
    float rotationZ;
    float rotationX;
    float rotationY;
    int wheelCount;
    int wheels;
    float accelerationForce;
    float reverseForce;
    float braking;
    int mass;
    float tireGrip;
    float unknown_2f8;
    unsigned char unknown_2fc_[8];
    float unknown_304;
    unsigned char unknown_308_[12];
    float unknown_314;
    unsigned char unknown_318_[4];
    float unknown_31c;
    unsigned char unknown_320_[4];
    bool unknown_324;
    unsigned char unknown_325_[3];
    float unknown_328;
    float unknown_32c;
    float unknown_330;
    float unknown_334;
    unsigned char unknown_338_[4];
    float unknown_33c;
    float unknown_340;
    int burnoutJoint;
    float unknown_348;
    float unknown_34c;
    bool burnoutActive;
    unsigned char unknown_351_[11];
    float unknown_35c;
    float unknown_360;
    int unknown_364;
    unsigned char unknown_368_[8];
    int unknown_370;
    int unknown_374;
    unsigned char unknown_378_[4];
    float collisionPositionX;
    float collisionPositionY;
    float collisionPositionZ;
    float collisionNormalX;
    float collisionNormalY;
    float collisionNormalZ;
    bool crashed;
    unsigned char unknown_395_[11];
    int pendingCollisions;
    int radioStation;
    int unknown_3a8;
    int unknown_3ac;
    GameString unknown_3b0;
    GameString unknown_3b4;
    vox::EmitterHandle unknown_3b8;
    vox::EmitterHandle unknown_3e0;
    vox::EmitterHandle secondEngineHandle;
    vox::EmitterHandle unknown_430;
    unsigned char unknown_458_[4];
    int unknown_45c;
    bool unknown_460;
    unsigned char unknown_461_[3];
    GameString smallImpactSound;
    GameString mediumImpactSound;
    GameString hardImpactSound;
    float unknown_470;
    float unknown_474;
    float unknown_478;
    float unknown_47c;
    float unknown_480;
    int trailWidth;
    int unknown_488;
    int fireStartTime;
    int fireUpdateTime;
    float unknown_494;
    float unknown_498;
    int unknown_49c;
    int unknown_4a0;
    int unknown_4a4;
    int unknown_4a8;
    int unknown_4ac;
    int unknown_4b0;
    int unknown_4b4;
    int unknown_4b8;
    int unknown_4bc;
    int unknown_4c0;
    int unknown_4c4;
    int unknown_4c8;
    int unknown_4cc;
    int unknown_4d0;
    int unknown_4d4;
    int unknown_4d8;
    int unknown_4dc;
    int unknown_4e0;
    int targetingCharacter;
    int gearProfile;
    float gearProgress;
    unsigned char unknown_4f0_[4];
    bool unknown_4f4;
    bool unknown_4f5;
    unsigned char unknown_4f6_[2];
    float unknown_4f8;
    bool usingNitro;
    unsigned char unknown_4fd_[3];
    int nitroTimer;
    unsigned char unknown_504_[8];
    bool turnRight;
    unsigned char unknown_50d_[3];
    float turnIntensity;
    float pitchMotion;
    int vehicleFlags;
    int unknown_51c;
    float unknown_520;
    float acceleratorAmount;
    unsigned char unknown_528_[4];
    float throttle;
    int gear;
    float crashDirectionX;
    float crashDirectionY;
    float crashDirectionZ;
    unsigned char unknown_540_[4];
    bool unknown_544;
    unsigned char unknown_545_[7];
    bool unknown_54c;
    bool unknown_54d;
    bool stopWhenSlow;
    unsigned char unknown_54f_[1];
    float engineForce;
    float unknown_554;
    int unknown_558;
    int unknown_55c;
    int unknown_560;
    int unknown_564;
    unsigned char unknown_568_[4];
    bool unknown_56c;
    bool destroyed;
    unsigned char unknown_56e_[2];
    int uniqueId;
    unsigned char unknown_574_[8];
    int carSounds;
    int soundParameters;
    unsigned char unknown_584_[12];
    int soundMode;
    bool soundTrigger;
    unsigned char unknown_595_[11];
    float unknown_5a0;
    float enginePitchSpeed;
    float npcMaxSpeed;
    unsigned char unknown_5ac_[16];
    float previousX;
    float previousY;
    float previousZ;
    bool stolen;
    bool unknown_5c9;
    unsigned char unknown_5ca_[2];
    int unknown_5cc;
    bool unknown_5d0;
    bool unknown_5d1;
    unsigned char unknown_5d2_[6];
    int maxHealth;
    int health;
    int unknown_5e0;
    unsigned char unknown_5e4_[4];
    int achievementId;
    int unknown_5ec;
    unsigned char unknown_5f0_[8];
    vox::EmitterHandle turretHandle;
    vox::EmitterHandle unknown_620;
    vox::EmitterHandle unknown_648;
    vox::EmitterHandle unknown_670;
    unsigned char unknown_698_[24];
    int explosionTimeline;
    unsigned char unknown_6b4_[4];
    int unknown_6b8;
    int unknown_6bc;
    bool unknown_6c0;
    bool unknown_6c1;
    bool unknown_6c2;
    unsigned char unknown_6c3_[1];
    float unknown_6c4;
    bool unknown_6c8;
    unsigned char unknown_6c9_[7];
    bool immobilized;
    unsigned char unknown_6d1_[3];
    float unknown_6d4;
    unsigned char unknown_6d8_[20];
    int unknown_6ec;
    int unknown_6f0;
    int unknown_6f4;
    unsigned char unknown_6f8_[8];
    bool unknown_700;
    unsigned char unknown_701_[3];
    float unknown_704;
    float unknown_708;
    bool unknown_70c;
    unsigned char unknown_70d_[131];
    bool exploding;
    bool exploded;
    bool fireSwitch;
    bool unknown_793;
    bool sirenPlaying;
    bool unknown_795;
    unsigned char unknown_796_[2];
    vox::EmitterHandle nitroSoundPlaying;
    bool unknown_7c0;
    unsigned char unknown_7c1_[3];
    int swappedFrom;
    int swappedTo;
    unsigned char unknown_7cc_[12];
    bool hasDoors;
    bool unknown_7d9;
    unsigned char unknown_7da_[6];
    bool unknown_7e0;
    unsigned char unknown_7e1_[11];
    bool unknown_7ec;
    bool unknown_7ed;
    bool unknown_7ee;
    bool logDoorUsers;
    bool unknown_7f0;
    unsigned char unknown_7f1_[7];
    AttachedParticleSystem nitroParticles;
    AttachedParticleSystem heavyHitParticles;
    int debuggerTab;
};

Vehicle::Vehicle(bool unknown)
    : LevelObject(unknown),
      unknown_06c(0),
      unknown_070(0),
      unknown_074(0),
      unknown_078(0),
      unknown_07c(0),
      unknown_080(0),
      unknown_088(0.0f),
      unknown_08c(0.0f),
      unknown_090(0.0f),
      unknown_094(0.0f),
      unknown_098(0.0f),
      unknown_09c(0),
      unknown_0dc(0),
      unknown_0e0(0),
      unknown_0e4(-1),
      unknown_0e8(false),
      unknown_0f4(0.0f),
      unknown_0fc(false),
      unknown_100(0.0f),
      unknown_104(false),
      unknown_108(0),
      unknown_10c(0),
      unknown_110(false),
      unknown_114(0.0f),
      unknown_118(0.0f),
      unknown_11c(0.0f),
      unknown_120(0),
      unknown_124(0),
      unknown_128(0),
      unknown_12c(0),
      unknown_130(0),
      unknown_138(0.0f),
      unknown_13c(0.0f),
      unknown_140(0.0f),
      unknown_144(0.0f),
      unknown_148(0.0f),
      unknown_14c(0.0f),
      unknown_150(0),
      unknown_154(0),
      unknown_158(0),
      unknown_16c(0.0f),
      unknown_170(0.0f),
      unknown_174(0.0f),
      unknown_178(0.0f),
      unknown_17c(0.0f),
      unknown_180(0.0f),
      unknown_184(0),
      unknown_188(0.0f),
      unknown_18c(0.0f),
      unknown_190(0.0f),
      unknown_194(0.0f),
      unknown_198(0.0f),
      unknown_19c(0.0f),
      unknown_1a4(0),
      unknown_1a8(false),
      unknown_1a9(false),
      unknown_1aa(false),
      unknown_1ab(true),
      unknown_1b8(-1.0f),
      spawnType(-1),
      unknown_1e8(false),
      effectsParent(0),
      unknown_1f0(false),
      unknown_284(0),
      unknown_288(0),
      unknown_28c(0),
      unknown_290(0.0f),
      unknown_294(1.0f),
      unknown_298(0.0f),
      basisYX(0.0f),
      basisYY(0.0f),
      basisYZ(0.0f),
      basisXX(0.0f),
      basisXY(0.0f),
      basisXZ(0.0f),
      basisZX(0.0f),
      basisZY(0.0f),
      basisZZ(0.0f),
      unknown_2c4(0),
      unknown_2c8(0),
      unknown_2cc(1.57079637f),
      rotationZ(0.0f),
      rotationX(0.0f),
      rotationY(0.0f),
      wheelCount(0),
      wheels(0),
      accelerationForce(0.0f),
      reverseForce(0.0f),
      braking(0.0f),
      mass(0),
      tireGrip(0.0f),
      unknown_2f8(1.0f),
      unknown_304(0.0f),
      unknown_314(0.0f),
      unknown_324(true),
      unknown_328(0.0f),
      unknown_32c(0.0f),
      unknown_330(0.0f),
      unknown_334(0.0f),
      unknown_33c(0.0f),
      unknown_340(0.0f),
      burnoutJoint(0),
      unknown_348(0.5f),
      unknown_34c(0.600000024f),
      burnoutActive(false),
      unknown_35c(0.0f),
      unknown_360(1.0f),
      unknown_364(0),
      unknown_370(1000),
      unknown_374(0),
      collisionPositionX(0.0f),
      collisionPositionY(0.0f),
      collisionPositionZ(0.0f),
      collisionNormalX(0.0f),
      collisionNormalY(0.0f),
      collisionNormalZ(0.0f),
      crashed(false),
      pendingCollisions(0),
      radioStation(0),
      unknown_3a8(-1),
      unknown_3ac(0),
      unknown_45c(0),
      unknown_460(true),
      unknown_470(0.0f),
      unknown_474(0.0f),
      unknown_478(0.0f),
      unknown_47c(0.0f),
      unknown_480(0.0f),
      trailWidth(0),
      unknown_488(0),
      fireStartTime(0),
      fireUpdateTime(0),
      unknown_494(0.0f),
      unknown_498(1.0f),
      unknown_49c(0),
      unknown_4a0(0),
      unknown_4a4(0),
      unknown_4a8(0),
      unknown_4ac(0),
      unknown_4b0(0),
      unknown_4b4(0),
      unknown_4b8(0),
      unknown_4bc(0),
      unknown_4c0(0),
      unknown_4c4(0),
      unknown_4c8(0),
      unknown_4cc(0),
      unknown_4d0(0),
      unknown_4d4(0),
      unknown_4d8(0),
      unknown_4dc(0),
      unknown_4e0(0),
      targetingCharacter(0),
      gearProfile(-1),
      gearProgress(0.0f),
      unknown_4f4(false),
      unknown_4f5(false),
      unknown_4f8(0.0f),
      turnRight(true),
      turnIntensity(0.0f),
      pitchMotion(0.0f),
      vehicleFlags(0),
      unknown_51c(-1),
      unknown_520(0.0f),
      acceleratorAmount(0.0f),
      throttle(0.0f),
      gear(1),
      crashDirectionX(0.0f),
      crashDirectionY(0.0f),
      crashDirectionZ(0.0f),
      unknown_544(true),
      unknown_54c(false),
      unknown_54d(false),
      stopWhenSlow(false),
      engineForce(0.0f),
      unknown_554(0.0f),
      unknown_558(0),
      unknown_55c(0),
      unknown_560(0),
      unknown_564(0),
      unknown_56c(false),
      destroyed(false),
      uniqueId(-1),
      carSounds(0),
      soundParameters(0),
      soundMode(0),
      soundTrigger(false),
      unknown_5a0(1.0f),
      enginePitchSpeed(0.0f),
      npcMaxSpeed(0.0f),
      previousX(0.0f),
      previousY(0.0f),
      previousZ(0.0f),
      stolen(false),
      unknown_5c9(false),
      unknown_5cc(0),
      unknown_5d0(false),
      unknown_5d1(false),
      maxHealth(100),
      health(100),
      unknown_5e0(0),
      achievementId(-1),
      unknown_5ec(0),
      explosionTimeline(0),
      unknown_6b8(-5000),
      unknown_6bc(1000),
      unknown_6c0(false),
      unknown_6c1(false),
      unknown_6c2(false),
      unknown_6c4(0.0f),
      immobilized(false),
      unknown_6d4(1000.0f),
      unknown_6ec(0),
      unknown_6f0(0),
      unknown_6f4(0),
      unknown_700(true),
      unknown_704(0.0f),
      unknown_708(0.0f),
      unknown_70c(false),
      exploding(false),
      exploded(false),
      fireSwitch(false),
      unknown_793(false),
      sirenPlaying(false),
      unknown_795(false),
      unknown_7c0(false),
      swappedFrom(-1),
      swappedTo(-1),
      hasDoors(false),
      unknown_7d9(false),
      unknown_7e0(false),
      unknown_7ec(false),
      unknown_7ed(false),
      unknown_7ee(false),
      logDoorUsers(false),
      unknown_7f0(false),
      debuggerTab(0)
{
    usingNitro = false;
    nitroTimer = 0;
    unknown_6c8 = true;
    unknown_31c = 5.55555534f;
    attachedParticleSystems.push_back(&heavyHitParticles);
    attachedParticleSystems.push_back(&nitroParticles);
}
