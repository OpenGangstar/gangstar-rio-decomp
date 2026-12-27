// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Object type 328 has a body built from six solid shapes and a sensor; every other car uses the capsule of
// Vehicle::CreateBody. The common part follows our reconstruction of Vehicle::CreateBody, which came from Miami
// Vindication. Two forms matter for the bytes: the bounding box is copied in both branches of the node choice, and
// the four wheel boxes are written out one by one, because GCC's alias analysis counts their stores.
//
// Box2D 2.1: b2BodyDef, b2Shape, b2PolygonShape, b2CircleShape and b2FixtureDef are altered partial
// declarations. Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com

#include "Vehicle.h"

namespace std {
// The four wheel positions are the only elements of this vector.
template <> class vector<vector3df, GameAllocator<vector3df> > {
public:
    vector() : start(0), finish(0), limit(0) {}
    ~vector()
    {
        if (start)
            GameAllocator<vector3df>::release(start);
    }
    const vector3df &operator[](unsigned int index) const { return start[index]; }
    void push_back(const vector3df &value);

private:
    vector3df *start;
    vector3df *finish;
    vector3df *limit;
};
}

#define CAR_NEW(line) new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/Vehicle/Car.cpp", line)

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.x = 0.0f;
        position.y = 0.0f;
        angle = 0.0f;
        linearVelocity.x = 0.0f;
        linearVelocity.y = 0.0f;
        angularVelocity = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        awake = true;
        fixedRotation = false;
        bullet = false;
        type = b2_staticBody;
        active = true;
        inertiaScale = 1.0f;
        height.x = 0.0f;
        height.y = 0.0f;
    }

    b2BodyType type;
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
    b2Vec2 height;  // Lowest and highest point, added by the game; the name is inferred.
};

class b2CircleShape : public b2Shape {
public:
    b2CircleShape()
    {
        type = 0;
        radius = 0.0f;
        center.x = 0.0f;
        center.y = 0.0f;
    }
    virtual b2Shape *Clone(void *allocator) const;
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;

    b2Vec2 center;
    b2Vec2 height;  // Lowest and highest point, added by the game; the name is inferred.
};

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct b2FixtureDef {
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 1;
        filter.maskBits = 0xffff;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef() {}

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2Filter filter;
};

// What a body refers to; the second and third member limit its height.
class Box2DUserInfo {
public:
    explicit Box2DUserInfo(LevelObject *object) : object(object), minimumHeight(0.0f), maximumHeight(0.0f), unknown_0c(0), unknown_10(0)
    {
    }

    LevelObject *object;
    float minimumHeight;
    float maximumHeight;
    int unknown_0c;
    int unknown_10;
};

class Car : public Vehicle {
public:
    virtual ~Car();
    virtual void CreateBody();
};

