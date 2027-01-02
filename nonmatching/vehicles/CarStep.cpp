// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 3,840 bytes like retail; one instruction differs. At +0xcc8 retail has ble, here it is beq.
// Retail tests passengerCount again after the lean of the driver (branches to +0x80). When both tests read the signed
// count, VRP knows the result of the second and threads the jump past it (+0x8c). With the unsigned count in the first
// test it does not, and everything else is retail's code. What keeps VRP from it in retail, with a signed test, is open.
// Round 12: six attempts for 0x000-0x1ff and three for 0xca8-0xd43, two of them shared (helpers for the condition,
// the mass and the driver, early and late, with and without a hint; ten forms of getDriver(); forms of both driver
// tests), no gain. One attempt
// for 0x600-0x7ff solved it: operator* of vector3d is a copy and a multiplication in place.
// Round 13, one attempt: 40 forms with the lean of the driver, the player test and the mass in functions of their own, no gain.
// Round 15, four attempts (42, 43, 34 and 45 variants): accessors of other types for each of the three driver tests, which
// gave the unsigned count; then the mass assigned first and replaced for the player, which puts that block in retail's
// place without the hint that stood here before. Conversions between signed types are folded and change nothing.
// Car::step, apart from Car.cpp because it uses the complete vehicle layout. Adapted from
// src/game/vehicles/Moto.cpp and from gangstar-mv-decomp, src/game/vehicles/Car.cpp.
#include "../../src/game/vehicles/CarPhysics.h"

