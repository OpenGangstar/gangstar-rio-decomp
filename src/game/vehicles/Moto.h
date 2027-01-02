#ifndef GAME_VEHICLES_MOTO_H
#define GAME_VEHICLES_MOTO_H

#include "../world/GameObjectType.h"

// Declarations used by the Moto sources, reduced to what they need.

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

inline void *operator new[](unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

extern "C" void *memset(void *destination, int value, unsigned int size);
extern "C" float acosf(float value);
extern "C" float sinf(float angle);
extern "C" float cosf(float angle);
extern "C" float sqrtf(float value);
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

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int referenceCount;
};

namespace core {

template<class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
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
        result += other;
        return result;
    }
    vector3d &operator*=(const T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    vector3d operator/(const T value) const
    {
        vector3d result(*this);
        result *= T(1) / value;
        return result;
    }
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    vector3d operator-(const vector3d &other) const 
    {
        vector3d result(*this);
        result -= other;
        return result;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    void rotateXYBy(double degrees, const vector3d &center);
    vector3d operator*(const T value) const { return vector3d(X * value, Y * value, Z * value); }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getDistanceFrom(const vector3d &other) const
    {
        return sqrtf((X - other.X) * (X - other.X) + (Y - other.Y) * (Y - other.Y) + (Z - other.Z) * (Z - other.Z));
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    vector3d &normalize();

    T X;
    T Y;
    T Z;
};

typedef vector3d<float> vector3df;

struct aabbox3df {
    vector3df MinEdge;
    vector3df MaxEdge;
};

template<class T> class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    void makeIdentity()
    {
        memset(M, 0, sizeof(M));
        M[0] = M[5] = M[10] = M[15] = T(1);
        definitelyIdentityMatrix = true;
    }
    void rotateVect(vector3df &out, const vector3df &in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    T &operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }

    T M[16];
    bool definitelyIdentityMatrix;
};

typedef CMatrix4<float> matrix4;

const float RADTODEG = 180.0f / 3.14159265359f;
const float DEGTORAD = 3.14159265359f / 180.0f;

class quaternion {
public:
    quaternion() {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    explicit quaternion(const matrix4 &matrix);
    quaternion(const vector3df &angles) { set(angles.X, angles.Y, angles.Z); }

    quaternion operator*(const quaternion &other) const;
    quaternion &set(float x, float y, float z);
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
    void toEulerDegree(vector3df &euler) const;

    float X;
    float Y;
    float Z;
    float W;
};

template<class T> inline T clamp(const T &value, const T &low, const T &high)
{
    return value > high ? high : (value < low ? low : value);
}

}

namespace collada {
class CColladaFactory;
}

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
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
    virtual void slot_3c();
    virtual void slot_40();
    virtual const core::aabbox3df &getBoundingBox() const;
    virtual void slot_48();
    virtual void slot_4c();
    virtual const core::matrix4 &getRelativeTransformation() const;
    virtual void setVisible(bool visible);
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3df &getPosition() const;
    virtual void setPosition(const core::vector3df &position);

    void updateAbsolutePosition(bool recursive);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
};

}

}

struct Rtti;
class Box2DUserInfo;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }
    float Length() const { return sqrtf(x * x + y * y); }

    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x + b.x, a.y + b.y); }
inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 b2Cross(float s, const b2Vec2 &a) { return b2Vec2(-s * a.y, s * a.x); }

class b2Body {
public:
    void SetTransform(const b2Vec2 &position, float angle);
    void SetTransformZ(float z, const float *up);
    float GetAngle() const { return m_angle; }
    const b2Vec2 &GetLinearVelocity() const { return m_linearVelocity; }
    const b2Vec2 &GetPosition() const { return m_position; }
    void WakeUp(); // unnamed in retail, name taken from the older game
    b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2 &worldPoint) const
    {
        return m_linearVelocity + b2Cross(m_angularVelocity, worldPoint - m_center);
    }

    unsigned char unknown_00[12];
    b2Vec2 m_position;
    unsigned char unknown_14[48];
    b2Vec2 m_center;
    unsigned char unknown_4c[4];
    float m_angle;
    b2Vec2 m_linearVelocity;
    float m_angularVelocity;
};

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void manage(int pool, LevelObject *object, int type);
    void drop(int pool, glitch::scene::ISceneNode *node);
    glitch::scene::ISceneNode *grab(int pool, LevelObject *object, int type, void ***data, bool create);
    int findOrCreatePool(const char *filename, int count, glitch::collada::CColladaFactory *factory);
};

