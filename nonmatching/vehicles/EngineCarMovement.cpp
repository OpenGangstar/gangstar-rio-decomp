// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define ENGINECAR_SIZE_OUT_OF_LINE
#include "../../src/game/vehicles/EngineCar.h"

namespace glitch {
namespace core {
template <typename T>
inline const T &max_(const T &a, const T &b)
{
    return a < b ? b : a;
}

}
}

// 1144 bytes in retail: the frame is 8 bytes larger there, and ChangeDirection() is placed after the
// path-end tests instead of before them.
void EngineCar::MoveTrain(float elapsed)
{
    lastKnownSpeed = getCurrentSpeed(elapsed);
    if (!isStopped && !isWaiting) {
        float sign = 1.0f;
        if (!isForward)
            sign = -1.0f;
        float movement = lastKnownSpeed * glitch::core::max_(elapsed, 0.005f);
        getLeadingCar();
        movement = sign * movement;
        bool atEnd = false;
        float end = movement + distance + length * 0.5f;
        if (!((!isForward && getTrainLength() > end) || (isForward && end > path->getLength()))) {
            float half = length * 0.4f;
            Vector3 front;
            Vector3 direction;
            Vector3 carPosition;
            distance += movement;
            front = path->getPointAtLength(distance - half, segment, atEnd);
            const Vector3 back = front;
            unsigned int frontSegment = segment;
            movePointOnPath(true, half + half, front, frontSegment, atEnd);
            direction.X = front.X - back.X;
            direction.Y = front.Y - back.Y;
            direction.Z = front.Z - back.Z;
            direction.normalize();
            carPosition = back + direction * half;
            TrainCar::SetPosition(carPosition);
            SetRotation(direction);
            spinWheels(this, elapsed);
            setSoundVolume(speed >= 1.0f ? lastKnownSpeed / 1500.0f : 0.0f);
            GetPosition();
            if (isVisible) {
                float offset = length * 0.5f;
                for (TrainCarList::iterator i = cars.begin(); i != cars.end(); ++i) {
                    TrainCar *car = *i;
                    car->GetPosition();
                    float half = car->length * 0.4f;
                    offset += car->length * 0.5f + CAR_GAP;
                    car->distance = distance - offset;
                    front = path->getPointAtLength(car->distance - half, car->segment, atEnd);
                    const Vector3 back = front;
                    frontSegment = car->segment;
                    movePointOnPath(true, half + half, front, frontSegment, atEnd);
                    direction = front - back;
                    direction.normalizeInline();
                    carPosition = back + direction * half;
                    car->SetPosition(carPosition);
                    car->SetRotation(direction);
                    spinWheels(car, elapsed);
                    car->setSoundVolume(speed >= 1.0f ? lastKnownSpeed / 1500.0f : 0.0f);
                    offset += car->length * 0.5f;
                }
            }
        } else {
            ChangeDirection();
            isWaiting = true;
        }
    }
}
