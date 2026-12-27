// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "Jetpack.h"

#define JETPACK_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/Vehicle/Jetpack.cpp"

// The body is a circle. Box2D works at one hundredth of the game's scale.
void Jetpack::CreateBody()
{
    b2World *world = PhysicAttributes::s_world;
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
    b2BodyDef definition;
    definition.type = 2;
    definition.bullet = true;
    definition.height.Set(box.MinEdge.Z / 100.0f, box.MaxEdge.Z / 100.0f);
    body = world->CreateBody(&definition);
    body->SetUserData(0);
    physicAttributes = new (JETPACK_FILE, 1491, 1) PhysicAttributes(wheelCount + 1, body, true);
    for (int i = 0; i < wheelCount; ++i)
        physicAttributes->SetIsOnGround(i, true);
    width = box.MaxEdge.X - box.MinEdge.X;
    length = box.MaxEdge.Y - box.MinEdge.Y;
    const float radius = box.MaxEdge.X / 100.0f;
    float low = box.MinEdge.Y / 100.0f;
    float high = box.MaxEdge.Y / 100.0f;
    const float front = high;
    if (low > high) {
        high = low;
        low = front;
    }
    b2FixtureDef fixture;
    b2CircleShape shape;
    fixture.density = 1.0f;
    fixture.filter.categoryBits = 8;
    fixture.filter.maskBits = 0xffff;
    fixture.filter.groupIndex = physicAttributes->id + 1;
    shape.radius = front;
    shape.height.Set(box.MinEdge.Z / 100.0f, box.MaxEdge.Z / 100.0f);
    fixture.shape = &shape;
    const vector3df up(0.0f, 0.0f, 1.0f);
    body->SetTransformZ(GetPosition().Z / 100.0f, &up.X);
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), yawDegrees * 0.017453292f);
    body->CreateFixture(&fixture);
    body->ResetMassData();
    massData.mass = mass;
    massData.center.Set(0.0f, 0.0f);
    const float diameter = 2.0f * radius;
    const float bodyLength = high - low;
    massData.I = massData.mass * (2.0f * (diameter * radius) + (diameter + bodyLength) * (diameter + bodyLength)) / 12.0f;
    body->SetMassData(&massData);
    if (unknown_150)
        body->SetUserData(new (JETPACK_FILE, 1624, 1) Box2DUserInfo(this));
    else
        body->SetUserData(new (JETPACK_FILE, 1626, 1) Box2DUserInfo(this));
    CreateWheels(static_cast<Box2DUserInfo *>(body->GetUserData()));
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].unknown_38.X = mass * 0.25f;
        wheels[i].unknown_38.Y = 0.0f;
    }
}