class DataStream {
public:
    int ReadInt();
};

namespace vox {

class EmitterHandle {
public:
    EmitterHandle &operator=(const EmitterHandle &other);
    ~EmitterHandle();

private:
    unsigned char unknown_00[8];
    long long id; // its 8-byte alignment is observed, the name is inferred
    unsigned char unknown_10[24];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    bool isSoundPlaying(vox::EmitterHandle &handle);
    bool IsSoundPaused(vox::EmitterHandle &handle);
    void stop(vox::EmitterHandle &handle, float fadeTime);
    void setSourcePos(vox::EmitterHandle &handle, const glitch::core::vector3df &position);
    void resetEmitterHandle(vox::EmitterHandle &handle);
    // Both overloads are unnamed in retail.
    vox::EmitterHandle play(const char *label, bool loop, float fadeTime);
    vox::EmitterHandle play(const char *label, const glitch::core::vector3df &position, bool loop, bool unknown, float fadeTime);
};

template<class T> class GameAllocator {
};

namespace std {

template<class T> struct char_traits;

template<class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[4];
    };

    basic_string() : data(reinterpret_cast<T *>(_Rep::_S_empty_rep_storage + 3)) {}

private:
    T *data;
};

template<class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), endOfStorage(0) {}

private:
    T *first;
    T *last;
    T *endOfStorage;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Structs {

// Only the members with constructors are named; their meanings are not established.
struct Vehicle {
    Vehicle() {}
    ~Vehicle();
    void Read(DataStream &stream);

    unsigned char unknown_00[4];
    GameString unknown_04;
    unsigned char unknown_08[4];
    std::vector<int, GameAllocator<int> > unknown_0c;
    unsigned char unknown_18[16];
    GameString unknown_28;
    unsigned char unknown_2c[4];
    GameString unknown_30;
    GameString unknown_34;
    unsigned char unknown_38[100];
    std::vector<int, GameAllocator<int> > unknown_9c;
    unsigned char unknown_a8[44];
    GameString unknown_d4;
    unsigned char unknown_d8[44];
    GameString unknown_104;
    unsigned char unknown_108[28];
    GameString unknown_124;
    unsigned char unknown_128[64];
};

struct Moto : public Vehicle {
    void Read(DataStream &stream)
    {
        Vehicle::Read(stream);
        unknown_168 = stream.ReadInt();
        unknown_16c = stream.ReadInt();
    }

    int unknown_168;
    int unknown_16c;
};

}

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

class Character;
class TireSmoke;
class Trail;
struct b2Fixture;

class LevelObject : public ILevelObject, public IEventTarget {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual int setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual float getTargetingOffset() const;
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

    glitch::core::vector3df GetUp() const;
    bool isEnabled() const;
    bool hasNodePool() const;
    int getNodePoolID() const;
};

namespace AnimationManager {
enum Clip { UNKNOWN_CLIP };
}

class PhysicAttributes {
public:
    float GetWaterHeight(const glitch::core::vector3df &position);
};

class CollisionMesh {
public:
    void transform(const glitch::core::matrix4 &transformation);
};

class Character : public LevelObject {
public:
    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    void lean(float amount, float speed);

    typedef bool (*AnimationCallback)(Character *character, AnimationManager::Clip clip);

    bool isCurrentPlayer() const;
    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
    bool setAnimation(int animation, float speed, int priority, AnimationCallback callback, bool loop);

    unsigned char unknown_08[1700];
    float leanSpeed;
    unsigned char unknown_6b0[468];
    int unknown_884;
    unsigned char unknown_888[48];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[160];
    LevelObject *chasedVehicle;
    unsigned char unknown_964[92];
    int unknown_9c0;
};

class Player : public Character {
public:
    void addDistanceTravelled(float distance, int vehicle);
    void addCurrentDriftDistance(float distance);
    void addCurrentJumpDistance(float distance);

    static Player *s_player;
};

struct WheelInfo {
    WheelInfo()
        : node(0), smokeNode(0), touching(false), wheelPosition(0.0f, 0.0f, 0.0f), position(0.0f, 0.0f, 0.0f),
          groundHeight(0.0f), height(0.0f), previousHeight(0.0f), spin(0.0f), skidding(false), load(0.0f),
          suspension(0.0f), springVelocity(0.0f), surface(0), unknown_48(false), unknown_4c(0.0f)
    {
    }

