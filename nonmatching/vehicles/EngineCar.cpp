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

// NONMATCHING: movePointOnPath is 1092 bytes, retail 1100. The instructions of the loop agree with retail; its
// registers and two instructions do not. Round 11 (6 attempts, 179 scripted forms) solved the part that rounds 7 to 10
// could not:
// - "current" is a copy of the first index ("first"), made after "next" is computed, and "next" is unsigned. The first
//   sum and the sum in the loop then use different pseudo registers, so gcse1 no longer replaces current + step by the
//   old "next". With an unsigned "current" the induction variable pass removes it (1132 bytes); with a signed "next" the
//   old value of "next" gets a copy of its own (1100 bytes, but other instructions).
// - first += ... ? 1 : 0 gives retail's sum of size and step with the step in a register (+0x80).
// What is left: retail keeps the address of "to" in r8 and spills "point" to [sp, #4]; GCC does the opposite here. In the
// dump of the register allocator "point" costs 8800 and the address of "to" 5190, because the block in the loop that
// calls getWaypoint has a frequency of 343 and the one that calls getClosestPoint 912. With 912 for both, the address of
// "to" would cost about 10900 and stay in its register. The next step is to find what lowers the first frequency,
// probably jump threading. Eleven shapes of the loop, other positions of "current" and local vectors do not change it.
// Before that: single optimisation flags and instances of size(), getSize(), the operators and getLength() do not help.
void EngineCar::movePointOnPath(bool forward, float amount, Vector3 &point, unsigned int &pointSegment, bool &atEnd)
{
    const Path *track = path;
    atEnd = false;
    float remaining = abs(static_cast<int>(amount));
    int step;
    int first;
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
        if (!(next == track->waypoints.size() - 1 || next == 0)) {
            remaining -= (to - from).getLength();
            from = to;
            current += step;
            next += step;
            track->getWaypoint(next, to);
            direction = to - from;
            direction.normalize();
            target = closest + direction * remaining;
            closest = CollisionHelpers::getClosestPoint(Line3(from, to), target);
        } else {
            atEnd = true;
            break;
        }
    }
    pointSegment = step == 1 ? current : next;
    point = closest;
}

// 584 of 596 bytes: retail keeps show() of the locomotive inline and swaps two registers of the
// camera position.
