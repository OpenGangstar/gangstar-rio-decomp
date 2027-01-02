// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// EndContact of ContactListener, which needs the vehicle layouts instead of the Box2D vector types that
// ContactListener.cpp declares. Partial layouts: only the members used here have names, and the names of the members of
// the game classes are inferred. The virtual functions have the names and the parameters of the retail virtual table;
// their return types are inferred.

class b2Contact;
class Vehicle;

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

struct VehicleSlot {
    Vehicle *vehicle;
};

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
class Character;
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
    void cleanupCrush();

    int unknown_004[65];
    int sensorContacts;
    unsigned char unknown_10c[604];
    bool isCrushing;
    bool isCrushable;
    unsigned char unknown_36a[1026];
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
};

struct b2Manifold;
struct b2ContactImpulse;

class b2Shape {
public:
    enum Type { e_circle };
    virtual ~b2Shape();
    Type GetType() const { return type; }

private:
    Type type;
};

class b2Body {
public:
    enum Type { e_staticBody };
    bool IsStatic() const { return type == e_staticBody; }
    Box2DUserInfo *GetUserData() const { return userData; }

private:
    int type;
    unsigned char unknown_04[160];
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
    float GetNormalImpulse() const { return normalImpulse; }

private:
    unsigned char unknown_00[48];
    b2Fixture *fixtureA;
    b2Fixture *fixtureB;
    float localPoint[2];
    float normalImpulse;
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

inline bool getCrushPair(Vehicle *vehicleA, Vehicle *vehicleB, Vehicle *&crushing, Vehicle *&crushed)
{
    if (vehicleA->isCrushing)
        crushing = vehicleA;
    else if (vehicleA->isCrushable)
        crushed = vehicleA;
    if (!vehicleB->isCrushing) {
        if (!vehicleB->isCrushable)
            return false;
        crushed = vehicleB;
        return crushing != 0;
    }
    crushing = vehicleB;
    return crushed != 0;
}

void ContactListener::EndContact(b2Contact *contact)
{
    const b2Fixture *fixtureA = contact->GetFixtureA();
    LevelObject *objectA = getObject(fixtureA);
    const b2Fixture *fixtureB = contact->GetFixtureB();
    LevelObject *objectB = getObject(fixtureB);

    if (isRotor(fixtureA, objectA)) {
        if (!fixtureB->IsSensor())
            reinterpret_cast<Helicopter *>(objectA)->cleanupRotorCollision();
    } else if (isRotor(fixtureB, objectB)) {
        if (!fixtureA->IsSensor())
            reinterpret_cast<Helicopter *>(objectB)->cleanupRotorCollision();
    } else if (fixtureA->IsSensor() && objectA && objectA->isVehicle() && objectB) {
        if (!fixtureB->IsSensor() && (objectB->isVehicle() || (objectB->type->flags & 2)))
            --reinterpret_cast<Vehicle *>(objectA)->sensorContacts;
    } else if (fixtureB->IsSensor() && objectB && objectB->isVehicle() && objectA) {
        if (!fixtureA->IsSensor() && (objectA->isVehicle() || (objectA->type->flags & 2)))
            --reinterpret_cast<Vehicle *>(objectB)->sensorContacts;
    } else if (objectA && objectB) {
        if (!objectA->isVehicle() || !objectB->isVehicle())
            return;
        Vehicle *crushing = 0;
        Vehicle *crushed = 0;
        if (getCrushPair(reinterpret_cast<Vehicle *>(objectA), reinterpret_cast<Vehicle *>(objectB), crushing, crushed))
            crushing->cleanupCrush();
    }
}
