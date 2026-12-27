// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Differs from retail in the operand order of two multiplications of toEulerDegree: retail has fmuls s18, s16, s13
// (Z * z2) and fnmacs s23, s22, s25 (Y * y2); this source gives the operands the other way around. Without the
// copy of the quaternion both are right, but y and x2 then swap s21 and s22. The declaration order of the products,
// a matrix or plain locals, and local copies of the components were tried.
// CoverObject::Load, kept apart from CoverObject.cpp because it needs the Box2D declarations.
// Adapted from the Miami Vindication reconstruction and from src/game/world/GameObjectCreateBody.cpp.
#include "../../src/game/world/LevelObject.h"

extern "C" {
double atan2(double y, double x);
double cos(double angle);
float asinf(float value);
double fabs(double value);
}

typedef glitch::core::vector3d<float> Vector3;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }

    float x;
    float y;
};

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearVelocity.Set(0.0f, 0.0f);
        angularVelocity = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        awake = true;
        fixedRotation = false;
        bullet = false;
        type = 0;
        active = true;
        inertiaScale = 1.0f;
        unknown_34 = 0.0f;
        unknown_38 = 0.0f;
    }

    int type;
    b2Vec2 position;
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool awake;
    bool fixedRotation;
    bool bullet;
    bool active;
    void *userData;
    float inertiaScale;
    float unknown_34;
    float unknown_38;
};

class b2Shape {
public:
    b2Shape() {}
    virtual ~b2Shape() {}
    virtual b2Shape *Clone(void *allocator) const = 0;

    int type;
    float radius;
};

class b2PolygonShape : public b2Shape {
public:
    b2PolygonShape()
    {
        type = 1;
        radius = 0.01f;
        vertexCount = 0;
        centroid.Set(0.0f, 0.0f);
    }
    virtual b2Shape *Clone(void *allocator) const;
    void Set(const b2Vec2 *vertices, int count, const float *heights); // The heights were added by the game.

private:
    b2Vec2 centroid;
    b2Vec2 vertices[6];
    b2Vec2 normals[6];
    int vertexCount;
};

struct b2FixtureDef {
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        categoryBits = 1;
        maskBits = 0xffff;
        groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef() {}

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Body {
public:
    void SetTransform(const b2Vec2 &position, float angle);
    void SetTransformZ(float z, const float *axis);
    void *CreateFixture(const b2FixtureDef *definition);
};

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
};

class PhysicAttributes {
public:
    static b2World *s_world;
};

struct BodyUserData {
    BodyUserData(LevelObject *object, float bottom, float top)
        : object(object), bottom(bottom), top(top), unknown_0c(0), unknown_10(0)
    {
    }

    LevelObject *object;
    float bottom;
    float top;
    int unknown_0c;
    int unknown_10;
};

extern bool g_useCoverObjects;

