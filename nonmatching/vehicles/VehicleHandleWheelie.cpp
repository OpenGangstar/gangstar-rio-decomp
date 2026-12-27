// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 688 of 708 bytes. Retail does not fuse lift * 144 + wheelieForce and assigns the
// VFP registers differently.
//
// Vehicle::_handleWheelie computes the force that lifts the front wheel of a motorbike.

#define VEHICLE_CALLS_MENU_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

void Vehicle::_handleWheelie(const glitch::core::vector2d<float> &offset, const vector3df &size)
{
    if (!wheelieEnabled || !MenuMgr::getInstance()->unknown_ca)
        return;
    wheelieForce = 0.0f;
    if (seatCount <= 0 || seats[0].occupant != Player::s_player || burnoutActive)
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
    const float frequency = 1.0f / static_cast<unsigned int>(GS3DStuff::s_dt);
    float change = ((velocity - acceleration) * 1000.0f * frequency).dotProduct(front);
    if (change > 100.0f) {
        wheelieForce += 960.0f;
        change = 100.0f;
    } else if (change < -100.0f) {
        wheelieForce -= 960.0f;
        change = -100.0f;
    } else {
        wheelieForce += change * 0.1f * 96.0f;
    }
    const float amount = clamp(change >= 0.0f ? input : -input, 0.0f, 1.0f);
    wheelieForce += change * amount * 144.0f;
    wheelieForce += input * velocity.dotProduct(front) * 45.0f;
    wheelieForce *= wheelieScale;
}
