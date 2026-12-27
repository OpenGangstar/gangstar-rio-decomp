// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-dominator-opts -fno-tree-vrp
// The last two flags are fitted: they keep the second test of passengerCount after the lean, which GCC skips
// without them. The wake conditions are computed as bools because that gives retail's block order.
// Adapted from the Miami Vindication reconstruction of the same function.
#include "../../src/game/vehicles/BoatPhysics.h"

using glitch::core::quaternion;
using glitch::core::vector3df;

enum { MATERIAL_WATER = 6 };

// Not matching: when there is no driver in the lean block, retail jumps past the second test of passengerCount
// (+0x5bc, ble +0x68), this jumps to it; 1 of 507 words.
// Moves the parts of the boat for one simulation step: the wake follows the speed, the hull leans in curves.
void Boat::step()
{
    if (!isEnabled())
        return;
    if (!shouldOverrideCharacterTurn() && !shouldOverrideCharacterLean()) {
        Character *driver = getDriver();
        if (driver && driver->unknown_884 && driver->hasState(0x100) && !driver->unknown_9c0)
            driver->lean(turnRight ? turnIntensity : -turnIntensity, driver->leanSpeed);
    }
    if (getDriver() && getDriver()->isCurrentPlayer())
        UpdateCarTireTrails(1, 192);
    flags &= ~15u;
    turnRight = false;
    turnIntensity = 0.0f;
    previousVelocity = velocity;
    velocity = vector3df(body->GetLinearVelocity().x, body->GetLinearVelocity().y, velocity.Z);

    const vector3df position = GetPosition();
    const float wakeSpeed = maxSpeed * 0.2;
    const float excess = speed - wakeSpeed;
    const float ratio = excess / (maxSpeed - wakeSpeed);
    const bool onWater = physics->infos->IsCurrentMaterialID(MATERIAL_WATER);
    if (wakeParents[0] && wakeNodes[0]) {
        wakeNodes[0]->setVisible(true);
        glitch::scene::ITimelineController *timeline = wakeNodes[0]->getAnimators().front()->getTimelineCtrl().px;
        if (timeline != 0) {
            const bool moving = position.Z < 0.0f && excess > 0.0f && onWater;
            if (moving) {
                timeline->setCurrentTime((int)((timeline->startTime + timeline->endTime) * 0.5f * ratio));
            } else {
                timeline->setCurrentTime(timeline->startTime);
                wakeNodes[0]->getAnimators().front()->slot_14(0, 0);
            }
        }
    }
    if (wakeParents[1] && wakeNodes[1]) {
        wakeNodes[1]->setVisible(true);
        glitch::scene::ITimelineController *timeline = wakeNodes[1]->getAnimators().front()->getTimelineCtrl().px;
        if (timeline != 0) {
            const bool moving = position.Z < 0.0f && excess > 0.0f && onWater;
            if (moving)
                timeline->setCurrentTime((int)((timeline->startTime + timeline->endTime) * 0.5f * ratio));
            else
                timeline->setCurrentTime(timeline->startTime);
        }
    }
    _updateWaterSound();
    rotationZ = body->GetAngle() * glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);

    if (!unknown_83c) {
        if (!isDead()) {
            hullNode->setPosition(vector3df(
                0.0f, 0.0f,
                (wheels[0].suspension + wheels[1].suspension + wheels[2].suspension + wheels[3].suspension) / 4.0f));
            hullNode->setRotation(quaternion(0.0f, leanAngle, 0.0f));
        } else {
            hullNode->setPosition(vector3df(0.0f, 0.0f, 0.0f));
            hullNode->setRotation(quaternion(0.0f, 0.0f, 0.0f));
        }
    }
    for (int i = 0; i < wheelCount; i += 2) {
        const vector3df left = wheels[i].position + vector3df(0.0f, 0.0f, wheelSpacing + wheels[i].height);
        const vector3df right = wheels[i + 1].position + vector3df(0.0f, 0.0f, wheelSpacing + wheels[i + 1].height);
        wheels[i].node->setPosition((left + right) * 0.5f);
    }
    if (shadowNode) {
        vector3df ground = GetPosition();
        ground.Z = groundHeight + 3.0f;
        shadowNode->setPosition(ground);
        const vector3df normal = physics->infos->normal;
        quaternion yaw;
        quaternion tilt;
        if (normal.dotProduct(vector3df(0.0f, 0.0f, 1.0f)) <= -1.0f)
            tilt.fromAngleAxis(-3.14159265359f, vector3df(0.0f, 0.0f, 1.0f));
        else
            tilt.rotationFromTo(vector3df(0.0f, 0.0f, 1.0f), physics->infos->normal);
        yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, vector3df(0.0f, 0.0f, 1.0f));
        shadowNode->setRotation(tilt * yaw);
    }
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].groundHeight = 0.0f;
    if (sceneNode.px && collisionSource)
        collisionMesh.transform(hullNode->getRelativeTransformation());
}