    void reset()
    {
        node = 0;
        smokeNode = 0;
        touching = false;
        wheelPosition.X = 0.0f;
        wheelPosition.Y = 0.0f;
        wheelPosition.Z = 0.0f;
        position.X = 0.0f;
        position.Y = 0.0f;
        position.Z = 0.0f;
        groundHeight = 0.0f;
        height = 0.0f;
        previousHeight = 0.0f;
        spin = 0.0f;
        skidding = false;
        springVelocity = 0.0f;
        suspension = 0.0f;
        load = 0.0f;
        surface = 0;
        unknown_48 = false;
        unknown_4c = 0.0f;
    }

    void setPosition(glitch::core::vector3df newPosition) { position = newPosition; }

    glitch::scene::ISceneNode *node;
    glitch::scene::ISceneNode *smokeNode;
    bool touching;
    glitch::core::vector3df wheelPosition;
    glitch::core::vector3df position;
    float groundHeight;
    float height;
    float previousHeight;
    float spin;
    bool skidding;
    float load;
    float suspension;
    float springVelocity;
    void *surface;
    bool unknown_48;
    float unknown_4c;
};

class Vehicle : public LevelObject {
public:
    Vehicle(bool create);
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual int setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
    virtual void Release();
    virtual int getProperty(int) const;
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
    virtual void loadExplosion() = 0;
    virtual void loadExplosion(char const *);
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
    virtual void respondToCollision(const glitch::core::vector3df &, float) = 0;
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, Character const *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(Character const *);
    virtual void removeGlow();


    void enableBackfaceCulling(bool enable);
    void resetPreviousPos();

    void _setYaw(float radians);
    bool isPlayerInCar() const;
    bool isCompletelyGrounded() const;
    bool isAirborne() const;
    bool hasAWheelDown() const;
    void _adjustEnginePitch(unsigned int gear);
    void stopSfx(vox::EmitterHandle &handle, bool &stopping)
    {
        if (!stopping) {
            stopping = true;
            SoundManager::getInstance()->stop(handle, 0.5f);
        }
    }
    // Whether a sound plays or is paused; one that ended can be stopped again.
    bool isSfxActive(vox::EmitterHandle &handle, bool &stopping)
    {
        const bool playing = SoundManager::getInstance()->isSoundPlaying(handle)
            || SoundManager::getInstance()->IsSoundPaused(handle);
        if (!playing)
            stopping = false;
        return playing;
    }

    bool isDrivenBy(const Character *character) const { return character == getDriver(); }
    bool hasDriver() const { return passengerCount > 0; }
    Character *getDriver() const { return passengerCount > 0 ? passengers[0] : 0; }

