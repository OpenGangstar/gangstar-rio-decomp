// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING PreSolve: 1080 of 1080 bytes, 7 of 270 words differ, first at +0x280. All blocks, calls and registers agree.
// Left: the two results of getFront() have each other's stack slot (+0x280, +0x2a0, +0x2a8, +0x2b8), and three products have
// their operands exchanged (+0x368, +0x3e8, +0x3ec): retail has the front below the movement and the offset.
// What GCC decided: it puts the operand with the lower SSA version first. The angles must be locals of PreSolve itself: then
// they have lower versions than the limit, which comes from an inlined getter. In an inline function with the whole
// calculation (the form before round 15) everything gets a new version in the order of the text, and both compares with
// the limit are exchanged.
// Proved: the crush state is tested as an integer (a pointer gives 15% and moves the blocks); the result of the test goes
// through a local ("pass"), which gives retail's block order without a function that returns early; the choice of the pair
// stands in PreSolve itself; angleBetween tests for a length other than zero; the ground case assigns the first object.
// Without always_inline GCC calls angleBetween, which retail expands twice.
// Tried before round 15: exchanged arguments, limit as a value or reference, a separate function for the angles, order of
// the offset and the front, accessors for the vehicle's members, and copy constructors of b2Vec2.
// Round 15, six searches (264 forms). 1. Arguments by value, locals declared first, repeated getters: no change.
// 2. A second inline function for the two angles: no change. 3. More copies of the vectors: GetPosition() by value corrects
// the first product in the old form. 4. The same with more copies: no change. 5. The inline function kept and therefore
// copied in late: the blocks move. 6. The calculation in PreSolve with six forms of the test and four of the end: the form
// with "pass" is this file; the three others move the blocks (1072 to 1084 bytes).
// Next: forms of getFrontDirection() and of the two vectors on top of this file; the slots depend on the order in which the
// two results of getFront() are created.

// PreSolve of ContactListener, which needs the vehicle layouts instead of the Box2D vector types that
// ContactListener.cpp declares. Partial layouts: only the members used here have names, and the names of the members of
// the game classes are inferred.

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
    virtual vector3df getFront() const;
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual float getSpeed() const;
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
    b2Vec2 GetPosition() const { return transform.position; }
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

inline b2Vec2 getFrontDirection(const Vehicle *vehicle)
{
    return b2Vec2(vehicle->getFront().X, vehicle->getFront().Y);
}

inline bool canStartCrush(const Vehicle *vehicle)
{
    return !vehicle->isBeingCrushed();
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
        b2Vec2 position;
        b2Vec2 velocity;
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
        if (canStartCrush(crushed)) {
            b2WorldManifold manifold;
            manifold.Initialize(contact->GetManifold(), bodyA->GetTransform(), fixtureA->GetShape()->radius,
                                bodyB->GetTransform(), fixtureB->GetShape()->radius);
            const b2Vec2 offset = manifold.points[0] - position;
            const b2Vec2 front = getFrontDirection(crushing);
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
