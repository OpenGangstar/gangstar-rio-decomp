// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=5160 --param inline-unit-growth=0
//
// Vehicle functions that do not match yet; the matching ones are in src/game/vehicles.
// Differences of this file (words that differ, or size and retail size in bytes):
//   LightNodeInfo::Enable 1 word (stack slot of a temporary), _adjustTraction 3 (multiply operand order),
//   isDoorClear 9, isSeatAccessible 21 (block order), playTurret 44, playSiren 61, setSpeed 70,
//   grabDoor 180/184, getSeatedDummy 188/196, getProperty 424/440, crush 524/528, getCrushedDebrisNode 332/368,
//   triggerHeavyHitParticles 340/244, clearWithNitro 360/284, onCameraEnter 596/440.
//
// Vehicle, the shared base of cars, motorbikes, boats and helicopters.
// Function bodies that also exist in Miami Vindication and West Coast Hustle
// follow their gangstar-mv-decomp and gangstar-wch versions; every offset and
// constant below comes from the Rio library. Members called unknown_* and
// virtual functions called slot_* have no name evidence in Rio.

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *pointer, int pool);
extern "C" double cos(double);
extern "C" double sin(double);
extern "C" float sqrtf(float);
extern "C" long lrand48();
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

inline void *operator new(unsigned int, void *place) throw() { return place; }

#define VEHICLE_FILE "../../project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Vehicle.cpp"
#define VEHICLE_NEW(line) new (VEHICLE_FILE, line)

void *CustomAlloc(unsigned int size);

inline void *operator new(unsigned int size)
{
    return CustomAlloc(size);
}

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

inline void *operator new[](unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 2);
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }
    bool release() const { return __sync_sub_and_fetch(&references, 1) == 0; }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onRelease() const;

};


template <class T> inline void intrusive_ptr_add_ref(const T *object) { object->grab(); }

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (object->release()) {
        object->onRelease();
        delete object;
    }
}

}

namespace boost {
template <bool B, class T = void> struct enable_if_c {
    typedef T type;
};

template <class T> struct enable_if_c<false, T> {};

template <class Condition, class T = void> struct enable_if : public enable_if_c<Condition::value, T> {};

template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *pointer = 0, bool addReference = true) : px(pointer)
    {
        if (px && addReference)
            glitch::intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            glitch::intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    T *px;
};
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    bool equals(const vector3d<T> &other, const T tolerance = T(0.000001)) const
    {
        return X + tolerance >= other.X && X - tolerance <= other.X && Y + tolerance >= other.Y
            && Y - tolerance <= other.Y && Z + tolerance >= other.Z && Z - tolerance <= other.Z;
    }

    T dotProduct(const vector3d<T> &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getDistanceFromSQ(const vector3d<T> &other) const
    {
        const T x = X - other.X;
        const T y = Y - other.Y;
        const T z = Z - other.Z;
        return x * x + y * y + z * z;
    }
    vector3d<T> operator+(const vector3d<T> &other) const { return vector3d<T>(*this) += other; }
    vector3d<T> &operator+=(const vector3d<T> &other) { X += other.X; Y += other.Y; Z += other.Z; return *this; }
    vector3d<T> &operator-=(const vector3d<T> &other) { X -= other.X; Y -= other.Y; Z -= other.Z; return *this; }
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }
    __attribute__((always_inline)) void rotateXYBy(double degrees, const vector3d<T> &center)
    {
        degrees *= 0.017453292519943295;
        T cosine = (T)cos(degrees);
        T sine = (T)sin(degrees);
        X -= center.X;
        Y -= center.Y;
        T rotated = X * cosine - Y * sine;
        Y = X * sine + Y * cosine;
        X = rotated;
        X += center.X;
        Y += center.Y;
    }
    __attribute__((always_inline)) void rotateXZBy(double degrees, const vector3d<T> &center)
    {
        degrees *= 0.017453292519943295;
        T cosine = (T)cos(degrees);
        T sine = (T)sin(degrees);
        X -= center.X;
        Z -= center.Z;
        T rotated = X * cosine - Z * sine;
        Z = X * sine + Z * cosine;
        X = rotated;
        X += center.X;
        Z += center.Z;
    }
    __attribute__((always_inline)) void rotateYZBy(double degrees, const vector3d<T> &center)
    {
        degrees *= 0.017453292519943295;
        T cosine = (T)cos(degrees);
        T sine = (T)sin(degrees);
        Y -= center.Y;
        Z -= center.Z;
        T rotated = Y * sine + Z * cosine;
        Y = Y * cosine - Z * sine;
        Z = rotated;
        Z += center.Z;
        Y += center.Y;
    }

    T X;
    T Y;
    T Z;
};

