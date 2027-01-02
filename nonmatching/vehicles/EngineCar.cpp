// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/vehicles/EngineCar.h"

// Retail has normalize() as a separate function too. The explicit instance stands for its other callers and delays the
// expansion here, which puts the two square root blocks in retail's order.
namespace glitch {
namespace core {
template <typename T>
inline vector3d<T> &vector3d<T>::normalize()
{
    T length = getLengthSQ();
    if (length != 0)
        *this *= T(1) / sqrtf(length);
    return *this;
}
}
}
template Vector3 &Vector3::normalize();

// NONMATCHING: movePointOnPath has retail's size (1100 bytes); 4 of 275 words differ, at +0x8c, +0x90, +0x11c and
// +0x27c.
// Round 11 (6 attempts, 179 scripted forms): "current" is a copy of the first index ("first"), made after "next" is
// computed, and "next" is unsigned. first += ... ? 1 : 0 gives retail's sum of size and step.
// Round 12 (6 attempts, 285 scripted forms): the test for the end of the path is a function of its own with two steps.
// That raises the estimated frequency of the loop block that calls getWaypoint, so the address of "to" stays in r8 and
// "point" is spilled, as in retail. Writing the last step to "current" gives
// retail's movne, but in the form of round 13 it leaves 94 words.
// Round 13 (6 attempts, 254 scripted forms): operator+ and operator- of the vector copy the left side and add to or
// subtract from the copy, which gives the order of the components. The test for the end is a local flag set in two
// steps, in place of the function of round 12. That puts the block that goes back to the start of the loop at the end.
// Before round 16: (1) "first" and "next" have each other's register (r4 and r6 in retail), as have s13 and s14; (2) the operands of two
// products, which GCC orders by SSA version; (3) the order of a few instructions around the calls.
// No effect: the shape of the loop, instances of the vector operators, the order of the two sums, the opposite
// predicate. A function for closest == to makes the code worse.
// Round 16 (6 attempts, 279 scripted forms) brought 88 words down to 4. The flag for the end of the path was wrong: a plain
// "a || b" with the break inside it lowers the frequency of the loop and gives "first" and "next" retail's registers.
// The last step written to "current" gives retail's movne, and "first" declared before "step" retail's sum.
// What is left: (1) GCC writes the product of direction.X and "remaining" with the operands exchanged, twice. It orders
// them by SSA version, and retail's two names of direction.X after normalize() are lower than that of "remaining", as if
// the SRA pass had got released names just there. (2) The copy of "first" to r1 and the address of "from" stand in the
// other order, as if a copy of "first" stood in front of the first call. No effect: the vector operators, separate
// direction variables, functions for the tests and the calls, unsigned types, other forms of the constructor.
void EngineCar::movePointOnPath(bool forward, float amount, Vector3 &point, unsigned int &pointSegment, bool &atEnd)
{
    const Path *track = path;
    atEnd = false;
    float remaining = abs(static_cast<int>(amount));
    int first;
    int step;
    if ((forward && amount >= 0.0f) || (!forward && amount < 0.0f)) {
        step = 1;
        first = pointSegment;
    } else {
        step = -1;
        first = pointSegment;
        first += first < static_cast<int>(track->waypoints.size()) + step ? 1 : 0;
    }
    unsigned int next = step + first;
    int current = first;
    Vector3 from;
    Vector3 to;
    track->getWaypoint(first, from);
    track->getWaypoint(next, to);
    Vector3 direction = to - from;
    direction.normalize();
    Vector3 target = point + direction * remaining;
    Vector3 closest;
    closest = CollisionHelpers::getClosestPoint(Line3(from, to), target);
    from = point;
    while (closest == to) {
        if (next == track->waypoints.size() - 1 || next == 0) {
            atEnd = true;
            break;
        }
        remaining -= (to - from).getLength();
        from = to;
        current += step;
        next += step;
        track->getWaypoint(next, to);
        direction = to - from;
        direction.normalize();
        target = closest + direction * remaining;
        closest = CollisionHelpers::getClosestPoint(Line3(from, to), target);
    }
    if (step != 1)
        current = next;
    pointSegment = current;
    point = closest;
}

// 584 of 596 bytes: retail keeps show() of the locomotive inline and swaps two registers of the
// camera position.
