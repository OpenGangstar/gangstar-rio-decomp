// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=712
//
// LevelObject::TestRay, apart from LevelObject.cpp because it needs the classes below and its own limits.
// The two --param limits are fitted stand-ins: they let GCC expand the same vector operators as retail. The file also
// has three fitted copies in the vector class and one branch hint, each with a comment. It needs every one of them.
// Partial layouts; members named unknown_ and most other member names are inferred.

namespace glitch {
namespace core {

template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    // Name inferred. The copy is fitted; it starts a new block in front of the stores.
    static vector3d make(T x, T y, T z)
    {
        const vector3d result(x, y, z);
        return vector3d(result);
    }
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        // Fitted copy; the own vector is read before the other.
        const vector3d old(*this);
        return make(old.X + other.X, old.Y + other.Y, old.Z + other.Z);
    }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(const T value) const
    {
        vector3d result(*this);
        return result *= value;
    }
    vector3d operator/(const T value) const
    {
        vector3d result(*this);
        const T inverse = T(1) / value;
        return result *= inverse;
    }
    vector3d &operator+=(const vector3d &other)
    {
        // Fitted copy; it puts the reads and the sums into separate blocks.
        const vector3d old(*this);
        X = old.X + other.X;
        Y = old.Y + other.Y;
        Z = old.Z + other.Z;
        return *this;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d &operator*=(const T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    T getLength() const { return __builtin_sqrtf(X * X + Y * Y + Z * Z); }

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

}

namespace video {

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r;
            unsigned char g;
            unsigned char b;
            unsigned char a;
        };
        unsigned int color;
    };
};

}
}

// Stand-ins: the explicit instances delay the expansion of these three operators, so that GCC calls and inlines them
// where retail does.
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator/(const float) const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator*(const float) const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator+(
    const glitch::core::vector3d<float> &) const;

typedef glitch::core::vector3d<float> Vector3;

class b2Fixture;

namespace GS3DStuff {
void draw3DLineBuffered(const Vector3 &start, const Vector3 &end, glitch::video::SColor color);
void drawShape(b2Fixture *fixture, glitch::video::SColor color);
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

struct b2Transform {
    b2Vec2 position;
    float rotation[4];
};

class b2Shape {
public:
    virtual ~b2Shape();
    virtual b2Shape *Clone(void *allocator) const;
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;
};

class b2Body {
public:
    b2Vec2 GetZSpanFromPoint(b2Shape *shape, const b2Vec2 &point) const;
    const b2Transform &GetTransform() const { return transform; }
    b2Fixture *GetFixtureList() const { return fixtures; }

private:
    unsigned char unknown_00[12];
    b2Transform transform;
    unsigned char unknown_24[84];
    b2Fixture *fixtures;
};

// The game adds the height span to the bounds of Box2D.
struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float bottom;
    float top;
};

class b2Fixture {
public:
    const b2AABB &GetAABB() const { return bounds; }
    b2Fixture *GetNext() const { return next; }
    b2Body *GetBody() const { return body; }
    b2Shape *GetShape() const { return shape; }
    bool IsSensor() const { return sensor; }
    bool TestPoint(const b2Vec2 &point) const { return shape->TestPoint(body->GetTransform(), point); }

private:
    b2AABB bounds;
    unsigned char unknown_18[4];
    b2Fixture *next;
    b2Body *body;
    b2Shape *shape;
    unsigned char unknown_28[18];
    bool sensor;
};

class b2RayCastCallback {
public:
    virtual ~b2RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const void *input, int child) = 0; // The input is not needed here.
};

class b2World {
public:
    void RayCast(b2RayCastCallback *callback, const b2Vec2 &from, const b2Vec2 &to, float startHeight,
                 float endHeight) const;
};

class LevelObject;

class RayCastCallback : public b2RayCastCallback {
public:
    RayCastCallback();
    virtual ~RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const void *input, int child);
    // Name inferred; retail has no copy of its own.
    void reset(LevelObject *object, bool vehicles, bool kind)
    {
        ignored = object;
        fixture = 0;
        fraction = 1.0f;
        unknown_14 = vehicles;
        unknown_15 = kind;
    }

    LevelObject *ignored;
    b2Fixture *fixture;
    b2Vec2 normal;
    bool unknown_14;
    bool unknown_15;
    float startHeight;
    float endHeight;
    float fraction;
    int child;
};

class PhysicAttributes {
public:
    bool IntersectSegmentWithHeightMap(const Vector3 &start, const Vector3 &direction, Vector3 *hitPoint,
                                       Vector3 *hitNormal, bool unknown);

    static b2World *s_world;
};

class CollisionMesh {
public:
    bool intersectLine(const glitch::core::line3d<float> &line, float &fraction, Vector3 &point, Vector3 *normal) const;
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int kind) const;
};

struct MetatypeInfo {
    unsigned char unknown_00[24];
    unsigned long long kinds; // Bits for the classes of the object; meaning inferred.
    bool unknown_20;
};

