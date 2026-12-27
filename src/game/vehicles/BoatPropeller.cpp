// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same class.
// GameObject.h declares quaternion without the default constructor and fromAngleAxis; this file needs both.
#define quaternion quaternion_partial
#include "Boat.h"
#undef quaternion

namespace glitch {
namespace core {
class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis);
    // The type under which scene nodes take a rotation here.
    operator const quaternion_partial &() const { return reinterpret_cast<const quaternion_partial &>(*this); }

    float X;
    float Y;
    float Z;
    float W;
};
}
}

class SoundManager {
public:
    static SoundManager *getInstance();
};

// Turns the propeller, speeding it up or slowing it down first.
void Boat::spinWheels(float elapsed)
{
    if (!propellerNode || propellerState == PROPELLER_STOPPED)
        return;
    SoundManager::getInstance();
    switch (propellerState) {
    case PROPELLER_STARTING:
        propellerSpeed += elapsed * maximumPropellerSpeed / 1000.0f * 0.5f;
        if (propellerSpeed >= maximumPropellerSpeed) {
            propellerSpeed = maximumPropellerSpeed;
            propellerState = PROPELLER_RUNNING;
        }
        break;
    case PROPELLER_STOPPING:
        propellerSpeed -= elapsed / 1000.0f * maximumPropellerSpeed * 0.5f;
        if (propellerSpeed <= 0.0f) {
            propellerSpeed = 0.0f;
            propellerState = PROPELLER_STOPPED;
        }
        break;
    }
    wheelAngle += elapsed * propellerSpeed;
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(-wheelAngle, glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f));
    propellerNode->setRotation(rotation);
}
