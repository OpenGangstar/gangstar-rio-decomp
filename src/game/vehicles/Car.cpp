// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/vehicles/Car.cpp. Rio adds the
// smoke node of each wheel, the crushed wheel animations and the tweak values.

#include "../world/GameObjectType.h"
extern "C" {
float sinf(float value);
float cosf(float value);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void operator delete(void *memory);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

inline void *operator new[](unsigned int, void *memory)
{
    return memory;
}

// Unnamed in the retail symbol table: adds to a counter.
extern void atomicAdd(volatile int *value, int amount);

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int references;
};

void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            atomicAdd(reinterpret_cast<int *>(static_cast<glitch::IReferenceCounted *>(px)) + 1, 1);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            atomicAdd(reinterpret_cast<int *>(static_cast<glitch::IReferenceCounted *>(px)) + 1, 1);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    template <class U> intrusive_ptr &operator=(const intrusive_ptr<U> &other);
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void reset() { intrusive_ptr().swap(*this); }

    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    void swap(intrusive_ptr &other)
    {
        T *const pointer = px;
        px = other.px;
        other.px = pointer;
    }

private:
    T *px;
};
}

namespace glitch {
namespace core {
template <class T> inline const T clamp(const T &value, const T &low, const T &high)
{
    return value > high ? high : value < low ? low : value;
}

template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result.X += other.X;
        result.Y += other.Y;
        result.Z += other.Z;
        return result;
    }
    vector3d operator*(T value) const { return vector3d(X * value, Y * value, Z * value); }
    vector3d operator/(T value) const
    {
        vector3d result(*this);
        const T inverse = T(1) / value;
        result.X *= inverse;
        result.Y *= inverse;
        result.Z *= inverse;
        return result;
    }
    vector3d &operator*=(T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    explicit quaternion(const vector3df &euler) { set(euler.X, euler.Y, euler.Z); }
    quaternion &set(float x, float y, float z);
    void toEulerDegree(vector3df &euler) const;
    quaternion operator*(const quaternion &other) const;
    quaternion &set(float x, float y, float z, float w)
    {
        X = x;
        Y = y;
        Z = z;
        W = w;
        return *this;
    }
    quaternion &fromAngleAxis(float angle, const vector3df &axis)
    {
        const float half = 0.5f * angle;
        const float sine = sinf(half);
        return set(sine * axis.X, sine * axis.Y, sine * axis.Z, cosf(half));
    }

    float X;
    float Y;
    float Z;
    float W;
};

class matrix4 {
public:
    vector3df getUp() const { return vector3df(M[8], M[9], M[10]); }

private:
    float M[16];
};
}

namespace collada {
class CColladaFactory;
class CSceneNodeAnimatorSet;
}

namespace scene {
class IMesh : public IReferenceCounted {
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
};

class ISceneNode : public virtual IReferenceCounted {
public:
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *name);

    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual const float *getBoundingBox();
    virtual void slot_048();
    virtual void slot_04c();
    virtual const core::matrix4 &getAbsoluteTransformation();
    virtual void setVisible(bool visible);
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual const core::quaternion &getRotation();
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3df &getPosition();
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};
}

namespace collada {
class CSceneNodeAnimatorSet : public scene::ISceneNodeAnimator {
};

class CColladaDatabase {
public:
    static boost::intrusive_ptr<CSceneNodeAnimatorSet> constructAnimator(const char *file, CColladaFactory *factory);
};
}
}

using glitch::core::vector3df;
using glitch::scene::ISceneNode;

namespace glf {
class Thread {
public:
    static bool sIsMain();
};
}

namespace vox {
class EmitterHandle {
public:
    EmitterHandle() : unknown_08(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~EmitterHandle();

private:
    long long unknown_08;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};
}

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    void stop(vox::EmitterHandle &handle, float fadeTime);
    void resetEmitterHandle(vox::EmitterHandle &handle);