template <class T> class aabbox3d {
public:
    bool isPointInside(const vector3d<T> &point) const
    {
        return point.X >= MinEdge.X && point.X <= MaxEdge.X && point.Y >= MinEdge.Y && point.Y <= MaxEdge.Y
            && point.Z >= MinEdge.Z && point.Z <= MaxEdge.Z;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> class vector2d;

template <class T> class CMatrix4 {
public:
    void rotateVect(vector3d<T> &out, const vector3d<T> &in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    vector3d<T> getRow(int row) const { return vector3d<T>(M[row * 4], M[row * 4 + 1], M[row * 4 + 2]); }

private:
    T M[16];
};

class quaternion {
public:
    void toEulerDegree(vector3d<float> &euler) const;
};
}

namespace video {
class IVideoDriver;

union SColor {
public:
    SColor(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
        : red(red), green(green), blue(blue), alpha(alpha)
    {
    }

    struct {
        unsigned int red : 8;
        unsigned int green : 8;
        unsigned int blue : 8;
        unsigned int alpha : 8;
    };
    unsigned int value;
};
}

namespace scene {
class ITimelineController;
class AnimatorList;

// Controls the clips of an animated node; the names are inferred.
class ITimelineController {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void setCurrentTime(int time);
    virtual void slot_14();
    virtual void setClip(const char *name);
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void setLoop(bool loop);
    virtual void slot_48();
    virtual void setSpeed(float speed);

    void setAnimationEndCallback(void (*newCallback)(ITimelineController *, void *), void *data)
    {
        callback = newCallback;
        callbackData = data;
    }

    int unknown_04;
    void (*callback)(ITimelineController *, void *);
    void *callbackData;
    int startTime;
    int endTime;
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual ~ISceneNodeAnimator();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void setCurrentAnimation(int animation);
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual ITimelineController *&getTimelineController();
};

struct AnimatorLink {
    AnimatorLink *next;
    AnimatorLink *previous;
};

struct AnimatorListNode : public AnimatorLink {
    boost::intrusive_ptr<ISceneNodeAnimator> animator;
};

class AnimatorList {
public:
    const AnimatorLink *begin() const { return header.next; }
    const AnimatorLink *end() const { return static_cast<const AnimatorLink *>(static_cast<const void *>(this)); }
    const boost::intrusive_ptr<ISceneNodeAnimator> &front() const
    {
        return static_cast<const AnimatorListNode *>(begin())->animator;
    }
    int size() const
    {
        int count = 0;
        const AnimatorLink *link = begin();
        const AnimatorLink *last = end();
        for (; link != last; link = link->next)
            ++count;
        return count;
    }

private:
    AnimatorLink header;
};

// Second base of ISceneNode; the parent link points here.
class SceneNodeContainer {
public:
    int unknown_00;
};

class ISceneNode : public virtual IReferenceCounted, public SceneNodeContainer {
public:
    core::vector3d<float> getAbsolutePosition() const;
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *identifier);
    const AnimatorList &getAnimators() const;

    virtual ~ISceneNode();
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
    virtual void slot_044();
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual void slot_04c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void slot_074();
    virtual void slot_078();
    virtual void remove();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual void slot_0a4();
    virtual void setPosition(const core::vector3d<float> &position);
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual int getType() const;
    unsigned char unknown_008[212];
    SceneNodeContainer *parent;
    unsigned char unknown_0e0[24];
    unsigned int flags;
};
}

namespace collada {
class CColladaFactory;

class CColladaDatabase {
public:
    static boost::intrusive_ptr<scene::ISceneNodeAnimator> constructAnimator(const char *name, CColladaFactory *factory);
};

class CSkinnedMeshSceneNode : public scene::ISceneNode {
public:
    void setIsSkinningEnabled(bool enabled);
};
}
}

using glitch::scene::ISceneNode;
using glitch::scene::ISceneNodeAnimator;
typedef glitch::core::vector3d<float> vector3df;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

enum b2BodyType { b2_staticBody, b2_kinematicBody, b2_dynamicBody };

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

class b2Body;

struct b2Fixture {
    b2Body *GetBody() const { return body; }

    unsigned char unknown_00[32];
    b2Body *body;
};

class b2Body {
public:
    void SetType(b2BodyType type);
    void SetActive(bool active);
    void WakeUp();  // unnamed in retail
    void SetMassData(const b2MassData *data);
    enum { e_awakeFlag = 0x0400 };

    void SetTransformZ(float z, const float *up);
    void SetTransform(const b2Vec2 &position, float angle);
    void SetAwake(bool awake)
    {
        if (awake) {
            if ((flags & e_awakeFlag) == 0) {
                flags |= e_awakeFlag;
                sleepTime = 0.0f;
            }
        } else {
            flags &= ~e_awakeFlag;
            sleepTime = 0.0f;
            linearVelocity = b2Vec2(0.0f, 0.0f);
            angularVelocity = 0.0f;
            force = b2Vec2(0.0f, 0.0f);
            torque = 0.0f;
        }
    }
    const b2Vec2 &GetLinearVelocity() const { return linearVelocity; }
    void SetLinearVelocity(const b2Vec2 &velocity)
    {
        if (type == b2_staticBody)
            return;
        if (velocity.x * velocity.x + velocity.y * velocity.y > 0.0f)
            WakeUp();
        linearVelocity = velocity;
    }
    void ClearLinearVelocity()
    {
        if (type != b2_staticBody)
            linearVelocity = b2Vec2(0.0f, 0.0f);
    }
    void SetAngularVelocity(float velocity)
    {
        if (type == b2_staticBody)
            return;
        if (velocity * velocity > 0.0f)
            SetAwake(true);
        angularVelocity = velocity;
    }

    b2BodyType type;
    unsigned short flags;
    unsigned char unknown_06[6];
    b2Vec2 position;
    b2Vec2 axisX;
    b2Vec2 axisY;
    float height;  // added by the game
    unsigned char unknown_28[40];
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    b2Vec2 force;
    float torque;
    unsigned char unknown_6c[52];
    float sleepTime;
};

class b2Joint;

// Default arguments of a joint, as in Box2D 2.0.
struct b2JointDef {
    b2JointDef() : type(0), userData(0), body1(0), body2(0), collideConnected(false) {}

    int type;
    void *userData;
    b2Body *body1;
    b2Body *body2;
    bool collideConnected;
};

struct b2RevoluteJointDef : public b2JointDef {
    b2RevoluteJointDef()
    {
        type = 1;
        localAnchor1.x = 0.0f;
        localAnchor1.y = 0.0f;
        localAnchor2.x = 0.0f;
        localAnchor2.y = 0.0f;
        referenceAngle = 0.0f;
        lowerAngle = 0.0f;
        upperAngle = 0.0f;
        maxMotorTorque = 0.0f;
        motorSpeed = 0.0f;
        enableLimit = false;
        enableMotor = false;
    }
    void Initialize(b2Body *first, b2Body *second, const b2Vec2 &anchor);

    b2Vec2 localAnchor1;
    b2Vec2 localAnchor2;
    float referenceAngle;
    bool enableLimit;
    float lowerAngle;
    float upperAngle;
    bool enableMotor;
    float motorSpeed;
    float maxMotorTorque;
};

class b2World {
public:
    b2Joint *CreateJoint(const b2JointDef *definition);
    void DestroyJoint(b2Joint *joint);
};

// Position on the lane network; the names of the path types are inferred.
struct PathLink {
    unsigned short unknown_00 : 1;
    unsigned short lane : 15;
    unsigned int node : 3;
    unsigned int cell : 13;
};

struct PathLane {
    unsigned char unknown_00[18];
    unsigned char unknown_12 : 6;
    unsigned char count : 2;
    unsigned char unknown_13[13];
};

struct PathNode {
    PathLane *lanes;
    unsigned char unknown_04[20];
    bool hasLanes;
};

struct PathCell {
    unsigned char unknown_00[8];
    PathNode *nodes;
    unsigned char unknown_0c[24];
};

class PhysicMgr {
public:
    unsigned char unknown_00[12];
    PathCell *cells;
};

extern PhysicMgr *gPhysicMgr;

void DestroyBody(b2World *world, b2Body *&body, bool unknown);

class PhysicInfo {
public:
    bool IsCurrentMaterialID(int material);

    int triangleUid;
    unsigned char unknown_04[52];
    float unknown_38;
    float unknown_3c;
    float unknown_40;
    unsigned char unknown_44[20];
    unsigned short material;
    unsigned char unknown_5a[526];
};

class PhysicAttributes {
public:
    ~PhysicAttributes();
    float GetWaterHeight(const vector3df &position);

    unsigned int getInfoCount() const { return infoCount; }

    static b2World *s_world;
    static b2Body *s_groundBody;

    unsigned char unknown_00[148];
    PhysicInfo *info;
    unsigned int infoCount;
};

class CollisionMesh {
public:
    const glitch::core::aabbox3d<float> &getAABB() const;
    void transform(const glitch::core::CMatrix4<float> &transformation);
};

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class LevelObject;
class Character;
class Vehicle;
class GameObjectManager;
class Box2DUserInfo;
class Trail {
public:
    void SetColor(glitch::video::SColor value) { color = value.value; }
    void Update(vector3df &position, vector3df &up, bool unknown);

    unsigned char unknown_00[64];
    unsigned int color;
};

class TireSmoke : public ISceneNode {};

class TrailMgr {
public:
    Trail *AllocTrail();
    void SetSegmentWidth(float width);
    void FreeTrail(Trail *trail);
};

class Weapon {
public:
    int getWeaponType() const;
};
class IMesh;

namespace Structs {
struct Vehicle;
struct VehicleSoundPack;
}

struct CSInitParameters;
struct TurboSoundSettings;

namespace Structs {
struct VehicleSoundPack {
    int unknown_00;
    const char *unknown_04;
    unsigned char unknown_08[32];
    int coastSoundCount;
    int loadSoundCount;
    int turboSoundCount;
    int unknown_34;
    const char **coastSounds;
    unsigned char unknown_3c[48];
    const char **loadSounds;
    unsigned char unknown_70[76];
    const char *unknown_bc;
    int unknown_c0;
    const char *unknown_c4;
    unsigned char unknown_c8[20];
    const char **turboSounds;
    unsigned char unknown_e0[12];
    const char *unknown_ec;
    unsigned char unknown_f0[16];
    const char *unknown_100;
};
}

class CarSounds {
public:
    ~CarSounds();
};

class CSUpdateParameters {
public:
    ~CSUpdateParameters();
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager &getInstance()
    {
        static CHudManager s_hudManager;
        return s_hudManager;
    }
    static void displayOnMinimap(LevelObject *object, bool display, bool unknown);
    void hide();
    void show();
    void pokeCarBar(bool unknown);
    void pokeHealthBar(bool unknown);
};

// A light model of the car and the names of its two dummies.
struct CarLight {
    const char *file;
    int unknown_04;
    const char *firstDummy;
    const char *secondDummy;
};

extern bool gEnableVehicles;
extern CarLight gCarLightBdae[];

// Two phases for each tenth of lost health; the names are inferred.
struct FlickerInterval {
    int enabled;
    int duration;
};

extern FlickerInterval gFlickerIntervals[][2];
extern int gSmoke00PoolId;
extern int gFirePoolId;
extern int gCrushedPoolId;
extern int gSmoke01PoolId;
extern bool g_lockFreelook;

class Camera {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void setTarget(LevelObject *target);
};

class CameraManager {
public:
    static CameraManager *getInstance();

    unsigned char unknown_00[28];
    Camera *camera;
};

inline float clamp(float value, float low, float high)
{
    return value > high ? high : value < low ? low : value;
}

struct GearProfile {
    unsigned int gearCount;
    unsigned char unknown_04[4];
    const float *minPitches;
    const float *maxPitches;
    const float *shiftSpeeds;
    unsigned char unknown_14[8];
};

// A local table of retail; the name is inferred.
extern GearProfile gearProfiles[] __attribute__((visibility("hidden")));

void closeDoorCallback(glitch::scene::ITimelineController *controller, void *data);
void openDoorCallback(glitch::scene::ITimelineController *controller, void *data);

class ScriptManager {
public:
    ScriptManager();
    ~ScriptManager();
    static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }
    void setLockedVehicle(Vehicle *vehicle);
    bool isInCinematic() const;
    bool areBlockingCommandsSkipped() const;

    unsigned char unknown_000[1196];
    Vehicle *lockedVehicle;
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    ISceneNode *grab(int pool, LevelObject *object, int unknown, void ***data, bool visible);
    void drop(int pool, ISceneNode *node);
    int findOrCreatePool(const char *file, int unknown, glitch::collada::CColladaFactory *factory);
    void manage(int pool, LevelObject *object, int count);
};

