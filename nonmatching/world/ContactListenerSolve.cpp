// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING EndContact: 14 of 149 words; only the place of the block that returns "crushed != 0" differs.

// EndContact of ContactListener, which needs the vehicle layouts instead of the Box2D vector types that
// ContactListener.cpp declares. Partial layouts: only the members used here have names, and the names of the members of
// the game classes are inferred.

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

class Vehicle {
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
    virtual void slot_0a4();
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
    virtual void slot_0f8();
    virtual void slot_0fc();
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
    virtual void slot_138();
    virtual void slot_13c();
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual void slot_164();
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
    virtual bool canTakeImpulse();
    virtual void takeImpulse(float impulse);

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
    } else if (objectB && objectA && objectA->isVehicle() && objectB->isVehicle()) {
        Vehicle *crushing = 0;
        Vehicle *crushed = 0;
        if (getCrushPair(reinterpret_cast<Vehicle *>(objectA), reinterpret_cast<Vehicle *>(objectB), crushing, crushed))
            crushing->cleanupCrush();
    }
}
