// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The body of a helicopter is built like that of an airplane; see AirplaneCreateBody.cpp.
//
// Box2D 2.1: b2PolygonShape is an altered partial declaration.
// Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com

#include "Helicopter.h"

#define HELICOPTER_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Helicopter.cpp"

extern "C" double asin(double value);

namespace glitch {
namespace core {
// Retail calls this function here.
template <> float vector3d<float>::getLength() const;
}
}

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
    void Set(const b2Vec2 *vertices, int count, const float *heights); // the game added the heights

    b2Vec2 centroid;
    b2Vec2 vertices[6];
    b2Vec2 normals[6];
    int vertexCount;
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
        height.Set(0.0f, 0.0f);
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
    b2Vec2 height; // not part of the public Box2D release; the name is inferred
};

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
};

class Box2DUserInfo {
public:
    explicit Box2DUserInfo(void *owner)
        : object(owner), minimumHeight(0.0f), maximumHeight(0.0f), unknown_0c(0), unknown_10(0)
    {
    }

    void *object;
    float minimumHeight;
    float maximumHeight;
    int unknown_0c;
    int unknown_10;
};

namespace boost {
// Retail calls this function here.
template <> intrusive_ptr<glitch::scene::ISceneNode> &intrusive_ptr<glitch::scene::ISceneNode>::operator=(
    const intrusive_ptr &other);
}

// An intrusive_ptr<ISceneNode> whose destructor retail expands completely.
class WingPoint {
public:
    WingPoint() : node(0) {}
    ~WingPoint()
    {
        if (node)
            static_cast<const glitch::IReferenceCounted *>(node)->drop();
    }
    WingPoint &operator=(const boost::intrusive_ptr<glitch::scene::ISceneNode> &other)
    {
        reinterpret_cast<boost::intrusive_ptr<glitch::scene::ISceneNode> &>(*this) = other;
        return *this;
    }
    typedef glitch::scene::ISceneNode *WingPoint::*unspecified_bool_type;
    operator unspecified_bool_type() const { return node == 0 ? 0 : &WingPoint::node; }
    glitch::scene::ISceneNode *operator->() const
    {
        if (!node)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      "T* boost::intrusive_ptr<T>::operator->() const [with T = glitch::scene::ISceneNode]", "px != 0");
        return node;
    }

private:
    glitch::scene::ISceneNode *node;
};

