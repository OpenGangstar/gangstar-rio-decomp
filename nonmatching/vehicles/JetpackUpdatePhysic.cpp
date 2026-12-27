// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char
// NONMATCHING after six attempts: 3,736 bytes, retail has 3,744. The calls, the stack frame and almost all
// instructions agree. Three conditions differ in the placement of their blocks: retail moves out of line the block
// that stores a master volume of 1, the damping test for a negative speed and the lower limit of the speed near the
// maximum height. Two operand orders and a few floating-point registers also differ.
#define BODY_VELOCITY_OUT_OF_LINE
#define VECTOR_DISTANCE_OUT_OF_LINE
#include "../../src/game/vehicles/Jetpack.h"

extern "C" double cos(double value);
extern "C" float fabsf(float value);

static inline float clampSpeed(float value, float low, float high) // the name is inferred
{
    return glitch::core::clamp(value, low, high);
}

// Moves the jetpack: thrust and drag act on the Box2D body, and the first wheel holds the vertical position and speed.
void Jetpack::UpdatePhysic(float elapsed)
{
    unknown_81c = elapsed;
    if (exploded)
        return;
    sceneNode.get()->updateAbsolutePosition(true);

    // A damaged jetpack loses power.
    float power = 1.0f;
    const int health = unknown_5dc;
    const int fullHealth = maximumHealth;
    if (unknown_793) {
        power = static_cast<float>(health) / static_cast<float>(fullHealth);
        if (power < 0.15f)
            power = 0.3f;
        else
            power *= 2.0f;
    }
    setMasterVolume(power);
    float maximumSpeed = maxSpeed;
    maximumSpeed *= power;

    // Under water the engine fades out.
    float control = 1.0f;
    bool submerged = false;
    if (physicAttributes->ground->IsCurrentMaterialID(6)) {
        const vector3df position = GetPosition();
        const float water = physicAttributes->GetWaterHeight(position);
        if (water > position.Z) {
            submerged = true;
            const float depth = position.Z - water;
            if (unknown_87c == -1)
                unknown_87c = 1000;
            const float ratio = depth < -300.0f ? 1.0f : depth / -300.0f;
            if (ratio == 1.0f && flightMode != 3)
                flightMode = 3;
            control = 1.0f - ratio;
            maximumSpeed *= control;
            setMasterVolume(unknown_87c * 0.6 / 1000.0 + control * 0.4);
        }
    }
    if (!submerged && unknown_87c != -1) {
        unknown_87c = -1;
        setMasterVolume(1.0f);
    }

    const float altitude = wheels[0].position.Z - glitch::core::max_(wheels[0].unknown_24.X, 0.0f);
    float groundRatio;
    if (altitude > g_jetpackAirborneHeight)
        groundRatio = 0.0f;
    else if (altitude < g_jetpackOnGroundHeight)
        groundRatio = 1.0f;
    else
        groundRatio = 1.0f - altitude / (g_jetpackAirborneHeight - g_jetpackOnGroundHeight);
    const bool nearGround = groundRatio > 0.0f;
    tiltDegrees = groundRatio * g_jetpackMinTilt + (1.0f - groundRatio) * g_jetpackMaxTilt;

    for (int i = 0; i < wheelCount; ++i)
        sceneNode->getAbsoluteTransformation().transformVect(wheels[i].position, wheels[i].offset);

    const glitch::core::quaternion current(sceneNode->getRotation());
    vector3df thrust = current * vector3df(0.0f, 0.0f, 1.0f);
    thrust.Y = -thrust.Y;
    unknown_890 = acos(glitch::core::clamp(thrust.dotProduct(vector3df(0.0f, 0.0f, 1.0f)), -1.0f, 1.0f));
    const float angle = unknown_890;
    float boost = 1.0f;
    const float boostLimit = g_jetpackGroundBoostMaxTilt;
    if (nearGround && angle < boostLimit)
        boost += groundRatio * g_jetpackGroundBoostMod * (1.0f - angle / boostLimit);
    float strength;
    if (driverCount > 0 && drivers[0]) {
        if (unknown_524 > 0.0f)
            strength = boost * unknown_524 * g_jetpackUpThrustScaler;
        else
            strength = groundRatio * moveStrength * g_jetpackMinThrust;
    } else {
        strength = 0.0f;
    }
    thrust *= strength * 1961.33f;
    float upwardThrust = thrust.Z;

    const float thrustScale = power * g_jetpackThrustScalar;
    b2Vec2 force(thrustScale * thrust.X, -thrust.Y * thrustScale);
    b2Vec2 direction = speed > 0.05f ? body->GetLinearVelocity() : b2Vec2(0.0f, 0.0f);
    const float speedSquared = direction.LengthSquared();
    direction.Normalize();
    b2Vec2 drag = speedSquared * 6.0f * 3.0f * 0.45f * direction;
    if (!isAirborne() && moveStrength == 0.0f && boostAmount == 0.0f && speedSquared > 0.0f) {
        const float length = body->GetLinearVelocity().Length();
        drag += (1.0f / length + length) * body->GetMass() * direction;
    }
    const float dragScale = groundRatio * g_jetpackGroundDrag + (1.0f - groundRatio) * g_jetpackAirDrag;
    body->ApplyForce(b2Vec2((force.x - dragScale * drag.x) * control, (force.y - dragScale * drag.y) * control), body->GetPosition());
    if (maximumSpeed * maximumSpeed < body->GetLinearVelocity().LengthSquared()) {
        b2Vec2 velocity = body->GetLinearVelocity();
        velocity.Normalize();
        velocity *= maximumSpeed;
        body->SetLinearVelocity(velocity);
    }

    VehicleWheel &wheel = wheels[0];
    const float gravity = unknown_81c * -1961.33f;
    const float height = wheel.position.Z - heightOffset;
    const float water = physicAttributes->GetWaterHeight(wheel.position);
    const float hoverHeight = glitch::core::max_(wheel.unknown_24.X, water) + 30.0f;
    float lift = 0.0f;
    switch (fabsf(height - hoverHeight) < 200.0f && boostAmount == 0.0f) {
    case true: {
        // The jetpack floats above the ground, and the damping slows its vertical movement.
        const float cosine = cos(angle * 2.0f);
        lift = -gravity * ((hoverHeight - height) / 200.0f + 1.0f);
        const float damping = glitch::core::clamp(unknown_81c * 500.0f * cosine, 0.0f, fabsf(lift + gravity) * 0.5f);
        if (wheel.speed > damping)
            lift -= damping;
        else if (wheel.speed < -damping)
            lift += damping;
        break;
    }
    default:
        break;
    }
    float change = lift + gravity;
    float ratio;
    float modifier;
    if (wheel.speed < 0.0f) {
        ratio = (g_jetpackMaxDownSpeed - wheel.speed) / g_jetpackMaxDownSpeed;
        modifier = g_jetpackMaxDownMod;
    } else {
        ratio = (g_jetpackMaxUpSpeed - wheel.speed) / g_jetpackMaxUpSpeed;
        modifier = g_jetpackMaxUpMod;
    }
    if (unknown_524 > 0.0f)
        upwardThrust *= modifier * (1.0f - ratio) + ratio;
    change += upwardThrust * control * elapsed;
    if (change > 0.0f)
        change *= power;
    wheel.speed = change + wheel.speed;
    wheel.speed = clampSpeed(wheel.speed, g_jetpackMaxDownSpeed, power * g_jetpackMaxUpSpeed);
    if (height > water || !physicAttributes->ground->IsCurrentMaterialID(6))
        wheel.speed = _accelerateVelocity(wheel.speed, 0.0f, 100.0f, elapsed);
    switch (height > g_jetpackMaxFullUpSpeedHeight && wheel.speed > 0.0f) {
    case true:
        wheel.speed = clampSpeed(wheel.speed, g_jetpackMaxDownSpeed,
                                          (g_jetpackMaxHeight - height) / (g_jetpackMaxHeight - g_jetpackMaxFullUpSpeedHeight)
                                              * g_jetpackMaxUpSpeed);
        break;
    default:
        break;
    }
    if (height < g_jetpackMaxHeight || wheel.speed < 0.0f) {
        wheel.position.Z += elapsed * wheel.speed;
    } else {
        wheel.position.Z = heightOffset + g_jetpackMaxHeight;
        wheel.speed = 0.0f;
    }

    const float bottom = wheel.position.Z - heightOffset;
    const float previousGround = wheel.unknown_24.X;
    PhysicAttributes *const attributes = physicAttributes;
    const BoundingBox &box = getBoundingBox();
    wheel.unknown_24.X = attributes->GetHeight(wheel.position, box.MaxEdge.Z - box.MinEdge.Z, 0, 0.0f);
    if (fabsf(wheel.unknown_24.X - previousGround) > 1000.0f)
        wheel.unknown_24.X = physicAttributes->GetHeight(wheel.position, getBoundingBox().getExtent().Z, 0, 0.0f);
    groundHeight = wheel.unknown_24.X;
    if (bottom + heightOffset * (1.0 - cos(unknown_890)) < wheel.unknown_24.X) {
        switch (wheel.speed < g_jetpackMinDamageSpeed && bottom > 0.0f) {
        case true: {
            const float impact = (wheel.speed - g_jetpackMinDamageSpeed) / (g_jetpackMaxDownSpeed - g_jetpackMinDamageSpeed);
            applyDamage(static_cast<int>(impact * impact * g_jetpackMaxDamage), 10,
                        reinterpret_cast<LevelObject *>(getDriver()), -1);
            break;
        }
        default:
            break;
        }
        const char *const sound = getImpactSound(fabsf(wheel.speed * maxSpeed / g_jetpackMaxDownSpeed), 41, 0);
        if (sound)
            SoundManager::getInstance()->playAt(sound, GetPosition(), 0, 1, 0.0f);
        wheel.position.Z = wheel.unknown_24.X + heightOffset * cos(unknown_890);
        wheel.speed = physicAttributes ? (-physicAttributes->ground->normal).dotProduct(linearVelocity) * 100.0f : 0.0f;
    } else if (bottom + heightOffset + getBoundingBox().getExtent().Z > physicAttributes->ground->ceiling) {
        wheel.position.Z = physicAttributes->ground->ceiling - getBoundingBox().getExtent().Z;
    }
    wheel.onGround = false;
    if (wheel.position.Z <= wheel.unknown_24.X + g_jetpackOnGroundHeight)
        wheel.onGround = true;
}
