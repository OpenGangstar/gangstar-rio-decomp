// Extended view of the declarations in BoatPhysics.h, used by BoatUpdatePhysic.cpp only.
// The used attributes keep separate copies of inline functions. For those of b2Body, GetLinearVelocityFromWorldPoint(),
// SetLinearVelocity() and SetAngularVelocity(), and for the vector operator these stand for the copies that retail calls
// out of line. Where there is another reason, a comment at the function gives it.
#ifndef GAME_VEHICLES_BOAT_UPDATE_PHYSIC_STATE_H
#define GAME_VEHICLES_BOAT_UPDATE_PHYSIC_STATE_H

// Declarations used by the physics functions of the vehicles, reduced from those of the Moto sources.

extern "C" void *memset(void *destination, int value, unsigned int size);
extern "C" float acosf(float value);
extern "C" float sinf(float angle);
extern "C" float cosf(float angle);
extern "C" float sqrtf(float value);
extern "C" float fabsf(float value);
extern "C" double acos(double value);
extern "C" double pow(double base, double exponent);
extern "C" int sprintf(char *buffer, const char *format, ...);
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

template<class T> struct vector2d {
    vector2d() {}
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d &rotateBy(double degrees, const vector2d &center);

    T X;
    T Y;
};

typedef vector2d<float> vector2df;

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
    vector3d &operator/=(T value);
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
    __attribute__((used)) vector3d operator-(const vector3d &other) const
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
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    T getLength() const;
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

    vector3df getExtent() const { return MaxEdge - MinEdge; }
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
    void transformVect(vector3df &out, const vector3df &in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8] + M[12];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9] + M[13];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10] + M[14];
    }
    vector3df getUp() const { return vector3df(M[8], M[9], M[10]); }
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
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(const vector3df &angles) { set(angles.X, angles.Y, angles.Z); }

    quaternion operator*(const quaternion &other) const;
    quaternion &set(float x, float y, float z);
    quaternion &rotationFromTo(const vector3df &from, const vector3df &to);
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

class ITimelineController : public virtual IReferenceCounted {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void setCurrentTime(float time);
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
    virtual void slot_44();
    virtual void slot_48();
    virtual void setSpeed(float speed);

    unsigned char unknown_04[12];
    float startTime;
    float endTime;
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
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
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineCtrl() const;
};

// The node of a std::list.
struct AnimatorListNode {
    AnimatorListNode *next;
    AnimatorListNode *previous;
    boost::intrusive_ptr<ISceneNodeAnimator> animator;
};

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
    core::vector3df getAbsolutePosition() const;
    AnimatorListNode *const &getAnimators() const;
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
    b2Vec2 operator-() const { return b2Vec2(-x, -y); }
    void operator+=(const b2Vec2 &v)
    {
        x += v.x;
        y += v.y;
    }
    void operator*=(float a)
    {
        x *= a;
        y *= a;
    }

    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b)
{
    b2Vec2 result;
    result.Set(a.x + b.x, a.y + b.y);
    return result;
}
inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 operator*(float s, const b2Vec2 &a) { return b2Vec2(s * a.x, s * a.y); }
inline float b2Dot(const b2Vec2 &a, const b2Vec2 &b) { return a.x * b.x + a.y * b.y; }
template<class T> inline T b2Min(T a, T b) { return a < b ? a : b; }
template<class T> inline T b2Max(T a, T b) { return a > b ? a : b; }
template<class T> inline T b2Clamp(T a, T low, T high) { return b2Max(low, b2Min(a, high)); }

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

