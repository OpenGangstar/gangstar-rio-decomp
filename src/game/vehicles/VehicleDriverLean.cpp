// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_handleDriverLean plays the animations of the driver of a motorbike.

#include "Vehicle.h"

// Name inferred: retail expanded these tests. Writing them out at the second use, instead of a second
// call, is what places the last block of the function as in retail.
inline bool Vehicle::canDriverLean() const
{
    return getDriver()->isInVehicle() && getDriver()->unknown_61f && !getDriver()->unknown_9c0
        && !getDriver()->isMovingBetweenSeats();
}

void Vehicle::_handleDriverLean()
{
    if (burnoutEnabled && getDriver()->isDriving()) {
        if ((getDriver()->accelerationInput < 0.0f && driveDirection == 0) || burnoutActive) {
            if (!getDriver()->getAnimator().isCurrentMainAnimation(24))
                getDriver()->setAnimation(getBurnoutAnimation(), 1.0f, 125, Character::onAnimationEnd, false);
        } else if (canDriverLean()) {
            if (driveDirection == 0) {
                getDriver()->setAnimationSet(191, 177, 1.0f, 125.0f);
            } else if (driveDirection == 1) {
                getDriver()->setAnimationSet(191, 194, 1.0f, 125.0f);
            } else if (driveDirection == 3) {
                if (AnimationManager::getInstance()->getAnimation(getDriver()->getAnimationSet(), 204) > 0)
                    getDriver()->setAnimation(204, 1.0f, 125, Character::onAnimationEnd, false);
            }
        }
        if (getDriver()->accelerationInput < 0.0f && acceleratorAmount > 0.0f && (driveDirection < 1 || driveDirection > 2))
            burnoutActive = true;
        if (getDriver()->accelerationInput >= 0.0f || acceleratorAmount == 0.0f)
            burnoutActive = false;
    } else if (getDriver()->isInVehicle() && getDriver()->unknown_61f && !getDriver()->unknown_9c0
               && !getDriver()->isMovingBetweenSeats()) {
        if (driveDirection == 0 || driveDirection == 1) {
            getDriver()->setAnimationSet(191, 177, 1.0f, 125.0f);
        } else if (driveDirection == 3) {
            if (AnimationManager::getInstance()->getAnimation(getDriver()->getAnimationSet(), 204) > 0)
                getDriver()->setAnimation(204, 1.0f, 125, Character::onAnimationEnd, false);
        }
    }
}
