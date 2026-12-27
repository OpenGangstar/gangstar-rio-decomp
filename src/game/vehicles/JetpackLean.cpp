// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "Jetpack.h"

// This function has a file of its own because retail calls operator/= here and inlines it elsewhere.
namespace glitch {
namespace core {
template <> vector3d<float> &vector3d<float>::operator/=(float divisor);
}
}

// The driver leans with the speed of the jetpack.
void Jetpack::updateLean(float)
{
    if (!getDriver() || !g_apply_lean_from_jetpack)
        return;
    vector3df velocity;
    velocity.X = body->GetLinearVelocity().x * 100.0f;
    velocity.Y = body->GetLinearVelocity().y * 100.0f;
    velocity.Z = wheels[0].speed;
    vector3df local(velocity.dotProduct(GetRight()), velocity.dotProduct(GetFront()),
                    velocity.dotProduct(sceneNode->getAbsoluteTransformation().getUp()));
    const float length = local.getLength();
    if (length != 0.0f)
        local /= length;
    local *= glitch::core::clamp(length / 1000.0f, 0.0f, 1.0f);
    const float angle = atan2(local.X + 0.0f, 0.0f - local.Y) / 3.1415998935699463;
    const float strength = sqrtf(local.X * local.X + local.Y * local.Y);
    getDriver()->jetpackLean(angle, local.Z, strength);
}
