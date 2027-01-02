// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// SpawnMgr::UpdateSpawnCenters, apart from SpawnMgr.cpp because it needs the camera classes below.
//
// GCC orders the factors of "direction * distance" by the numbers of their SSA names, which come from the
// names that earlier passes released. Three forms decide them:
// - getActiveCamera returns a plain pointer (returning the smart pointer by value keeps an address alive);
// - the distance is computed in a helper, so its name is numbered with the inlined code;
// - moveAhead takes the offset by value.
// The members of direction are set in the order Z, Y, X, so that X gets the lower register, and
// intrusive_ptr_add_ref takes the counter base: retail adds 4 to the offset of the virtual base first.
// The "used" on getHeight is fitted, only the matching bytes support it: the helper is then expanded after
// the branch prediction, which puts the block without a vehicle behind the failed check.
// The names of the helpers are inferred.

#include "SpawnMgr.h"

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

}
}

namespace glitch {
inline void intrusive_ptr_add_ref(const ReferenceCounter *object)
{
    object->grab();
}
}
// The copy of the camera pointer, written as in Boost.
namespace boost {
template <>
inline intrusive_ptr<glitch::scene::ICameraSceneNode>::intrusive_ptr(glitch::scene::ICameraSceneNode *pointer) : px(pointer)
{
    if (px)
        glitch::intrusive_ptr_add_ref(px);
}
}
namespace glitch {
namespace scene {
// Partial layout.
class CSceneManager {
public:
    ICameraSceneNode *getActiveCamera() const { return activeCamera.get(); }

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

// A direction whose members are set in the order Z, Y, X.
struct Direction {
    Direction(const Vector3 &to, const Vector3 &from)
    {
        Z = to.Z - from.Z;
        Y = to.Y - from.Y;
        X = to.X - from.X;
    }
    Vector3 operator*(float scale) const { return Vector3(X * scale, Y * scale, Z * scale); }

    float X;
    float Y;
    float Z;
};

inline void normalize(Direction &vector)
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

__attribute__((used)) inline float getHeight(const Player *player)
{
    const LevelObject *const vehicle = player->getVehicle();
    if (!vehicle)
        return player->GetPosition().Z;
    const Vector3 position = vehicle->GetPosition();
    return position.Z;
}

inline void moveAhead(SpawnInfo &info, Vector3 ahead)
{
    info.innerCenter.X += ahead.X;
    info.innerCenter.Y += ahead.Y;
    info.outerCenter.X += ahead.X;
    info.outerCenter.Y += ahead.Y;
}

// How far ahead of the camera objects appear for a vehicle at this speed.
inline float getSpeedOffset(const LevelObject *vehicle)
{
    return clamp((vehicle->getSpeed() - 75.0f) / 50.0f, 0.0f, 1.0f) * 1500.0f;
}

// Moves the circles in which objects appear in front of the camera, and further
// ahead when the player drives fast.
void SpawnMgr::UpdateSpawnCenters(int elapsed)
{
    const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera = GetDevice()->getSceneManager()->getActiveCamera();
    const Vector3 position = camera->getAbsolutePosition();
    Direction direction(camera->getTarget(), position);
    normalize(direction);
    if (forceRespawnTimer > 0)
        forceRespawnTimer -= elapsed;

    Vector3 ahead;
    const LevelObject *const vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->getSpeed() >= 75.0f) {
        const float distance = getSpeedOffset(vehicle);
        ahead = direction * distance;
    }
    const Player *const player = Player::s_player;
    const float height = getHeight(player);
    for (int i = 0; i < 6; ++i) {
        const SpawnConstants *const constants = gSpawnInfos[i].constants;
        gSpawnInfos[i].innerCenter = position + direction * constants->innerOffset;
        gSpawnInfos[i].outerCenter = position + direction * constants->outerOffset;
        if (constants->followsSpeed)
            moveAhead(gSpawnInfos[i], ahead);
        gSpawnInfos[i].innerCenter.Z = height;
        gSpawnInfos[i].outerCenter.Z = height;
    }
}