class GS3DStuff {
public:
    static TrailMgr *GetTrailMgr();
    static void draw3DLineBuffered(const vector3df &start, const vector3df &end, glitch::video::SColor color);
    static void forceDespawn(LevelObject *object);
    static void SetVisibility(ISceneNode *node, bool visible);
};

struct Timer {
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual unsigned int getTime();
};

struct Device {
    unsigned char unknown_00[28];
    Timer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96956];
    Device *device;
};

namespace vox {
class DataHandle {
public:
    ~DataHandle();
    DataHandle &operator=(const DataHandle &other);

private:
    unsigned char unknown_00[40];
};

enum EmitterExternState { EMITTER_STATE_UNKNOWN };

struct EmitterHandle {
    EmitterHandle() : identifier(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    EmitterHandle(const EmitterHandle &other);
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

    long long identifier;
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

struct CSInitParameters {
    unsigned char unknown_000[88];
    vox::DataHandle loadSounds[1];
    unsigned char unknown_080[392];
    vox::DataHandle coastSounds[1];
    unsigned char unknown_230[392];
    vox::DataHandle unknown_3b8;
    unsigned char unknown_3e0[32];
    vox::DataHandle unknown_400;
    unsigned char unknown_428[8];
    vox::DataHandle unknown_430;
};

struct TurboSoundSettings {
    unsigned char unknown_00[8];
    vox::DataHandle unknown_08;
    unsigned char unknown_30[24];
    vox::DataHandle unknown_48;
    unsigned char unknown_70[16];
    vox::DataHandle unknown_80[1];
};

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
    bool isSoundPlaying(vox::EmitterHandle &handle);
    void stop(vox::EmitterHandle &handle, float fadeTime);
    static bool isSuspended();
    static void resetRadioListeningTime();
    void playRadio(int station);
    vox::EmitterHandle playEx(const char *name, const vector3df *position, bool loop, float volume, float fadeTime,
                              bool unknown, float pitch,
                              void (*callback)(vox::EmitterHandle &, void *, vox::EmitterExternState));
    vox::EmitterHandle play(const char *name, const vector3df &position, bool loop, float volume, float fadeTime)
    {
        return isSuspended() ? vox::EmitterHandle() : playTracked(name, &position, loop, volume, fadeTime);
    }
    vox::EmitterHandle play(const char *name, bool loop, float volume, float fadeTime)
    {
        return isSuspended() ? vox::EmitterHandle() : playTracked(name, 0, loop, volume, fadeTime);
    }
    vox::EmitterHandle playTracked(const char *name, const vector3df *position, bool loop, float volume, float fadeTime)
    {
        starting = true;
        vox::EmitterHandle handle = playEx(name, position, loop, volume, fadeTime, true, 1.0f, 0);
        starting = false;
        return handle;
    }
    vox::DataHandle getDataHandle(const char *name) const;
    vox::EmitterHandle playSound(const char *name, const vector3df &position, bool unknown, float fadeTime);  // unnamed in retail
    void resetEmitterHandle(vox::EmitterHandle &handle);

    static SoundManager *s_soundManager;

    unsigned char unknown_000[316];
    bool starting;
    unsigned char unknown_13d[27];
};

class AchievementManager {
public:
    void recordDamage(int amount);
    void recordCrushedVehicle(const Vehicle &vehicle);
    void recordDestroyedVehicle(const Vehicle &vehicle);

    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    int unknown_00;
};

// One entry of the table of object types.
struct MetaType {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    void disable(LevelObject *object, bool unknown);

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    MetaType *metaTypes;
};

class FactionsManager {
public:
    static FactionsManager *getInstance()
    {
        if (!s_factionsManager) {
            s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54) FactionsManager();
            s_factionsManager->init();
        }
        return s_factionsManager;
    }
    FactionsManager();
    void init();
    bool isFriendly(int faction, int other);

    static FactionsManager *s_factionsManager;
};

namespace glitch {
namespace video {
class ITexture;
class SShaderParameterDef;
class CGlobalMaterialParameterManager;

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *file, const char *alphaFile);
};

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace globalmaterialparametermanager {
struct SPropeties;
struct SValueTraits;
struct SEmptyBase;
}

template <class Material, class Base> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}
}