    static SoundManager *s_soundManager;

private:
    unsigned int unknown_00[86];
};

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }
    float Length() const { return __builtin_sqrtf(x * x + y * y); }

    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b)
{
    b2Vec2 result;
    result.Set(a.x + b.x, a.y + b.y);
    return result;
}

inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b)
{
    b2Vec2 result;
    result.Set(a.x - b.x, a.y - b.y);
    return result;
}

inline b2Vec2 b2Cross(float s, const b2Vec2 &a)
{
    b2Vec2 result;
    result.Set(-s * a.y, s * a.x);
    return result;
}

class b2Body {
public:
    void SetTransform(const b2Vec2 &position, float angle);
    void SetTransformZ(float z, const float *unknown);
    b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2 &point) const
    {
        return linearVelocity + b2Cross(angularVelocity, point - center);
    }

private:
    unsigned int unknown_00[17];
    b2Vec2 center;
    unsigned int unknown_4c[2];
    b2Vec2 linearVelocity;
    float angularVelocity;
};

class CollisionMesh {
public:
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);
};

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void manage(int pool, LevelObject *object, int count);
    ISceneNode *grab(int pool, LevelObject *object, int unknown, void ***nodes, bool unknown2);
    void drop(int pool, ISceneNode *node);
    int findOrCreatePool(const char *file, int count, glitch::collada::CColladaFactory *factory);
};

namespace Structs {
struct Vehicle;
}

struct Rtti;
class Box2DUserInfo;
class Vehicle;

class Character {
public:
    bool isCurrentPlayer() const;
};

class Player : public Character {
public:
    static Player *s_player;
};

extern bool g_overrideCarSpecs;
extern float g_frontRearRatio;
extern float g_frontRearRatioBreaking;
extern float g_frontRearRatioBreakingReturnTime;
extern float g_mass;
extern float g_turning;
extern float g_braking;
extern float g_tireGrip;
extern int gSmoke01PoolId;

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
}

namespace video {
class IVideoDriver;
}
}

class TireSmoke;
class Trail;
struct b2Fixture;

class LevelObject : public ILevelObject, public IEventTarget {
public:
    bool isEnabled() const;
    bool hasNodePool() const;
    int getNodePoolID() const;

    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int type, void ***nodes, bool unknown);
    virtual void dropSceneNode();
    virtual glitch::scene::ISceneNode *setupSceneNode(int type, glitch::scene::ISceneNode *node, int flags, void **nodes);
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
    virtual glitch::core::vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3df GetRight() const;
    virtual glitch::core::vector3df GetFront() const;
    virtual void SetPosition(const glitch::core::vector3df &);
    virtual void SetRotation(const glitch::core::vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3df getLinearVelocity() const;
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
};

struct VehicleWheel {
    VehicleWheel()
        : node(0), smokeNode(0), unknown_08(false), position(), offset(), unknown_24(0.0f), unknown_28(0.0f),
          unknown_2c(0.0f), spin(0.0f), onGround(false), unknown_38(0.0f), unknown_3c(0.0f), unknown_40(0.0f),
          unknown_44(0), unknown_48(false), unknown_4c(0.0f)
    {
    }

    void reset()
    {
        node = 0;
        smokeNode = 0;
        unknown_08 = false;
        position.X = 0.0f;
        position.Y = 0.0f;
        position.Z = 0.0f;
        offset.X = 0.0f;
        offset.Y = 0.0f;
        offset.Z = 0.0f;
        unknown_24 = 0.0f;
        unknown_28 = 0.0f;
        unknown_2c = 0.0f;
        spin = 0.0f;
        onGround = false;
        unknown_40 = 0.0f;
        unknown_3c = 0.0f;
        unknown_38 = 0.0f;
        unknown_44 = 0;
        unknown_48 = false;
        unknown_4c = 0.0f;
    }

