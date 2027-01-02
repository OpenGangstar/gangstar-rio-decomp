// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_handleWheelie computes the force that lifts the front wheel of a motorbike.

#define VEHICLE_CALLS_MENU_MANAGER
#include "Vehicle.h"

// The names of the three helpers are inferred: retail inlined them and carries no symbols for them. The two questions
// about the vehicle have to be functions of their own, because the register allocation follows the branch
// probabilities, and these differ when the conditions stand in _handleWheelie itself.
static inline vector3df divide(const vector3df &vector, float divisor)
{
    const float factor = 1.0f / divisor;
    return vector3df(vector.X * factor, vector.Y * factor, vector.Z * factor);
}

static inline bool isDrivenByPlayer(const Vehicle *vehicle)
{
    return vehicle->seatCount > 0 && vehicle->seats[0].occupant == Player::s_player;
}

static inline bool canWheelie(const Vehicle *vehicle)
{
    return vehicle->wheelieEnabled && MenuMgr::getInstance()->unknown_ca;
}

void Vehicle::_handleWheelie(const glitch::core::vector2d<float> &offset, const vector3df &size)
{
    if (!canWheelie(this))
        return;
    wheelieForce = 0.0f;
    if (!isDrivenByPlayer(this) || burnoutActive)
        return;
    unknown_334 = 1.0f - (offset.X * offset.X + offset.Y * offset.Y) / size.getLengthSQ();
    const float input = getDriver()->accelerationInput;
    if (velocity.getLengthSQ() > 0.1f) {
        wheelieForce += (input - previousAcceleration) * 17500.0f;
        previousAcceleration = input;
    }
    vector3df front = GetFront();
    front.Z = 0.0f;
    front.normalize();
    const vector3df rate = divide((velocity - acceleration) * 1000.0f, static_cast<unsigned int>(GS3DStuff::s_dt));
    float change = rate.dotProduct(front);
    change = clamp(change, -100.0f, 100.0f);
    wheelieForce += change * 0.1f * 96.0f;
    float lift;
    if (change < 0.0f)
        lift = change * clamp(-input, 0.0f, 1.0f) * 144.0f;
    else
        lift = change * clamp(input, 0.0f, 1.0f) * 144.0f;
    wheelieForce += lift;
    // Fitted: the copy disappears, but it decides the order of the registers of both vectors.
    const vector3df speed = velocity;
    wheelieForce += input * speed.dotProduct(front) * 45.0f;
    wheelieForce *= wheelieScale;
}
