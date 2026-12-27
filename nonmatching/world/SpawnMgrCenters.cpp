// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: UpdateSpawnCenters: 1 of 387 words differs, at +0x54c: retail has "fmuls s19, s16, s15" and
// GCC "fmuls s19, s15, s16". GCC orders the factors of ahead.X by the numbers of their SSA names: distance
// has 41 here and direction.X has 46. With the distance in a helper it has 114, and then the factors of
// ahead.Y are exchanged instead, because direction.Y has 66.
//
// Why these numbers (read from -fdump-tree-ssa, -forwprop1 and -esra, round 8): the names of direction.X
// and direction.Y are not new. SRA inserts their PHI nodes first and takes the names that were released
// last, so X gets 46, the test "i < 6" of the loop, and Y gets 66, a copy of &camera. forwprop1 releases both
// in the order of the blocks. distance is numbered in the first SSA pass, 41, before the loop. Retail needs
// X < distance < Y. So the name released last must stand before distance in the function, for example a
// condition above it, and the test of the loop must not be released last. The scales of the loop (52 and 56)
// must also stay between X and Y. No form of this has been compiled.
//
// What fixed the other words:
// - The members of direction are set in the order Z, Y, X, so that X gets the lower register.
// - intrusive_ptr_add_ref takes the counter base: retail adds 4 to the offset of the virtual base first.
// - moveAhead as a helper orders the sums of the speed offset.
// - getHeight tests for no vehicle first; its "used" is fitted, only the matching bytes support it. It is
//   expanded after the branch prediction, which puts the block without a vehicle behind the failed check.
// 17 sweeps were made in round 7, more than the limit of six attempts. Do not repeat: orders of the
// members, squares and scaling; forms of clamp, distance, ahead, the loop and the copy of the camera.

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
inline intrusive_ptr<glitch::scene::ICameraSceneNode>::intrusive_ptr(const intrusive_ptr &other) : px(other.px)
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

inline void moveAhead(Vector3 &center, const Vector3 &ahead)
{
    center.X += ahead.X;
    center.Y += ahead.Y;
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
        const float distance = clamp((vehicle->getSpeed() - 75.0f) / 50.0f, 0.0f, 1.0f) * 1500.0f;
        ahead = direction * distance;
    }
    const Player *const player = Player::s_player;
    const float height = getHeight(player);
    for (int i = 0; i < 6; ++i) {
        const SpawnConstants *const constants = gSpawnInfos[i].constants;
        gSpawnInfos[i].innerCenter = position + direction * constants->innerOffset;
        gSpawnInfos[i].outerCenter = position + direction * constants->outerOffset;
        if (constants->followsSpeed) {
            moveAhead(gSpawnInfos[i].innerCenter, ahead);
            moveAhead(gSpawnInfos[i].outerCenter, ahead);
        }
        gSpawnInfos[i].innerCenter.Z = height;
        gSpawnInfos[i].outerCenter.Z = height;
    }
}
