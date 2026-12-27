// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::correctCrash: steers a vehicle that got stuck back toward its destination.
#include "CharacterInternal.h"

// Name inferred.
inline Vector3 opposite(const Vector3 &vector)
{
    return Vector3(-vector.X, -vector.Y, -vector.Z);
}

void Character::correctCrash()
{
    vehicle->reverse(hasState(STATE_BOATING) ? 1.0f : 0.5f);
    Vector3 side = driveDestination - vehicle->GetPosition();
    side.rotateXYBy(90.0, Vector3());
    const float turnSide = side.dotProduct(vehicle->GetFront());
    const Vector3 direction = driveDestination - vehicle->GetPosition();
    const float alignment = direction.dotProduct(opposite(vehicle->GetFront()));
    const float lengthSQ = direction.getLengthSQ();
    const float length = __builtin_sqrtf(lengthSQ);
    const float cosine = alignment / (-vehicle->GetFront().getLength() * length);
    float angle = (float)acos(glitch::core::clamp(cosine, -1.0f, 1.0f));
    if (lengthSQ < 0.1)
        angle = 0.0f;
    if (!crashTime || currentTime() - crashTime > 3000) {
        bool finished = false;
        if (turnSide > 0.0f) {
            if (unknown_6d0 == 2) {
                unknown_6d0 = 1;
            } else {
                finished = unknown_6d0 == 0;
            }
            vehicle->turn(false, 1.0f);
        } else {
            if (unknown_6d0 == 2) {
                unknown_6d0 = 0;
            } else if (unknown_6d0 == 1) {
                finished = true;
            }
            vehicle->turn(true, 1.0f);
        }
        if (vehicle->travelDirection.dotProduct(vehicle->GetFront()) < 0.0f || angle < 0.2f || finished) {
            vehicle->driveFlags &= ~0x80000;
            unknown_6d0 = 2;
            crashTime = currentTime();
        }
    } else {
        if (unknown_6d0 == 2) {
            if (turnSide > 0.0f) {
                unknown_6d0 = 1;
                vehicle->turn(false, 1.0f);
            } else {
                unknown_6d0 = 0;
                vehicle->turn(true, 1.0f);
            }
        } else {
            vehicle->turn(unknown_6d0 == 0, 1.0f);
        }
        if (vehicle->travelDirection.dotProduct(vehicle->GetFront()) < 0.0f) {
            vehicle->driveFlags &= ~0x80000;
            unknown_6d0 = 2;
            crashTime = currentTime();
        }
    }
}