namespace core {
namespace detail {
template <class T, class Id, bool Flag, class Properties, class ValueTraits> class SIDedCollection {
public:
    Id getId(const char *name) const;
};
}
}

namespace video {
class CGlobalMaterialParameterManager
    : public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
                                           detail::globalmaterialparametermanager::SPropeties,
                                           detail::globalmaterialparametermanager::SValueTraits>,
      public detail::IMaterialParameters<CGlobalMaterialParameterManager, detail::globalmaterialparametermanager::SEmptyBase> {
};

// Partial: only the two managers are known.
class IVideoDriver {
public:
    CTextureManager *getTextureManager() const { return textureManager; }
    CGlobalMaterialParameterManager *getGlobalParameters() const { return globalParameters; }

    unsigned char unknown_00[200];
    CTextureManager *textureManager;
    unsigned char unknown_cc[4];
    CGlobalMaterialParameterManager *globalParameters;
};
}
}

namespace boost {
template <> intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(const intrusive_ptr &other);
template <> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

glitch::video::IVideoDriver *GetVideoDriver();

class World {
public:
    ISceneNode *GetObjectRoot();

    static World sWorld;
};

struct ObjectAttributes {
    unsigned char unknown_00[24];
    unsigned long long flags;
};

class VehicleTab {
public:
    VehicleTab(Vehicle *vehicle, const char *name, const char *group);
    virtual ~VehicleTab();

    unsigned char unknown_04[124];
};

class GameEventListener {
public:
    virtual void notify(int event, LevelObject *sender);
};

class LevelObject {
public:
    bool TestRay(const vector3df &start, vector3df direction, bool, bool, bool, bool, vector3df *hitPosition,
                 vector3df *hitNormal, b2Fixture **fixture, int *material);
    class AttachedParticleSystem {
    public:
        void grab(int pool);
        void drop();

        ISceneNode *node;
        ISceneNode *previousNode;
        int id;
    };

    static void startParticlesFX(AttachedParticleSystem &system, bool loop, bool special);

    bool isEnabled() const;
    bool isActor() const;
    int getMapIcon() const;
    void setMapIcon(int icon);
    void setLod(unsigned char lod);
    void showHighlight(int unknown);
    bool hasNodePool() const;
    int getNodePoolID() const;
    void initSunOcclusion();

    virtual const Rtti *GetRtti() const;
    virtual ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual ISceneNode *setupSceneNode(int, ISceneNode *, int, void **);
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
    virtual float getHighlightOffset() const;
    virtual int GetMeshID() const;
    virtual int GetMatID() const;
    virtual int GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;
    virtual vector3df GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
    virtual void SetPosition(const vector3df &);
    virtual void SetRotation(const vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual vector3df getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::collada::CSkinnedMeshSceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual bool applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual void playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual float *getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    unsigned char unknown_004[4];
    unsigned int objectFlags8;
    GameObjectManager *manager;
    unsigned char unknown_010[20];
    boost::intrusive_ptr<ISceneNode> sceneNode;
    unsigned char unknown_028[4];
    PhysicAttributes *physics;
    unsigned char unknown_030[28];
    ObjectAttributes *attributes;
    int metaType;
    unsigned char unknown_054[24];
    float sunOcclusion;
    unsigned char unknown_070[24];
    float unknown_088;
    float unknown_08c;
    unsigned char unknown_090[4];
    float unknown_094;
    float speed;
    int hasCollisionMesh;
    CollisionMesh collisionMesh;
    unsigned char unknown_0a4[56];
    int unknown_0dc;
    ISceneNode *secondaryNode;
    unsigned char unknown_0e4[16];
    float maxSpeed;
    float baseMaxSpeed;
    unsigned char objectFlags;
    unsigned char unknown_0fd[3];
    float unknown_100;
    unsigned char unknown_104[8];
    LevelObject *unknown_10c;
    bool hornPlaying;
    unsigned char unknown_111[3];
    vector3df worldOffset;
    ISceneNode *smokeNode;
    glitch::scene::ITimelineController *smokeTimeline;
    ISceneNode *fireNode;
    glitch::scene::ITimelineController *fireTimeline;
    ISceneNode *crushedNode;
    glitch::scene::ITimelineController *crushedTimeline;
    vector3df acceleration;
    vector3df velocity;
    glitch::collada::CSkinnedMeshSceneNode *skinMesh;
    int unknown_154;
    unsigned char unknown_158[12];
    unsigned char collisionFlags;
    unsigned char unknown_165[19];
    vector3df localOffset;
    b2Body *body;
    b2MassData massData;
    unsigned char unknown_198[4];
    float groundHeight;
};

struct ListNode {
    void hook(ListNode *position);  // std::_List_node_base::hook()
    void unhook();  // std::_List_node_base::unhook()

    ListNode *next;
    ListNode *previous;
};

struct MapObject {
    MapObject(LevelObject *object, int icon, int identifier)
        : object(object), icon(icon), identifier(identifier), unknown_0c(0)
    {
    }

    LevelObject *object;
    int icon;
    int identifier;
    int unknown_0c;
};

struct ObjectListNode : public ListNode {
    MapObject value;
};

class ListIterator {
public:
    explicit ListIterator(ListNode *node) : node(node) {}
    ListIterator(const ListIterator &other) : node(other.node) {}
    LevelObject *operator*() const { return static_cast<ObjectListNode *>(node)->value.object; }
    ListIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const ListIterator &other) const { return node == other.node; }
    bool operator!=(const ListIterator &other) const { return node != other.node; }

private:
    ListNode *node;
};

// The list header is its own end.
class ObjectList : public ListNode {
public:
    void pushBack(const MapObject &object)
    {
        ObjectListNode *node = static_cast<ObjectListNode *>(CustomAlloc(sizeof(ObjectListNode)));
        new (&node->value) MapObject(object);
        node->hook(this);
    }
    ListIterator find(LevelObject *object)
    {
        ListIterator iterator(next);
        const ListIterator last(this);
        while (iterator != last && *iterator != object)
            ++iterator;
        return iterator;
    }
    void remove(LevelObject *object)
    {
        ListNode *node = next;
        ListNode *const last = this;
        ListNode *following;
        for (; node != last; node = following) {
            following = node->next;
            if (static_cast<ObjectListNode *>(node)->value.object == object) {
                node->unhook();
                CustomFree(node, 0);
            }
            node = following;
        }
    }
};

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
    static MenuMgr *getInstance()
    {
        static MenuMgr mgr;
        return &mgr;
    }
    void addObject(LevelObject *object)
    {
        if (objects.find(object) == ListIterator(&objects)) {
            objects.pushBack(MapObject(object, object->getMapIcon(), nextIdentifier));
            ++nextIdentifier;
        }
    }

