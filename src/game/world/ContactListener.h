#ifndef CONTACT_LISTENER_H
#define CONTACT_LISTENER_H

// Declarations that the large functions of ContactListener share. Partial layouts: only the members used there have
// names, and the names of the members of the game classes are inferred. The virtual functions of LevelObject, Character and
// Vehicle have the names and the parameters of the retail virtual tables; their return types are inferred. slot_XXX is a
// virtual function of another class with its offset in the vtable.

extern "C" float sinf(float value);
extern "C" float cosf(float value);
extern "C" float powf(float base, float exponent);
extern "C" float sqrtf(float value);

class Character;
class LevelObject;
class Vehicle;

namespace glitch {
namespace core {

// The arithmetic operators are calls in retail's ContactListener.
template <class T>
class vector3d {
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
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    vector3d<T> operator+(const vector3d<T> &other) const;
    vector3d<T> operator-(const vector3d<T> &other) const;
    vector3d<T> operator*(T scale) const;
    vector3d<T> &normalize();
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    T dotProduct(const vector3d<T> &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X;
    T Y;
    T Z;
};

template <class T>
class line3d {
public:
    line3d(const vector3d<T> &start, const vector3d<T> &end) : start(start), end(end) {}

    vector3d<T> start;
    vector3d<T> end;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis)
    {
        const float half = 0.5f * angle;
        const float sine = sinf(half);
        W = cosf(half);
        X = sine * axis.X;
        Y = sine * axis.Y;
        Z = sine * axis.Z;
        return *this;
    }
    vector3d<float> operator*(const vector3d<float> &vector) const;

    float X;
    float Y;
    float Z;
    float W;
};

}
}

typedef glitch::core::vector3d<float> Vector3;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    b2Vec2 operator-() const { return b2Vec2(-x, -y); }
    float LengthSquared() const { return x * x + y * y; }
    float Length() const { return sqrtf(x * x + y * y); }

    float x;
    float y;
};

inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 operator*(float scale, const b2Vec2 &a) { return b2Vec2(scale * a.x, scale * a.y); }
inline float b2Dot(const b2Vec2 &a, const b2Vec2 &b) { return a.x * b.x + a.y * b.y; }

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