class CoverObject : public LevelObject {
public:
    CoverObject(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual ~CoverObject();
    virtual void Release();

    void Load(const Structs::CoverObject &data);

private:
    b2Body *body;
};

inline float clamp(float value, float low, float high)
{
    return value > high ? high : value < low ? low : value;
}

// The rotation matrix, column by column.
struct Matrix {
    Matrix(const glitch::core::quaternion &rotation)
    {
        const float x2 = rotation.X + rotation.X;
        const float y2 = rotation.Y + rotation.Y;
        const float z2 = rotation.Z + rotation.Z;
        const float xx = rotation.X * x2;
        const float yy = rotation.Y * y2;
        const float zz = rotation.Z * z2;
        const float xy = x2 * rotation.Y;
        const float xz = x2 * rotation.Z;
        const float yz = y2 * rotation.Z;
        const float yw = y2 * rotation.W;
        const float zw = z2 * rotation.W;
        M[0] = 1.0f - yy - zz;
        M[1] = xy + zw;
        M[2] = xz - yw;
        M[3] = 0.0f;
        M[4] = xy - zw;
        M[5] = 1.0f - xx - zz;
        M[6] = x2 * rotation.W + y2 * rotation.Z;
        M[7] = 0.0f;
        M[8] = xz + yw;
        M[9] = yz - x2 * rotation.W;
        M[10] = 1.0f - yy - xx;
        M[11] = 0.0f;
        M[12] = 0.0f;
        M[13] = 0.0f;
        M[14] = 0.0f;
        M[15] = 1.0f;
    }
    float M[16];
};

inline void toEulerDegree(const glitch::core::quaternion &rotation, Vector3 &angles)
{
    Matrix matrix(rotation);
    const double DEGREES = 57.29577951308232;

    double y = -asinf(clamp(matrix.M[2], -1.0f, 1.0f));
    const double cosine = cos(y);
    y *= DEGREES;
    double x;
    double z;
    if (fabs(cosine) > 1e-8) {
        const double inverse = 1.0 / cosine;
        x = atan2(matrix.M[6] * inverse, matrix.M[10] * inverse) * DEGREES;
        z = atan2(matrix.M[1] * inverse, matrix.M[0] * inverse) * DEGREES;
    } else {
        x = 0.0;
        z = atan2(-matrix.M[4], matrix.M[5]) * DEGREES;
    }
    if (x < 0.0)
        x += 360.0;
    if (y < 0.0)
        y += 360.0;
    if (z < 0.0)
        z += 360.0;
    angles.X = static_cast<float>(x);
    angles.Y = static_cast<float>(y);
    angles.Z = static_cast<float>(z);
}

static const float DEGREES_TO_RADIANS = 0.01745329252f;

// Builds four static walls from the bounding box of the scene node, in metres.
void CoverObject::Load(const Structs::CoverObject &data)
{
    LevelObject::Load(reinterpret_cast<const Structs::GameObjectBasic &>(data), 0);

    b2BodyDef definition;
    glitch::core::aabbox3d<float> box = sceneNode.get()->getBoundingBox();
    float bottom = box.MinEdge.Z + GetPosition().Z;
    float top = box.MaxEdge.Z + GetPosition().Z;
    definition.userData = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/CoverObject.cpp", 44, 1)
        BodyUserData(this, bottom, top);
    body = PhysicAttributes::s_world->CreateBody(&definition);

    b2FixtureDef fixture;
    b2PolygonShape shape;
    b2Vec2 corners[2];
    float heights[4] = { (box.MaxEdge.Z + GetPosition().Z) / 100.0f, (box.MaxEdge.Z + GetPosition().Z) / 100.0f,
                         (box.MinEdge.Z + GetPosition().Z) / 100.0f, (box.MinEdge.Z + GetPosition().Z) / 100.0f };
    fixture.restitution = 0.0f;
    fixture.categoryBits = 1;
    fixture.maskBits = 0xffff;
    fixture.density = 1.0f;
    fixture.shape = &shape;

    Vector3 angles;
    const glitch::core::quaternion rotation = GetRotation();
    toEulerDegree(rotation, angles);
    float axis[3] = { 0.0f, 0.0f, 1.0f };
    body->SetTransformZ(0.0f, axis);
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), angles.Z * -DEGREES_TO_RADIANS);

    corners[0].Set(box.MaxEdge.X / 100.0f, box.MaxEdge.Y / 100.0f);
    corners[1].Set(box.MinEdge.X / 100.0f, box.MaxEdge.Y / 100.0f);
    shape.Set(corners, 2, heights);
    body->CreateFixture(&fixture);
    corners[0].Set(box.MinEdge.X / 100.0f, box.MaxEdge.Y / 100.0f);
    corners[1].Set(box.MinEdge.X / 100.0f, box.MinEdge.Y / 100.0f);
    shape.Set(corners, 2, heights);
    body->CreateFixture(&fixture);
    corners[0].Set(box.MinEdge.X / 100.0f, box.MinEdge.Y / 100.0f);
    corners[1].Set(box.MaxEdge.X / 100.0f, box.MinEdge.Y / 100.0f);
    shape.Set(corners, 2, heights);
    body->CreateFixture(&fixture);
    corners[0].Set(box.MaxEdge.X / 100.0f, box.MinEdge.Y / 100.0f);
    corners[1].Set(box.MaxEdge.X / 100.0f, box.MaxEdge.Y / 100.0f);
    shape.Set(corners, 2, heights);
    body->CreateFixture(&fixture);
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), angles.Z * DEGREES_TO_RADIANS);

    if (sceneNode && g_useCoverObjects) {
        sceneNode->remove();
        sceneNode->setVisible(true);
    }
}