// Object type 328: the wheels stand far from the body, so each one gets a box of its own.
void Car::CreateBody()
{
    if (metaType == 328) {
        b2World *const world = PhysicAttributes::s_world;
        if (sceneNode.get()) {
            sceneNode.get()->setPosition(vector3df(0.0f, 0.0f, 0.0f));
            sceneNode->setScale(vector3df(1.0f, 1.0f, 1.0f));
            sceneNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f, 1.0f));
            sceneNode->updateAbsolutePosition(true);
        }
        glitch::core::aabbox3d<float> box;
        if (collisionNode)
            box = collisionNode->getLocalBoundingBox();
        else
            box = unknown_0dc->getLocalBoundingBox();

        const float bottom = box.MinEdge.Z / 100.0f;
        const float top = box.MaxEdge.Z / 100.0f;
        b2BodyDef definition;
        definition.type = b2_dynamicBody;
        definition.bullet = true;
        definition.height.x = bottom;
        definition.height.y = top;
        body = world->CreateBody(&definition);
        body->SetUserData(0);
        physics = CAR_NEW(335) PhysicAttributes(wheelCount + 1, body, true);
        for (int i = 0; i < wheelCount; ++i)
            physics->SetIsOnGround(i + 1, true);

        const float halfWidth = box.MaxEdge.X / 100.0f;
        const float length = box.MaxEdge.Y - box.MinEdge.Y;
        bodyLength = length;
        bodyWidth = box.MaxEdge.X - box.MinEdge.X;
        const float back = box.MinEdge.Y / 100.0f;
        float front = halfWidth + back;
        float rear = box.MaxEdge.Y / 100.0f - halfWidth;
        if (front > rear) {
            const float previous = front;
            front = rear;
            rear = previous;
        }

        std::vector<vector3df, GameAllocator<vector3df> > wheelPositions;
        wheelPositions.push_back(vector3df(-1.42f, 1.3f, 0.69f));
        wheelPositions.push_back(vector3df(-1.42f, -2.1f, 0.69f));
        wheelPositions.push_back(vector3df(1.42f, -2.1f, 0.69f));
        wheelPositions.push_back(vector3df(1.42f, 1.3f, 0.69f));

        b2FixtureDef wheelBoxes[4];
        b2PolygonShape wheelShapes[4];
        // The box of each wheel is 0.6 wide, 1.3 long and 0.7 high.
        b2Vec2 wheelCorners[4];
        {
            const vector3df position = wheelPositions[0];
            wheelCorners[0].x = position.X - 0.3f;
            wheelCorners[0].y = position.Y + 0.65f;
            wheelCorners[1].x = position.X - 0.3f;
            wheelCorners[1].y = position.Y - 0.65f + 0.0f;
            wheelCorners[2].x = position.X + 0.3f;
            wheelCorners[2].y = position.Y - 0.65f;
            wheelCorners[3].x = position.X + 0.3f;
            wheelCorners[3].y = position.Y + 0.65f + 0.0f;
            const float top = position.Z + 0.6f;
            const float bottom = position.Z - 0.1f;
            const float heights[8] = { top, top, top, top, bottom, bottom, bottom, bottom };
            wheelShapes[0].Set(wheelCorners, 4, heights);
            wheelBoxes[0].density = 1.0f;
            wheelBoxes[0].restitution = 0.0f;
            wheelBoxes[0].filter.categoryBits = 8;
            wheelBoxes[0].filter.maskBits = 0xffff;
            wheelBoxes[0].filter.groupIndex = physics->identifier + 1;
            wheelBoxes[0].shape = &wheelShapes[0];
        }
        {
            const vector3df position = wheelPositions[1];
            wheelCorners[0].x = position.X - 0.3f;
            wheelCorners[0].y = position.Y + 0.65f;
            wheelCorners[1].x = position.X - 0.3f;
            wheelCorners[1].y = position.Y - 0.65f + 0.0f;
            wheelCorners[2].x = position.X + 0.3f;
            wheelCorners[2].y = position.Y - 0.65f;
            wheelCorners[3].x = position.X + 0.3f;
            wheelCorners[3].y = position.Y + 0.65f + 0.0f;
            const float top = position.Z + 0.6f;
            const float bottom = position.Z - 0.1f;
            const float heights[8] = { top, top, top, top, bottom, bottom, bottom, bottom };
            wheelShapes[1].Set(wheelCorners, 4, heights);
            wheelBoxes[1].density = 1.0f;
            wheelBoxes[1].restitution = 0.0f;
            wheelBoxes[1].filter.categoryBits = 8;
            wheelBoxes[1].filter.maskBits = 0xffff;
            wheelBoxes[1].filter.groupIndex = physics->identifier + 1;
            wheelBoxes[1].shape = &wheelShapes[1];
        }
        {
            const vector3df position = wheelPositions[2];
            wheelCorners[0].x = position.X - 0.3f;
            wheelCorners[0].y = position.Y + 0.65f;
            wheelCorners[1].x = position.X - 0.3f;
            wheelCorners[1].y = position.Y - 0.65f + 0.0f;
            wheelCorners[2].x = position.X + 0.3f;
            wheelCorners[2].y = position.Y - 0.65f;
            wheelCorners[3].x = position.X + 0.3f;
            wheelCorners[3].y = position.Y + 0.65f + 0.0f;
            const float top = position.Z + 0.6f;
            const float bottom = position.Z - 0.1f;
            const float heights[8] = { top, top, top, top, bottom, bottom, bottom, bottom };
            wheelShapes[2].Set(wheelCorners, 4, heights);
            wheelBoxes[2].density = 1.0f;
            wheelBoxes[2].restitution = 0.0f;
            wheelBoxes[2].filter.categoryBits = 8;
            wheelBoxes[2].filter.maskBits = 0xffff;
            wheelBoxes[2].filter.groupIndex = physics->identifier + 1;
            wheelBoxes[2].shape = &wheelShapes[2];
        }
        {
            const vector3df position = wheelPositions[3];
            wheelCorners[0].x = position.X - 0.3f;
            wheelCorners[0].y = position.Y + 0.65f;
            wheelCorners[1].x = position.X - 0.3f;
            wheelCorners[1].y = position.Y - 0.65f + 0.0f;
            wheelCorners[2].x = position.X + 0.3f;
            wheelCorners[2].y = position.Y - 0.65f;
            wheelCorners[3].x = position.X + 0.3f;
            wheelCorners[3].y = position.Y + 0.65f + 0.0f;
            const float top = position.Z + 0.6f;
            const float bottom = position.Z - 0.1f;
            const float heights[8] = { top, top, top, top, bottom, bottom, bottom, bottom };
            wheelShapes[3].Set(wheelCorners, 4, heights);
            wheelBoxes[3].density = 1.0f;
            wheelBoxes[3].restitution = 0.0f;
            wheelBoxes[3].filter.categoryBits = 8;
            wheelBoxes[3].filter.maskBits = 0xffff;
            wheelBoxes[3].filter.groupIndex = physics->identifier + 1;
            wheelBoxes[3].shape = &wheelShapes[3];
        }

        b2FixtureDef hull;
        b2PolygonShape hullShape;
        b2Vec2 corners[4];
        corners[0].x = -halfWidth;
        corners[0].y = front;
        corners[1].x = halfWidth;
        corners[1].y = front;
        corners[2].x = halfWidth;
        corners[2].y = rear;
        corners[3].x = -halfWidth;
        corners[3].y = rear;
        float heights[8] = { top, top, top, top,
                             bottom, bottom, bottom, bottom };
        hullShape.Set(corners, 4, heights);
        hull.density = 1.0f;
        hull.restitution = 0.0f;
        hull.filter.categoryBits = 8;
        hull.filter.maskBits = 0xffff;
        hull.filter.groupIndex = physics->identifier + 1;
        hull.shape = &hullShape;
        capAngle = 0.5f;

        b2FixtureDef rearCap;
        b2CircleShape rearShape;
        rearCap.density = hull.density;
        rearCap.restitution = hull.restitution;
        rearCap.filter = hull.filter;
        rearShape.radius = halfWidth + 0.2f;
        rearShape.center.x = 0.0f;
        rearShape.center.y = rear;
        rearShape.height.x = bottom;
        rearShape.height.y = top;
        rearCap.shape = &rearShape;

        b2FixtureDef frontCap;
        b2CircleShape frontShape;
        frontCap.density = hull.density;
        frontCap.restitution = hull.restitution;
        frontCap.filter = hull.filter;
        frontShape.radius = halfWidth + 0.2f;
        frontShape.center.x = 0.0f;
        frontShape.center.y = front;
        frontShape.height.x = bottom;
        frontShape.height.y = top;
        frontCap.shape = &frontShape;

        b2FixtureDef sensor;
        b2PolygonShape sensorShape;
        const b2Vec2 center(0.0f, (length + 200.0f) * -0.5f / 100.0f);
        corners[0].x = center.x - (halfWidth + 0.2f);
        corners[0].y = center.y - 2.0f;
        corners[1].x = halfWidth + center.x;
        corners[1].y = center.y - 2.0f;
        corners[2].x = halfWidth + center.x;
        corners[2].y = center.y + 2.0f;
        corners[3].x = center.x - halfWidth;
        corners[3].y = center.y + 2.0f;
        heights[0] = top;
        heights[1] = top;
        heights[2] = top;
        heights[3] = top;
        heights[4] = bottom;
        heights[5] = bottom;
        heights[6] = bottom;
        heights[7] = bottom;
        sensorShape.Set(corners, 4, heights);
        sensor.isSensor = true;
        sensor.density = 0.0f;
        sensor.shape = &sensorShape;

        body->CreateFixture(&rearCap);
        body->CreateFixture(&frontCap);
        body->CreateFixture(&sensor);

        body->SetTransformZ(GetPosition().Z / 100.0f, &sceneNode->getAbsoluteTransformation().getRow(2).X);
        body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), rotationZ * 0.0174532924f);
        body->CreateFixture(&hull);
        for (int i = 0; i < 4; ++i)
            body->CreateFixture(&wheelBoxes[i]);
        body->ResetMassData();

        const float span = rear - front;
        const float diameter = 2.0f * halfWidth;
        massData.center.x = 0.0f;
        massData.center.y = 0.0f;
        massData.mass = mass;
        massData.I = massData.mass * (2.0f * (diameter * halfWidth) + (diameter + span) * (diameter + span)) / 12.0f;
        body->SetMassData(&massData);
        body->SetUserData(CAR_NEW(501) Box2DUserInfo(this));
        CreateWheels(body->userData);
        for (int i = 0; i < wheelCount; ++i) {
            wheels[i].load.x = mass * 0.25f;
            wheels[i].load.y = 0.0f;
        }
    } else {
        Vehicle::CreateBody();
    }
}
