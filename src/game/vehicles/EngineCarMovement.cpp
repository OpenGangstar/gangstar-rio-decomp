// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Retail calls the size functions out of line here, but not in EngineCar.cpp.
#define ENGINECAR_SIZE_OUT_OF_LINE
#include "EngineCar.h"

float EngineCar::getCurrentSpeed(float elapsed)
{
    float current = speed;
    if (stopDelay > 0) {
        stopDelay -= elapsed * 1000.0f;
        if (stopDelay < 0)
            stopDelay = 0;
        current = 0.0f;
    } else if (startDelay > 0) {
        isWaiting = false;
        startDelay -= elapsed * 1000.0f;
        if (startDelay < 0)
            startDelay = 0;
        current *= glitch::core::clamp(1.0f - startDelay / 3000.0f, 0.0f, 1.0f);
    } else {
        isWaiting = false;
        TrainCar *car;
        int waypoint;
        if (isForward && segment >= path->waypoints.size() - 4) {
            if (segment < path->waypoints.size() - 4)
                goto done;
            waypoint = path->waypoints.size() - 1;
            car = this;
        } else {
            if (isForward)
                goto done;
            car = cars.empty() ? this : cars[cars.size() - 1];
            if (car->segment > 2)
                goto done;
            waypoint = 0;
        }
        // The leading car comes near the end of the path.
        Vector3 end;
        path->getWaypoint(waypoint, end);
        const float distanceSQ = end.getDistanceFromSQ(car->GetPosition());
        current = speed * (distanceSQ / 16000000.0f);
        if (speed < current)
            current = speed;
        if (current < 0.5f)
            current = 0.5f;
    }
done:
    return current * 100.0f;
}
