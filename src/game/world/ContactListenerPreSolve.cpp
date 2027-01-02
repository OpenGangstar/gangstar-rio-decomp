// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// PreSolve of ContactListener, which needs the vehicle layouts instead of the Box2D vector types that
// ContactListener.cpp declares. Partial layouts: only the members used here have names, and the names of the members of
// the game classes are inferred. The virtual functions have the names and the parameters of the retail virtual table;
// their return types are inferred.

extern "C" float sqrtf(float value);
extern "C" float acosf(float value);

class b2Contact;
class Vehicle;

struct vector3df {
    vector3df() {}
    vector3df(const vector3df &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    float X, Y, Z;
};

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float Length() const { return sqrtf(x * x + y * y); }

    void operator+=(const b2Vec2 &v) { x += v.x; y += v.y; }
    float x, y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x + b.x, a.y + b.y); }
inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 b2Cross(float s, const b2Vec2 &a) { return b2Vec2(-s * a.y, s * a.x); }
inline float b2Dot(const b2Vec2 &a, const b2Vec2 &b) { return a.x * b.x + a.y * b.y; }

struct b2Mat22 {
    b2Vec2 col1, col2;
};

struct b2Transform {
    b2Vec2 position;
    b2Mat22 R;
};

struct ObjectType {
    unsigned char unknown_00[24];
    unsigned long long flags;
    bool isVehicle;
};

class LevelObject {
public:
    bool isVehicle() const { return type->isVehicle; }

    int unknown_00[19];
    const ObjectType *type;
    int metatype;
};

class Character {
public:
    bool isCurrentPlayer() const;
};

struct VehicleSlot {
    Character *character;
};

enum { VEHICLE_BEING_CRUSHED = 0x40000000 };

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

namespace Structs {
struct Vehicle;
}

class Box2DUserInfo;
class Rtti;
class TireSmoke;
class Trail;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

class Vehicle {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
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
    virtual vector3df GetFront() const;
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
    virtual bool mustProcessCollision() const;
    virtual void collision(float);

    void setCrashed();
    bool isBeingCrushed() const { return crushState || (flags & VEHICLE_BEING_CRUSHED); }
    void cleanupCrush();
    float getCrushAngle() const { return crushAngle; }
    bool canCrush() const { return isCrushing && getDriver(); }
    Character *getDriver() const { return passengerCount > 0 ? passengers->character : 0; }

    int unknown_004[65];
    int sensorContacts;
    unsigned char unknown_10c[604];
    bool isCrushing;
    bool isCrushable;
    unsigned char unknown_36a[10];
    int crushState; // Tested as an integer; may hold a pointer.
    unsigned char unknown_378[416];
    unsigned int flags;
    unsigned char unknown_51c[460];
    float crushSpeed;
    unsigned char unknown_6ec[16];
    float crushAngle;
    unsigned char unknown_700[108];
    LevelObject *lastHit;
    unsigned char unknown_770[96];
    int passengerCount;
    unsigned char unknown_7d4[8];
    VehicleSlot *passengers;
};

class Helicopter {
public:
    void cleanupRotorCollision();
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

struct Box2DUserInfo {
    LevelObject *object;
    int unknown_04[3];
    const short *surface;
};

struct b2Manifold {
    unsigned char unknown_00[76];
};

struct b2WorldManifold {
    void Initialize(const b2Manifold *manifold, const b2Transform &transformA, float radiusA,
                    const b2Transform &transformB, float radiusB);

    b2Vec2 normal;
    b2Vec2 points[2];
};
struct b2ContactImpulse;

class b2Shape {
public:
    enum Type { e_circle };
    virtual ~b2Shape();
    Type GetType() const { return type; }

    Type type;
    float radius;
};

class b2Body {
public:
    enum Type { e_staticBody };
    bool IsStatic() const { return type == e_staticBody; }
    Box2DUserInfo *GetUserData() const { return userData; }
    const b2Transform &GetTransform() const { return transform; }
    const b2Vec2 &GetPosition() const { return transform.position; }
    b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2 &point) const
    {
        b2Vec2 result = linearVelocity;
        result += b2Cross(angularVelocity, point - center);
        return result;
    }

private:
    int type;
    unsigned char unknown_04[8];
    b2Transform transform;
    unsigned char unknown_24[32];
    b2Vec2 center;
    unsigned char unknown_4c[8];
    b2Vec2 linearVelocity;
    float angularVelocity;
    unsigned char unknown_60[68];
    Box2DUserInfo *userData;
};

class b2Fixture {
public:
    b2Body *GetBody() const { return body; }
    const b2Shape *GetShape() const { return shape; }
    bool IsSensor() const { return isSensor; }

private:
    unsigned char unknown_00[32];
    b2Body *body;
    b2Shape *shape;
    unsigned char unknown_28[18];
    bool isSensor;
};

