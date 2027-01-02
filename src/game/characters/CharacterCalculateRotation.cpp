// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0
// The inlining limit is fitted and stands for the size of retail's larger source file: without it
// Character::calculateRotation() has 1280 bytes in place of 1136.
//
// Retail expands the vector functions in the usual branch and calls them in the
// other one, because the inliner reached its limit in the large Character.cpp.
// The parameter applies that limit to this small file too.
#define RETAIL_VECTOR_OPERATORS
#include "CharacterInternal.h"

extern bool g_oldCalculateRotation;

// The form with two vectors is also in Character.cpp. This copy emits no code; it
// is a second caller of quaternion::normalize, which retail expands after the
// other functions and not before them.
// Stand-in for the definition in the same retail file: without used Character::calculateRotation has 1268 bytes in place of
// 1136.
extern inline __attribute__((gnu_inline, used)) void Character::setGuardZone(Vector3 position, Vector3 direction)
{
    glitch::core::quaternion rotation;
    rotation.rotationFromTo(direction, Vector3(0.0f, 1.0f, 0.0f));
    rotation.normalize();
    setGuardZone(position, rotation);
}

glitch::core::quaternion Character::calculateRotation(float angle, float)
{
    if (g_oldCalculateRotation) {
        Vector3 direction = GetPosition() - CameraManager::getInstance()->getPosition();
        direction = direction.normalize();
        Vector3 side = Vector3(0.0f, 0.0f, 1.0f).crossProduct(direction);
        side.normalize();
        const Vector3 front = glitch::core::ZRotation(-angle) * GetFront();
        float turn = (rotatesClockwise ? -1.0f : 1.0f) * side.dotProduct(front);
        if (isLockedToTarget())
            turn = glitch::core::clamp(turn, -0.1f, 0.1f);
        return sceneNode->getRotation() * glitch::core::ZRotation(turn);
    } else {
        const Vector3 forward(0.0f, -1.0f, 0.0f);
        Vector3 direction = GetPosition() - CameraManager::getInstance()->getPosition();
        direction.Z = 0.0f;
        direction.normalize();
        if (!rotatesClockwise)
            angle += 3.14159265f;
        const glitch::core::ZRotation turn(angle);
        const Vector3 heading = turn * direction;
        glitch::core::quaternion rotation;
        rotation.rotationFromTo(forward, heading);
        rotation.normalize();
        return rotation;
    }
}
