// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Jetpack::stepPhysic. The front vector of a flat model is taken from the base class. Retail's block order shows that GCC
// took this for the unlikely case, as it does when it still compares two values through references while it estimates the
// branches, so the test of the length goes through equals(). The helper itself is inferred.
#define VECTOR_DISTANCE_OUT_OF_LINE
#include "Jetpack.h"

template <class T> inline bool equals(const T &left, const T &right)
{
    return left == right;
}

// The jetpack turns towards the stick and tilts forward or backward. Without input it returns to an upright position.
void Jetpack::stepPhysic()
{
    if (exploded)
        return;
    sceneNode->getAbsoluteTransformation().rotateVect(transformedOffset, wheelCenter);
    vector3df position(body->GetPosition().x * 100.0f, body->GetPosition().y * 100.0f, wheels[0].position.Z);
    const glitch::core::quaternion current(sceneNode->getRotation());
    const float maximumTilt = tiltDegrees;
    const float strength = moveStrength;

    vector3df newFront = GetFront();
    const vector3df upward = current * vector3df(0.0f, 0.0f, 1.0f);
    if (upward.Z < 0.0f) {
        newFront.X = -newFront.X;
        newFront.Y = -newFront.Y;
    }
    newFront.Z = 0.0f;
    newFront.normalize();
    if (equals(sqrtf(newFront.getLengthSQ()) == 0.0f, true))
        front = object()->LevelObject::GetFront();
    else
        front = newFront;

    glitch::core::quaternion target;
    vector3df direction(0.0f, 0.0f, 0.0f);
    if (moveStrength > 0.0f) {
        target = calculateRotation(moveAngle, moveStrength);
        direction = target * vector3df(0.0f, 1.0f, 0.0f);
        direction.Z = 0.0f;
        direction.normalize().invert();
    }
    if (!(moveStrength > 0.0f)) {
        if (flightMode != 0) {
            glitch::core::quaternion upright;
            upright.slerp(current, rotation, 0.2f);
            vector3df heading = upright * vector3df(0.0f, 0.0f, 1.0f);
            heading.Z = 0.0f;
            heading.normalize();
            if (flightMode == 2)
                heading.invert();
            float angle = acos(glitch::core::clamp(heading.dotProduct(vector3df(0.0f, -1.0f, 0.0f)), -1.0f, 1.0f));
            if (heading.dotProduct(vector3df(1.0f, 0.0f, 0.0f)) < 0.0f)
                angle = -angle;
            rotation = glitch::core::quaternion(0.0f, 0.0f, angle);
            flightMode = 0;
        }
    } else {
        const float tilt = maximumTilt * 0.017453292f * strength;
        if ((flightMode == 0 || flightMode == 1) && moveStrength <= g_threshold_maxIntensityToBackwardMode
            && direction.dotProduct(newFront) < g_threshold_angleToBackwardMode)
            flightMode = 2;
        else if ((flightMode == 2 || flightMode == 0) && moveStrength <= g_threshold_maxIntensityToForwardMode
                 && direction.dotProduct(newFront) > g_threshold_angleToForwardMode)
            flightMode = 1;
        switch (flightMode) {
        case 1:
            rotation = target * glitch::core::quaternion(tilt, 0.0f, 0.0f);
            break;
        case 2:
            rotation = target * glitch::core::quaternion(-(tilt * g_jetpackBackwardTiltLimiter), 0.0f, 3.1415927f);
            break;
        }
    }

    glitch::core::quaternion smooth;
    sceneNode->setRotation(smooth.slerp(current, rotation, 0.05f));
    sceneNode->setPosition(position);
    sceneNode->updateAbsolutePosition(false);
    if (isDrivenByPlayer()) {
        const float distance = position.getDistanceFrom(previousPosition);
        Player::s_player->addDistanceTravelled(distance, 2);
    }
    previousPosition = position;
    const vector3df up(0.0f, 0.0f, 1.0f);
    body->SetTransformZ(GetPosition().Z / 100.0f, &up.X);
}
