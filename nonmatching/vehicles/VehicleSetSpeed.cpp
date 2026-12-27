// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 452 bytes, 7 words without relocations differ. Only the order of two cold blocks is wrong:
// retail has the call of WakeUp, then the test of the high half of the state mask, then the case without
// intersections. The compiler sorts them by falling frequency (-fdump-rtl-bbro).
//
// - WakeUp: 513 here, because the test of the body type is even (50 percent) when SetLinearVelocity is expanded early.
//   Expanded late it is an early return (61 percent), which gives 3539 * 0.61 * 0.29 = 626.
// - High half of the mask: 3008 * 0.29 = 872. 3008 is 3539 * 0.85, the null test of the driver. Threading the jump for
//   an empty vehicle leaves that number too high; the true value 3539 * 0.73 * 0.85 * 0.29 = 637 is still above 626.
// Retail's mask block must lie between 400 and the frequency of WakeUp, so its test of the driver or of the seat count
// had a lower probability, or its test of the body type a higher one.
//
// About 21 variants were tried before round 9. Round 9, one attempt by dump (hasState, getDriver and SetLinearVelocity
// expanded late, a local for the driver, getDriver through a seat index): no change of the 872. Attempts are used up.
// Round 10, helpers marked as used (about 60 variants, three attempts): with the driver test in a helper and
// SetLinearVelocity kept out of early inlining, WakeUp gets its 626, but the mask block stays above it (7 words). Tests
// that return early give 17 or 21 words, and a second call of getTargetSpeed 18 or 19.
//
// Vehicle::setSpeed gives a spawned vehicle the speed of its road.

#include "../../src/game/vehicles/Vehicle.h"

__attribute__((used)) static inline void setSpawnSpeed(Vehicle *vehicle, const PhysicInfo &info)
{
    const TriangleUID triangle = info.triangle;
    if (!triangle.getLayer().hasIntersections)
        vehicle->setTargetSpeed(Vehicle::getSpawnInitialSpeed(info.material, 1, static_cast<int>(vehicle->maxSpeed)), false);
    else
        vehicle->setTargetSpeed(Vehicle::getSpawnInitialSpeed(info.material, triangle.getTriangle().wrongWay.secondLaneCount, static_cast<int>(vehicle->maxSpeed)), false);
}

void Vehicle::setSpeed()
{
    if (immobilized)
        return;
    const vector3df front = GetFront();
    const PhysicInfo &info = *physics->info;
    if (!info.triangle.isValid()) {
        glf::Console::Println("WARNING: cannot setSpeed because triangleUID is invalid\n");
        return;
    }
    if (!getDriver() || !getDriver()->hasState(4)) {
        setSpawnSpeed(this, info);
    }
    speed = getTargetSpeed();
    body->SetLinearVelocity(b2Vec2(speed * front.X, speed * front.Y));
    velocity = vector3df(body->GetLinearVelocity().x, body->GetLinearVelocity().y, velocity.Z);
}
