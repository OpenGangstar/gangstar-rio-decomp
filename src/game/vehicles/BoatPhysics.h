#ifndef GAME_VEHICLES_BOAT_PHYSICS_H
#define GAME_VEHICLES_BOAT_PHYSICS_H

// Declarations used by the physics functions of Boat. The common part comes from CarPhysics.h; the scene node
// animators, PhysicInfo and the boat itself are added.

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
#ifdef QUATERNION_FROM_ANGLE_INLINE
    quaternion &fromAngleAxis(float angle, const vector3df &axis)
    {
        const float half = 0.5f * angle;
        const float sine = sinf(half);
        return set(sine * axis.X, sine * axis.Y, sine * axis.Z, cosf(half));
    }
#else
    quaternion &fromAngleAxis(float angle, const vector3df &axis);
#endif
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
    virtual void slot_14(int, int);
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

// The list of the library, of which only the first element is used.
struct AnimatorListNode {
    AnimatorListNode *next;
    AnimatorListNode *previous;
    boost::intrusive_ptr<ISceneNodeAnimator> value;
};

struct AnimatorList {
    const boost::intrusive_ptr<ISceneNodeAnimator> &front() const { return first->value; }

    AnimatorListNode *first;
    AnimatorListNode *last;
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

    const AnimatorList &getAnimators() const;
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
    virtual void slot_bc();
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
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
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

class PhysicInfo {
public:
    bool IsCurrentMaterialID(int material);

    unsigned char unknown_00[40];
    glitch::core::vector3df normal;
};

class PhysicAttributes {
public:
    float GetWaterHeight(const glitch::core::vector3df &position);

    unsigned char unknown_00[148];
    PhysicInfo *infos;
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

    unsigned char unknown_04[1704];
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

class Vehicle : public LevelObject, public VehicleListener {
public:
    void _setYaw(float radians);

    bool hasDriver() const { return passengerCount > 0; }
    Character *getDriver() const { return passengerCount > 0 ? passengers[0] : 0; }

    unsigned int objectFlags;
    unsigned char unknown_0c[24];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknown_28[4];
    PhysicAttributes *physics;
    unsigned char unknown_30[32];
    int type; // name inferred from the special case in Moto::playDriveSfx
    unsigned char unknown_54[68];
    float speed;
    glitch::scene::ISceneNode *collisionSource;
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
    unsigned char unknown_154[36];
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
    float suspensionRate; // name inferred
    unsigned char unknown_484[4];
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

class Boat : public Vehicle {
public:
    void step();
    void stepPhysic();
    void UpdatePhysic(float elapsed);
    void _updateWaterSound();

    glitch::scene::ISceneNode *hullNode; // 0x81c
    glitch::scene::ISceneNode *waterNode;
    glitch::scene::ISceneNode *propellerNode;
    glitch::scene::ISceneNode *wakeParents[2]; // 0x828
    glitch::scene::ISceneNode *wakeNodes[2];
    int wakePool;
    bool unknown_83c;
    float leanStep; // 0x840, name inferred
    unsigned char unknown_844[56];
    float unknown_87c;
};

#endif
