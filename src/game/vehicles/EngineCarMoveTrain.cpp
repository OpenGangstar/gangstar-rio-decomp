// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define ENGINECAR_SIZE_OUT_OF_LINE
#include "EngineCar.h"

// Declaring these instantiations here keeps their members from being inlined early, which decides
// where the compiler places the blocks that call them.
template class std::vector<float, GameAllocator<float> >;
template class glitch::core::vector3d<float>;

namespace glitch {
namespace core {
template <typename T>
inline const T &max_(const T &a, const T &b)
{
    return a < b ? b : a;
}

}
}

// Moves the engine and its cars along the path. At the end of the path the train turns around.
void EngineCar::MoveTrain(float elapsed)
{
    lastKnownSpeed = getCurrentSpeed(elapsed);
    if (!isStopped && !isWaiting) {
        float sign = 1.0f;
        if (!isForward)
            sign = -1.0f;
        float movement = lastKnownSpeed * glitch::core::max_(elapsed, 0.005f);
        // The result is not used; only the call to size() is left of it.
        if (!isForward && !cars.empty())
            cars.size();
        movement = movement * sign;
        bool atEnd = false;
        float end = movement + distance + length * 0.5f;
        if (isForward) {
            if (end > path->getLength()) {
                ChangeDirection();
                isWaiting = true;
                return;
            }
        } else {
            if (getTrainLength() > end) {
                ChangeDirection();
                isWaiting = true;
                return;
            }
        }

        Vector3 front;
        Vector3 direction;
        Vector3 carPosition;
        float half = length * 0.4f;
        distance += movement;
        front = path->getPointAtLength(distance - half, segment, atEnd);
        const Vector3 back = front;
        unsigned int frontSegment = segment;
        movePointOnPath(true, half + half, front, frontSegment, atEnd);
        direction.X = front.X - back.X;
        direction.Y = front.Y - back.Y;
        direction.Z = front.Z - back.Z;
        direction.normalize();
        carPosition.X = back.X + direction.X * half;
        carPosition.Y = back.Y + direction.Y * half;
        carPosition.Z = back.Z + direction.Z * half;
        TrainCar::SetPosition(carPosition);
        SetRotation(direction);
        spinWheels(this, elapsed);
        setSoundVolume(speed < 1.0f ? 0.0f : lastKnownSpeed / 1500.0f);
        // The position is read but not used, here and for the cars below.
        const Vector3 &current = GetPosition();
        if (isVisible) {
            float offset = length * 0.5f;
            for (TrainCar **i = &*cars.begin(); i != &*cars.end();) {
                TrainCar *car = *i++;
                const Vector3 &previous = car->GetPosition();
                float half = car->length * 0.4f;
                offset += car->length * 0.5f + CAR_GAP;
                const float position = distance - offset;
                car->distance = position;
                front = path->getPointAtLength(position - half, car->segment, atEnd);
                const Vector3 back = front;
                frontSegment = car->segment;
                movePointOnPath(true, half + half, front, frontSegment, atEnd);
                direction = front - back;
                direction.normalizeInline();
                carPosition = back + direction * half;
                car->SetPosition(carPosition);
                car->SetRotation(direction);
                spinWheels(car, elapsed);
                float volume = 0.0f;
                if (!(speed < 1.0f))
                    volume = lastKnownSpeed / 1500.0f;
                car->setSoundVolume(volume);
                offset += car->length * 0.5f;
            }
        }
    }
}
