// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 6,884 bytes, as retail; the first difference is at 0x698. The stack frame and the calls agree.
// - 0x698 to 0x7d8: register choice around hasWings (retail r1, here r2) and the scheduling that follows from it.
// - 0xaa0 and 0xcbc: for the last wing point retail stores y before x, here x comes first as for the other points.
// - 0x163c to 0x1a28: another order of the failed assertions.
// Tried this round: 10 forms of hasWings, 7 of the wing corners, the last wing point on its own, 4 of the swap of
// front and rear, and explicit instances of intrusive_ptr.
//
// The body of an airplane is a capsule like that of Vehicle::CreateBody: a hull between two circles, and a sensor
// behind it. Models with wing points get two more shapes for the wings. The common part follows our reconstruction
// of Car::CreateBody and Vehicle::CreateBody.
//
// Box2D 2.1: b2PolygonShape is an altered partial declaration.
// Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com

#define COPY_COUNTS_REFERENCES
#include "../../src/game/vehicles/Airplane.h"

#define AIRPLANE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Airplane.cpp"

extern "C" double asin(double value);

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

void Airplane::CreateBody()
{
    b2World *const world = PhysicAttributes::s_world;
    if (sceneNode.get()) {
        sceneNode->setPosition(vector3df(0.0f, 0.0f, 0.0f));
        sceneNode->setScale(vector3df(1.0f, 1.0f, 1.0f));
        sceneNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f, 1.0f));
        sceneNode->updateAbsolutePosition(true);
    }
    glitch::core::aabbox3d box;
    if (collisionNode) {
        box = collisionNode->getBoundingBox();
    } else {
        box = bodyNode->getBoundingBox();
        box.MaxEdge -= GetPosition();
        box.MinEdge -= GetPosition();
    }

    const float bottom = box.MinEdge.Z / 100.0f;
    const float top = box.MaxEdge.Z / 100.0f;
    b2BodyDef definition;
    definition.type = 2;
    definition.bullet = true;
    definition.height.x = bottom;
    definition.height.y = top;
    body = world->CreateBody(&definition);
    body->SetUserData(0);
    physicAttributes = new (AIRPLANE_FILE, 1871, 1) PhysicAttributes(wheelCount + 1, body, true);
    for (int i = 0; i < wheelCount; ++i)
        physicAttributes->SetIsOnGround(i + 1, true);
    const float bodyLength = box.MaxEdge.Y - box.MinEdge.Y;
    length = bodyLength;
    width = box.MaxEdge.X - box.MinEdge.X;

    glitch::scene::ChildReference leftWing[4];
    leftWing[0] = sceneNode->getSceneNodeFromUID("point_wingleft_00-node");
    leftWing[1] = sceneNode->getSceneNodeFromUID("point_wingleft_01-node");
    leftWing[2] = sceneNode->getSceneNodeFromUID("point_wingleft_02-node");
    leftWing[3] = sceneNode->getSceneNodeFromUID("point_wingleft_03-node");
    glitch::scene::ChildReference rightWing[4];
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
        hasWings = leftWing[i].get() ? hasWings & (rightWing[i].get() != 0) : false;
    float halfWidth = 1.2f;
    if (hasWings) {
        const vector3df left = leftWing[0]->getPosition();
        halfWidth = left.getDistanceFrom(rightWing[0]->getPosition()) / 200.0f;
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
            wingCorners[i].x = position.X * 0.01f;
            wingCorners[i].y = position.Y * 0.01f;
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
            wingCorners[i].x = position.X * 0.01f;
            wingCorners[i].y = position.Y * 0.01f;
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
    capAngle = asin(halfWidth / (rear - front) * 0.5f);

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
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), yawDegrees * 0.017453292f);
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
    body->SetUserData(new (AIRPLANE_FILE, 2152, 1) Box2DUserInfo(this));
    CreateWheels(static_cast<Box2DUserInfo *>(body->GetUserData()));
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].unknown_38.X = mass * 0.25f;
        wheels[i].unknown_38.Y = 0.0f;
    }
}