    ISceneNode *node;
    ISceneNode *smokeNode;
    bool unknown_08;
    vector3df position;
    vector3df offset;
    float unknown_24;
    float unknown_28;
    float unknown_2c;
    float spin;
    bool onGround;
    float unknown_38;
    float unknown_3c;
    float unknown_40;
    int unknown_44;
    bool unknown_48;
    float unknown_4c;
};

class Vehicle : public LevelObject {
public:
    Vehicle(bool unknown);
    virtual const Rtti *GetRtti() const;
    virtual ISceneNode *grabSceneNode(int type, void ***nodes, bool unknown);
    virtual void dropSceneNode();
    virtual ISceneNode *setupSceneNode(int type, ISceneNode *node, int flags, void **nodes);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getHighlightOffset() const;
    virtual void SetPosition(const glitch::core::vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3df getLinearVelocity() const;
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
    virtual void *getSunOcclusion();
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
    virtual void playDriveSfx(unsigned int);
    virtual void spinWheels(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo *unknown);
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
    virtual void loadExplosion(const char *file);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void UpdatePhysic(float) = 0;
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual Trail **getTrails() const;
    virtual TireSmoke **getTireSmoke() const;
    virtual void setCollisionParams(glitch::core::vector3df, glitch::core::vector3df, int, Vehicle *);
    virtual int mustProcessCollision() const;
    virtual void collision(float);
    virtual const char *getImpactSound(float, int, Vehicle *) const;
    virtual void respondToCollision(const glitch::core::vector3df &normal, float force);
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, Character const *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(Character const *);
    virtual void removeGlow();

    void enableSkinning(bool enabled);
    void enableBackfaceCulling(bool enabled);
    void toggleInterior(bool visible);
    void resetPreviousPos();
    Character *getDriver() const { return passengerCount > 0 ? *passengers : 0; }

protected:
    unsigned int flags;
    unsigned int unknown_00c[6];
    boost::intrusive_ptr<ISceneNode> sceneNode;
    unsigned int unknown_028[10];
    int kind;
    unsigned int unknown_054[18];
    ISceneNode *collisionSource;
    CollisionMesh collisionMesh;
    unsigned char unknown_0a1[59];
    ISceneNode *rootNode;
    unsigned int unknown_0e0[22];
    vector3df previousVelocity;
    vector3df velocity;
    ISceneNode *skinMesh;
    ISceneNode *interior;
    unsigned int unknown_158[8];
    vector3df bodyOffset;
    b2Body *body;
    unsigned int unknown_188[4];
    float steeringAngle;
    unsigned int unknown_19c[2];
    ISceneNode *bodyNode;
    unsigned int unknown_1a8;
    float distanceSQ;
    float accelerationSQ;
    unsigned int unknown_1b4[68];
    int controlMode;
    unsigned int unknown_2c8[5];
    int wheelCount;
    VehicleWheel *wheels;
    unsigned int unknown_2e4[2];
    float braking;
    unsigned int mass;
    float tireGrip;
    unsigned int unknown_2f8[2];
    float turning;
    unsigned int unknown_304;
    float frontRearRatio;
    float frontRearRatioBreaking;
    float frontRearRatioBreakingReturnTime;
    unsigned int unknown_314[15];
    bool unknown_350;
    unsigned int unknown_354[45];
    vox::EmitterHandle unknown_408;
    vox::EmitterHandle unknown_430;
    unsigned int unknown_458[12];
    unsigned int unknown_488;
    unsigned int unknown_48c[142];
    float spinAngle;
    unsigned int unknown_6c8[3];
    float resetDistance;
    unsigned int unknown_6d8[62];
    int passengerCount;
    unsigned int unknown_7d4[2];
    Character **passengers;
    unsigned int unknown_7e0[15];
};

class Car : public Vehicle {
public:
    Car(bool unknown);
    // Retail has no base destructor for this class, and its deleting destructor
    // calls the complete one, so the destructor is inline but never expanded.
    __attribute__((noinline)) virtual ~Car() {}
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int type, void ***nodes, bool unknown);
    virtual void dropSceneNode();
    virtual glitch::scene::ISceneNode *setupSceneNode(int type, glitch::scene::ISceneNode *node, int flags, void **nodes);
    virtual void enable();
    virtual void disable();
    virtual void WarmUp();
    virtual void clean();
    virtual void crush(Vehicle *other);
    virtual void loadExtraNodeElements();
    virtual void spinWheels(float);
    virtual void CreateWheels(Box2DUserInfo *unknown);
    virtual void ResetBodyPosition();
    virtual float GetTireGrip() const;
    virtual float GetBraking();
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion();
    virtual void PostLoad(bool);
    virtual void respondToCollision(const vector3df &normal, float force);
    virtual void Update(int);
    virtual void playDriveSfx(unsigned int);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void UpdatePhysic(float);

