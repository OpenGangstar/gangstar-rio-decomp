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
