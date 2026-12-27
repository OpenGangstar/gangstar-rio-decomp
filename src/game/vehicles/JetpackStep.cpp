// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "Jetpack.h"

// Retail multiplies vectors here in another operand order than the functions in Jetpack.cpp.

// Box2D works at one hundredth of the game's scale.
void Jetpack::ResetBodyPosition()
{
    if (!object()->isEnabled())
        return;
    vector3df rotation(0.0f, 0.0f, 0.0f);
    GetRotation().toEulerDegree(rotation);
    const vector3df up(0.0f, 0.0f, 1.0f);
    body->SetTransformZ(GetPosition().Z / 100.0f, &up.X);
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), rotation.Z * 0.017453292f);
    resetPreviousPos();
    const float height = GetPosition().Z;
    vector3df sum(0.0f, 0.0f, 0.0f);
    for (int i = 0; i < wheelCount; ++i) {
        VehicleWheel &wheel = wheels[i];
        wheel.offset = vector3df(wheel.node->getPosition());
        wheel.offset.Z = 0.0f;
        wheel.position.Z = height;
        sum += wheel.offset;
    }
    wheelCenter = sum / static_cast<float>(wheelCount);
    unknown_6d4 = 1000.0f;
    if (!getDriver() && (flags & 0x80))
        togglePickupMode(true);
}

// The shadow lies on the ground below the jetpack and is hidden above 1000 units.
void Jetpack::step()
{
    if (!object()->isEnabled())
        return;
    soundFlags &= ~15;
    previousVelocity = linearVelocity;
    linearVelocity = vector3df(body->GetLinearVelocity().x, body->GetLinearVelocity().y, linearVelocity.Z);
    const vector3df position = GetPosition();
    const bool visible = position.Z > groundHeight && position.Z - groundHeight <= 1000.0f && !exploded;
    if (visible) {
        shadowNode->setVisible(true);
        vector3df shadowPosition(position);
        shadowPosition.Z = groundHeight + 3.0f;
        shadowNode->setPosition(shadowPosition);
        const vector3df up(0.0f, 0.0f, 1.0f);
        const float upward = vector3df(physicAttributes->ground->normal).dotProduct(up);
        glitch::core::quaternion turn(0.0f, 0.0f, 0.0f, 1.0f);
        glitch::core::quaternion slope(0.0f, 0.0f, 0.0f, 1.0f);
        if (upward <= -1.0f)
            slope.fromAngleAxis(-3.1415927f, vector3df(0.0f, 0.0f, 1.0f));
        else
            slope.rotationFromTo(vector3df(0.0f, 0.0f, 1.0f), physicAttributes->ground->normal);
        turn.fromAngleAxis(0.0f, vector3df(0.0f, 0.0f, 1.0f));
        shadowNode->setRotation(slope * turn);
    } else {
        shadowNode->setVisible(false);
    }
    if (sceneNode.get() && collisionNode)
        collisionMesh.transform(sceneNode.get()->getAbsoluteTransformation());
    unknown_510 = 0.0f;
    unknown_524 = 0.0f;
    unknown_52c = 0.0f;
    moveAngle = 0.0f;
    moveStrength = 0.0f;
    boostAmount = 0.0f;
}

void Jetpack::respondToCollision(const vector3df &normal, float force)
{
    const vector3df front = GetFront();
    const float forward = (normal / force).dotProduct(front);
    wheels[0].speed += glitch::core::clamp(-forward * force * 15.0f, 0.0f, 700.0f);
    wheels[0].onGround = false;
}