    static Car *New(bool unknown);
    static Car *NewAndLoad(const Structs::Vehicle &data, bool unknown);
    void LoadPhysicsTweakParams();

    static const Rtti sRtti;

private:
    typedef boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator> Animator;

    int bodyPool;
    Animator crushedFrontRight;
    Animator crushedFrontLeft;
    Animator crushedBackLeft;
    Animator crushedBackRight;
    unsigned int unknown_830;
    float unknown_834;
    vox::EmitterHandle failingSound;
    static GameObjectType::Enum sType;
};

const Rtti *Car::GetRtti() const
{
    return &sRtti;
}

void Car::loadExplosion()
{
    Vehicle::loadExplosion("./anim_car_explode.bdae");
}

Car *Car::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227) Car(unknown);
}

Car *Car::NewAndLoad(const Structs::Vehicle &data, bool unknown)
{
    Car *const car = New(unknown);
    car->Load(data);
    car->WarmUp();
    return car;
}

Car::Car(bool unknown) : Vehicle(unknown), bodyPool(-1), unknown_834(0.0f)
{
    wheelCount = 4;
    wheels = new (CustomAlloc(wheelCount * sizeof(VehicleWheel),
        "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/Vehicle/Car.cpp", 46, 2)) VehicleWheel[wheelCount];
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].reset();
}

void Car::LoadPhysicsTweakParams()
{
    g_overrideCarSpecs = false;
    g_frontRearRatio = frontRearRatio;
    g_frontRearRatioBreaking = frontRearRatioBreaking;
    g_frontRearRatioBreakingReturnTime = frontRearRatioBreakingReturnTime;
    g_mass = mass;
    g_turning = turning;
    g_braking = braking / 1.125f;
}

float Car::GetTireGrip() const
{
    if (g_overrideCarSpecs && getDriver() && getDriver()->isCurrentPlayer())
        return g_tireGrip;
    return tireGrip;
}

float Car::GetBraking()
{
    if (g_overrideCarSpecs && getDriver() && getDriver()->isCurrentPlayer())
        return g_braking * 1.125f;
    return braking;
}

void Car::WarmUp()
{
    LevelObject::WarmUp();
    if (hasNodePool())
        SceneNodeManager::getInstance()->manage(getNodePoolID(), this, 33);
}

void Car::enable()
{
    Vehicle::enable();
}

void Car::disable()
{
    Vehicle::disable();
}

