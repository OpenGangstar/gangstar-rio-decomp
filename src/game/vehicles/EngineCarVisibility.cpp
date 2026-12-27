// FLAGS: -O3 -fstrict-aliasing -fsigned-char
#include "EngineCar.h"

// The names of the two helpers are inferred.
static inline void showObject(GameObject *object)
{
    if (object)
        object->show();
}

static inline void hideObject(GameObject *object)
{
    if (object)
        object->hide();
}

// Shows or hides the engine and its cars by their distance from the camera.
void EngineCar::updateVisibility()
{
    // The squares of 15000, five percent less and five percent more.
    const float SHOW_DISTANCE = 213750000.0f;
    const float HIDE_DISTANCE = 236250000.0f;

    const Vector3 &position = CameraManager::getInstance()->getPosition();
    const Vector3 camera(position.X, position.Y, position.Z);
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
            showObject(this);
        }
        for (TrainCarList::iterator i = cars.begin(); i != cars.end(); ++i) {
            TrainCar *car = *i;
            fromCamera = (car->GetPosition() - camera).getLengthSQ();
            if (!(car->flags & FLAG_VISIBLE) && fromCamera < SHOW_DISTANCE) {
                showObject(car);
            } else if ((car->flags & FLAG_VISIBLE) && fromCamera > HIDE_DISTANCE) {
                hideObject(car);
            }
        }
    }
}
