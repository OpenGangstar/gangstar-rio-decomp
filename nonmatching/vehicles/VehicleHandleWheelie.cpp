// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 708 bytes, 25 of 177 words differ, all of them VFP register numbers. Retail gives s12 to s7 to
// the velocity X, Y, Z and the front X, Y, Z in this order; here Z comes first and the two vectors alternate, and
// s12 and s13 are swapped in the first half. The six have equal costs in the register allocator, so their order
// follows the numbers of the pseudo registers. Local copies of both vectors change the order, but not to retail's.
// The lift is computed in both branches: the compiler merges the two copies late, so the product is not fused with
// the sum.
//
// Nine attempts. Round 10: the six values are pseudo registers of the RTL gcse pass (r264 to r269). The allocator
// orders them by a reverse scan of the last block, which gives Z, X, Y with front and velocity alternating. Explicit
// instances of the vector operators and a used division (28 variants) and 24 forms of the dot product give 25 words at
// best, local copies 25 or 26.
//
// Vehicle::_handleWheelie computes the force that lifts the front wheel of a motorbike.
//
// Round 14, one attempt (12 forms of a dot product that takes its vectors by value): no change, 25 words. Retail numbers
// the temporaries in the order velocity X, Y, Z, then direction X, Y, Z.
//
// Round 16, one attempt (48 combinations of the force, the lift and the sum): 25 words at best, and 28 words in a merged file
// of the whole unit. The dumps explain the order of the registers. The gcse pass numbers the six values in the order of its
// hash table. The position there depends linearly on the register number of this, the stack offset of front and the table size
// (a quarter of the number of instructions). Copying velocity first, as vector3df(velocity), already gives retail's order
// there (velocity X, Y, Z, front X, Y, Z), but still 25 words: the register allocator meets the values in the last block
// first, in the order of its instructions. Retail's order would follow if it met them first as live at the entry of another
// block, which means that a block that is placed behind the last product in the block chain still exists at that point.
//
// Round 18, two attempts, none adopted. Nested conditions in place of the early returns, a return at the end, a copied velocity, the
// exchanged product, -fstack-protector and the NDK's inlining flags keep the 25 words (28 forms). The end of the function
// repeated in the branches of the lift gives 31 or 61 words or 716 bytes, a product computed before them 732 bytes (24 forms).
//
// Round 21, two attempts (45 and 36 variants), none adopted. Helpers for the lift, the limit of the change and the rate keep the 25
// words if they are expanded early and stay calls if they are marked as used. Vector helpers that assign the components or change
// a copy, a front built again from its components and a named product keep the 25 words as well. As a diagnosis, ten
// compiler flags give 25 words or more.
//
// Round 24, three attempts (32, 35 and 46 variants), 25 words at best: limits by value, a switch with one case for the guards, the
// change and the lift, nested guards, and helpers for the products, the limit, the lift and the division, also as templates
// that are declared extern. A copy of the velocity gives 696 bytes.

#define VEHICLE_CALLS_MENU_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

static inline vector3df divide(const vector3df &vector, float divisor)
{
    const float factor = 1.0f / divisor;
    return vector3df(vector.X * factor, vector.Y * factor, vector.Z * factor);
}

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
    const vector3df rate = divide((velocity - acceleration) * 1000.0f, static_cast<unsigned int>(GS3DStuff::s_dt));
    float change = rate.dotProduct(front);
    if (change > 100.0f) {
        wheelieForce += 960.0f;
        change = 100.0f;
    } else if (!(change < -100.0f)) {
        wheelieForce += change * 0.1f * 96.0f;
    } else {
        wheelieForce -= 960.0f;
        change = -100.0f;
    }
    float lift;
    if (change < 0.0f)
        lift = change * clamp(-input, 0.0f, 1.0f) * 144.0f;
    else
        lift = change * clamp(input, 0.0f, 1.0f) * 144.0f;
    wheelieForce += lift;
    wheelieForce += input * velocity.dotProduct(front) * 45.0f;
    wheelieForce *= wheelieScale;
}