ISceneNode *Car::grabSceneNode(int type, void ***, bool unknown)
{
    void **nodes;
    ISceneNode *const result = Vehicle::grabSceneNode(type ? type : 33, &nodes, unknown);
    wheels[0].node = static_cast<ISceneNode *>(nodes[24]);
    wheels[1].node = static_cast<ISceneNode *>(nodes[25]);
    wheels[2].node = static_cast<ISceneNode *>(nodes[26]);
    wheels[3].node = static_cast<ISceneNode *>(nodes[27]);
    interior = static_cast<ISceneNode *>(nodes[28]);
    skinMesh = static_cast<ISceneNode *>(nodes[29]);
    const float *const box = wheels[0].node->getBoundingBox();
    unknown_488 = static_cast<unsigned int>((box[4] - box[1]) * 0.5f);
    collisionSource = static_cast<ISceneNode *>(nodes[31]);
    if (collisionSource)
        collisionMesh.setMesh(collisionSource->getMesh());
    bodyPool = reinterpret_cast<int>(nodes[32]);
    if (glf::Thread::sIsMain())
        Car::PostLoad(false);
    enableSkinning(false);
    enableBackfaceCulling(true);
    toggleInterior(false);
    if (flags & 1)
        CreateBody();
    return result;
}

void Car::PostLoad(bool unknown)
{
    if (unknown)
        Vehicle::PostLoad(true);
    if (bodyPool != -1) {
        bodyNode = SceneNodeManager::getInstance()->grab(bodyPool, 0, 0, 0, true);
        bodyNode->setVisible(false);
        rootNode->addChild(bodyNode);
    }
}

ISceneNode *Car::setupSceneNode(int type, ISceneNode *node, int flags, void **nodes)
{
    ISceneNode *const result = Vehicle::setupSceneNode(type, node, flags, nodes);
    boost::intrusive_ptr<ISceneNode> part = node->getSceneNodeFromUID("wheel_front_left-node");
    nodes[24] = part.get();
    part = node->getSceneNodeFromUID("wheel_front_right-node");
    nodes[25] = part.get();
    part = node->getSceneNodeFromUID("wheel_back_left-node");
    nodes[26] = part.get();
    part = node->getSceneNodeFromUID("wheel_back_right-node");
    nodes[27] = part.get();
    part = node->getSceneNodeFromUID("interior-node");
    nodes[28] = part.get();
    nodes[17] = node->getSceneNodeFromUID("root-node").get();
    nodes[29] = node->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
    part = node->getSceneNodeFromUID("collision-mesh");
    nodes[31] = part.get();
    if (part.get())
        part.get()->setVisible(false);
    if (kind == 161)
        nodes[32] = reinterpret_cast<void *>(
            SceneNodeManager::getInstance()->findOrCreatePool("./light_car_police_rich.bdae", 0, 0));
    else if (kind == 397)
        nodes[32] = reinterpret_cast<void *>(
            SceneNodeManager::getInstance()->findOrCreatePool("./light_car_bearcat.bdae", 0, 0));
    else
        nodes[32] = reinterpret_cast<void *>(-1);
    nodes[30] = reinterpret_cast<void *>(SceneNodeManager::getInstance()->findOrCreatePool("./p_smoke_01.bdae", 0, 0));
    return result;
}

void Car::loadExtraNodeElements()
{
    wheels[0].node = sceneNode->getSceneNodeFromUID("wheel_front_left-node").get();
    wheels[1].node = sceneNode->getSceneNodeFromUID("wheel_front_right-node").get();
    wheels[2].node = sceneNode->getSceneNodeFromUID("wheel_back_left-node").get();
    wheels[3].node = sceneNode->getSceneNodeFromUID("wheel_back_right-node").get();
    if (gSmoke01PoolId >= 0) {
        for (int i = 0; i < wheelCount; ++i) {
            wheels[i].smokeNode = SceneNodeManager::getInstance()->grab(gSmoke01PoolId, 0, 0, 0, true);
            wheels[i].smokeNode->setVisible(false);
        }
    }
    interior = sceneNode->getSceneNodeFromUID("interior-node").get();
    rootNode = sceneNode->getSceneNodeFromUID("root-node").get();
    skinMesh = sceneNode->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
    toggleInterior(false);
}

