// FLAGS: -fno-strict-aliasing -fsigned-char -fno-tree-vrp --param min-crossjump-insns=8 --param inline-unit-growth=2 --param large-unit-insns=10
#include "../../src/game/missions/Checkpoint.h"
class World { public: glitch::scene::ISceneNode *GetObjectRoot(); static World sWorld; };
class Timer { public: virtual void slot_00(); virtual void slot_04(); virtual void slot_08(); virtual void slot_0c(); virtual unsigned int getTime(); };
struct Device { unsigned char unknown_00[28]; Timer *timer; };
class Application { public: static Application *GetInstance() { return s_application; } static Application *s_application; unsigned char unknown_00[0x17abc]; Device *device; };
class Teleport;
class Character : public LevelObject { public: bool inCar() const { return *(int *)((char *)this + 0x884) != 0 && has(STATE_CAR); } static const unsigned long long STATE_CAR = 0x100ULL; bool isInWater() const;
    bool inVeh() const { return *(int *)((char *)this + 0x884) != 0; } bool car2() const { if (*(int *)((char *)this + 0x884) != 0) return has(0x100ULL); return false; } bool car3() const { return *(int *)((char *)this + 0x884) == 0 ? false : has(0x100ULL); } bool isInAVehicle() const { return *(int *)((char *)this + 0x884) != 0 && has(0x100ULL); }
    const unsigned long long & flags64() const { return *(const unsigned long long *)((const char *)this + 0x8b8); }
    bool has(unsigned long long f) const { return (flags64() & f) == f; }
    Teleport *&teleport() { return *(Teleport **)((char *)this + 0xbec); } };
class Player : public Character { public: static Player *s_player; };
extern bool s_teleportGateOpen; extern unsigned int s_teleportTimer; extern unsigned int s_teleportTime;

#define EX(x) __builtin_expect(x, 1)
#define EY(x) (x)
class Teleport : public Checkpoint { public: virtual void Update(int elapsed);
    int unknown_98; int scriptId; bool isTriggered; bool armed; Teleport *partner; };

#define showNode(n) World::sWorld.GetObjectRoot()->addChild(n)
#define hideNode(n) World::sWorld.GetObjectRoot()->removeChild(n)

static inline float lengthOf(const glitch::core::vector3d<float> &v) { return v.X * v.X + v.Y * v.Y + v.Z * v.Z; }
static inline float distanceOf(const glitch::core::vector3d<float> &a, const glitch::core::vector3d<float> &b) { const float x = a.X - b.X; const float y = a.Y - b.Y; const float z = a.Z - b.Z; return x * x + y * y + z * z; }
static inline float distance3(const glitch::core::vector3d<float> &a, const glitch::core::vector3d<float> &b) { glitch::core::vector3d<float> r; r.X = a.X - b.X; r.Y = a.Y - b.Y; r.Z = a.Z - b.Z; return r.X * r.X + r.Y * r.Y + r.Z * r.Z; }
// Not matching: two VFP registers of the camera offset, the order of two argument moves, and the order of the
// out-of-line halves of the 64-bit flag tests; 18 of 306 words differ.
void Teleport::Update(int elapsed)
{
    if (ScriptManager::getInstance()->isInCutscene) {
        if (flags & 2) { flags &= ~2; hideNode(sceneNode); }
        return;
    }
    const glitch::core::vector3d<float> position = GetPosition();
    const glitch::core::vector3d<float> &camera = CameraManager::getInstance()->getCamera()->getPosition();
    const float dx = position.X - camera.X; const float dy = position.Y - camera.Y; const float dz = position.Z - camera.Z;
#define DISTANCE dx * dx + dy * dy + dz * dz

    if (unknown_97 && !Player::s_player->isInWater()) {
        flags &= ~2; hideNode(sceneNode);
        armed = false; s_teleportGateOpen = false;
    } else {
        const float distance = DISTANCE;
        if (flags & 2) { if (EX(distance > 25000000.0f)) { flags &= ~2; hideNode(sceneNode); } } else if (EY(distance <= 25000000.0f)) { flags |= 2; showNode(sceneNode); }

    }
    if (!(flags & 2)) return;
    Checkpoint::Update(elapsed);
    const float playerDistance = Player::s_player->GetPosition().getDistanceFromSQ(GetPosition());
    if (flags & 2) {
        if (playerDistance < radius * radius) {
            partner->armed = false;
            if (armed && !Player::s_player->isInAVehicle() && !Player::s_player->has(0x80000000ULL) && !Player::s_player->has(0x100000000ULL) && !Player::s_player->has(0x400000000ULL)) {
                s_teleportGateOpen = true;
                s_teleportTimer = Application::GetInstance()->device->timer->getTime();
                armed = false;
                Player::s_player->Stop();
                Player::s_player->teleport() = partner;
                Script *const script = ScriptManager::getInstance()->getScript(scriptId, Script::TYPE_0);
                script->run(); script->update(0);
            }
        } else armed = true;
    }
    if (!s_teleportGateOpen || Application::GetInstance()->device->timer->getTime() - s_teleportTimer >= s_teleportTime)
        s_teleportGateOpen = false;
}
