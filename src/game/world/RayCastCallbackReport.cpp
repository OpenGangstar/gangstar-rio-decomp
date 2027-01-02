// FLAGS: -O3 -fno-strict-aliasing

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    vector3d operator-(const vector3d &other) const;
    vector3d &normalize();
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X;
    T Y;
    T Z;
};

}

}

typedef glitch::core::vector3d<float> vector3df;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b)
{
    return b2Vec2(a.x + b.x, a.y + b.y);
}

inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b)
{
    return b2Vec2(a.x - b.x, a.y - b.y);
}

inline b2Vec2 operator*(float scale, const b2Vec2 &a)
{
    return b2Vec2(scale * a.x, scale * a.y);
}

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

struct b2Transform {
    b2Vec2 position;
    b2Mat22 R;
};

inline b2Vec2 b2Mul(const b2Mat22 &matrix, const b2Vec2 &v)
{
    return b2Vec2(matrix.col1.x * v.x + matrix.col2.x * v.y, matrix.col1.y * v.x + matrix.col2.y * v.y);
}

inline b2Vec2 b2Mul(const b2Transform &transform, const b2Vec2 &v)
{
    return transform.position + b2Mul(transform.R, v);
}

// Box2D has a maximum fraction here; the game stores the heights of both ends instead. Names inferred.
struct b2RayCastInput {
    b2Vec2 p1;
    b2Vec2 p2;
    float z1;
    float z2;
};

class b2Shape {
public:
    enum Type { e_circle = 0 };

    virtual ~b2Shape();
    virtual b2Shape *Clone(void *allocator) const;
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;

    Type type;
    float radius;
};

class b2CircleShape : public b2Shape {
public:
    b2Vec2 center;
    float bottom; // names of the two heights inferred
    float top;
};

class b2Body {
public:
    b2Vec2 GetZSpanFromPoint(b2Shape *shape, const b2Vec2 &point) const;
    const b2Transform &GetTransform() const { return transform; }
    void *GetUserData() const { return userData; }

private:
    unsigned char unknown_00[12];
    b2Transform transform;
    unsigned char unknown_24[128];
    void *userData;
};

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Fixture {
public:
    b2Body *GetBody() const { return body; }
    b2Shape *GetShape() const { return shape; }
    const b2Filter &GetFilterData() const { return filter; }
    bool IsSensor() const { return sensor; }
    bool TestPoint(const b2Vec2 &point) const { return shape->TestPoint(body->GetTransform(), point); }

private:
    unsigned char unknown_00[32];
    b2Body *body;
    b2Shape *shape;
    unsigned char unknown_28[12];
    b2Filter filter;
    bool sensor;
};

struct ObjectInfo { // name and members inferred
    bool hasFlags(unsigned long long mask) const { return (flags & mask) != 0; }

    unsigned char unknown_00[24];
    unsigned long long flags;
    bool unknown_20;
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
class LevelObject;
class Rtti;
class Vehicle;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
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
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
    virtual void SetPosition(const vector3df &);
    virtual void SetRotation(const vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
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

    unsigned char unknown_04[72];
    ObjectInfo *info;
    unsigned char unknown_50[76];
    int unknown_9c;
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
    virtual LevelObject *getVehicle() const;
};

// What a body's user data points at. Name and members inferred.
struct Box2DUserInfo {
    LevelObject *object;
    unsigned char unknown_04[12];
    short *kind;
};

class b2RayCastCallback {
public:
    virtual ~b2RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const b2RayCastInput &input, int child) = 0;
};

class RayCastCallback : public b2RayCastCallback {
public:
    virtual ~RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const b2RayCastInput &input, int child);

    // Names of both tests inferred.
    bool isInsideObject(const Box2DUserInfo *user) const
    {
        return unknown_14 && user && user->object && user->object->info->unknown_20 && user->object->unknown_9c;
    }
    bool isIgnoredKind(const Box2DUserInfo *user) const { return unknown_15 && user->kind && *user->kind == 2; }
    LevelObject *GetIgnored() const { return ignored; } // name inferred

private:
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

// Keeps the closest fixture that the ray meets within its height span, or through the bottom or top of a circle.
float RayCastCallback::ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                     const b2RayCastInput &input, int child)
{
    const Box2DUserInfo *user = static_cast<Box2DUserInfo *>(fixture->GetBody()->GetUserData());
    if (user) {
        LevelObject *object = user->object;
        if (object == GetIgnored())
            return -1.0f;
        if (ignored->info->hasFlags(2) && object && object == static_cast<Character *>(ignored)->getVehicle())
            return -1.0f;
    }
    if (isInsideObject(user))
        return -1.0f;
    if ((fixture->GetFilterData().categoryBits == 0 && fixture->GetFilterData().maskBits == 0)
        || (fixture->IsSensor() && user->object))
        return -1.0f;
    if (isIgnoredKind(user))
        return -1.0f;
    const b2Vec2 span = fixture->GetBody()->GetZSpanFromPoint(fixture->GetShape(), point);
    const float height = startHeight + (endHeight - startHeight) * fraction;
    if (span.x > height || span.y < height) {
        if (fixture->GetShape()->type != b2Shape::e_circle)
            return -1.0f;
        const b2CircleShape *circle = static_cast<const b2CircleShape *>(fixture->GetShape());
        const b2Vec2 center = b2Mul(fixture->GetBody()->GetTransform(), circle->center);
        const vector3df up(0.0f, 0.0f, 1.0f);
        vector3df high;
        vector3df low;
        vector3df plane(0.0f, 0.0f, 0.0f);
        if (input.z1 > input.z2) {
            high = vector3df(input.p1.x, input.p1.y, input.z1);
            low = vector3df(input.p2.x, input.p2.y, input.z2);
            plane.set(center.x, center.y, circle->top);
        } else {
            low = vector3df(input.p1.x, input.p1.y, input.z1);
            high = vector3df(input.p2.x, input.p2.y, input.z2);
            plane.set(center.x, center.y, circle->bottom);
        }
        const float slope = up.dotProduct((low - high).normalize());
        const float distance = up.dotProduct(high - plane);
        if (slope == 0.0f || distance == 0.0f)
            return -1.0f;
        fraction = distance / slope;
        if (!fixture->GetShape()->TestPoint(fixture->GetBody()->GetTransform(),
                                            input.p1 + fraction * (input.p2 - input.p1)))
            return -1.0f;
    }
    this->fixture = fixture;
    this->normal = normal;
    this->fraction = fraction;
    this->child = child;
    return fraction;
}
