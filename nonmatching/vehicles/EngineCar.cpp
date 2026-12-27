// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/vehicles/EngineCar.h"

namespace std {
// std::find as the library unrolls it.
template <typename Iterator, typename T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    for (int trips = (last - first) >> 2; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last - first) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    default:
        return last;
    }
}

}

// 400 of 416 bytes: retail loads the first element pointer before the last one, branches for each
// type and moves the search out of line; here the block follows the tests. With -fno-early-inlining,
// iterators instead of base() and __find taking the iterator category by value, the size is 416 and
// the compiler only merges some of the type tests into cmpne; no other function here wants that flag.
void EngineCar::notifyDespawned(LevelObject *object)
{
    if (!cars.empty()) {
        int type = object->metatype;
        if (type == 505 || type == 214 || type == 344 || type == 236 || type == 77) {
            TrainCar **car = std::find(cars.begin().base(), cars.end().base(), static_cast<TrainCar *>(object));
            if (cars.end().base() != car)
                cars.erase(TrainCarList::iterator(car));
        }
    }
    GameObject::notifyDespawned(object);
}

// 1144 of 1100 bytes: retail keeps the current index and the waypoint address in registers and the
// point on the stack; here it is the other way round.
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
        if (next == static_cast<int>(track->waypoints.size()) - 1 || next == 0) {
            atEnd = true;
            break;
        }
        remaining -= (to - from).getLength();
        from = to;
        current += step;
        next += step;
        track->getWaypoint(next, to);
        direction = to - from;
        direction.normalizeInline();
        target = closest + direction * remaining;
        closest = CollisionHelpers::getClosestPoint(Line3(from, to), target);
    }
    pointSegment = step == 1 ? current : next;
    point = closest;
}

// 584 of 596 bytes: retail keeps show() of the locomotive inline and swaps two registers of the
// camera position.
void EngineCar::updateVisibility()
{
    // The squares of 15000, five percent less and five percent more.
    const float SHOW_DISTANCE = 213750000.0f;
    const float HIDE_DISTANCE = 236250000.0f;

    const Vector3 camera = CameraManager::getInstance()->getPosition();
    const Vector3 difference = GetPosition() - camera;
    const float trainLength = getTrainLength();
    float fromCamera = difference.getLengthSQ() - trainLength * trainLength;
    if (fromCamera < SHOW_DISTANCE) {
        isVisible = true;
    } else if (fromCamera > HIDE_DISTANCE) {
        if (isVisible) {
            hide();
            for (TrainCarList::iterator i = cars.begin(); i != cars.end(); ++i) {
                TrainCar *car = *i;
                if (car->flags & FLAG_VISIBLE)
                    car->hide();
            }
        }
        isVisible = false;
    }
    if (isVisible) {
        fromCamera = (GetPosition() - camera).getLengthSQ();
        if (flags & FLAG_VISIBLE) {
            if (fromCamera > HIDE_DISTANCE)
                hide();
        } else if (fromCamera < SHOW_DISTANCE) {
            show();
        }
        for (TrainCarList::iterator i = cars.begin(); i != cars.end(); ++i) {
            TrainCar *car = *i;
            fromCamera = (car->GetPosition() - camera).getLengthSQ();
            if (car->flags & FLAG_VISIBLE) {
                if (fromCamera > HIDE_DISTANCE)
                    car->hide();
            } else if (fromCamera < SHOW_DISTANCE) {
                car->show();
            }
        }
    }
}