    unsigned char unknown_00[236];
    int nextIdentifier;
    unsigned char unknown_f0[12];
    ObjectList objects;
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;
    // Virtual functions of Character that follow those of LevelObject.
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual Vehicle *getVehicle() const;
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual Weapon *getWeapon() const;
    virtual void slot_168();
    virtual void slot_16c();
    virtual void slot_170();
    virtual void slot_174();
    virtual void slot_178();
    virtual void slot_17c();
    virtual void slot_180();
    virtual void slot_184();
    virtual void slot_188();
    virtual void slot_18c();
    virtual void slot_190();
    virtual void slot_194();
    virtual void slot_198();
    virtual void slot_19c();
    virtual void slot_1a0();
    virtual void slot_1a4();
    virtual void slot_1a8();
    virtual void slot_1ac();
    virtual void slot_1b0();
    virtual void slot_1b4();
    virtual void slot_1b8();
    virtual void slot_1bc();
    virtual void slot_1c0();
    virtual void slot_1c4();
    virtual void slot_1c8();
    virtual void slot_1cc();
    virtual void slot_1d0();
    virtual void slot_1d4();
    virtual void onVehicleDespawn();
    virtual void slot_1dc();
    virtual void moveOutOfVehicle();

    void setInSeat();
    void equipWeapon(Weapon *weapon, bool first, bool second);

    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    void setHealth(int health);
    bool isPlayer() const;
    void reparentToWorld(bool unknown);
    void setAssignedVehicleDoor(int door, Vehicle *vehicle);
    unsigned char unknown_1a0[1140];
    float accelerationScale;
    unsigned char unknown_618[9];
    bool unknown_621;
    unsigned char unknown_622[210];
    Character *hijacker;
    unsigned char unknown_6f8[16];
    int seat;
    unsigned char unknown_70c[428];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[16];
    int faction;
};

class Player : public Character {
public:
    void setNextWeapon(int type);
    void onObjectKilled(LevelObject *object, int unknown);

    static Player *s_player;
};

class Vehicle : public LevelObject, public GameEventListener {
public:
    // The seat layouts and animation names shared by all vehicles.
    class DoorsAndSeats {
    public:
        // One entry for each door-and-seat configuration.
        struct Configuration {
            const char **animationFiles;
            unsigned char unknown_04[8];
            const char *closeSoundName;
            const char **doorDummies;
            unsigned char unknown_14[8];
            const char *openSoundName;
            unsigned char unknown_20[28];
            const char **seatDummies;
        };

        DoorsAndSeats();
        ~DoorsAndSeats();

        static DoorsAndSeats *getInstance();
        static void deleteInstance();

        const Configuration *getDoorsAndSeats(int index) const;
        const char *getSeatDummy(int index, int seat) const;
        const char *getDoorDummy(int index, int door) const;
        const char *getAnimationFile(int index, int animation) const;
        const char *getOpenSoundName(int index) const;
        const char *getCloseSoundName(int index) const;

        static DoorsAndSeats *s_instance;

        int configurationCount;
        Configuration **configurations;
    };

    struct LightNodeInfo {
        LightNodeInfo();
        void SetScene(ISceneNode *scene);
        void ResetAnim();
        void StartAnim(bool loop);
        void UpdateVisible(int elapsed, float health);
        void Enable(bool enabled);
        bool HasDummies();
        void SetVisible(bool visible);
        void SetVisible(bool first, bool second);
        bool IsVisible() const;

        int pool;
        ISceneNode *scene;
        const char *firstDummyName;
        ISceneNode *firstNode;
        ISceneNode *firstDummy;
        const char *secondDummyName;
        ISceneNode *secondNode;
        ISceneNode *secondDummy;
        bool flickerOff;
        bool on;
        int timer;
        int side;
        int shift;
    };

    struct Seat {
        Character *occupant;
        ISceneNode *dummy;
        int unknown_08;
        int door;
        int unknown_10;
    };

    enum DoorState { DOOR_CLOSED, DOOR_OPENING, DOOR_OPENED, DOOR_CLOSING };

    struct Door {
        Vehicle *vehicle;
        int index;
        int state;
        int openAnimation;
        int closeAnimation;
        int seat;
        unsigned char unknown_18[4];
        ISceneNode *dummy;
        ISceneNodeAnimator *node;
        Character *user;
        bool locked;
    };

    struct Wheel {
        ISceneNode *node;
        TireSmoke *smoke;
        unsigned char unknown_08[4];
        vector3df position;
        unsigned char unknown_18[12];
        float squishHeight;
        unsigned char unknown_28[12];
        bool grounded;
        unsigned char unknown_35[15];
        Trail *trail;
        bool crushed;
        unsigned char unknown_49[7];
    };

    enum VehicleFlags {
        VEHICLE_ACCELERATING = 1 << 0,
        VEHICLE_BRAKING = 1 << 1,
        VEHICLE_TURNING = 1 << 2,
        VEHICLE_REVERSING = 1 << 3,
        VEHICLE_TURRET_SOUND = 1 << 15,
        VEHICLE_CRASH_DIRECTION_SET = 1 << 19,
        VEHICLE_TAGGED_FOR_KILL = 1 << 25,
        VEHICLE_UNKNOWN_27 = 1 << 27,
        VEHICLE_TARGET_SPEED_LOCKED = 1 << 29
    };

