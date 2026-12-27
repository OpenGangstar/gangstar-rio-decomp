// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/vehicles/EngineCar.h"

// NONMATCHING: movePointOnPath is 1112 bytes, retail 1100. An unsigned "next" gives the stack frame of retail. What is
// left: retail adds the step to "current" and to "next" in every round of the loop, but GCC sees here that the new
// "current" is the old "next" and copies it, which costs a register and exchanges others. Retail also keeps the size
// plus step as a sum of two registers where the step is known to be -1. Tried: the steps in the other order, at the
// start and at the end of the loop, "next" as a copy that is advanced, an unsigned "current", the step from ?: or two
// ifs, the early exit first, a closest point initialised by the call (1156 bytes), and single optimisation flags.
// Round 8 tried 27 further forms: other loops (1028 to 1200 bytes), a constant step, and "next" not as a variable but as
// current + step at each use (1096 with an unsigned "current", else 1112). Retail's test for the first point compares
// the sum next + step with step, so the induction variable optimisation there kept both counters.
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
    direction.normalizeInline();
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
        direction.normalizeInline();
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
