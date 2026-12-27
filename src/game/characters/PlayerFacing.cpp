// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-early-inlining
// Separate from Player.cpp because the operand order of the dot product needs another flag.

#include "PlayerTypes.h"

bool Player::isFacingTarget()
{
    Vector3 direction = target->GetPosition() - GetPosition();
    direction.Z = 0.0f;
    direction.normalize();
    Vector3 front = GetFront();
    front.Z = 0.0f;
    front.normalize();
    return front.X * direction.X + front.Y * direction.Y + front.Z * direction.Z > 0.9f;
}
