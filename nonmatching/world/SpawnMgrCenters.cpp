// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: UpdateSpawnCenters: 75 of 387 words, the size is right: the registers of
// direction.X and direction.Y are exchanged and some sums and products have their
// operands in the other order.

#include "../../src/game/world/SpawnMgr.h"

extern "C" float sqrtf(float value);

namespace glitch {
namespace scene {
class ICameraSceneNode : public ISceneNode {
public:
    virtual void unknown_slot_f4();
    virtual void unknown_slot_f8();
    virtual void unknown_slot_fc();
    virtual void setTarget(const core::vector3d<float> &target);
    virtual const core::vector3d<float> &getTarget() const;
};

// Partial layout.
class CSceneManager {
public:
    boost::intrusive_ptr<ICameraSceneNode> getActiveCamera() const { return activeCamera; }

private:
    unsigned char unknown_00[216];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};
}

// Partial layout.
class IDevice {
public:
    scene::CSceneManager *getSceneManager() const { return sceneManager; }

private:
    unsigned char unknown_00[24];
    scene::CSceneManager *sceneManager;
};
}

glitch::IDevice *GetDevice();

inline void normalize(Vector3 &vector)
{
    const float lengthSQ = vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
    if (lengthSQ != 0.0f) {
        const float scale = 1.0f / sqrtf(lengthSQ);
        vector.X *= scale;
        vector.Y *= scale;
        vector.Z *= scale;
    }
}

inline float clamp(float value, float low, float high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

// Moves the circles in which objects appear in front of the camera, and further
// ahead when the player drives fast.
void SpawnMgr::UpdateSpawnCenters(int elapsed)
{
    const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera = GetDevice()->getSceneManager()->getActiveCamera();
    const Vector3 position = camera->getAbsolutePosition();
    Vector3 direction = camera->getTarget().subtract(position);
    normalize(direction);
    if (forceRespawnTimer > 0)
        forceRespawnTimer -= elapsed;

    Vector3 ahead;
    const LevelObject *const vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->getSpeed() >= 75.0f) {
        const float distance = clamp((vehicle->getSpeed() - 75.0f) / 50.0f, 0.0f, 1.0f) * 1500.0f;
        ahead = direction * distance;
    }
    const Player *const player = Player::s_player;
    const LevelObject *const ridden = player->getVehicle();
    const float height = ridden ? ridden->GetPosition().Z : player->GetPosition().Z;
    for (int i = 0; i < 6; ++i) {
        const SpawnConstants *const constants = gSpawnInfos[i].constants;
        gSpawnInfos[i].innerCenter = position + direction * constants->innerOffset;
        gSpawnInfos[i].outerCenter = position + direction * constants->outerOffset;
        if (constants->followsSpeed) {
            gSpawnInfos[i].innerCenter.X += ahead.X;
            gSpawnInfos[i].innerCenter.Y += ahead.Y;
            gSpawnInfos[i].outerCenter.X += ahead.X;
            gSpawnInfos[i].outerCenter.Y += ahead.Y;
        }
        gSpawnInfos[i].innerCenter.Z = height;
        gSpawnInfos[i].outerCenter.Z = height;
    }
}
