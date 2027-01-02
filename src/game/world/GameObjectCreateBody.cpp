// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 22 of the 245 words of GameObject::CreateBody() differ.
// -fno-early-inlining gives the register allocation of retail.
#include "GameObject.h"

typedef glitch::core::vector3d<float> Vector3;

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
};

class PhysicAttributes {
public:
    static b2World *s_world;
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

void GameObject::CreateBody()
{
    if (body)
        return;
    b2BodyDef definition;
    if (!sceneNode)
        return;
    glitch::core::aabbox3d<float> box = sceneNode->getBoundingBox();
    float bottom = box.MinEdge.Z + GetPosition().Z;
    float top = box.MaxEdge.Z + GetPosition().Z;
    definition.userData = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/GameObject/GameObject.cpp",
                               348, 1) BodyUserData(this, bottom, top);
    body = PhysicAttributes::s_world->CreateBody(&definition);

    box.MinEdge /= 100.0f;
    box.MaxEdge /= 100.0f;
    Vector3 position = GetPosition() / 100.0f;

    b2FixtureDef fixture;
    b2PolygonShape shape;
    fixture.shape = &shape;
    fixture.density = 1.0f;
    Vector3 angles;
    GetRotation().toEulerDegree(angles);
    float axis[3] = { 0.0f, 0.0f, 1.0f };
    body->SetTransformZ(position.Z, axis);

    b2Vec2 corners[2];
    corners[0] = b2Vec2(box.MaxEdge.X, box.MaxEdge.Y);
    corners[1] = b2Vec2(box.MinEdge.X, box.MaxEdge.Y);
    float heights[4] = { box.MaxEdge.Z, box.MaxEdge.Z, box.MinEdge.Z, box.MinEdge.Z };
    shape.Set(corners, 2, heights);
    body->CreateFixture(&fixture);
    corners[0] = b2Vec2(box.MinEdge.X, box.MaxEdge.Y);
    corners[1] = b2Vec2(box.MinEdge.X, box.MinEdge.Y);
    shape.Set(corners, 2, heights);
    body->CreateFixture(&fixture);
    corners[0] = b2Vec2(box.MinEdge.X, box.MinEdge.Y);
    corners[1] = b2Vec2(box.MaxEdge.X, box.MinEdge.Y);
    shape.Set(corners, 2, heights);
    body->CreateFixture(&fixture);
    corners[0] = b2Vec2(box.MaxEdge.X, box.MinEdge.Y);
    corners[1] = b2Vec2(box.MaxEdge.X, box.MaxEdge.Y);
    shape.Set(corners, 2, heights);
    body->CreateFixture(&fixture);
    b2Vec2 bodyPosition(position.X, position.Y);
    body->SetTransform(bodyPosition, angles.Z * 0.0174532925f);
}
