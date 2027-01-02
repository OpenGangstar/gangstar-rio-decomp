// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/world/PhysicAttributes.cpp.
// Partial layout: field names without a known use follow Miami.
class b2World;
class b2Body;
class Vehicle;
class Character;

void DestroyBody(b2World *world, b2Body *&body, bool deleteUserData);

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};

template <class T> class aabbox3d {
public:
    bool overlapsXY(const aabbox3d &other) const
    {
        bool overlaps = false;
        if (MinEdge.X <= other.MaxEdge.X && MaxEdge.X >= other.MinEdge.X
            && MinEdge.Y <= other.MaxEdge.Y && MaxEdge.Y >= other.MinEdge.Y)
            overlaps = true;
        return overlaps;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
}

// With a shared copy GCC expands this test late and resolves its bool by jump threading. That moves blocks, so that
// the last branch of FindHeightWithCar() probably stays a real one until the final pass. Retail's order needs this.
extern template bool glitch::core::aabbox3d<float>::overlapsXY(const aabbox3d &) const;

typedef glitch::core::vector3d<float> vector3df;

// Region in the low half, material in three bits, surface in the rest.
class TriangleUID {
public:
    TriangleUID() : value(0xffffffff) {}

    union {
        unsigned int value;
        struct {
            unsigned short region;
            unsigned short material : 3;
            unsigned short surface : 13;
        };
    };
};

struct SurfaceRecord {
    unsigned char materials[36];
};

class PhysicMgr {
public:
    unsigned char unknown_00[12];
    SurfaceRecord *surfaces;
};

extern PhysicMgr gPhysicMgr;

class CollisionMesh {
public:
    const glitch::core::aabbox3d<float> &getAABB() const;
};

namespace glitch {
namespace core {
class quaternion;
}

namespace scene {
class ISceneNode;
}
}

class Rtti;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// Partial views.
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
    virtual const glitch::core::aabbox3d<float> *getBoundingBox();
};

class Vehicle : public LevelObject {
public:
    unsigned char unknown_04[156];
    CollisionMesh collisionMesh;
};

class Character : public LevelObject {
public:
    unsigned char unknown_04[1896];
    Vehicle *carUnderneath;
    unsigned char unknown_770[831];
    bool isOnCar;
};

struct Box2DUserInfo {
    LevelObject *object;
};

class b2Body {
public:
    unsigned char unknown_00[164];
    Box2DUserInfo *userData;
};

class PhysicAttributes {
public:
    static float getCarHeight(const vector3df &position, float height, Vehicle *vehicle, float maxHeight);

    static b2World *s_world;
};

class PhysicInfo {
public:
    enum { BODY_COUNT = 120 };

    PhysicInfo();
    ~PhysicInfo();
    void Reset(b2World *world);
    bool IsCurrentMaterialID(int index);
    void FindHeightWithCar(Character *character);

private:
    TriangleUID triangle;
    vector3df vertex0;
    vector3df vertex1;
    vector3df vertex2;
    vector3df normal;
    bool active;
    vector3df position; // Z is the height sentinel
    vector3df lastPosition;
    unsigned short pathEdge;
    TriangleUID pathTriangle;
    unsigned short lane;
    unsigned short unknown_5a;
    bool enteringIntersection;
    vector3df unknown_60;
    TriangleUID unknown_6c;
    b2Body *bodies[BODY_COUNT];
    bool onGround;
    bool wasOnGround;
    float maxHeight;
    vector3df planeNormal;
    float lowSentinel;
};

PhysicInfo::PhysicInfo()
{
    lowSentinel = -999999.0f;
    position.Z = 999999.0f;
    for (int i = 0; i < BODY_COUNT; ++i)
        bodies[i] = 0;
    Reset(0);
}

PhysicInfo::~PhysicInfo()
{
}

void PhysicInfo::Reset(b2World *world)
{
    triangle.value = 0xffffffff;
    vertex0 = vector3df(0, 0, 0);
    vertex1 = vector3df(0, 0, 0);
    vertex2 = vector3df(0, 0, 0);
    normal = vector3df(0, 0, 0);
    active = false;
    lastPosition = vector3df(0, 0, 0);
    pathEdge = 0xffff;
    pathTriangle.value = 0xffffffff;
    lane = 1;
    unknown_5a = 1;
    enteringIntersection = false;
    onGround = true;
    wasOnGround = true;
    maxHeight = 999999.0f;
    planeNormal = vector3df(0, 0, -1);
    if (world) {
        for (int i = 0; i < BODY_COUNT; ++i)
            DestroyBody(PhysicAttributes::s_world, bodies[i], true);
    }
}

bool PhysicInfo::IsCurrentMaterialID(int index)
{
    if (triangle.value == 0xffffffff)
        return false;
    return triangle.material == gPhysicMgr.surfaces[triangle.surface].materials[index];
}

// Raises lowSentinel to the roof of the car that the character stands on, or
// forgets the car when there is no height for the position.
void PhysicInfo::FindHeightWithCar(Character *character)
{
    Box2DUserInfo *info = character->getBody()->userData;
    character->carUnderneath->getBody();
    const glitch::core::aabbox3d<float> box = *info->object->getBoundingBox();
    glitch::core::aabbox3d<float> car;
    car = character->carUnderneath->collisionMesh.getAABB();
    if (box.overlapsXY(car)) {
        float height = PhysicAttributes::getCarHeight(character->GetPosition(), box.MaxEdge.Z,
                                                      character->carUnderneath, car.MinEdge.Z);
        if (height == -999999.0f) {
            character->isOnCar = false;
            character->carUnderneath = 0;
        } else {
            lowSentinel = height;
        }
    }
}
