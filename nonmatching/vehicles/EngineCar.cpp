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

// Whether a waypoint is the last or the first of its path. The name is inferred. The attribute "used" stands for other
// callers and delays the expansion.
__attribute__((used)) static inline bool isPathEnd(const Path *track, unsigned int index)
{
    bool isEnd = index == track->waypoints.size() - 1;
    if (!isEnd)
        isEnd = index == 0;
    return isEnd;
}

// NONMATCHING: movePointOnPath has retail's size (1100 bytes); 111 of 275 words differ, first at +0x40.
// Round 11 (6 attempts, 179 scripted forms): "current" is a copy of the first index ("first"), made after "next" is
// computed, and "next" is unsigned. first += ... ? 1 : 0 gives retail's sum of size and step.
// Round 12 (6 attempts, 285 scripted forms): the test for the end of the path is a function of its own with two steps.
// That raises the estimated frequency of the loop block that calls getWaypoint, so the address of "to" stays in r8 and
// "point" is spilled, as in retail. The last step writes to "current", as retail's movne does.
// What is left: (1) "next" and "step" have each other's register (r6 and r5 in retail); (2) the block that goes back
// to the start of the loop stands at the end of the function in retail (+0x434) and directly after its test here, so
// retail's estimate for "index is not 0" is lower; (3) the order of the components in the first target and the operands
// of two products.
// No effect: the shape of the loop, instances of the vector operators, the order of the two sums, the opposite
// predicate. A function for closest == to makes the code worse.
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
        if (!isPathEnd(track, next)) {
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