inline b2Vec2 b2Mul(const b2Mat22 &A, const b2Vec2 &v)
{
    return b2Vec2(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
}
inline float b2Cross(const b2Vec2 &a, const b2Vec2 &b) { return a.x * b.y - a.y * b.x; }
inline b2Vec2 b2Cross(float s, const b2Vec2 &a) { return b2Vec2(-s * a.y, s * a.x); }

class b2Body {
public:
    void SetTransform(const b2Vec2 &position, float angle);
    void SetTransformZ(float z, const float *up);
    float GetAngle() const { return m_angle; }
    b2Vec2 GetLinearVelocity() const { return m_linearVelocity; }
    const b2Vec2 &GetPosition() const { return m_position; }
    void SetAwake(bool awake)
    {
        if (awake) {
            if ((m_flags & 0x400) == 0) {
                m_flags |= 0x400;
                m_sleepTime = 0.0f;
            }
        } else {
            m_flags &= ~0x400;
            m_sleepTime = 0.0f;
            m_linearVelocity.Set(0.0f, 0.0f);
            m_angularVelocity = 0.0f;
            m_force.Set(0.0f, 0.0f);
            m_torque = 0.0f;
        }
    }
    __attribute__((used)) b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2 &worldPoint) const
    {
        return m_linearVelocity + b2Cross(m_angularVelocity, worldPoint - m_center);
    }

    void ApplyForce(const b2Vec2 &force, const b2Vec2 &point)
    {
        if (m_type != 2)
            return;
        if (!IsAwake())
            SetAwake(true);
        m_force += force;
        m_torque += b2Cross(point - m_center, force);
    }
    void ApplyLinearImpulse(const b2Vec2 &impulse, const b2Vec2 &point)
    {
        if (m_type != 2)
            return;
        if (!IsAwake())
            SetAwake(true);
        m_linearVelocity += m_invMass * impulse;
        m_angularVelocity += m_invI * b2Cross(point - m_center, impulse);
    }
    bool IsAwake() const { return (m_flags & 0x400) == 0x400; }
    float GetAngularVelocity() const { return m_angularVelocity; }
    __attribute__((used)) void SetLinearVelocity(const b2Vec2 &v)
    {
        if (m_type == 0)
            return;
        if (b2Dot(v, v) > 0.0f)
            SetAwake(true);
        m_linearVelocity = v;
    }
    __attribute__((used)) void SetAngularVelocity(float w)
    {
        if (m_type == 0)
            return;
        if (w * w > 0.0f)
            SetAwake(true);
        m_angularVelocity = w;
    }

    int m_type;
    unsigned short m_flags;
    unsigned char unknown_06[6];
    b2Vec2 m_position;
    b2Mat22 R;
    unsigned char unknown_24[32];
    b2Vec2 m_center;
    unsigned char unknown_4c[4];
    float m_angle;
    b2Vec2 m_linearVelocity;
    float m_angularVelocity;
    b2Vec2 m_force;
    float m_torque;
    unsigned char unknown_6c[16];
    float m_mass;
    float m_invMass;
    float m_I;
    float m_invI;
    unsigned char unknown_8c[20];
    float m_sleepTime;
};

class LevelObject;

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

class LevelObject;
struct Rtti;

// The two interfaces of LevelObject, as in Moto.h.
class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class IEventTarget {
public:
    virtual void notify(int event, LevelObject *source);
};

namespace glitch {
namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObjectBasic;
struct Vehicle;
}

class Character;
class TireSmoke;
class Trail;
class Vehicle;
struct b2Fixture;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject : public ILevelObject, public IEventTarget {
public:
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
    virtual const glitch::core::aabbox3df &getBoundingBox();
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

// Name inferred: the surface below the object, of which only the normal is observed.
class PhysicInfo {
public:
    bool IsCurrentMaterialID(int id);

    int triangle; // -1 means none
    unsigned char unknown_04[36];
    glitch::core::vector3df normal;
    unsigned char unknown_34[544];
    float ceiling; // name inferred
    glitch::core::vector3df wallNormal;
    unsigned char unknown_264[4];
};

class PhysicAttributes {
public:
    float GetWaterHeight(const glitch::core::vector3df &position);

    float GetHeight(const glitch::core::vector3df &position, float height, int slot, float unknown);
    float GetHeightFrom(int unknown, float height, const glitch::core::vector3df &position, int slot);
    PhysicInfo &getMaterial(int slot) const { return ground[slot]; }
    bool isBlocked() const { return blocked; }

    unsigned char unknown_00[44];
    bool blocked;
    unsigned char unknown_2d[103];
    PhysicInfo *ground;
};

class CollisionMesh {
public:
    void transform(const glitch::core::matrix4 &transformation);
};

class Character : public LevelObject {
public:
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
    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    void lean(float amount, float speed);

    typedef bool (*AnimationCallback)(Character *character, AnimationManager::Clip clip);

    bool isCurrentPlayer() const;
    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
    bool setAnimation(int animation, float speed, int priority, AnimationCallback callback, bool loop);

    float updateCatchUp(float unknown);

    unsigned char unknown_08[1680];
    void *catchUpTarget; // name inferred
    unsigned char unknown_69c[16];
    float leanSpeed;
    unsigned char unknown_6b0[32];
    int driveMode; // name inferred
    unsigned char unknown_6d4[392];
    glitch::core::vector3df destination;
    unsigned char unknown_868[28];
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
    void driftFinished();
    void jumpFinished();
    int getReputation();
    void setReputation(int reputation);

