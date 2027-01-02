// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 1 of the 102 words of Player::isFacingTarget() differs.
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
