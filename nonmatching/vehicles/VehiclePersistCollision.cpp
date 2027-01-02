// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 740 bytes, retail 760: retail places the test after crushed = other out of line and expands the test for the fall-through path.
// Retail still tests both pointers when the other vehicle is of neither kind. Here partial redundancy elimination
// finds that the test is always false there, because the pointers can only both be set by the other vehicle, and the
// second value range pass removes it. A named bool, a bool set in each branch, & in place of && and swapped operands
// give the same 740 bytes; a helper with reference parameters gives 724.
// Round 9, two searches (60 and 16 variants), which uses up the limit of six attempts: conditional expressions for the
// first pair (748 bytes), separate tests (732 to 744), reference helpers and a helper for "both set", expanded early or
// late (732 to 740), a small struct that holds the pair (740 to 752). All of them still lose the test. In retail the two
// pointers must come from merges that the compiler could not relate to each other.
// Round 12, no new source form, only the dumps: the test is lost because -O3 also moves expressions that are only partly
// anticipated (-fdump-tree-pre): it puts the constant 0 at the merge behind the tests of this vehicle. In retail this step
// did not happen there, but the same pass did insert the test at the merge behind the tests of the other vehicle. Without the
// pass, without value ranges or with -O2 the function has 728 bytes, so the flags are not the reason.
//
// Vehicle::persistCollision keeps track of a vehicle that rolls over another one.
//
// Round 14, one attempt (14 forms): the negated test first, both pointers set in each branch, conditional expressions, a flag
// set in steps or in each branch. They give 732 to 752 bytes, and the test is still lost.
//
// Round 16: in a merged file of the whole unit (0x617bb8 to 0x62e46c, -fno-unit-at-a-time, -finline-limit=300) the function
// has the same 740 bytes. The calls that are expanded agree with retail, so the neighbours are not the cause.
//
// Round 20, four attempts (40 to 48 variants each). The form below has retail's size, 760 bytes, and keeps the test: a helper,
// used for this vehicle and for the other one, enters a vehicle as crusher or crushed and tells in each branch whether
// both are known. It must be expanded late (attribute used); expanded early it gives 756 bytes and another order of blocks. What
// is left: for a vehicle of neither kind GCC threads the two tests here, where retail computes one value (cmp, cmpne, moveq,
// movne) that joins the two other values, and two stack slots are exchanged. With (crushed != 0) & (crusher != 0) in the last
// line the value is computed, but at -O3 the constant 0 from the older notes replaces it (744 bytes). The same form at -O2 has
// 760 bytes and every block of retail, with crusher and crushed in r4 and r5 exchanged; no order of declarations, parameters or
// operands corrects that. -O2 is a diagnosis only, because many matching functions of this class break with it.
//
// Round 21, three attempts (49, 50 and 33 variants): 8 of 190 words differ now. Two nested tests in the last case of the helper, in
// place of &&, leave the joined value in place. What is left: retail computes the value of the last case with cmp, cmpne, moveq and
// movne, here a branch skips the second test, and two stack slots ([sp, #4] and [sp, #8]) are exchanged. The limit of PRE
// for partly anticipated values (--param max-partial-antic-length, 2 to 1,000, as a diagnosis) changes nothing. Without
// the value range pass the form with & keeps its test at -O3 too.

#include "../../src/game/vehicles/Vehicle.h"

// Enters a vehicle as the one that crushes or the one that is crushed, and tells whether both are known.
// The helper and its name are inferred; it holds only code that retail has in this function.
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
    if (!crushed)
        return false;
    return crusher != 0;
}

void Vehicle::persistCollision(int flags, Vehicle *other)
{
    Vehicle *crusher = 0;
    Vehicle *crushed = 0;
    addVehicle(this, crusher, crushed);
    if (other) {
        if (addVehicle(other, crusher, crushed) && crushed->unknown_369) {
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
