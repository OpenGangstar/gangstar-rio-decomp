// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::cutoffManeuver: drives to a point ahead of the target to block it.
#include "CharacterInternal.h"

// Name inferred.
inline Vector3 offsetBy(const Vector3 &point, const Vector3 &offset)
{
    Vector3 result(point);
    result.X += offset.X;
    result.Y += offset.Y;
    result.Z += offset.Z;
    return result;
}

// Name inferred.
inline Vehicle *getCar(LevelObject *object)
{
    if (object->isHuman())
        return static_cast<Character *>(object)->getVehicle();
    if (object->isVehicle())
        return static_cast<Vehicle *>(object);
    return 0;
}

void Character::cutoffManeuver()
{
    Vehicle *car = getCar(target);
    if (car && car == unknown_76c) {
        setDrivingManeuver(CHASE_7);
        return;
    }
    Vector3 position;
    if ((GetPosition() - target->GetPosition()).getLengthSQ() > 4000000.0f)
        setDestination(position = target->GetPosition(), 100, true, false, false);
    else {
        position = offsetBy(target->GetPosition(), target->GetFront() * 600.0f);
    if ((GetPosition() - position).getLengthSQ() <= 250000.0f) {
        clearDrivingManeuver();
        return;
    }
    setDestination(position, 100, true, false, false);
    }
}