    static Player *s_player;
};

struct WheelTrail {
    unsigned char unknown_00[68];
    bool restart;
};

struct WheelInfo {
    WheelInfo()
        : node(0), smokeNode(0), touching(false), wheelPosition(0.0f, 0.0f, 0.0f), position(0.0f, 0.0f, 0.0f),
          groundHeight(0.0f), height(0.0f), previousHeight(0.0f), spin(0.0f), skidding(false), load(0.0f),
          suspension(0.0f), springVelocity(0.0f), trail(0), unknown_48(false), unknown_4c(0.0f)
    {
    }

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
    struct WheelTrail *trail;
    bool unknown_48;
    float unknown_4c;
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
    virtual void UpdateCarTireTrails(int unknown, int alpha);
    virtual void PostLoad(bool);
    virtual Trail **getTrails() const;
    virtual TireSmoke **getTireSmoke() const;
    virtual void setCollisionParams(glitch::core::vector3df, glitch::core::vector3df, int, Vehicle *);
    virtual int mustProcessCollision() const;
    virtual void collision(float);
    virtual const char *getImpactSound(float, int, Vehicle *) const;
    virtual void respondToCollision(const glitch::core::vector3df &, float);
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, Character const *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(Character const *);
    virtual void removeGlow();
    void _setYaw(float radians);
    void _handleDriverLean();
    void _handleBurnoutTrigger(bool grounded, const b2Vec2 &point);
    void _handleWheelie(const glitch::core::vector2df &direction, const glitch::core::vector3df &difference);
    float _accelerateVelocity(float velocity, float target, float acceleration, float elapsed) const;
    bool isAirborne() const;
    bool isInWater() const;
    bool hasAWheelDown() const;
    int getVelDirec();
    float getTargetSpeed() const;
    void setTargetSpeed(float speed, bool unknown);
    void HandleLights(float elapsed);
    bool shouldLeaveWheelTrail() const;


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
    glitch::scene::ISceneNode *bodyFollower; // name inferred: it copies the pose of the body
    unsigned char unknown_154[8];
    b2Vec2 driveForce;
    unsigned char unknown_164[20];
    glitch::core::vector3df wheelCentre;
    b2Body *body;
    unsigned char unknown_188[16];
    float steeringAngle;
    float groundHeight;
    unsigned char unknown_1a0[12];
    float distanceSQ;
    float accelerationSQ;
    unsigned char unknown_1b4[4];
    float catchUpSpeed;
    unsigned char unknown_1bc[224];
    glitch::core::vector3df front;
    glitch::core::vector3df right;
    unsigned char unknown_2b4[16];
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
    float minDriftSpeed; // name inferred
    float turning;
    unsigned char unknown_304[4];
    float frontRearRatio;
    float frontRearRatioBreaking;
    float frontRearRatioReturnTime;
    float dragFactor;
    unsigned char unknown_318[4];
    float skidSpeed;
    float floatHeight;
    unsigned char unknown_324[12];
    float wheelieForce; // name inferred
    unsigned char unknown_334[8];
    float wheelieDistance;
    float stoppieDistance;
    unsigned char unknown_344[8];
    float wheelieRearRatio; // name inferred
    bool burningOut;
    unsigned char unknown_351[1];
    bool wheelieEnabled; // name inferred
    unsigned char unknown_353[21];
    bool unknown_368;
    unsigned char unknown_369[159];
    vox::EmitterHandle skidSound;
    vox::EmitterHandle brakeSound;
    unsigned char unknown_458[24];
    float springStiffness;
    float springDamping;
    float springLengthOverWheel;
    float springLengthUnderWheel;
    float suspensionRate; // name inferred
    unsigned char unknown_484[4];
    unsigned int wheelSpacing;
    unsigned char unknown_48c[8];
    float steeringSpeedFactor;
    float steeringScale;
    unsigned char unknown_49c[88];
    bool floating;
    unsigned char unknown_4f5[23];
    bool turnRight;
    unsigned char unknown_50d[3];
    float turnIntensity;
    float unknown_514;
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
    unsigned char unknown_5d2[6];
    int maximumHealth;
    int health;
    unsigned char unknown_5e0[104];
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

class Boat : public Vehicle {
public:
    virtual ~Boat();
    void UpdatePhysic(float elapsed);
    // That isEngineKept(), getDriver() and hasDriver() belong to this class and not to Vehicle is inferred from the operand
    // order, as in Car.
    bool isEngineKept() const { return unknown_fc & 1; }
    // This member is inferred, with its name: the original expands it late, which GCC does for functions that have other
    // users. The used attribute stands for those unknown users; retail has no separate copy. The early return and the
    // test for 0 decide the order of blocks.
    __attribute__((used)) void pushFromSlope(const b2Vec2 &push, int count)
    {
        if (count == 0)
            return;
        body->SetLinearVelocity(body->GetLinearVelocity() + (1.0f / count) * push);
    }
    Character *getDriver() const { return passengerCount > 0 ? passengers[0] : 0; }
    bool hasDriver() const { return passengerCount > 0; }

    // Part of the propeller's speed while it starts, and zero while it stops.
    float getPropellerRatio() const
    {
        switch (propellerState) {
        case 1:
            return propellerSpeed / maximumPropellerSpeed;
        case 3:
            return 0.0f;
        default:
            return 1.0f;
        }
    }

    glitch::scene::ISceneNode *hullNode; // 0x81c
    glitch::scene::ISceneNode *waterNode;
    glitch::scene::ISceneNode *propellerNode;
    glitch::scene::ISceneNode *wakeParents[2]; // 0x828
    glitch::scene::ISceneNode *wakeNodes[2];
    int wakePool;
    bool unknown_83c;
    float leanStep; // 0x840, name inferred
    float maximumPropellerSpeed;
    int propellerState;
    float propellerSpeed;
};

#endif