class b2Contact {
public:
    b2Fixture *GetFixtureA() const { return fixtureA; }
    b2Fixture *GetFixtureB() const { return fixtureB; }
    const b2Manifold *GetManifold() const { return &manifold; }

    unsigned char unknown_00[4];
    unsigned int flags;
    unsigned char unknown_08[40];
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
};

inline bool isVehicle(const LevelObject *object)
{
    return object && object->isVehicle();
}

inline LevelObject *getObject(const b2Fixture *fixture)
{
    const Box2DUserInfo *info = fixture->GetBody()->GetUserData();
    return info ? info->object : 0;
}

inline bool isRotor(const b2Fixture *fixture, const LevelObject *object)
{
    return fixture->IsSensor() && fixture->GetShape()->GetType() == b2Shape::e_circle
        && GameObjectManager::sGom.isHelicopter(object->metatype);
}

enum { CONTACT_DISABLED = 4 };

// The name is inferred. Retail expands this function twice; without always_inline GCC calls it.
__attribute__((always_inline)) inline float angleBetween(const b2Vec2 &a, const b2Vec2 &b)
{
    const float length = a.Length() * b.Length();
    if (length != 0.0f) {
        float cosine = b2Dot(a, b) / length;
        if (cosine > 1.0f)
            cosine = 1.0f;
        else if (cosine < -1.0f)
            cosine = -1.0f;
        return acosf(cosine);
    }
    return 0.0f;
}

inline bool areAnglesNearAxis(float first, float second, float limit)
{
    return (first < limit && second < limit) || (first > 3.14159265f - limit && second > 3.14159265f - limit);
}

void ContactListener::PreSolve(b2Contact *contact, const b2Manifold *)
{
    const b2Fixture *fixtureA = contact->GetFixtureA();
    const b2Fixture *fixtureB = contact->GetFixtureB();
    const b2Body *bodyA = fixtureA->GetBody();
    const b2Body *bodyB = fixtureB->GetBody();
    const Box2DUserInfo *infoA = bodyA->GetUserData();
    const Box2DUserInfo *infoB = bodyB->GetUserData();
    LevelObject *objectA = infoA->object;
    LevelObject *objectB = infoB->object;
    Vehicle *vehicleA = 0;
    Vehicle *vehicleB = 0;
    const bool isVehicleA = isVehicle(objectA);
    if (isVehicleA)
        vehicleA = reinterpret_cast<Vehicle *>(objectA);
    const bool isVehicleB = isVehicle(objectB);
    if (isVehicleB)
        vehicleB = reinterpret_cast<Vehicle *>(objectB);

    if (isVehicleA & isVehicleB) {
        Vehicle *crushing = 0;
        Vehicle *crushed = 0;
        b2Vec2 velocity;
        b2Vec2 position;
        bool found = false;
        if (vehicleA->isCrushing && vehicleA->getDriver()) {
            crushing = vehicleA;
            position = bodyA->GetPosition();
            velocity = bodyA->GetLinearVelocityFromWorldPoint(position);
            found = true;
        } else if (vehicleA->isCrushable) {
            crushed = vehicleA;
        }
        if (vehicleB->isCrushing && vehicleB->getDriver()) {
            crushing = vehicleB;
            position = bodyB->GetPosition();
            velocity = bodyB->GetLinearVelocityFromWorldPoint(position);
            found = crushed != 0;
        } else if (vehicleB->isCrushable) {
            crushed = vehicleB;
        } else {
            found = false;
        }
        if (!found || !crushed->isCrushable)
            return;
        bool pass = true;
        if (!crushed->isBeingCrushed()) {
            b2WorldManifold manifold;
            manifold.Initialize(contact->GetManifold(), bodyA->GetTransform(), fixtureA->GetShape()->radius,
                                bodyB->GetTransform(), fixtureB->GetShape()->radius);
            const b2Vec2 offset = manifold.points[0] - position;
            const b2Vec2 front(crushing->GetFront().X, crushing->GetFront().Y);
            const float movementAngle = angleBetween(front, velocity);
            const float contactAngle = angleBetween(offset, front);
            if (areAnglesNearAxis(movementAngle, contactAngle, crushing->getCrushAngle()))
                crushed->flags |= VEHICLE_BEING_CRUSHED;
            else
                pass = false;
        }
        if (pass)
            contact->flags &= ~CONTACT_DISABLED;
        else
            contact->flags |= CONTACT_DISABLED;
    } else if (isVehicleA | isVehicleB) {
        if (vehicleA)
            objectA = objectB;
        const Vehicle *vehicle = vehicleA ? vehicleA : vehicleB;
        const Box2DUserInfo *otherInfo = vehicleA ? infoB : infoA;
        if (!objectA && otherInfo->surface && *otherInfo->surface == 2 && vehicle->getDriver()
            && vehicle->getDriver()->isCurrentPlayer()) {
            if (vehicle->getSpeed() > vehicle->crushSpeed)
                contact->flags &= ~CONTACT_DISABLED;
        }
    }
}
