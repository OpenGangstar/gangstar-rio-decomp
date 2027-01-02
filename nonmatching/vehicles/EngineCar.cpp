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

// NONMATCHING: movePointOnPath is 1112 bytes, retail 1100. An unsigned "next" gives the stack frame of retail. What is
// left: retail adds the step to "current" and to "next" in every round of the loop, but GCC sees here that the new
// "current" is the old "next" and copies it, which costs a register and exchanges others. Retail also keeps the size
// plus step as a sum of two registers where the step is known to be -1. Tried: the steps in the other order, at the
// start and at the end of the loop, "next" as a copy that is advanced, an unsigned "current", the step from ?: or two
// ifs, the early exit first, a closest point initialised by the call (1156 bytes), and single optimisation flags.
// Round 8 tried 27 further forms: other loops (1028 to 1200 bytes), a constant step, and "next" not as a variable but as
// current + step at each use (1096 with an unsigned "current", else 1112). Retail's test for the first point compares
// the sum next + step with step, so the induction variable optimisation there kept both counters.
// Round 9 (5 attempts, about 110 scripted forms) varied the types of the counters and the step, how "next" starts, how
// the step is chosen and how the last index is taken. Adding the step to "current" after the loop gives 1104 bytes, but
// retail selects "next" there. The extra copy comes from GCC's partial redundancy elimination: it knows that the first
// current + step is the initial "next". Retail shows neither that nor the constant -1 in the limit of the other branch,
// so both come from a form in which GCC does not know the value of the step.
// Round 10 (6 attempts, 223 scripted forms and flags): the three extra instructions are the copy current = old next, the
// addition at the end of the loop, and a spill of the address of "to" that follows from the register they cost. They
// come from the partial redundancy elimination on RTL (gcse1), not from the one on trees: the optimised tree still has
// current + step in each round. It fails only when the first "next" and the loop use different pseudo registers for the
// step (signed and unsigned); that gives 1128 bytes, because then the step takes two registers. The sum with the
// register at +0x80 is probably the work of postreload: -1 is already in r5 there, while it is set after the sum here.
// Instances of size(), getSize(), the operators and getLength() do not help.
void EngineCar::movePointOnPath(bool forward, float amount, Vector3 &point, unsigned int &pointSegment, bool &atEnd)
{
    const Path *track = path;
    atEnd = false;
    float remaining = abs(static_cast<int>(amount));
    int step;
    int current;
    if ((forward && amount >= 0.0f) || (!forward && amount < 0.0f)) {
        step = 1;
        current = pointSegment;
    } else {
        step = -1;
        current = pointSegment;
        if (current < static_cast<int>(track->waypoints.size()) + step)
            ++current;
    }
    unsigned int next = current + step;
    Vector3 from;
    Vector3 to;
    track->getWaypoint(current, from);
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
    if (step != 1)
        current = next;
    pointSegment = current;
    point = closest;
}

// 584 of 596 bytes: retail keeps show() of the locomotive inline and swaps two registers of the
// camera position.
