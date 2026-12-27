// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Car::stepPhysic, apart from Car.cpp because it uses the complete vehicle layout that the Moto
// sources declare. Adapted from src/game/vehicles/MotoStepPhysic.cpp and from
// gangstar-mv-decomp, src/game/vehicles/Car.cpp.
#include "Moto.h"

extern "C" int abs(int value);

namespace glitch {
namespace core {
template <class T> inline vector3d<T> &vector3d<T>::normalize()
{
    T length = X * X + Y * Y + Z * Z;
    if (length == T(0))
        return *this;
    length = T(1) / sqrtf(length);
    X *= length;
    Y *= length;
    Z *= length;
    return *this;
}
}
}

class Car : public Vehicle {
public:
    void stepPhysic();

private:
    unsigned char unknown_81c[20];
    float timeStep;  // name inferred from the lean computation
    float riderLean; // name inferred
};

// Places the scene node after a physics step: the position follows the body and the mean wheel
// height, the rotation follows the slope through the four wheels.
void Car::stepPhysic()
{
    const WheelInfo &wheel0 = wheels[0];
    const WheelInfo &wheel1 = wheels[1];
    const WheelInfo &wheel2 = wheels[2];
    const WheelInfo &wheel3 = wheels[3];
    sceneNode->getRelativeTransformation().rotateVect(transformedCentre, wheelCentre);
    const glitch::core::vector3df position(
        body->GetPosition().x * 100.0f, body->GetPosition().y * 100.0f,
        (wheel0.wheelPosition.Z + wheel1.wheelPosition.Z + wheel2.wheelPosition.Z + wheel3.wheelPosition.Z)
                / static_cast<float>(wheelCount) - transformedCentre.Z);
    glitch::core::vector3df forward = (wheel1.wheelPosition + wheel0.wheelPosition) * 0.5f
        - (wheel3.wheelPosition + wheel2.wheelPosition) * 0.5f;
    glitch::core::vector3df right = (wheel1.wheelPosition + wheel3.wheelPosition) * 0.5f
        - (wheel0.wheelPosition + wheel2.wheelPosition) * 0.5f;
    forward.normalize();
    right.normalize();
    glitch::core::vector3df normal = right.crossProduct(forward);
    normal.normalize();
    body->SetTransformZ(GetPosition().Z / 100.0f, &normal.X);
    // The integer version of abs truncates the component.
    if (abs(forward.Z) > 0.95f) {
        wheels[0].skidding = false;
        wheels[1].skidding = false;
        wheels[2].skidding = false;
        wheels[3].skidding = false;
        resetDistance = 1000.0f;
    }
    glitch::core::vector3df flatForward(forward.X, forward.Y, 0.0f);
    glitch::core::vector3df flatRight(right.X, right.Y, 0.0f);
    flatForward.normalize();
    flatRight.normalize();
    if (getDriver() && shouldOverrideCharacterTurn()) {
        const glitch::core::vector3df motion = velocity;
        const float speedSQ = motion.getLengthSQ();
        if (speedSQ != 0.0f) {
            const float sideways = motion.dotProduct(flatRight);
            float slip = 0.0f;
            if (speedSQ > 0.01f)
                slip = sideways * sideways / speedSQ;
            const float lateral = (sideways >= 0.0f ? 1.0f : -1.0f) * slip;
            const float turn = glitch::core::clamp(
                (turnRight ? -1.0f : 1.0f) * (1.0f - slip) * turnIntensity * (speed / maxSpeed), -1.0f, 1.0f);
            const float previous = riderLean;
            const float target = glitch::core::clamp(lateral * 2.0f + turn, -1.0f, 1.0f);
            riderLean = glitch::core::clamp(previous + (target - previous) / 0.2f * timeStep, -1.0f, 1.0f);
            if (controlMode != 3)
                getDriver()->lean(-riderLean, getDriver()->leanSpeed);
        }
    }
    float forwardAngle = glitch::core::clamp(
        acosf(glitch::core::clamp(flatForward.dotProduct(forward), -1.0f, 1.0f)), 0.0f, 1.0471976f);
    float rightAngle = acosf(glitch::core::clamp(flatRight.dotProduct(right), -1.0f, 1.0f));
    if (forward.dotProduct(glitch::core::vector3df(0.0f, 0.0f, 1.0f)) > 0.0f)
        forwardAngle = -forwardAngle;
    if (right.dotProduct(glitch::core::vector3df(0.0f, 0.0f, 1.0f)) < 0.0f)
        rightAngle = -rightAngle;
    rotationZ = body->GetAngle() * glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);
    glitch::core::quaternion yaw;
    glitch::core::quaternion pitch;
    glitch::core::quaternion roll;
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, glitch::core::vector3df(0.0f, 0.0f, 1.0f));
    pitch.fromAngleAxis(forwardAngle, glitch::core::vector3df(1.0f, 0.0f, 0.0f));
    roll.fromAngleAxis(rightAngle, glitch::core::vector3df(0.0f, 1.0f, 0.0f));
    sceneNode->setRotation(yaw * pitch * roll);
    sceneNode->setPosition(position);
    sceneNode->updateAbsolutePosition(false);
    if (hasDriver() && Player::s_player == passengers[0]) {
        const float distance = position.getDistanceFrom(previousPosition);
        Player::s_player->addDistanceTravelled(distance, 1);
        if (driftAmount > 0.6f)
            Player::s_player->addCurrentDriftDistance(distance);
        if (jumping && position.Z > physics->GetWaterHeight(position))
            Player::s_player->addCurrentJumpDistance(distance);
    }
    previousPosition = position;
}