extern bool gDebugTestRay;

class Vehicle;

// Base with the description of the type; the cast back to the object is inferred.
class TypedObject {
public:
    bool isCharacter() const { return (metatypeInfo->kinds & 2) != 0; }
    bool isVehicle() const { return metatypeInfo->unknown_20; }
    bool isKind8() const { return (metatypeInfo->kinds & 8) != 0; }
    LevelObject *asKind8();
    bool castToVehicle(LevelObject *&vehicle);

protected:
    MetatypeInfo *metatypeInfo;
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
}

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
}

class Character;
class Rtti;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObjectBase {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObjectBase();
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

    // The slots from here on belong to Character. They stand in this view because the function calls getVehicle() on itself.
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

    LevelObject *GetNext() const { return next; }

protected:
    void *unknown_04;
    int flags;
    GameObjectManager *manager;
    int unknown_10;
    LevelObject *next;
    unsigned char unknown_18[20];
    PhysicAttributes *physics;
    unsigned char unknown_30[28];
};

class LevelObject : public LevelObjectBase, public TypedObject {
public:
    bool TestRay(const Vector3 &start, Vector3 direction, bool vehicles, bool unknown, bool kind, bool objects,
                 Vector3 *hitPoint, Vector3 *hitNormal, b2Fixture **hitFixture, int *hitChild);
    // Inferred. The test of the collision node is real, but the enum is a disguised branch hint: compared with a
    // constant other than 0, the result gives the call of getVehicle() its low estimate. It is the one branch hint of
    // this function.
    enum CollisionType { COLLISION_NONE, COLLISION_MESH };
    CollisionType getCollisionType() const
    {
        return collisionNode ? COLLISION_MESH : COLLISION_NONE;
    }

    unsigned char unknown_50[76];
    void *collisionNode;
    CollisionMesh mesh;
};

inline LevelObject *TypedObject::asKind8()
{
    return isKind8() ? static_cast<LevelObject *>(this) : 0;
}

inline bool TypedObject::castToVehicle(LevelObject *&vehicle)
{
    if (!isVehicle())
        return false;
    vehicle = static_cast<LevelObject *>(this);
    return true;
}

// Box2D works in meters, the game in centimeters. Name inferred; the inlined call keeps the estimates of the vertical
// test.
inline float toMeters(float value)
{
    return value / 100.0f;
}

