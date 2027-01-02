// View of the declarations in Moto.h for MotoUpdatePhysic.cpp only.
// The used attributes keep separate copies of inline functions. For those of b2Body, GetLinearVelocityFromWorldPoint(),
// SetLinearVelocity() and SetAngularVelocity(), and for the vector operator they are stand-ins for the unknown callers of
// the copies that retail calls out of line. Where there is another reason, a comment at the function gives it.
#ifndef GAME_VEHICLES_MOTO_UPDATE_PHYSIC_STATE_H
#define GAME_VEHICLES_MOTO_UPDATE_PHYSIC_STATE_H

// Declarations used by Moto::UpdatePhysic. They agree with Moto.h and with the physics declarations of Car.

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

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x + b.x, a.y + b.y); }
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
    // Retail calls an unnamed function here. The compiler makes the same one from this member: a copy for the constant
    // argument true, which has no dynamic symbol.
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
            m_linearVelocity = b2Vec2(0.0f, 0.0f);
            m_angularVelocity = 0.0f;
            m_force = b2Vec2(0.0f, 0.0f);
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

class LevelObject {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual ~LevelObject();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void WarmUp();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual glitch::core::vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual void slot_74();
    virtual glitch::core::vector3df GetFront() const;
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual bool isDead() const;
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual const glitch::core::aabbox3df &getBoundingBox() const;
    virtual void slot_c0();
    virtual void Stop();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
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
    virtual void CreateBody();
    virtual void slot_13c();
    virtual class Vehicle *getVehicle() const;
    virtual void slot_144();
    virtual float getSkidThreshold() const; // name inferred
    virtual void slot_14c();
    virtual void slot_150();
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual void slot_15c();
    virtual void slot_160();
    virtual float getReverseForce() const; // name inferred from the brake computation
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
    virtual void UpdateCarTireTrails(int unknown, int alpha);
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
    virtual float GetTireGrip();

    glitch::core::vector3df GetUp() const;
    bool isEnabled() const;
    bool hasNodePool() const;
    int getNodePoolID() const;
};

// The second base; only its virtual table pointer is observed here.
class VehicleListener {
public:
    virtual void listenerSlot_00();
};

namespace AnimationManager {
enum Clip { UNKNOWN_CLIP };
}

// Name inferred: the surface below the object, of which only the normal is observed.
class PhysicInfo {
public:
    bool IsCurrentMaterialID(int id);

    unsigned char unknown_00[40];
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
    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    void lean(float amount, float speed);

    typedef bool (*AnimationCallback)(Character *character, AnimationManager::Clip clip);

    bool isCurrentPlayer() const;
    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
    bool setAnimation(int animation, float speed, int priority, AnimationCallback callback, bool loop);

    float updateCatchUp(float unknown);

    unsigned char unknown_04[1684];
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

class Vehicle : public LevelObject, public VehicleListener {
public:
    void _setYaw(float radians);
    void _handleDriverLean();
    void _handleBurnoutTrigger(bool grounded, const b2Vec2 &point);
    void _handleWheelie(const glitch::core::vector2df &direction, const glitch::core::vector3df &difference);
    float _accelerateVelocity(float velocity, float target, float acceleration, float elapsed) const;
    bool isAirborne() const;
    bool hasAWheelDown() const;
    int getVelDirec();
    float getTargetSpeed() const;
    void setTargetSpeed(float speed, bool unknown);
    void HandleLights(float elapsed);
    bool shouldLeaveWheelTrail() const;
    bool isEngineKept() const { return unknown_fc & 1; }

    glitch::core::vector3df getVelocity() const { return velocity; }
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
    float wheelieAmount; // name inferred
    unsigned char unknown_338[4];
    float wheelieDistance;
    float stoppieDistance;
    unsigned char unknown_344[4];
    float wheelieSteering; // name inferred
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

extern bool g_overrideMotoSpecs;
extern float g_springStiffness;
extern float g_springDamping;
extern float g_massMoto;
extern float g_turningMoto;
extern float g_frontRearRatioMoto;
extern float g_frontRearRatioBreakingMoto;

class Moto : public Vehicle {
public:
    bool UseTweakerOverrides();
    float GetSpringLengthOverWheel();
    float GetSpringLengthUnderWheel();
    // Both members are inferred, with their names, from the form that the sibling project verified. The order of the
    // blocks for the rear wheel's smoke fits only with them.
    float getHandbrakeAmount() const
    {
        if (controlMode == 1)
            return 1.0f;
        return 0.0f;
    }
    int getHandbrake() const
    {
        if (flags & 2)
            return (int)getHandbrakeAmount();
        return 0;
    }
    // Inferred, with its name. The used attribute is a stand-in for unknown other users: GCC then expands the member late,
    // which puts the two blocks that wake the body in the damping code in the order of retail.
    __attribute__((used)) void updateBraking(float dt)
    {
        if ((flags & 2) && turnIntensity > 0.25f) {
            brakingTime = 0.5f;
        } else {
            brakingTime -= dt;
            if (brakingTime < 0.0f)
                brakingTime = 0.0f;
        }
    }
    // The next two members are inferred, with their names. The two cold blocks that start and end a drift have retail's
    // order only if GCC expands both members late. Three parts of them are stand-ins or fitted:
    // - The used attributes stand for unknown other users.
    // - The kind of the limit is a fitted test that the compiler removes, since only SLIDE_LIMIT is passed here. Without
    //   it the member is expanded early.
    // - The parameter `amount` is always 0.5f here. The constant lets GCC make a copy of the member for this call.
    enum DriftLimit { SLIDE_LIMIT, SKID_LIMIT };
    __attribute__((used)) float getDriftLimit(float grip, int kind) const
    {
        switch (kind) {
        case SLIDE_LIMIT: return grip * 5000.0f;
        default: return grip * 20000.0f;
        }
    }
    __attribute__((used)) void startDrift(float measure, float skidGrip, float slideGrip, bool drifting, float amount)
    {
        if (drifting || !(measure > skidGrip * 20000.0f)) {
            // Fitted: the second test of `drifting` is removed, but it gives the block for the lower limit its estimate.
            if (drifting)
                return;
            const float slideLimit = getDriftLimit(slideGrip, SLIDE_LIMIT);
            if (!(measure > slideLimit && (flags & 2)))
                return;
        }
        driftAmount = flags & 2 ? 1.0f : amount;
    }
    // Inferred, with its name. As a member this condition puts the blocks for the smoke where retail has them.
    bool isRearWheelSmoking(float previousDrift) const
    {
        return (driftAmount != 0.0f && previousDrift == 0.0f) || burningOut || getHandbrake() > 0 || speed >= skidSpeed;
    }
    void UpdatePhysic(float elapsed);

    float timeStep;   // name inferred from the lean computation
    float turnAmount; // name inferred
    unsigned char unknown_824[16];
    bool riderAccelerating;
    unsigned int reverseSpeed; // name inferred
    float brakingTime;         // name inferred from the grip factor it enables
};

#endif
