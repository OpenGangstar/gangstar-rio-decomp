// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=6
// GetUp is apart from LevelObject.cpp because retail compiled it in another source file: its assertion
// uses a different copy of the strings.
#include "LevelObject.h"

typedef glitch::core::vector3d<float> Vector3;

Vector3 LevelObject::GetUp() const
{
    const glitch::core::CMatrix4<float> &matrix = sceneNode->getAbsoluteTransformation();
    return Vector3(matrix[8], matrix[9], matrix[10]);
}
