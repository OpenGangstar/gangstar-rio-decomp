// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// EngineCar::movePointOnPath: moves a point along the track by a distance, from waypoint to waypoint.
#include "EngineCar.h"

// Retail has normalize() as a separate function too. The explicit instance stands for its other callers and delays the
// expansion here, which puts the two square root blocks in retail's order. Retail also has operator+ and operator- as
// separate functions. Their instances keep "closest" in memory until the later scalar replacement, and that decides the
// operand order of the products with the direction; "closest" has to be declared before the direction for it.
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
template Vector3 Vector3::operator+(const Vector3 &) const;
template Vector3 Vector3::operator-(const Vector3 &) const;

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
    unsigned int current = first;
    unsigned int next = step + first;
    Vector3 from;
    Vector3 to;
    track->getWaypoint(first, from);
    track->getWaypoint(next, to);
    Vector3 closest;
    Vector3 direction = to - from;
    direction.normalize();
    Vector3 target = point + direction * remaining;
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
