// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The change of speed that lets a character on a path keep up with another
// object.
#define RETAIL_VECTOR_OPERATORS
#include "CharacterInternal.h"

float Character::updateCatchUp(float amount)
{
    Vector3 next;
    if (!path || !path->getWaypoint(waypoint, next))
        return -1.0f;
    const Vector3 position = GetPosition();
    Vector3 direction(next.X - position.X, next.Y - position.Y, next.Z - position.Z);
    const Vector3 target = catchUpTarget->GetPosition();
    const Vector3 offset(target.X - position.X, target.Y - position.Y, target.Z - position.Z);
    direction.normalize();
    const float along = offset.dotProduct(direction);
    const Vector3 point = position + direction * along + direction * float(unknown_6a4);
    const float distance = difference(position, point).dotProduct(direction) / float(unknown_6a0);
    const float factor = -glitch::core::clamp(distance, -1.0f, 1.0f);
    return amount + factor * catchUpFactor * amount;
}

// Retail has a separate copy of this operator (0x3f483c). The explicit instance
// makes GCC expand its calls later, which sets the operand order of the products.
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator*(float) const;