void Helicopter::CreateBody()
{
    if (vehicleType == 20) {
        b2World *const world = PhysicAttributes::s_world;
        if (sceneNode) {
            sceneNode->setPosition(vector3df(0.0f, 0.0f, 0.0f));
            sceneNode->setScale(vector3df(1.0f, 1.0f, 1.0f));
            sceneNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f, 1.0f));
            sceneNode->updateAbsolutePosition(true);
        }
        glitch::core::aabbox3d box;
        if (collisionNode)
            box = collisionNode->getBoundingBox();
        else
            box = bodyNode->getBoundingBox();

        const float bottom = box.MinEdge.Z / 100.0f;
        const float top = box.MaxEdge.Z / 100.0f;
        b2BodyDef definition;
        definition.type = 2;
        definition.bullet = true;
        definition.height.x = bottom;
        definition.height.y = top;
        body = world->CreateBody(&definition);
        body->SetUserData(0);
        physicAttributes = new (HELICOPTER_FILE, 305, 1) PhysicAttributes(wheelCount + 1, body, true);
        for (int i = 0; i < wheelCount; ++i)
            physicAttributes->SetIsOnGround(i + 1, true);
        const float bodyLength = box.MaxEdge.Y - box.MinEdge.Y;
        length = bodyLength;
        width = box.MaxEdge.X - box.MinEdge.X;

        WingPoint leftWing[4];
        leftWing[0] = sceneNode->getSceneNodeFromUID("point_wingleft_00-node");
        leftWing[1] = sceneNode->getSceneNodeFromUID("point_wingleft_01-node");
        leftWing[2] = sceneNode->getSceneNodeFromUID("point_wingleft_02-node");
        leftWing[3] = sceneNode->getSceneNodeFromUID("point_wingleft_03-node");
        WingPoint rightWing[4];
        rightWing[0] = sceneNode->getSceneNodeFromUID("point_wingright_00-node");
        rightWing[1] = sceneNode->getSceneNodeFromUID("point_wingright_01-node");
        rightWing[2] = sceneNode->getSceneNodeFromUID("point_wingright_02-node");
        rightWing[3] = sceneNode->getSceneNodeFromUID("point_wingright_03-node");

        b2FixtureDef leftFixture;
        b2FixtureDef rightFixture;
        b2PolygonShape leftShape;
        b2PolygonShape rightShape;
        bool hasWings = true;
        for (int i = 0; i < 4; ++i)
            hasWings &= leftWing[i] && rightWing[i];
        float halfWidth = 1.2f;
        if (hasWings) {
            const vector3df left = leftWing[0]->getPosition();
            const vector3df right = rightWing[0]->getPosition();
            halfWidth = left.getDistanceFrom(right) / 200.0f;
        }
        const float back = box.MinEdge.Y / 100.0f;
        float front = halfWidth + back;
        float rear = box.MaxEdge.Y / 100.0f - halfWidth;
        if (front > rear) {
            const float previous = front;
            front = rear;
            rear = previous;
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
        float heights[8] = { top, top, top, top, bottom, bottom, bottom, bottom };
        hullShape.Set(corners, 4, heights);
        hull.density = 1.0f;
        hull.restitution = 0.0f;
        hull.filter.categoryBits = 8;
        hull.filter.maskBits = 0xffff;
        hull.filter.groupIndex = physicAttributes->id + 1;
        hull.shape = &hullShape;

        b2Vec2 wingCorners[4];
        float wingHeights[8];
        if (hasWings) {
            for (int i = 0; i < 4; ++i) {
                vector3df position;
                position = leftWing[i]->getAbsolutePosition();
                wingCorners[i] = 0.01f * b2Vec2(position.X, position.Y);
                wingHeights[i] = position.Z * 0.01f;
                wingHeights[i + 4] = wingHeights[i] - 0.15f;
            }
            leftShape.Set(wingCorners, 4, wingHeights);
            leftFixture.density = 1.0f;
            leftFixture.restitution = 0.0f;
            leftFixture.filter.categoryBits = 8;
            leftFixture.filter.maskBits = 0xffff;
            leftFixture.filter.groupIndex = physicAttributes->id + 1;
            leftFixture.shape = &leftShape;
            for (int i = 0; i < 4; ++i) {
                vector3df position;
                position = rightWing[i]->getAbsolutePosition();
                wingCorners[i] = 0.01f * b2Vec2(position.X, position.Y);
                wingHeights[i] = position.Z * 0.01f;
                wingHeights[i + 4] = wingHeights[i] - 0.15f;
            }
            rightShape.Set(wingCorners, 4, wingHeights);
            rightFixture.density = 1.0f;
            rightFixture.restitution = 0.0f;
            rightFixture.filter.categoryBits = 8;
            rightFixture.filter.maskBits = 0xffff;
            rightFixture.filter.groupIndex = physicAttributes->id + 1;
            rightFixture.shape = &rightShape;
        }
        capAngle = asin(glitch::core::clamp(halfWidth / (rear - front) * 0.5f, -1.0f, 1.0f));

        b2FixtureDef rearCap;
        b2CircleShape rearShape;
        rearCap.density = hull.density;
        rearCap.restitution = hull.restitution;
        rearCap.filter = hull.filter;
        rearShape.radius = halfWidth;
        rearShape.position.x = 0.0f;
        rearShape.position.y = rear;
        rearShape.height.x = bottom;
        rearShape.height.y = top;
        rearCap.shape = &rearShape;

        b2FixtureDef frontCap;
        b2CircleShape frontShape;
        frontCap.density = hull.density;
        frontCap.restitution = hull.restitution;
        frontCap.filter = hull.filter;
        frontShape.radius = halfWidth;
        frontShape.position.x = 0.0f;
        frontShape.position.y = front;
        frontShape.height.x = bottom;
        frontShape.height.y = top;
        frontCap.shape = &frontShape;

        b2FixtureDef sensor;
        b2PolygonShape sensorShape;
        const b2Vec2 center(0.0f, (bodyLength + 200.0f) * -0.5f / 100.0f);
        corners[0].x = center.x - halfWidth;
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
        body->SetTransformZ(GetPosition().Z / 100.0f, &sceneNode->getAbsoluteTransformation().getUp().X);
        body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), rotationZ * 0.017453292f);
        body->CreateFixture(&hull);
        if (hasWings) {
            body->CreateFixture(&leftFixture);
            body->CreateFixture(&rightFixture);
        }
        body->ResetMassData();

        const float span = rear - front;
        const float diameter = 2.0f * halfWidth;
        massData.center.x = 0.0f;
        massData.center.y = 0.0f;
        massData.mass = mass;
        massData.I = massData.mass * (2.0f * (diameter * halfWidth) + (diameter + span) * (diameter + span)) / 12.0f;
        body->SetMassData(&massData);
        body->SetUserData(new (HELICOPTER_FILE, 587, 1) Box2DUserInfo(this));
        CreateWheels(static_cast<Box2DUserInfo *>(body->GetUserData()));
        for (int i = 0; i < wheelCount; ++i) {
            wheels[i].unknown_38.X = mass * 0.25f;
            wheels[i].unknown_38.Y = 0.0f;
        }
    } else {
        Vehicle::CreateBody();
    }
}