// Tests a ray against vehicles and fixtures of the listed objects, the physics world and the ground.
bool LevelObject::TestRay(const Vector3 &start, Vector3 direction, bool vehicles, bool unknown, bool kind,
                          bool objects, Vector3 *hitPoint, Vector3 *hitNormal, b2Fixture **hitFixture, int *hitChild)
{
    if (gDebugTestRay)
        GS3DStuff::draw3DLineBuffered(start, start + direction, glitch::video::SColor(255, 0, 0, 255));

    glitch::core::line3d<float> line(start, start + direction);
    const b2Vec2 from(start.X / 100.0f, start.Y / 100.0f);
    b2Vec2 to;
    to.y = line.end.Y / 100.0f;
    to.x = line.end.X / 100.0f;
    const float bottom = direction.Z > 0.0f ? start.Z : line.end.Z;
    const float top = direction.Z > 0.0f ? line.end.Z : start.Z;
    float fraction = 1.0f;
    if (objects) {
        for (LevelObject *object = manager->GetFirst(0); object; object = object->GetNext()) {
            LevelObject *vehicle = 0;
            if (!object->isCharacter() && !object->castToVehicle(vehicle)) {
                LevelObject *other = object->asKind8();
                if (!other)
                    continue;
            }
            if (object == this)
                continue;
            if (vehicles && vehicle) {
                if (vehicle->getCollisionType() == COLLISION_MESH
                    && !(isCharacter() && vehicle == reinterpret_cast<LevelObject *>(getVehicle()))) {
                    Vector3 point;
                    Vector3 normal;
                    float distance = 1.0f;
                    if (vehicle->mesh.intersectLine(line, distance, point, &normal) && distance < fraction) {
                        fraction = distance;
                        if (hitPoint)
                            *hitPoint = point;
                        if (hitNormal)
                            *hitNormal = normal;
                        if (hitFixture)
                            *hitFixture = vehicle->getBody()->GetFixtureList();
                    }
                }
            } else if (object->getBody()) {
                for (b2Fixture *fixture = object->getBody()->GetFixtureList(); fixture; fixture = fixture->GetNext()) {
                    if (fixture->IsSensor())
                        continue;
                    const b2AABB &bounds = fixture->GetAABB();
                    if (bounds.lowerBound.x < from.x && bounds.upperBound.x > from.x && bounds.lowerBound.y < from.y
                        && bounds.upperBound.y > from.y && bottom > bounds.bottom * 100.0f && top < bounds.top * 100.0f
                        && bounds.lowerBound.x < to.x && bounds.upperBound.x > to.x && bounds.lowerBound.y < to.y
                        && bounds.upperBound.y > to.y) {
                        if (fixture->TestPoint(from)) {
                            if (fixture->TestPoint(to)) {
                                const b2Vec2 span = fixture->GetBody()->GetZSpanFromPoint(fixture->GetShape(), from);
                                const float low = span.x * 100.0f;
                                const float high = span.y * 100.0f;
                                if (top > low && bottom < high) {
                                    if (direction.Z > 0.0f) {
                                        if (bottom < low) {
                                            const float distance = (low - bottom) / direction.Z;
                                            if (distance < fraction) {
                                                fraction = distance;
                                                if (hitPoint)
                                                    *hitPoint = Vector3(start.X, start.Y, low);
                                                if (hitNormal)
                                                    *hitNormal = Vector3(0.0f, 0.0f, -1.0f);
                                                if (hitFixture)
                                                    *hitFixture = fixture;
                                            }
                                        } else if (fraction > 0.0f) {
                                            fraction = 0.0f;
                                            if (hitPoint)
                                                *hitPoint = Vector3(start.X, start.Y, bottom);
                                            if (hitNormal)
                                                *hitNormal = Vector3(0.0f, 0.0f, 1.0f);
                                            if (hitFixture)
                                                *hitFixture = fixture;
                                        }
                                    } else if (top > high) {
                                        const float distance = (top - span.y * 100.0f) / direction.Z;
                                        if (distance < fraction) {
                                            fraction = distance;
                                            if (hitPoint)
                                                *hitPoint = Vector3(start.X, start.Y, high);
                                            if (hitNormal)
                                                *hitNormal = Vector3(0.0f, 0.0f, 1.0f);
                                            if (hitFixture)
                                                *hitFixture = fixture;
                                        }
                                    } else if (fraction > 0.0f) {
                                        fraction = 0.0f;
                                        if (hitPoint)
                                            *hitPoint = Vector3(start.X, start.Y, top);
                                        if (hitNormal)
                                            *hitNormal = Vector3(0.0f, 0.0f, 1.0f);
                                        if (hitFixture)
                                            *hitFixture = fixture;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    if ((toMeters(direction.X) == 0.0f && toMeters(direction.Y) == 0.0f) || !objects)
        return physics->IntersectSegmentWithHeightMap(
                   start, Vector3::make(direction.X * fraction, direction.Y * fraction, direction.Z * fraction),
                   hitPoint, hitNormal, true)
               && fraction == 1.0f;
    Vector3 step(direction);
    direction = Vector3(step.X * fraction, step.Y * fraction, step.Z * fraction);
    step = direction;
    const float length = step.getLength();
    if (length > 0.0f)
        step = direction / length * 2000.0f;
    Vector3 position(start);
    position -= step;
    float travelled = 0.0f;
    int count = 0;
    RayCastCallback callback;
    callback.reset(this, vehicles, kind);
    b2World *const world = PhysicAttributes::s_world;
    b2Vec2 segmentStart;
    b2Vec2 segmentEnd;
    while (travelled < length - 1.0f) {
        travelled += 2000.0f;
        ++count;
        position += step;
        if (travelled >= length - 1.0f)
            step = direction / length * (length - (travelled - 2000.0f));
        callback.reset(this, vehicles, kind);
        Vector3 end(position);
        end += step;
        callback.startHeight = position.Z / 100.0f;
        callback.endHeight = end.Z / 100.0f;
        segmentStart.x = position.X / 100.0f;
        segmentStart.y = position.Y / 100.0f;
        segmentEnd.x = end.X / 100.0f;
        segmentEnd.y = end.Y / 100.0f;
        world->RayCast(&callback, segmentStart, segmentEnd, callback.startHeight, callback.endHeight);
        if (callback.fraction < 1.0f && callback.fraction >= 0.0f) {
            if (hitPoint)
                *hitPoint = position + step * callback.fraction;
            if (hitNormal)
                *hitNormal = Vector3(callback.normal.x, callback.normal.y, 0.0f);
            if (hitFixture)
                *hitFixture = callback.fixture;
            if (hitChild)
                *hitChild = callback.child;
            break;
        }
    }
    if (gDebugTestRay && hitFixture) {
        b2Fixture *const hit = *hitFixture;
        if (hit)
            GS3DStuff::drawShape(hit, glitch::video::SColor(255, 0, 0, 255));
    }
    if (callback.fraction < 1.0f)
        return physics->IntersectSegmentWithHeightMap(
                   start, direction / length * 2000.0f * float(count - 1) + step * callback.fraction, hitPoint,
                   hitNormal, unknown)
               && callback.fraction == 1.0f;
    return physics->IntersectSegmentWithHeightMap(start, direction, hitPoint, hitNormal, unknown)
           && fraction == 1.0f;
}