inline b2Vec2 b2Mul(const b2Mat22 &A, const b2Vec2 &v)
{
    return b2Vec2(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
}

struct b2Transform {
    b2Vec2 position;
    b2Mat22 R;
};

struct BoundingBox {
    Vector3 getExtent() const { return max - min; }

    Vector3 min;
    Vector3 max;
};

// Flags and kind of an object type.
struct ObjectType {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[4];
    unsigned long long flags;
    unsigned char isVehicle; // Loaded once and reused as a byte in ProcessBeginContact.
};

class b2Body;

struct ObjectPhysics {
    unsigned char unknown_00[0x90];
    bool unknown_90;
};

class ILevelObject {
public:
    template <class T>
    bool is();
};

namespace glitch {
namespace collada {
class CColladaFactory;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObjectBasic;
struct Vehicle;
}

class Box2DUserInfo;
class Rtti;
class TireSmoke;
class Trail;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

class LevelObject : public ILevelObject {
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
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3 &);
    virtual void SetRotation(const Vector3 &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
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

    bool isVehicle() const { return type->isVehicle; }
    bool isHuman() const { return (type->flags & 2) != 0; }
    bool TestRay(const Vector3 &start, Vector3 direction, bool, bool, bool, bool, Vector3 *hitPosition, Vector3 *hitNormal,
                 class b2Fixture **fixture, int *material);

    unsigned char unknown_004[4];
    unsigned int objectFlags;
    unsigned char unknown_00c[32];
    struct ObjectPhysics *physics;
    unsigned char unknown_030[28];
    const ObjectType *type;
    int getMetatype() const { return metatype; }
    int metatype;
};

class AnimationManager {
public:
    struct Clip;
};

class SceneNode {
public:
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
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual const Vector3 &getPosition() const;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    Vector3 getLookAt() const;
    const Vector3 &getPosition() const;
    void setClimbingMode(bool climbing);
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
    virtual bool isCovered() const;

    // Names as in Character.h.
    static const unsigned long long STATE_IDLE = 1;
    static const unsigned long long STATE_EJECTED = 0x200000000ULL;

    bool canClimb(float height);
    void climb(float height, Vector3 direction);
    void hurdle(float height, float distance, Vector3 direction);
    bool isInWater() const;
    bool isCurrentPlayer() const;
    void onBumped(Character *other, Vector3 velocity);
    void collisionWithVehicle(Vehicle *vehicle, Vector3 velocity);
    void collisionWithTrainCar(class TrainCar *car, Vector3 velocity);
    bool setAnimation(int animation, float speed, int unknown,
                      bool (*callback)(Character *, AnimationManager::Clip), bool loop);
    static bool onAnimationEnd(Character *, AnimationManager::Clip);

    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    unsigned char unknown_054[0x430 - 0x54];
    SceneNode *attachNode;
    unsigned char unknown_434[0x554 - 0x434];
    bool isInCover;
    unsigned char unknown_555[0x5ac - 0x555];
    b2Fixture *coverFixture;
    bool isTouchingCover;
    unsigned char unknown_5b1[0x623 - 0x5b1];
    bool isHurdling;
    bool isClimbing;
    unsigned char unknown_625[0x638 - 0x625];
    int climbKind;
    unsigned char unknown_63c[4];
    float unknown_640;
    float climbHeight;
    float climbStep;
    float unknown_64c;
    int unknown_650;
    bool unknown_654;
    unsigned char unknown_655[3];
    float unknown_658;
    bool unknown_65c;
    unsigned char unknown_65d[3];
    float climbRotation;
    unsigned char unknown_664[6];
    bool unknown_66a;
    unsigned char unknown_66b[0x76c - 0x66b];
    LevelObject *climbedObject;
    unsigned char unknown_770[8];
    int climbState;
    unsigned char unknown_77c[0x8b8 - 0x77c];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[0x900 - 0x8c0];
    bool isTouchingObject;
    unsigned char unknown_901[0xaaf - 0x901];
    bool unknown_aaf;
};

class CollisionMesh {
public:
    bool intersectLine(const glitch::core::line3d<float> &line, float &position, Vector3 &hit, Vector3 *normal) const;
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
    virtual void setCollisionParams(Vector3 impact, Vector3 normal, int material, Vehicle *vehicle);
    virtual int mustProcessCollision() const;
    virtual void collision(float);
    virtual const char *getImpactSound(float speed, int material, Vehicle *vehicle) const;

    struct Seat {
        Character *occupant;
    };

    bool isInWater() const;
    void playHorn();
    void persistCollision(int kind, Vehicle *vehicle);
    Character *getDriver() const { return seatCount > 0 ? seats[0].occupant : 0; }

    unsigned char unknown_054[0x9c - 0x54];
    void *collisionSource;
    CollisionMesh collisionMesh;
    unsigned char unknown_0a1[0x108 - 0xa1];
    int sensorContacts;
    LevelObject *obstacle;
    bool unknown_110;
    unsigned char unknown_111[0x56d - 0x111];
    bool unknown_56d;
    unsigned char unknown_56e[0x5ec - 0x56e];
    int unknown_5ec;
    unsigned char unknown_5f0[0x7d0 - 0x5f0];
    int seatCount;
    unsigned char unknown_7d4[8];
    Seat *seats;
};

class b2Shape;

class Helicopter : public Vehicle {
public:
    void handleRotorCollision(LevelObject *object, b2Vec2 point, b2Shape *shape);
};

class Player : public Character {
public:
    static Player *s_player;

    unsigned char unknown_ab0[0xba0 - 0xab0];
    float unknown_ba0;
};

struct ObjectInfo {
    int unknown_00[4];
    int category;
    int unknown_14[9];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    bool isHelicopter(int metatype) const { return infos[metatype].category == 7; }

private:
    int unknown_00[4];
    ObjectInfo *infos;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

struct Box2DUserInfo {
    LevelObject *object;
    int unknown_04[3];
    struct DestructibleSegment *segment;
};

struct b2Manifold {
    int unknown_00;
};
struct b2ContactImpulse;

struct b2WorldManifold {
    void Initialize(const b2Manifold *manifold, const b2Transform &transformA, float radiusA,
                    const b2Transform &transformB, float radiusB);

    b2Vec2 normal;
    b2Vec2 points[2];
};

class b2Shape {
public:
    enum Type { e_circle, e_polygon };
    virtual ~b2Shape();
    Type GetType() const { return type; }

    Type type;
    float radius;
};

class b2PolygonShape : public b2Shape {
public:
    unsigned char unknown_0c[0x34 - 0x0c];
    b2Vec2 firstNormal;
};

class b2Body {
public:
    Box2DUserInfo *GetUserData() const { return userData; }
    const b2Transform &GetTransform() const { return transform; }
    const b2Vec2 &GetPosition() const { return transform.position; }
    const b2Vec2 &GetLinearVelocity() const { return linearVelocity; }
    float GetMass() const { return mass; }
    const b2Fixture *GetFixtureList() const { return fixtures; }
    void SetLinearVelocity(const b2Vec2 &velocity)
    {
        if (type == 0)
            return;
        if (b2Dot(velocity, velocity) > 0.0f)
            WakeUp();
        linearVelocity = velocity;
    }
    void WakeUp(); // Without a symbol in retail (0x41a180); the name comes from Box2D.

    int type;
    unsigned char unknown_04[8];
    b2Transform transform;
    unsigned char unknown_24[0x54 - 0x24];
    b2Vec2 linearVelocity;
    unsigned char unknown_5c[0x78 - 0x5c];
    b2Fixture *fixtures;
    unsigned char unknown_7c[0x88 - 0x7c];
    float mass;
    unsigned char unknown_8c[0xa4 - 0x8c];
    Box2DUserInfo *userData;
};

class b2Fixture {
public:
    b2Body *GetBody() const { return body; }
    b2Shape *GetShape() const { return shape; }
    bool IsSensor() const { return isSensor; }
    float GetRestitution() const { return restitution; }

private:
    unsigned char unknown_00[32];
    b2Body *body;
    b2Shape *shape;
    float friction;
    float restitution;
    unsigned char unknown_30[10];
    bool isSensor;
};

class b2Contact {
public:
    b2Fixture *GetFixtureA() const { return fixtureA; }
    b2Fixture *GetFixtureB() const { return fixtureB; }
    void GetWorldManifold(b2WorldManifold *worldManifold) const
    {
        const b2Body *bodyA = fixtureA->GetBody();
        const b2Body *bodyB = fixtureB->GetBody();
        const b2Shape *shapeA = fixtureA->GetShape();
        const b2Shape *shapeB = fixtureB->GetShape();
        worldManifold->Initialize(&manifold, bodyA->GetTransform(), shapeA->radius, bodyB->GetTransform(),
                                  shapeB->radius);
    }

private:
    unsigned char unknown_00[48];
    b2Fixture *fixtureA;
    b2Fixture *fixtureB;
    b2Manifold manifold;
};

class ContactListener {
public:
    virtual ~ContactListener();
    virtual void BeginContact(b2Contact *contact);
    virtual void PersistContact(b2Contact *contact);
    virtual void EndContact(b2Contact *contact);
    virtual void PreSolve(b2Contact *contact, const b2Manifold *oldManifold);
    virtual void PostSolve(b2Contact *contact, const b2ContactImpulse *impulse);

    bool ProcessBeginContact(b2Fixture *fixture, b2Fixture *other, b2Vec2 &point, b2Vec2 &normal, b2Vec2 &velocity);
    void checkForClimbingAndHurdle(b2Contact *contact, b2Vec2 &normal, b2Fixture *fixture, Box2DUserInfo *info,
                                   Box2DUserInfo *otherInfo, LevelObject *object, LevelObject *other);
};

inline bool isRotor(const b2Fixture *fixture, const LevelObject *object)
{
    return fixture->IsSensor() && fixture->GetShape()->GetType() == b2Shape::e_circle
        && GameObjectManager::sGom.isHelicopter(object->metatype);
}

#endif