void Car::dropSceneNode()
{
    Vehicle::dropSceneNode();
    SceneNodeManager *const manager = SceneNodeManager::getInstance();
    if (bodyNode)
        manager->drop(bodyPool, bodyNode);
    for (int i = 0; i < wheelCount; ++i) {
        manager->drop(gSmoke01PoolId, wheels[i].smokeNode);
        wheels[i].smokeNode = 0;
    }
}

// Takes the wheel offsets from the wheel nodes and centers the body between them.
void Car::CreateWheels(Box2DUserInfo *)
{
    VehicleWheel *const wheel = wheels;
    if (wheel[0].node) {
        VehicleWheel &frontLeft = wheel[0];
        VehicleWheel &frontRight = wheel[1];
        VehicleWheel &rearLeft = wheel[2];
        VehicleWheel &rearRight = wheel[3];
        const vector3df front = frontLeft.node->getPosition();
        frontLeft.offset = vector3df(front.X, front.Y, 0.0f);
        frontRight.offset = vector3df(-front.X, front.Y, 0.0f);
        const vector3df rear = wheels[2].node->getPosition();
        rearLeft.offset = vector3df(rear.X, rear.Y, 0.0f);
        rearRight.offset = vector3df(-rear.X, rear.Y, 0.0f);
        bodyOffset = (frontLeft.offset + frontRight.offset + rearLeft.offset + rearRight.offset)
            / static_cast<float>(wheelCount);
    }
}

// Plays the animation that flattens each wheel.
void Car::crush(Vehicle *other)
{
    Vehicle::crush(other);
    if (crushedFrontLeft.get())
        return;
    crushedFrontLeft = glitch::collada::CColladaDatabase::constructAnimator("anim_tire_front_left.bdae", 0);
    sceneNode.get()->addAnimator(crushedFrontLeft);
    crushedFrontRight = glitch::collada::CColladaDatabase::constructAnimator("anim_tire_front_right.bdae", 0);
    sceneNode.get()->addAnimator(crushedFrontRight);
    crushedBackLeft = glitch::collada::CColladaDatabase::constructAnimator("anim_tire_back_left.bdae", 0);
    sceneNode.get()->addAnimator(crushedBackLeft);
    crushedBackRight = glitch::collada::CColladaDatabase::constructAnimator("anim_tire_back_right.bdae", 0);
    sceneNode.get()->addAnimator(crushedBackRight);
}

void Car::clean()
{
    Vehicle::clean();
    if (!crushedFrontLeft.get())
        return;
    sceneNode.get()->removeAnimator(crushedFrontLeft);
    sceneNode.get()->removeAnimator(crushedFrontRight);
    sceneNode.get()->removeAnimator(crushedBackLeft);
    sceneNode.get()->removeAnimator(crushedBackRight);
    crushedFrontLeft.reset();
    crushedFrontRight.reset();
    crushedBackLeft.reset();
    crushedBackRight.reset();
}

void Car::_cleanupSounds(bool unknown)
{
    Vehicle::_cleanupSounds(unknown);
    SoundManager *const manager = SoundManager::getInstance();
    manager->stop(failingSound, 0.2f);
    manager->stop(unknown_408, 0.0f);
    manager->stop(unknown_430, 0.0f);
    manager->resetEmitterHandle(failingSound);
    manager->resetEmitterHandle(unknown_408);
    manager->resetEmitterHandle(unknown_430);
}

