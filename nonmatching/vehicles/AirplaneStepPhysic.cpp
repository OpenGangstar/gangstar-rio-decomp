// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 3,224 bytes, the right size. The structure, the stack slots and the calls agree. Retail divides the
// sum of the wheel speeds before it tests unknown_960; here the compiler moves the division into the branch that uses
// it, and the floating-point registers around it follow from that. First difference at +0x224. -fno-tree-sink keeps the
// division in its place but also moves 1 - stall, so it is not the flag that retail used.
#define VECTOR_DIVISION_OUT_OF_LINE
#include "../../src/game/vehicles/Airplane.h"

extern "C" double fabs(double value);
extern "C" float fabsf(float value);
extern "C" int abs(int value);

extern float g_planeMaxPitchRate;
extern float g_planeMinStallInfluence;
extern float g_planeUserInputPitchModScaler;
extern float g_planeXYPitchModScaler;
extern float g_planeZPitchModScaler;

// Changes a tuning value in percent to a factor.
static inline float percent(float value)
{
    return value * 0.01f;
}

// In the air the airplane pitches and rolls with the input. On the ground or in water it follows its wheels.
void Airplane::stepPhysic()
{
    sceneNode->getAbsoluteTransformation().rotateVect(transformedOffset, wheelCenter);
    vector3df position(body->GetPosition().x * 100.0f, body->GetPosition().y * 100.0f,
                       (wheels[0].position.Z + wheels[1].position.Z + wheels[2].position.Z + wheels[3].position.Z)
                               / wheelCount
                           - transformedOffset.Z);

    bool touchesWater = false;
    for (int i = 0; i < wheelCount; ++i) {
        const vector3df wheel = wheels[i].position;
        if (wheel.Z <= physicAttributes->GetWaterHeight(wheel))
            touchesWater = true;
    }

    const float speedRatio = glitch::core::clamp(sqrtf(linearVelocity.getLengthSQ()) / unknown_82c, 0.0f, 1.0f);
    if ((isAirborne() && !touchesWater) || (unknown_094 < 0.0f && speedRatio == 1.0f)) {
        float pitch = pitchAngle;
        const float maximumPitch = unknown_834;
        const float maximumRoll = speedRatio * unknown_830;
        const b2Vec2 bodyVelocity = body->GetLinearVelocity();
        float climb = 0.0f;
        for (int i = 0; i < wheelCount; ++i)
            climb += wheels[i].speed;
        climb /= wheelCount;
        const vector3df velocity(bodyVelocity.x, bodyVelocity.y, 0.0f);
        const float pitchRate = g_planeMaxPitchRate * 0.017453292f * unknown_81c;
        if (unknown_960) {
            const float stall = g_planeMinStallInfluence * 0.01f;
            pitch = pitchAngle + (stall + glitch::core::clamp((maximumPitch + pitch) / (maximumPitch + maximumPitch), 1.0f - stall, 1.0f)) * pitchRate;
        } else if (unknown_094 != 0.0f) {
            const float forwardRatio = glitch::core::clamp(velocity.getLength() / maxSpeed, 0.0f, 1.0f);
            const float climbRatio = glitch::core::clamp<float>(fabs(climb) / 9.80665f * 3.0f, 0.0f, 1.0f);
            const float direction = unknown_094 > 0.0f ? 1.0f : -1.0f;
            pitch = pitchAngle + pitchRate * unknown_094 * g_planeUserInputPitchModScaler * 0.01f
                + direction * fabsf(unknown_094) * forwardRatio * pitchRate * g_planeXYPitchModScaler * 0.01f;
            pitch -= percent(direction * fabsf(unknown_094) * climbRatio * pitchRate * g_planeZPitchModScaler);
        }
        if (pitch > maximumPitch)
            pitch = maximumPitch;
        else if (pitch < -maximumPitch)
            pitch = -maximumPitch;
        pitchAngle = pitch;
        rollAngle += unknown_81c * ((unknown_50c ? -1.0f : 1.0f) * unknown_510 * maximumRoll - rollAngle);

        glitch::core::quaternion tilt(pitchAngle, rollAngle, 0.0f);
        glitch::core::quaternion yaw;
        yawDegrees = body->GetAngle() * 57.29578f;
        _setYaw(yawDegrees * 0.017453292f);
        yaw.setAngleAxis(yawDegrees * 0.017453292f, vector3df(0.0f, 0.0f, 1.0f));
        sceneNode->setRotation(yaw * tilt);
    } else {
        const VehicleWheel &wheel0 = wheels[0];
        const VehicleWheel &wheel1 = wheels[1];
        const VehicleWheel &wheel2 = wheels[2];
        const VehicleWheel &wheel3 = wheels[3];
        vector3df forward = (wheel1.position + wheel0.position) / 2.0f - (wheel3.position + wheel2.position) / 2.0f;
        vector3df side = (wheel1.position + wheel3.position) / 2.0f - (wheel0.position + wheel2.position) * 0.5f;
        forward.normalize();
        side.normalize();
        vector3df up = side.crossProduct(forward);
        up.normalize();
        body->SetTransformZ(GetPosition().Z / 100.0f, &up.X);
        if (abs(forward.Z) > 0.95f) {
            wheels[0].onGround = false;
            wheels[1].onGround = false;
            wheels[2].onGround = false;
            wheels[3].onGround = false;
            unknown_6d4 = 1000.0f;
        }

        vector3df flatForward(forward.X, forward.Y, 0.0f);
        vector3df flatSide(side.X, side.Y, 0.0f);
        flatForward.normalize();
        flatSide.normalize();
        pitchAngle = acosf(glitch::core::clamp(flatForward.dotProduct(forward), -1.0f, 1.0f));
        rollAngle = acosf(glitch::core::clamp(flatSide.dotProduct(side), -1.0f, 1.0f));
        if (forward.dotProduct(vector3df(0.0f, 0.0f, 1.0f)) > 0.0f)
            pitchAngle = -pitchAngle;
        if (side.dotProduct(vector3df(0.0f, 0.0f, 1.0f)) < 0.0f)
            rollAngle = -rollAngle;

        glitch::core::quaternion yaw;
        glitch::core::quaternion pitch;
        glitch::core::quaternion roll;
        yaw.fromAngleAxis(yawDegrees * 0.017453292f, vector3df(0.0f, 0.0f, 1.0f));
        pitch.fromAngleAxis(pitchAngle, vector3df(1.0f, 0.0f, 0.0f));
        roll.fromAngleAxis(rollAngle, vector3df(0.0f, 1.0f, 0.0f));
        sceneNode->setRotation(yaw * pitch * roll);
    }

    previousPosition = sceneNode->getPosition();
    sceneNode->setPosition(position);
    sceneNode->updateAbsolutePosition(false);
    if (isDrivenByPlayer())
        Player::s_player->addDistanceTravelled(position.getDistanceFrom(previousPosition), 2);
    body->SetTransformZ(GetPosition().Z / 100.0f, &sceneNode->getAbsoluteTransformation().getUp().X);
}
