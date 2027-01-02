// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 34 of the 115 words of Jetpack::calculateRotation() differ.

#include "Jetpack.h"

namespace glitch {
namespace core {
template <class T> inline vector3d<T> &vector3d<T>::normalize()
{
    const T length = X * X + Y * Y + Z * Z;
    if (length == 0)
        return *this;
    return *this *= 1.0f / sqrtf(length);
}
}
}

// The jetpack turns with the camera.
glitch::core::quaternion Jetpack::calculateRotation(float angle, float)
{
    const vector3df up(0.0f, -1.0f, 0.0f);
    vector3df direction;
    vector3df position = GetPosition();
    const vector3df &camera = CameraManager::getInstance()->getPosition();
    direction = position;
    direction -= camera;
    direction.Z = 0.0f;
    direction.normalize();
    vector3df rotated = glitch::core::quaternion(0.0f, 0.0f, angle) * direction;
    glitch::core::quaternion result(0.0f, 0.0f, 0.0f, 1.0f);
    result.rotationFromTo(up, rotated);
    result.normalize();
    return result;
}
