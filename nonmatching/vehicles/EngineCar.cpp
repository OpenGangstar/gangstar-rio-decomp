// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/vehicles/EngineCar.h"

// Size differs from the 1100 bytes of retail. The remaining differences are the place where the loop
// advances "current" and "next", and a frame that is 8 bytes larger here.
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
    int next = current + step;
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
        if (!(next == static_cast<int>(track->waypoints.size()) - 1 || next == 0)) {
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