    virtual const Rtti *GetRtti() const;
    virtual ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual ISceneNode *setupSceneNode(int, ISceneNode *, int, void **);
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
    virtual float getHighlightOffset() const;
    virtual void SetPosition(const vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::collada::CSkinnedMeshSceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual bool applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual void hide(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual float *getSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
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
    virtual void slot_184() = 0;
    virtual void loadExplosion(const char *);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void slot_198() = 0;
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual Trail **getTrails() const;
    virtual TireSmoke **getTireSmoke() const;
    virtual void setCollisionParams(vector3df, vector3df, int, Vehicle *);
    virtual int mustProcessCollision() const;
    virtual void collision(float);
    virtual int getImpactSound(float, int, Vehicle *) const;
    virtual void slot_1bc() = 0;
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, const Character *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(const Character *);
    virtual void removeGlow();
    bool getHasBeenStolen();
    ISceneNode *getNearestDoorDummy(vector3df);
    bool canBeEntered(Character *);
    bool isBoat() const { return GameObjectManager::sGom.metaTypes[metaType].type == 6; }
    void _updateNPCEngine(const vector3df &, int);
    void enableBackfaceCulling(bool);
    float _calculatePercentSkid(float);
    void accelerate(float);
    void grabDoor(Character *, int);
    int getUniqueId();
    bool hasPassengers() const;
    bool removePassenger(Character *);
    bool shouldLeaveWheelTrail() const;
    void playSiren();
    int getcarAchievementID();
    void resetNitroTimer();
    void setShaderTechniques(bool);
    void stopNitroParticles();
    void playTurret();
    int getOpenDoorFromOutsideAnimation(int) const;
    float getMass();
    void removeCollisions();
    void stopTurret();
    void triggerHeavyHitParticles();
    void HandleLights(float);
    void updateCrashed();
    bool isPlayerInCar() const;
    void setTargetSpeed(float, bool);
    int getEnterAnimation(int) const;
    int getFreePassengerSeat() const;
    void _handleBurnoutTrigger(bool, const b2Vec2 &);
    void enableSkinning(bool);
    void initEngineSounds();
    bool hasAWheelDown() const;
    void notifyOccupantsOfHijacking(Character *);
    void cleanupSounds();
    void getCollisionRect(vector3df *, float);
    void resetWeaponDestinationVector(float);
    bool isAnyDoorOpened() const;
    void brake(float);
    int getFreeSeat(int) const;
    void openDoor(int);
    static void GetNumPooledNodes(int &, int &);
    Character *getSeatOccupant(int) const;
    void damageOccupants(int, int, LevelObject *);
    static float getSpawnInitialSpeed(int, int, int);
    void debugDoors();
    bool hasOccupants() const;
    void hideOccupants();
    void _adjustTraction(b2Body *, float);
    void tagForKill(bool, bool);
    void pokeHudLifeBar();
    ISceneNode *getDoorDummy(int) const;
    void setFireSwitch(bool);
    void InitPools();
    void setAttacked(bool);
    void _shiftGears(unsigned int);
    void killOccupants();
    void triggerNitroParticles();
    void useNitros();
    void resetCollisions();
    void swapSeats(int, int, bool);
    void mobilize();
    vector3df getDoorPosition(int) const;
    void _getDataHandles(CSInitParameters &, Structs::VehicleSoundPack *);
    void setSpeed();
    int getEjectAnimation(int) const;
    void setDoorUser(Character *, int);
    void clearChase();
    Character *getDoorUser(int) const;
    void repair(bool);
    void persistCollision(int, Vehicle *);
    bool isAirborne() const;
    void reverse(float);
    static void changeEnvMapTex(bool);
    void destroy();
    void cleanupCrush();
    bool removeOccupant(Character *);
    void resetMaxSpeeds();
    void _setYaw(float);
    void updateNitro(int);
    void _pitch(float);
    void removeWheelCollisions();
    void UnRegisterCarSoundsCallbacks();
    void closeDoor(int);
    ISceneNode *getSeatedDummy(int);
    float _accelerateVelocity(float, float, float, float) const;
    void initDoorsAndSeats(int);
    void resetPreviousPos();
    void SetUv(bool);
    bool areDoorsClosed() const;
    void addHealth(int, bool);
    void rent(bool);
    void setWeaponDestinationVector(const vector3df &, float, bool);
    bool isDoorClosing(int) const;
    void _handleWheelie(glitch::core::vector2d<float> const &, const vector3df &);
    int getOpenDoorFromInsideAnimation(int) const;
    ISceneNode *getMesh();
    void RegisterCarSoundsCallbacks();
    float getTargetSpeed() const;
    int getNearestDoor(const Character &);
    bool isOnWater() const;
    void immobilize();
    void enableLights(bool);
    int getPushedOutAnimation(int) const;
    ISceneNode *getSmokeNode(bool);
    void adjustPosForSquishedPedestrian(glitch::core::aabbox3d<float> const &);
    void setHasBeenStolen();
    Wheel *getWheel(int);
    bool isInWater() const;
    int getCloseDoorFromInsideAnimation(int) const;
    void onCameraEnter();
    void toggleInterior(bool);
    void playHorn();
    bool canPlayNPCEngineSound() const;
    bool isSeatAccessible(int) const;
    void clearWithNitro();
    void resetDoorsAnimations();
    bool swapSeats(int);
    void _getTurboDataHandles(TurboSoundSettings &, Structs::VehicleSoundPack *);
    int getBurnoutAnimation() const;
    int getVelDirec();
    float getCrushOffset() const;
    void setCrashed();
    void closeAllDoors();
    void hideWheels();
    int getAccessibleSeat() const;
    void swapSeats(Character *, int, int);
    int getCloseDoorFromOutsideAnimation(int) const;
    ISceneNode *getFireNode(bool);
    bool isDoorOpened(int) const;
    void _yaw(float);
    int getNearestDoor(Character *) const;
    void stopSiren();
    float _adjustEnginePitch(unsigned int);
    void cleanDoors();
    void _roll(float);
    int getThrowOutAnimation(int) const;
    void showWheels();
    bool isDoorUsable(const Character *, int) const;
    bool hasAccessibleSeat() const;
    void _setRoll(float);
    int getExitAnimation(int) const;
    bool isCompletelyGrounded() const;
    ISceneNode *getCrushedDebrisNode(bool);
    bool addPassenger(Character *);
    void getLodNodes();
    void cleanSeats();
    void onDoorClosed();
    void _setPitch(float);
    void setDoorAnimation(int, int, void (*)(glitch::scene::ITimelineController *, void *));
    const glitch::core::aabbox3d<float> &GetMeshBoundingBox(const ISceneNode *) const;
    bool isDoorClosed(int) const;
    void _handleDriverLean();
    void showOccupants();
    int getThrownOutAnimation(int) const;
    bool isDoorLocked(int) const;
    int getPushOutAnimation(int) const;
    bool isDoorOpening(int) const;
    void _shiftWeight(vector3df &, float);

    int getWheelCount() const { return wheelCount; }
    bool canIgnoreCollision(const Vehicle *other) const { return unknown_368 && other && other->unknown_369; }
    bool isDriver(const Character *character) const { return character == getDriver(); }
    bool isPlayerDriving() const
    {
        Character *driver = getDriver();
        return Player::s_player == driver;
    }
    int getDoorCount() const { return doorCount; }
    int getSeatCount() const { return seatCount; }
    int getDoorSeat(int door) const { return door >= 0 && door < doorCount ? doors[door].seat : -1; }
    void takeDoor(Character *character, int door)
    {
        setDoorUser(character, door);
        character->setAssignedVehicleDoor(door, 0);
    }
    ISceneNode *getDummyOfSeat(int seat) const { return seat < seatCount ? seats[seat].dummy : 0; }
    Character *getDriver() const { return seatCount > 0 ? seats[0].occupant : 0; }

    static const Rtti sRtti;
    static int m_heavyHitParticlePoolId;
    static int m_doubleNitroParticlePoolId;
    static int m_singleNitroParticlePoolId;
    static bool s_radioOn;
    unsigned char unknown_1a4[16];
    float targetSpeed;
    unsigned char unknown_1b8[4];
    int spawnType;
    unsigned char unknown_1c0[44];
    ISceneNode *effectsParent;
    bool unknown_1f0;
    unsigned char unknown_1f1[3];
    LightNodeInfo frontLights;
    LightNodeInfo rearLights;
    LightNodeInfo sirenLights;
    unsigned char unknown_284[24];
    vector3df basisY;
    vector3df basisX;
    vector3df basisZ;
    unsigned char unknown_2c0[4];
    int unknown_2c4;
    unsigned char unknown_2c8[8];
    float rotationZ;
    float rotationX;
    float rotationY;
    int wheelCount;
    Wheel *wheels;
    float accelerationForce;
    float reverseForce;
    float braking;
    unsigned int mass;
    float tireGrip;
    unsigned char unknown_2f8[76];
    b2Joint *burnoutJoint;
    unsigned char unknown_348[8];
    bool burnoutActive;
    bool burnoutEnabled;
    unsigned char unknown_352[6];
    bool attacked;
    unsigned char unknown_359[15];
    bool unknown_368;
    bool unknown_369;
    unsigned char unknown_36a[2];
    float crushOffset;
    int unknown_370;
    int unknown_374;
    bool overrideCharacterTurn;
    bool overrideCharacterLean;
    unsigned char unknown_37a[2];
    vector3df collisionPosition;
    vector3df collisionNormal;
    bool crashed;
    unsigned char unknown_395[3];
    int collisionMaterial;
    Vehicle *collisionVehicle;
    int pendingCollisions;
    int radioStation;
    unsigned char unknown_3a8[96];
    vox::EmitterHandle engineHandle;
    vox::EmitterHandle secondEngineHandle;
    unsigned char unknown_458[12];
    int smallImpactSound;
    int mediumImpactSound;
    int hardImpactSound;
    unsigned char unknown_470[20];
    unsigned int trailWidth;
    unsigned char unknown_488[4];
    unsigned int fireStartTime;
    unsigned int fireUpdateTime;
    unsigned char unknown_494[80];
    Character *targetingCharacter;
    int gearProfile;
    float gearProgress;
    int defaultRadioStation;
    bool unknown_4f4;
    unsigned char unknown_4f5[3];
    float unknown_4f8;
    bool usingNitro;
    unsigned char unknown_4fd[3];
    int nitroTimer;
    unsigned char unknown_504[8];
    bool turnRight;
    unsigned char unknown_50d[3];
    float turnIntensity;
    float pitchMotion;
    unsigned int vehicleFlags;
    unsigned char unknown_51c[8];
    float acceleratorAmount;
    unsigned char unknown_528[4];
    float throttle;
    int gear;
    vector3df crashDirection;
    unsigned char unknown_540[14];
    bool stopWhenSlow;
    unsigned char unknown_54f[1];
    float engineForce;
    float unknown_554;
    unsigned char unknown_558[8];
    int unknown_560;
    int unknown_564;
    int unknown_568;
    unsigned char unknown_56c[1];
    bool destroyed;
    unsigned char unknown_56e[2];
    int uniqueId;
    unsigned char unknown_574[4];
    float highlightOffset;
    CarSounds *carSounds;
    CSUpdateParameters *soundParameters;
    unsigned int idleRpm;
    unsigned char unknown_588[4];
    unsigned int currentRpm;
    int soundMode;
    bool soundTrigger;
    unsigned char unknown_595[15];
    float enginePitchSpeed;
    float npcMaxSpeed;
    float baseNpcMaxSpeed;
    unsigned char unknown_5b0[12];
    float previousX;
    float previousY;
    float previousZ;
    bool stolen;
    unsigned char unknown_5c9[3];
    int unknown_5cc;
    unsigned char unknown_5d0[8];
    int maxHealth;
    int health;
    unsigned char unknown_5e0[8];
    int achievementId;
    unsigned char unknown_5ec[12];
    vox::EmitterHandle sirenHandle;
    vox::EmitterHandle turretHandle;
    unsigned char unknown_648[104];
    boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator> explosionAnimator;
    glitch::scene::ITimelineController *explosionTimeline;
    int unknown_6b8;
    int unknown_6bc;
    bool unknown_6c0;
    bool unknown_6c1;
    unsigned char unknown_6c2[6];
    bool unknown_6c8;
    unsigned char unknown_6c9[7];
    bool immobilized;
    unsigned char unknown_6d1[59];
    bool unknown_70c;
    unsigned char unknown_70d[51];
    int unknown_740;
    int unknown_744;
    unsigned char unknown_748[72];
    bool exploding;
    bool exploded;
    bool fireSwitch;
    unsigned char unknown_793[1];
    bool sirenPlaying;
    unsigned char unknown_795[3];
    vox::EmitterHandle nitroHandle;
    bool nitroSoundPlaying;
    unsigned char unknown_7c1[3];
    int swappedFrom;
    int swappedTo;
    int doorsAndSeatsIndex;
    int seatCount;
    int doorCount;
    bool hasDoors;
    bool unknown_7d9;
    unsigned char unknown_7da[2];
    Seat *seats;
    bool unknown_7e0;
    unsigned char unknown_7e1[7];
    Door *doors;
    unsigned char unknown_7ec[3];
    bool logDoorUsers;
    unsigned char unknown_7f0[8];
    AttachedParticleSystem nitroParticles;
    bool nitroActive;
    unsigned char unknown_805[3];
    AttachedParticleSystem heavyHitParticles;
    bool heavyHitActive;
    unsigned char unknown_815[3];
    VehicleTab *debuggerTab;
};

// Number of engine sounds that vehicles driven by others are playing.
static int npcEngineSoundCount;

// Accessors that retail keeps as weak copies, so they were inline there.
#define VEHICLE_INLINE __attribute__((used)) inline

Vehicle::DoorsAndSeats *Vehicle::DoorsAndSeats::getInstance()
{
    if (!s_instance)
        s_instance = VEHICLE_NEW(317) DoorsAndSeats();
    return s_instance;
}

void Vehicle::DoorsAndSeats::deleteInstance()
{
    delete s_instance;
    s_instance = 0;
}

const Vehicle::DoorsAndSeats::Configuration *Vehicle::DoorsAndSeats::getDoorsAndSeats(int index) const
{
    return configurations[index];
}

const char *Vehicle::DoorsAndSeats::getSeatDummy(int index, int seat) const
{
    return configurations[index]->seatDummies[seat];
}

const char *Vehicle::DoorsAndSeats::getDoorDummy(int index, int door) const
{
    return configurations[index]->doorDummies[door];
}

const char *Vehicle::DoorsAndSeats::getAnimationFile(int index, int animation) const
{
    return configurations[index]->animationFiles[animation];
}

const char *Vehicle::DoorsAndSeats::getOpenSoundName(int index) const
{
    return configurations[index]->openSoundName;
}

const char *Vehicle::DoorsAndSeats::getCloseSoundName(int index) const
{
    return configurations[index]->closeSoundName;
}

bool Vehicle::isDoorClear(int door, const Character *character, b2Fixture **fixture, bool fromCharacter) const
{
    if (door < 0 || door >= doorCount)
        return false;
    const vector3df position = GetPosition();
    const vector3df start = position + vector3df(0.0f, 0.0f, 50.0f);
    ISceneNode *const dummy = doors[door].dummy;
    if (!dummy)
        return false;
    Vehicle *const vehicle = const_cast<Vehicle *>(this);
    const bool hit = vehicle->TestRay(start, dummy->getAbsolutePosition() - position, false, false, false, true, 0, 0, fixture, 0);
    bool clear = true;
    if (fromCharacter && hit) {
        b2Fixture *other = 0;
        const vector3df characterPosition = character->GetPosition();
        const vector3df characterStart = characterPosition + vector3df(0.0f, 0.0f, 50.0f);
        clear = vehicle->TestRay(characterStart, dummy->getAbsolutePosition() - character->GetPosition(), false, false, true, true,
                                 0, 0, &other, 0);
        if (!clear && other && other->GetBody()->type != b2_staticBody)
            clear = true;
    }
    if (*fixture) {
        b2Body *const body = (*fixture)->GetBody();
        if (!body)
            return false;
        return body == character->getBody();
    }
    return hit ? clear : false;
}

void Vehicle::triggerHeavyHitParticles()
{
    if (heavyHitParticles.node)
        return;
    heavyHitParticles.grab(m_heavyHitParticlePoolId);
    sceneNode->addChild(heavyHitParticles.node);
    heavyHitParticles.node->setPosition(vector3df(0.0f, 0.0f, 0.0f));
    heavyHitActive = true;
    startParticlesFX(heavyHitParticles, false, false);
}

void Vehicle::crush(Vehicle *attacker)
{
    unknown_370 = 0;
    unknown_374 = 2;
    setLod(0);
    crushedNode = getCrushedDebrisNode(true);
    if (crushedNode) {
        sceneNode->addChild(crushedNode);
        crushedNode->setVisible(true);
        crushedTimeline->setClip("crush");
    }
    const int previousHealth = health;
    applyDamage(maxHealth, 9, attacker, -1);
    if (attacker && health <= 0 && previousHealth > 0 && attacker->isPlayerDriving()) {
        Player::s_player->onObjectKilled(this, 0);
        if (attacker->metaType == 491 || attacker->metaType == 492)
            AchievementManager::getInstance()->recordCrushedVehicle(*this);
    }
}

ISceneNode *Vehicle::getCrushedDebrisNode(bool create)
{
    if (create && !crushedNode && unknown_369 && GameObjectManager::sGom.metaTypes[metaType].type == 4) {
        crushedNode = SceneNodeManager::getInstance()->grab(gCrushedPoolId, 0, 0, 0, true);
        if (crushedNode) {
            sceneNode.get()->addChild(crushedNode);
            crushedTimeline = crushedNode->getAnimators().front()->getTimelineController();
            crushedTimeline->setLoop(false);
        }
    }
    return crushedNode;
}

void Vehicle::onCameraEnter()
{
    if (!s_radioOn)
        return;
    if (vehicleFlags & 0x1000000) {
        SoundManager::getInstance()->playRadio(radioStation);
    } else {
        SoundManager::getInstance()->playRadio(defaultRadioStation);
        vehicleFlags |= 0x1000000;
    }
    CHudManager::getInstance().hide();
    if (!ScriptManager::getInstance()->isInCinematic())
        CHudManager::getInstance().show();
}

int Vehicle::getProperty(int property) const
{
    switch (property) {
    case 5:
        return attacked;
    case 6:
        return targetingCharacter != 0;
    case 63:
        return (vehicleFlags >> 27) & 1;
    case 121:
        return isDead();
    case 162:
        return hasDoors;
    case 163:
        return unknown_7d9;
    case 165:
        return getDriver() != 0;
    case 166:
        getSpeed();
        return static_cast<int>(getSpeed());
    case 167:
        if (!fireNode)
            return 0;
        isDead();
        if (!fireNode)
            return 0;
        return isDead();
    case 168:
        return 0;
    case 169:
        isOnWater();
        return isOnWater();
    case 170:
        if (collisionFlags & 1)
            getSpeed();
        return !immobilized && (collisionFlags & 1) && getSpeed() > 0.0f;
    default:
        return LevelObject::getProperty(property);
    }
}

bool Vehicle::isSeatAccessible(int seat) const
{
    if (seat < 0 || seat >= seatCount)
        return false;
    int door = seats[seat].door;
    int doorSeat = -1;
    if (door >= 0 && door < doorCount)
        doorSeat = doors[door].seat;
    Character *occupant = seats[seat].occupant;
    Character *doorOccupant = seats[doorSeat].occupant;
    return !occupant && !doorOccupant;
}

void Vehicle::_adjustTraction(b2Body *body, float amount)
{
    b2Vec2 velocity = body->GetLinearVelocity();
    const b2Vec2 axis = body->axisX;
    const float speed = velocity.x * axis.x + velocity.y * axis.y;
    const b2Vec2 slide(amount * speed * axis.x, amount * speed * axis.y);
    velocity.x -= slide.x;
    velocity.y -= slide.y;
    body->SetLinearVelocity(velocity);
}

ISceneNode *Vehicle::getSeatedDummy(int seat)
{
    int type = GameObjectManager::sGom.metaTypes[metaType].type;
    if (type == 5 || metaType == 5 || type == 6)
        return getDummyOfSeat(0);
    switch (seat) {
    case 0:
        return getDummyOfSeat(0);
    case 1:
        return getDummyOfSeat(1);
    case 2:
        return getDummyOfSeat(2);
    case 3:
        return getDummyOfSeat(3);
    default:
        return 0;
    }
}

void Vehicle::grabDoor(Character *character, int door)
{
    int chosen = door;
    bool usable = chosen != -2 && isDoorUsable(character, chosen);
    if (!usable) {
        chosen = getNearestDoor(character);
        usable = isDoorUsable(character, chosen);
        for (int i = 0; !usable && i < getDoorCount(); ++i) {
            if (i != chosen && isDoorUsable(character, i)) {
                chosen = i;
                usable = true;
            }
        }
    }
    if (usable) {
        setDoorUser(character, chosen);
        character->setAssignedVehicleDoor(chosen, 0);
    }
}

void Vehicle::LightNodeInfo::Enable(bool enabled)
{
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    if (!enabled) {
        if (firstNode) {
            firstNode->remove();
            manager->drop(pool, firstNode);
            firstNode = 0;
        }
        if (secondNode) {
            secondNode->remove();
            manager->drop(pool, secondNode);
            secondNode = 0;
        }
    } else {
        if (!firstNode) {
            firstNode = manager->grab(pool, 0, 0, 0, true);
            if (firstDummy) {
                firstDummy->addChild(firstNode);
            }
        }
        if (!secondNode) {
            secondNode = manager->grab(pool, 0, 0, 0, true);
            if (secondDummy) {
                secondDummy->addChild(secondNode);
            }
        }
    }
}

void Vehicle::playSiren()
{
    const char *const sounds[4] = { "sfx_cop_siren_1", "sfx_cop_siren_2", "sfx_cop_siren_3", "sfx_cop_siren_4" };
    const char *sound = sounds[lrand48() % 4];
    sirenHandle = SoundManager::getInstance()->play(sound, GetPosition(), true, 1.0f, 1.0f);
    sirenPlaying = true;
}

void Vehicle::playTurret()
{
    turretHandle = SoundManager::getInstance()->play("tank_turret_move", GetPosition(), true, 1.0f, 0.25f);
}

void Vehicle::clearWithNitro()
{
    if (usingNitro) {
        accelerationForce /= 1.4f;
        usingNitro = false;
        stopNitroParticles();
    }
    if (nitroSoundPlaying) {
        SoundManager *manager = SoundManager::getInstance();
        manager->stop(nitroHandle, 0.0f);
        nitroSoundPlaying = false;
        manager->play("sfx_nitro_end", false, 1.0f, 0.0f);
    }
}

void Vehicle::setSpeed()
{
    if (immobilized)
        return;
    const vector3df front = GetFront();
    const PhysicInfo &info = *physics->info;
    if (info.triangleUid == -1) {
        glf::Console::Println("WARNING: cannot setSpeed because triangleUID is invalid\n");
        return;
    }
    if (!getDriver() || !getDriver()->hasState(4)) {
        PathLink link;
        reinterpret_cast<int &>(link) = info.triangleUid;
        const PathNode &node = gPhysicMgr->cells[link.cell].nodes[link.node];
        if (node.hasLanes)
            setTargetSpeed(getSpawnInitialSpeed(info.material, node.lanes[link.lane].count, (int)maxSpeed), false);
        else
            setTargetSpeed(getSpawnInitialSpeed(info.material, 1, (int)maxSpeed), false);
    }
    speed = getTargetSpeed();
    body->SetLinearVelocity(b2Vec2(speed * front.X, speed * front.Y));
    const b2Vec2 bodyVelocity = body->GetLinearVelocity();
    velocity.X = bodyVelocity.x;
    velocity.Y = bodyVelocity.y;
}
