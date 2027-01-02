// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "GameObject.h"
#include "GameObjectType.h"

namespace Structs {
struct GasTank : GameObject {
};
}

namespace glitch {
namespace core {
template <typename T>
inline T vector3d<T>::getDistanceFromSQ(const vector3d<T> &other) const
{
    const T x = X - other.X;
    const T y = Y - other.Y;
    const T z = Z - other.Z;
    return x * x + y * y + z * z;
}
}
}

namespace vox {

class EmitterHandle {
public:
    virtual ~EmitterHandle();

private:
    long long identifier; // the handle is aligned to eight bytes
    unsigned char unknown_10[24];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(const char *name, float fade);
    // Not named in retail; the name and the parameter names are inferred.
    vox::EmitterHandle playAt(const char *name, const glitch::core::vector3d<float> &position, bool loop, int unknown,
                              float fade);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class Player : public GameObject {
public:
    static Player *s_player;
};

class Explosion {
public:
    static void applyExplosionDamage(LevelObject *source, LevelObject *attacker, glitch::core::vector3d<float> position,
                                     float damage, int radius, int unknown);
};

class GasTank : public GameObject {
public:
    static const glf::Rtti sRtti;

    static GasTank *New(bool unknown);
    static GasTank *NewAndLoad(DataStream &stream, bool unknown);
    static GasTank *NewAndLoad(const Structs::GasTank &data, bool unknown);

    GasTank(bool unknown);
    __attribute__((used)) virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual void Update(int elapsed);
    virtual void clean();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void OnEvent(GameObject::Event event, void *data);
    virtual void repair(bool force);

private:
    int damage; // +0x108
    int radius;
    static GameObjectType::Enum sType;
};

GasTank *GasTank::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) GasTank(unknown);
}

GasTank *GasTank::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::GasTank data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

GasTank *GasTank::NewAndLoad(const Structs::GasTank &data, bool unknown)
{
    GasTank *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

GasTank::GasTank(bool unknown) : GameObject(unknown), damage(0), radius(0)
{
}

// Plays the leak sound while a damaged tank is near the player.
void GasTank::Update(int elapsed)
{
    const float AUDIBLE_DISTANCE_SQ = 4000000.0f;

    GameObject::Update(elapsed);
    if (!isDead())
        return;
    SoundManager *sound = SoundManager::getInstance();
    if (GetPosition().getDistanceFromSQ(Player::s_player->GetPosition()) < AUDIBLE_DISTANCE_SQ)
        sound->playAt("sfx_propane_fume_loop", GetPosition(), true, 1, 1.0f);
    else
        sound->stop("sfx_propane_fume_loop", 1.0f);
}

void GasTank::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    GameObject::Load(data, factory);
    radius = data.unknown_6c[1];
    damage = data.unknown_6c[2];
}

void GasTank::OnEvent(GameObject::Event event, void *)
{
    if (event != EVENT_DESTROYED)
        return;

    if (animation) {
        animation->setLoop(false);
        animation->setClip("explosion");
    }
    if (objectFlags & 0x10000) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
    }
    SoundManager::getInstance()->playAt("sfx_propane_explosion", GetPosition(), false, 1, 0.0f);
    Explosion::applyExplosionDamage(this, this, GetPosition(), damage, radius, -1);
}

void GasTank::clean()
{
    GameObject::clean();
}

void GasTank::repair(bool force)
{
    GameObject::repair(force);
}

GameObjectType::Enum GasTank::sType = GameObjectType::GAS_TANK;
