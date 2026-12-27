// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Boat::stepPhysic, apart from BoatStep.cpp because quaternion::fromAngleAxis is expanded here.
// Adapted from src/game/vehicles/CarStepPhysic.cpp and from gangstar-mv-decomp, src/game/vehicles/Boat.cpp.
#define QUATERNION_FROM_ANGLE_INLINE
#include "BoatPhysics.h"

using glitch::core::clamp;
using glitch::core::quaternion;
using glitch::core::vector3df;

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

// quaternion::fromAngleAxis with the cosine taken first, which retail does for the two tilt angles.
static inline quaternion &setFromTilt(quaternion &rotation, float angle, const vector3df &axis)
{
    const float half = 0.5f * angle;
    const float cosine = cosf(half);
    const float sine = sinf(half);
    return rotation.set(sine * axis.X, sine * axis.Y, sine * axis.Z, cosine);
}

// The third row of the matrix.
static inline vector3df getUpVector(const glitch::core::matrix4 &matrix)
{
    return vector3df(matrix.M[8], matrix.M[9], matrix.M[10]);
}

static inline const float *getComponents(const vector3df &vector)
{
    return &vector.X;
}

static const float MAX_TILT = 0.785398163397f; // 45 degrees

// Places the scene node after a physics step, as Car::stepPhysic does. The hull also leans against its
// sideways motion, and both tilt angles are limited to 45 degrees.
void Boat::stepPhysic()
{
    const WheelInfo &wheel0 = wheels[0];
    const WheelInfo &wheel1 = wheels[1];
    const WheelInfo &wheel2 = wheels[2];
    const WheelInfo &wheel3 = wheels[3];
    sceneNode->getRelativeTransformation().rotateVect(transformedCentre, wheelCentre);
    const vector3df position(
        body->GetPosition().x * 100.0f, body->GetPosition().y * 100.0f,
        (wheel0.wheelPosition.Z + wheel1.wheelPosition.Z + wheel2.wheelPosition.Z + wheel3.wheelPosition.Z)
                / static_cast<float>(wheelCount) - transformedCentre.Z);
    vector3df forward = (wheel1.wheelPosition + wheel0.wheelPosition) / 2.0f
        - (wheel3.wheelPosition + wheel2.wheelPosition) / 2.0f;
    vector3df right = (wheel1.wheelPosition + wheel3.wheelPosition) / 2.0f
        - (wheel0.wheelPosition + wheel2.wheelPosition) * 0.5f;
    forward.normalize();
    right.normalize();
    vector3df normal = right.crossProduct(forward);
    normal.normalize();
    // The integer version of abs truncates the component.
    if (abs(forward.Z) > 0.95f) {
        wheels[0].skidding = false;
        wheels[1].skidding = false;
        wheels[2].skidding = false;
        wheels[3].skidding = false;
        resetDistance = 1000.0f;
    }
    vector3df flatForward(forward.X, forward.Y, 0.0f);
    vector3df flatRight(right.X, right.Y, 0.0f);
    flatForward.normalize();
    flatRight.normalize();
    float forwardAngle = acosf(clamp(flatForward.dotProduct(forward), -1.0f, 1.0f));
    float rightAngle = acosf(clamp(flatRight.dotProduct(right), -1.0f, 1.0f));
    if (!unknown_83c) {
        const vector3df motion = velocity;
        const float speedSQ = motion.getLengthSQ();
        if (speedSQ != 0.0f) {
            const float sideways = motion.dotProduct(flatRight);
            const float slip = speedSQ > 0.01f ? sideways * sideways / speedSQ : 0.0f;
            const float target = clamp(
                (turnRight ? -1.0f : 1.0f) * (1.0f - slip) * 0.35f * turnIntensity * (speed / maxSpeed), -1.25f, 1.25f);
            leanAngle = clamp(leanAngle + (target - leanAngle) / 0.75f * leanStep, -0.225f, 0.225f);
        } else {
            leanAngle = 0.0f;
        }
    }
    const float signedRight = right.dotProduct(vector3df(0.0f, 0.0f, 1.0f)) > 0.0f ? -rightAngle : rightAngle;
    const float signedForward = forward.dotProduct(vector3df(0.0f, 0.0f, 1.0f)) > 0.0f ? -forwardAngle : forwardAngle;
    const float limitedRight = clamp(signedRight, -MAX_TILT, MAX_TILT);
    const float limitedForward = clamp(signedForward, -MAX_TILT, MAX_TILT);
    if (signedForward != limitedForward || signedRight != limitedRight) {
        for (int i = 0; i < wheelCount; ++i)
            wheels[i].spin = 0.0f;
    }
    rotationZ = body->GetAngle() * glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);
    quaternion yaw;
    quaternion pitch;
    quaternion roll;
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, vector3df(0.0f, 0.0f, 1.0f));
    setFromTilt(pitch, limitedForward, vector3df(1.0f, 0.0f, 0.0f));
    setFromTilt(roll, limitedRight, vector3df(0.0f, 1.0f, 0.0f));
    sceneNode->setRotation(yaw * pitch * roll);
    sceneNode->setPosition(position);
    sceneNode->updateAbsolutePosition(false);
    if (hasDriver() && Player::s_player == passengers[0]) {
        const float distance = position.getDistanceFrom(previousPosition);
        Player::s_player->addDistanceTravelled(distance, 3);
        if (driftAmount > 0.0f)
            Player::s_player->addCurrentDriftDistance(distance);
        if (jumping)
            Player::s_player->addCurrentJumpDistance(distance);
    }
    previousPosition = position;
    body->SetTransformZ(GetPosition().Z / 100.0f, getComponents(getUpVector(sceneNode->getRelativeTransformation())));
}
