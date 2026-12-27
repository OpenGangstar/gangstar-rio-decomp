// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Shading of the characters. In Character.cpp the compiler swaps the operands
// of two float multiplications here, so this function has its own file.
#include "CharacterInternal.h"

// Name inferred.
inline glitch::core::vector4d<float> toColorVector(unsigned int color)
{
    return glitch::core::vector4d<float>((unsigned char)color * (1.0f / 255.0f), (unsigned char)(color >> 8) * (1.0f / 255.0f),
        (unsigned char)(color >> 16) * (1.0f / 255.0f), (unsigned char)(color >> 24) * (1.0f / 255.0f));
}
// Name inferred.
inline Vector3 normalized(Vector3 vector)
{
    normalizeVector(vector);
    return vector;
}

void Character::updateSpecValues(SpecValues &values)
{
    GetVideoDriver()->globalParameters->setParameter(GetVideoDriver()->globalParameters->getId("CharacterSpecFactor"), 0, values.characterSpecFactor);
    GetVideoDriver()->globalParameters->setParameter(GetVideoDriver()->globalParameters->getId("CharacterGlossiness"), 0, values.characterGlossiness * s_lambertPower);
    GetVideoDriver()->globalParameters->setParameter(GetVideoDriver()->globalParameters->getId("CameraSpecFactor"), 0, values.cameraSpecFactor);
    GetVideoDriver()->globalParameters->setParameter(GetVideoDriver()->globalParameters->getId("CameraSpecGlossiness"), 0, values.cameraSpecGlossiness * s_lambertPower);
    const glitch::core::vector4d<float> color(toColorVector(values.cameraSpecColor));
    GetVideoDriver()->globalParameters->setParameter(GetVideoDriver()->globalParameters->getId("CameraSpecColor"), 0, color);
    const Vector3 direction = normalized(CameraManager::getInstance()->camera->getPosition()
        - CameraManager::getInstance()->camera->getTarget());
    Vector3 flat(direction.X, direction.Y, 0.0f);
    normalizeVector(flat);
    float pitch = acosf(glitch::core::clamp(flat.dotProduct(direction), -1.0f, 1.0f)) * 57.2957764f;
    if (direction.Z < 0.0f)
        pitch = -pitch;
    Vector3 light(0.0f, 1.0f, 0.0f);
    float yaw = acosf(glitch::core::clamp(flat.dotProduct(light), -1.0f, 1.0f)) * 57.2957764f;
    if (direction.X > 0.0f)
        yaw = -yaw;
    light.rotateYZBy(pitch + values.cameraSpecPitch, Vector3(0.0f, 0.0f, 0.0f));
    light.rotateXYBy(yaw + values.cameraSpecYaw, Vector3(0.0f, 0.0f, 0.0f));
    GetVideoDriver()->globalParameters->setParameterCvt(GetVideoDriver()->globalParameters->getId("CameraSpecDirection"), 0, light);
}
