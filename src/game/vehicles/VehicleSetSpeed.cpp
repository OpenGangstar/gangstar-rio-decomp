// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::setSpeed gives a spawned vehicle the speed of its road.
// The state of the driver is tested into a bool in two steps. That sets the estimated frequency of the test of the high
// half of the state mask, which decides its place among the cold blocks. setSpawnSpeed is an inferred helper; it is marked
// as used so that GCC expands it after it has estimated the branches.

#include "Vehicle.h"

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
    Character *const driver = getDriver();
    bool stopped = driver != 0;
    if (stopped)
        stopped = driver->hasState(4);
    if (!stopped)
        setSpawnSpeed(this, info);
    speed = getTargetSpeed();
    body->SetLinearVelocity(b2Vec2(speed * front.X, speed * front.Y));
    velocity = vector3df(body->GetLinearVelocity().x, body->GetLinearVelocity().y, velocity.Z);
}