    unsigned int objectFlags;
    unsigned char unknown_0c[24];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknown_28[4];
    PhysicAttributes*physics;
    unsigned char unknown_30[32];
    int type; // name inferred from the special case in Moto::playDriveSfx
    unsigned char unknown_54[68];
    float speed;
    glitch::scene::ISceneNode*collisionSource;
    CollisionMesh collisionMesh;
    unsigned char unknown_a4[56];
    glitch::scene::ISceneNode *bodyMorpher;
    glitch::scene::ISceneNode *shadowNode; // name inferred
    unsigned char unknown_e4[16];
    float maxSpeed;
    unsigned char unknown_f8[4];
    unsigned char unknown_fc;
    float driftAmount;
    bool wasAirborne;
    unsigned char unknown_105[15];
    glitch::core::vector3df transformedCentre;
    unsigned char unknown_120[24];
    glitch::core::vector3df previousVelocity;
    glitch::core::vector3df velocity;
    unsigned char unknown_150[40];
    glitch::core::vector3df wheelCentre;
    b2Body *body;
    unsigned char unknown_188[16];
    float steeringAngle;
    float groundHeight;
    unsigned char unknown_1a0[12];
    float distanceSQ;
    float accelerationSQ;
    unsigned char unknown_1b4[232];
    glitch::core::vector3df front;
    unsigned char unknown_2a8[28];
    int controlMode;
    unsigned char unknown_2c8[8];
    float rotationZ;
    float pitchAngle;
    float leanAngle;
    int wheelCount;
    WheelInfo *wheels;
    unsigned char unknown_2e4[4];
    float brakeForwardForce;
    float braking;
    unsigned int mass;
    float tireGrip;
    float tireGripBrakingFactor;
    unsigned char unknown_2fc[4];
    float turning;
    unsigned char unknown_304[4];
    float frontRearRatio;
    float frontRearRatioBreaking;
    unsigned char unknown_310[64];
    bool unknown_350;
    unsigned char unknown_351[183];
    vox::EmitterHandle skidSound;
    vox::EmitterHandle brakeSound;
    unsigned char unknown_458[24];
    float springStiffness;
    float springDamping;
    float springLengthOverWheel;
    float springLengthUnderWheel;
    unsigned char unknown_480[8];
    unsigned int wheelSpacing;
    unsigned char unknown_48c[128];
    bool turnRight;
    unsigned char unknown_50d[3];
    float turnIntensity;
    unsigned char unknown_514[4];
    unsigned int flags;
    unsigned char unknown_51c[8];
    float accelerationAmount;
    unsigned char unknown_528[4];
    float brakeScale;
    unsigned char unknown_530[20];
    bool noLandingSound;
    unsigned char unknown_545[7];
    bool startBurnout; // name inferred from the sound it plays
    unsigned char unknown_54d[1];
    bool engineOn;
    float brakeForce;
    float minBrakeSpeed;
    unsigned char unknown_558[100];
    glitch::core::vector3df previousPosition;
    unsigned char unknown_5c8[1];
    bool jumping;
    unsigned char unknown_5ca[6];
    bool skidSoundStopping;
    bool brakeSoundStopping;
    unsigned char unknown_5d2[118];
    vox::EmitterHandle burnoutSound;
    unsigned char unknown_670[84];
    float spinAngle;
    unsigned char unknown_6c8[12];
    float resetDistance;
    unsigned char unknown_6d8[248];
    int passengerCount;
    unsigned char unknown_7d4[8];
    Character **passengers;
    unsigned char unknown_7e0[60];
};

extern bool g_overrideMotoSpecs;
extern float g_massMoto;

class Moto : public Vehicle {
public:
    static const Rtti sRtti;
    static bool s_motoTutorial;

    Moto(bool create);
    virtual ~Moto() {}

    static Moto *New(bool create);
    static Moto *NewAndLoad(DataStream &stream, bool create);
    static Moto *NewAndLoad(const Structs::Moto &description, bool create);

    void LoadPhysicsTweakParams();
    bool UseTweakerOverrides();
    float GetMass() { return UseTweakerOverrides() ? g_massMoto : mass; }
    float GetSpringLengthOverWheel();
    float GetSpringLengthUnderWheel();
    virtual void WarmUp();
    virtual void Load(const Structs::Moto &description);
    virtual float GetTireGrip();
    virtual void Stop();
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual int setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual int getProperty(int) const;
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual void init();
    virtual void clean();
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void playDriveSfx(unsigned int);
    virtual void spinWheels(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo *);
    virtual void ResetBodyPosition();
    virtual float GetBraking();
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void loadExplosion();
    virtual void UpdatePhysic(float);
    virtual void collision(float);
    virtual void respondToCollision(const glitch::core::vector3df &, float);

private:
    float unknown_81c;
    float turnAmount; // name inferred
    glitch::scene::ISceneNode *bodyNode;
    unsigned char unknown_828[12];
    bool riderAccelerating;
    int unknown_838;
    float brakingTime; // name inferred from the grip factor it enables
    static GameObjectType::Enum sType;
};

extern bool g_overrideMotoSpecs;
extern float g_springStiffness;
extern float g_springDamping;
extern float g_springLengthOverWheel;
extern float g_springLengthUnderWheel;
extern float g_massMoto;
extern float g_tireGripMoto;
extern float g_tireGripBrakingFactorMoto;
extern float g_turningMoto;
extern float g_frontRearRatioMoto;
extern float g_frontRearRatioBreakingMoto;
extern float g_brakingMoto;
extern int gSmoke01PoolId;
extern bool isFlagPowerAOnMoto;

class StoryManager {
public:
    static StoryManager *getInstance();

    int flags;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

class InGameTextLayout {
public:
    void showTutorial(int titleId, int textId, int unknown);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[4];
    InGameTextLayout *textLayout;
};

class Application {
public:
    static Application *s_application;

    bool getPowerAConnected();
};

namespace glf {

class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};

}

#endif
