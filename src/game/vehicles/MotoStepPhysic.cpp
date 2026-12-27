// FLAGS: -O3 -fno-strict-aliasing
// Retail expands the vector helpers inside this function but calls them in Moto::step, so it has its
// own source file.

#include "Moto.h"


extern "C" int abs(int value);
extern "C" double sqrt(double value);
extern "C" double sin(double angle);
extern "C" double cos(double angle);

namespace glitch {

namespace core {

template<class T> inline vector3d<T> &vector3d<T>::normalize()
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

template<class T> inline void vector3d<T>::rotateXYBy(double degrees, const vector3d &center)
{
    degrees *= 0.017453292519943295;
    const T cosine = T(cos(degrees));
    const T sine = T(sin(degrees));
    const T x = X - center.X;
    const T y = Y - center.Y;
    X = x * cosine - y * sine + center.X;
    Y = x * sine + y * cosine + center.Y;
}

}

}

void Moto::stepPhysic()
{
    sceneNode->getRelativeTransformation().rotateVect(transformedCentre, wheelCentre);
    const glitch::core::vector3df position(
        body->GetPosition().x * 100.0f, body->GetPosition().y * 100.0f,
        (wheels[0].wheelPosition.Z + wheels[1].wheelPosition.Z) / static_cast<float>(wheelCount) - transformedCentre.Z);
    glitch::core::vector3df forward = wheels[0].wheelPosition - wheels[1].wheelPosition;
    glitch::core::vector3df right(wheels[0].wheelPosition.X - wheels[1].wheelPosition.X,
                                  wheels[0].wheelPosition.Y - wheels[1].wheelPosition.Y,
                                  wheels[0].wheelPosition.Z - wheels[1].wheelPosition.Z);
    right.rotateXYBy(-90.0, glitch::core::vector3df(0.0f, 0.0f, 0.0f));
    forward.normalize();
    right.normalize();
    glitch::core::vector3df normal = right.crossProduct(forward).normalize();
    // The integer version of abs truncates the component.
    if (abs(forward.Z) > 0.95f) {
        wheels[0].skidding = false;
        wheels[1].skidding = false;
        resetDistance = 1000.0f;
    }
    glitch::core::vector3df flatRight(right.X, right.Y, 0.0f);
    glitch::core::vector3df flatForward(forward.X, forward.Y, 0.0f);
    flatForward.normalize();
    flatRight.normalize();
    float forwardAngle = glitch::core::clamp(
        acosf(glitch::core::clamp(flatForward.dotProduct(forward), -1.0f, 1.0f)), 0.0f, 1.0471976f);
    const glitch::core::vector3df motion = velocity;
    const float speedSQ = motion.getLengthSQ();
    if (speedSQ == 0.0f || (brakeForce < 0.0f && !riderAccelerating) || unknown_350) {
        leanAngle = 0.0f;
    } else {
        float ratio = speed / maxSpeed;
        const float limitedRatio = glitch::core::clamp(ratio, 0.0f, 1.0f);
        float rate = limitedRatio * 0.75f + (1.0f - limitedRatio) * 0.25f;
        const float sideways = motion.dotProduct(flatRight);
        float slip = 0.0f;
        if (speedSQ > 0.01f)
            slip = sideways * sideways / speedSQ;
        if (getDriver() && getDriver()->isCurrentPlayer())
            ratio = 1.0f;
        const float target = (sideways >= 0.0f ? 1.0f : -1.0f) * slip * 1.5f
            + glitch::core::clamp((turnRight ? -1.0f : 1.0f) * (1.0f - slip) * 2.0f * turnAmount * ratio, -1.25f, 1.25f);
        const float previous = leanAngle;
        const float change = target - previous;
        if (getDriver() && getDriver()->isCurrentPlayer() && abs(previous) - abs(target) > 0)
            rate *= 0.25f;
        leanAngle = glitch::core::clamp(leanAngle + change / rate * unknown_81c, -1.0f, 1.0f);
        if (speed < 10.0f)
            leanAngle = static_cast<float>(sqrt(speed / 10.0f)) * leanAngle;
    }
    if (controlMode && getDriver() && !unknown_350 && controlMode != 3)
        getDriver()->lean(glitch::core::clamp(leanAngle * -4.0f, -1.0f, 1.0f), getDriver()->leanSpeed);
    if (forward.dotProduct(glitch::core::vector3df(0.0f, 0.0f, 1.0f)) > 0.0f)
        forwardAngle = -forwardAngle;
    rotationZ = body->GetAngle() * glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);
    glitch::core::quaternion yaw;
    glitch::core::quaternion pitch;
    glitch::core::quaternion roll;
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, glitch::core::vector3df(0.0f, 0.0f, 1.0f));
    pitch.fromAngleAxis(forwardAngle, glitch::core::vector3df(1.0f, 0.0f, 0.0f));
    roll.fromAngleAxis(leanAngle, glitch::core::vector3df(0.0f, 1.0f, 0.0f));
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
    const glitch::core::matrix4 *transformation;
    body->SetTransformZ(GetPosition().Z / 100.0f,
                        (transformation = &sceneNode->getRelativeTransformation(),
                         &glitch::core::vector3df(transformation->M[8], transformation->M[9],
                                                  transformation->M[10]).X));
}