// Moves the parts of the car for one simulation step: the load transfer presses the springs, the
// springs tilt the body, and the wheels and the shadow follow.
void Car::step()
{
    if (!isEnabled())
        return;
    float mass = this->mass;
    if (g_overrideCarSpecs && getDriver() && getDriver()->isCurrentPlayer())
        mass = g_mass;
    if (!shouldOverrideCharacterTurn() && !shouldOverrideCharacterLean()) {
        Character *driver = static_cast<unsigned int>(passengerCount) > 0 ? passengers[0] : 0;
        if (driver && driver->unknown_884 && driver->hasState(0x100) && !driver->unknown_9c0)
            driver->lean(turnRight ? turnIntensity : -turnIntensity, driver->leanSpeed);
    }
    if (getDriver() && getDriver()->isCurrentPlayer())
        UpdateCarTireTrails(1, 192);
    flags &= ~15u;
    turnRight = false;
    turnIntensity = 0.0f;
    previousVelocity = velocity;
    velocity = glitch::core::vector3df(body->GetLinearVelocity().x, body->GetLinearVelocity().y, velocity.Z);
    rotationZ = body->GetAngle() * glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);

    const glitch::core::vector3df change = velocity - previousVelocity;
    const float weight = mass * 1600.0f * 9.8f;
    const float damping = mass * change.dotProduct(front) * 5.0f * 5000.0f;
    const float frontForce = (weight - damping) * 0.5f;
    const float rearForce = (weight + damping) * 0.5f;
    const float lateral = mass * change.dotProduct(right) * 5000.0f / (mass * 9.8f * 2560000.0f);
    const float leftShare = lateral + 0.0003125f;
    const float rightShare = 0.0003125f - lateral;
    const float range = springLengthUnderWheel + springLengthOverWheel;
    const float load0 = leftShare * frontForce / -9.8f + wheels[0].load;
    const float load1 = rightShare * frontForce / -9.8f + wheels[1].load;
    const float load2 = rearForce * leftShare / -9.8f + wheels[2].load;
    const float load3 = rearForce * rightShare / -9.8f + wheels[3].load;
    const float shift0 = load0 * range / mass / 3.0f;
    const float shift1 = range * load1 / mass / 3.0f;
    const float shift2 = range * load2 / mass / 3.0f;
    const float shift3 = range * load3 / mass / 3.0f;
    wheels[0].suspension += shift0 * suspensionRate;
    wheels[1].suspension += shift1 * suspensionRate;
    wheels[2].suspension += shift2 * suspensionRate;
    wheels[3].suspension += shift3 * suspensionRate;
    wheels[0].suspension = glitch::core::clamp(static_cast<float>(wheels[0].suspension), -springLengthUnderWheel, springLengthOverWheel);
    wheels[1].suspension = glitch::core::clamp(static_cast<float>(wheels[1].suspension), -springLengthUnderWheel, springLengthOverWheel);
    wheels[2].suspension = glitch::core::clamp(static_cast<float>(wheels[2].suspension), -springLengthUnderWheel, springLengthOverWheel);
    wheels[3].suspension = glitch::core::clamp(static_cast<float>(wheels[3].suspension), -springLengthUnderWheel, springLengthOverWheel);

    glitch::core::vector3df forward =
        (wheels[0].wheelPosition + sceneNode->getRelativeTransformation().getUp() * wheels[0].suspension
         + wheels[1].wheelPosition + sceneNode->getRelativeTransformation().getUp() * wheels[1].suspension) * 0.5f
        - (wheels[2].wheelPosition + sceneNode->getRelativeTransformation().getUp() * wheels[2].suspension
           + wheels[3].wheelPosition + sceneNode->getRelativeTransformation().getUp() * wheels[3].suspension) * 0.5f;
    forward.normalize();
    glitch::core::vector3df side =
        (wheels[1].wheelPosition + sceneNode->getRelativeTransformation().getUp() * wheels[1].suspension
         + wheels[3].wheelPosition + sceneNode->getRelativeTransformation().getUp() * wheels[3].suspension) * 0.5f
        - (wheels[0].wheelPosition + sceneNode->getRelativeTransformation().getUp() * wheels[0].suspension
           + wheels[2].wheelPosition + sceneNode->getRelativeTransformation().getUp() * wheels[2].suspension) * 0.5f;
    side.normalize();
    const WheelInfo &wheel0 = wheels[0];
    const WheelInfo &wheel1 = wheels[1];
    const WheelInfo &wheel2 = wheels[2];
    const WheelInfo &wheel3 = wheels[3];
    glitch::core::vector3df flatForward = (wheel0.wheelPosition + wheel1.wheelPosition) * 0.5f
        - (wheel2.wheelPosition + wheel3.wheelPosition) * 0.5f;
    glitch::core::vector3df flatSide = (wheel1.wheelPosition + wheel3.wheelPosition) * 0.5f
        - (wheel0.wheelPosition + wheel2.wheelPosition) * 0.5f;
    flatForward.normalize();
    flatSide.normalize();
    glitch::core::vector3df normal = flatSide.crossProduct(flatForward);
    normal.normalize();
    pitchAngle = acosf(glitch::core::clamp(forward.dotProduct(flatForward), -1.0f, 1.0f));
    leanAngle = acosf(glitch::core::clamp(side.dotProduct(flatSide), -1.0f, 1.0f));
    if (normal.dotProduct(forward) < 0.0f)
        pitchAngle = -pitchAngle;
    if (normal.dotProduct(side) < 0.0f)
        leanAngle = -leanAngle;

    if (!isDead()) {
        bodyMorpher->setPosition(glitch::core::vector3df(
            0.0f, 0.0f,
            (wheels[0].suspension + wheels[1].suspension + wheels[2].suspension + wheels[3].suspension) / 4.0f));
        bodyMorpher->setRotation(glitch::core::quaternion(-pitchAngle, -leanAngle, 0.0f));
    } else {
        bodyMorpher->setPosition(glitch::core::vector3df(0.0f, 0.0f, 0.0f));
        bodyMorpher->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f));
    }
    if (bodyFollower) {
        bodyFollower->setPosition(bodyMorpher->getPosition());
        bodyFollower->setRotation(bodyMorpher->getRotation());
    }
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].node->setPosition(
            wheels[i].position + glitch::core::vector3df(0.0f, 0.0f, wheelSpacing + wheels[i].height));

    glitch::core::vector3df ground = GetPosition();
    ground.Z = groundHeight + 3.0f;
    shadowNode->setPosition(ground);
    glitch::core::quaternion yaw;
    glitch::core::quaternion tilt;
    tilt.rotationFromTo(glitch::core::vector3df(0.0f, 0.0f, 1.0f), physics->ground->normal);
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, glitch::core::vector3df(0.0f, 0.0f, 1.0f));
    shadowNode->setRotation(tilt * yaw);
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].groundHeight = 0.0f;
    if (sceneNode.px && collisionSource)
        collisionMesh.transform(bodyMorpher->getRelativeTransformation());
    accelerationAmount = 0.0f;
}
