// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: FindHeightWithCar only: 5 of 69 words differ, all in the order of independent moves. Retail loads r3 last
// among the arguments of getCarHeight, and clears r3 after the store of lowSentinel. Both follow from one decision:
// here GCC makes the last branch conditional before the second scheduling pass (dump ce3), so the later conditional
// "mov r3, #0" counts as a dependent of the argument move and both moves of r3 go first. In retail the branch must
// have become conditional only in the final pass. No source form was found that delays it. Assigning the box of the car
// instead of constructing it gives the order of the loads. Tried: references, forms of the overlap test, of the final
// branch, of the order of its stores and of the arguments, and single optimization flags.
// Round 11, one attempt: 34 more forms of the last branch (early returns, a named bool, two separate tests, a helper
// for the two stores), also with -O2, give the same five words. -fno-if-conversion2 keeps a real branch (284 bytes).
// Round 12, one attempt: -finline-limit=300 and -fno-unit-at-a-time, and helpers that are expanded early or late for the
// end of the function and for the constants, change nothing.
// Round 13, two attempts: with the store of lowSentinel as the first branch, -fno-if-conversion2 and -fno-reorder-blocks
// leave one different word (+0xf4, "strne r0" instead of "fstsne s15"). So retail still had a real branch during the
// second scheduling pass. Twelve forms with goto, loops, flags and a switch did not give it without these flags.
// Round 14, three attempts: two separate tests keep a real branch until the final pass, but GCC also keeps the second
// test (284 bytes). Helpers that store, or that return a value from both branches, give five or seven different words.
// Round 17, two attempts: separate guards or a bool in front of the call (two to four tests) give 280 bytes; the overlap test
// as a guard with nine forms of the end gives the same five words at best.
// Round 21, five attempts. Accessors, a null test in front of the call, copies, a repeated or folded test, two identical stores and
// seven flags give the same five words at best. The one word that is left without if-conversion (+0xf4) shows more: GCC
// replaces s15 by r0 in the store only if the block of the store has a single predecessor. In retail it probably had two during
// that pass, which would also prevent the early conditional form. No source form with such a block was found.
// The other functions here also exist in src/game and match.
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
        return MinEdge.X <= other.MaxEdge.X && MaxEdge.X >= other.MinEdge.X
            && MinEdge.Y <= other.MaxEdge.Y && MaxEdge.Y >= other.MinEdge.Y;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
}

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

// Partial views; the slots follow the retail LevelObject vtable.
class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual vector3df GetPosition() const;
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual b2Body *getBody() const;
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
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
