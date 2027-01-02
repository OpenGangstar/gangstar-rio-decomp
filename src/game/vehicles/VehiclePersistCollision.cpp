// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-vrp
// Separate from the rest of the class: -fno-tree-vrp is a fitted flag, and that retail used it is not proved. With the value
// range pass GCC 4.4.3 finds that two vehicles of neither kind can never both be set and removes the last test of
// addVehicle, which retail keeps. Without the flag the closest form differs in 2 of 190 words: two nested tests in place of
// the & in the last line, where one branch stands for retail's conditional compare. Several hundred forms were tried.
//
// Vehicle::persistCollision keeps track of a vehicle that rolls over another one.
#include "Vehicle.h"

// Enters a vehicle as the one that crushes or the one that is crushed, and tells whether both are known.
// The helper and its name are inferred; it holds only code that retail has in this function.
// "used" stands for a helper that the compiler had to keep as a function of its own, for instance because of a caller elsewhere
// in the unit: GCC then expands it only after the early passes, as retail's order of blocks requires.
__attribute__((used)) static inline bool addVehicle(Vehicle *vehicle, Vehicle *&crusher, Vehicle *&crushed)
{
    if (vehicle->unknown_368) {
        crusher = vehicle;
        return crushed != 0;
    }
    if (vehicle->unknown_369) {
        crushed = vehicle;
        return crusher != 0;
    }
    return (crushed != 0) & (crusher != 0);
}

void Vehicle::persistCollision(int flags, Vehicle *other)
{
    Vehicle *crusher = 0;
    Vehicle *crushed = 0;
    addVehicle(this, crusher, crushed);
    bool both = false;
    if (other)
        both = addVehicle(other, crusher, crushed);
    if (both) {
        if (crushed->unknown_369) {
            const vector3df position = crushed->GetPosition();
            const b2Vec2 point(position.X / 100.0f, position.Y / 100.0f);
            bool touching = false;
            for (b2Fixture *fixture = crusher->getBody()->fixtures; fixture; fixture = fixture->next) {
                if (!fixture->sensor && fixture->shape->TestPoint(fixture->body->GetTransform(), point)) {
                    if (!crushed->unknown_1f0)
                        touching = true;
                }
            }
            const b2Transform transform = crushed->getBody()->GetTransform();
            const b2Shape *const shape = crushed->getBody()->fixtures->shape;
            bool wheelTouching = false;
            for (int i = 0; i < crusher->getWheelCount(); ++i) {
                Wheel *const wheel = crusher->getWheel(i);
                const b2Vec2 wheelPosition(wheel->position.X * 0.01f, wheel->position.Y * 0.01f);
                if (shape->TestPoint(transform, wheelPosition)) {
                    wheelTouching = true;
                    if (!wheel->crushed)
                        touching = true;
                    wheel->crushed = true;
                    wheel->crushOffset = crushed->getCrushOffset();
                } else {
                    wheel->crushed = false;
                }
            }
            if (touching && !crushed->unknown_1f0)
                crushed->crush(this);
            crushed->unknown_1f0 = touching;
            if (!wheelTouching && crushed->unknown_374)
                crushed->vehicleFlags &= ~0x40000000;
        }
    }
    collisionFlags |= flags;
    collisionTime = Application::s_application->device->timer->getTime();
}