void Car::respondToCollision(const vector3df &normal, float force)
{
    const vector3df frontVector = GetFront();
    const float front = (normal / force).dotProduct(frontVector);
    const vector3df rightVector = GetRight();
    const float right = (normal / force).dotProduct(rightVector);
    {
        VehicleWheel &wheel = wheels[0];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((right - front) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel &wheel = wheels[1];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((-front - right) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel &wheel = wheels[2];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((front + right) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel &wheel = wheels[3];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((front - right) * force * 15.0f, 0.0f, 700.0f);
    }
    wheels[0].onGround = false;
    wheels[1].onGround = false;
    wheels[2].onGround = false;
    wheels[3].onGround = false;
}

void Car::spinWheels(float time)
{
    distanceSQ += velocity.getLengthSQ();
    accelerationSQ += velocity.getLengthSQ() - previousVelocity.getLengthSQ();
    const float ratio = time * 0.001f / (unknown_488 * 0.01f);

    vector3df left;
    vector3df right;
    wheels[2].node->getRotation().toEulerDegree(left);
    left *= 0.017453292f;
    wheels[3].node->getRotation().toEulerDegree(right);
    right *= 0.017453292f;
    if (unknown_350) {
        const float angle = time * 50.0f;
        wheels[2].node->setRotation(glitch::core::quaternion(left + vector3df(angle, 0.0f, 0.0f)));
        wheels[3].node->setRotation(glitch::core::quaternion(right + vector3df(angle, 0.0f, 0.0f)));
    } else {
        wheels[2].node->setRotation(glitch::core::quaternion(left + vector3df(
            (controlMode != 3 ? 1.0f : -1.0f)
                * body->GetLinearVelocityFromWorldPoint(b2Vec2(wheels[2].position.X / 100.0f, wheels[2].position.Y / 100.0f)).Length()
                * ratio,
            0.0f, 0.0f)));
        wheels[3].node->setRotation(glitch::core::quaternion(right + vector3df(
            (controlMode != 3 ? 1.0f : -1.0f)
                * body->GetLinearVelocityFromWorldPoint(b2Vec2(wheels[3].position.X / 100.0f, wheels[3].position.Y / 100.0f)).Length()
                * ratio,
            0.0f, 0.0f)));
    }
    spinAngle += (controlMode != 3 ? -1.0f : 1.0f)
        * body->GetLinearVelocityFromWorldPoint(b2Vec2((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
                                                       (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f)).Length()
        * ratio;

    glitch::core::quaternion steering;
    glitch::core::quaternion spin;
    steering.fromAngleAxis(steeringAngle, vector3df(0.0f, 0.0f, 1.0f));
    spin.fromAngleAxis(-spinAngle, vector3df(1.0f, 0.0f, 0.0f));
    if (velocity.getLengthSQ() > 0.0f || getDriver() == Player::s_player) {
        wheels[0].node->setRotation(steering * spin);
        wheels[1].node->setRotation(steering * spin);
    } else {
        wheels[0].node->setRotation(spin);
        wheels[1].node->setRotation(spin);
    }
}

// Moves the physics body to the car and takes the wheel offsets from the wheel nodes.
void Car::ResetBodyPosition()
{
    if (!isEnabled())
        return;
    vector3df rotation;
    GetRotation().toEulerDegree(rotation);
    body->SetTransformZ(GetPosition().Z / 100.0f, &sceneNode->getAbsoluteTransformation().getUp().X);
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), rotation.Z * 0.017453292f);
    resetPreviousPos();
    VehicleWheel *const wheel = wheels;
    if (wheel[0].node) {
        VehicleWheel &frontLeft = wheel[0];
        VehicleWheel &frontRight = wheel[1];
        VehicleWheel &rearLeft = wheel[2];
        VehicleWheel &rearRight = wheel[3];
        const vector3df &front = frontLeft.node->getPosition();
        frontLeft.offset = front;
        frontLeft.offset.Z = 0.0f;
        frontRight.offset = vector3df(-frontLeft.offset.X, frontLeft.offset.Y, 0.0f);
        const vector3df &rear = wheels[2].node->getPosition();
        rearLeft.offset = rear;
        rearLeft.offset.Z = 0.0f;
        rearRight.offset = vector3df(-rearLeft.offset.X, rearLeft.offset.Y, 0.0f);
        bodyOffset = (frontLeft.offset + frontRight.offset + rearLeft.offset + rearRight.offset) * 0.25f;
    }
    resetDistance = 1000.0f;
}

GameObjectType::Enum Car::sType = GameObjectType::CAR;
