// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The sound declarations follow src/game/world/GhettoBlaster.cpp.
#include "GameObject.h"
#include "GameObjectType.h"

typedef glitch::core::vector3d<float> Vector3;

// The C library's inline rand, which returns lrand48; retail keeps its copy unnamed.
int unnamedRand();

namespace Structs {
struct Parrot : GameObject {
};
}

namespace vox {

class EmitterHandle {
public:
    EmitterHandle()
        : identifier(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0)
    {
    }
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    long long identifier;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};

}

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance();
    // Retail expands getInstance in some functions and calls it in others.
    static SoundManager *getInstanceInline()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    bool isSoundPlaying(vox::EmitterHandle &handle);
    void stop(vox::EmitterHandle &handle, float fade);
    void resetEmitterHandle(vox::EmitterHandle &handle);
    vox::EmitterHandle play(const char *name, const Vector3 &position, int unknown_3, bool unknown_4, float unknown_5);

    static SoundManager *s_soundManager;

private:
    unsigned char unknown_00[344];
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordAssaultOnParrot(const GameObject &parrot);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class Player : public LevelObject {
public:
    void setClosestGameObject(GameObject *object);
    GameObject *getClosestGameObject() const { return closestGameObject; }
    void clearClosestGameObject() { closestGameObject = 0; }

    static Player *s_player;

private:
    unsigned char unknown_6c[2292];
    GameObject *closestGameObject;
};

inline float getDistanceSquared(Vector3 a, Vector3 b)
{
    const float x = a.X - b.X;
    const float y = a.Y - b.Y;
    const float z = a.Z - b.Z;
    return x * x + y * y + z * z;
}

// A collectible parrot that flies away when the player comes near.
class Parrot : public GameObject {
public:
    Parrot(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual void disable();
    virtual ~Parrot() {}
    virtual void Release();
    virtual void OnDespawn();
    virtual void Update(int elapsed);
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *source, int unknown);
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void OnEvent(GameObject::Event event, void *source);
    virtual void show();
    virtual void repair(bool force);

    static Parrot *New(bool unknown);
    static Parrot *NewAndLoad(DataStream &stream, bool unknown);
    static Parrot *NewAndLoad(const Structs::Parrot &data, bool unknown);

    static const glf::Rtti sRtti;

private:
    enum { DEFAULT_RADIUS = 200, HEARING_DISTANCE = 20000, DAMAGE_STORED = 14, FLAG_INVINCIBLE = 0x8000 };

    void _cleanupSounds();

    int radius; // Distance at which the player scares the parrot.
    vox::EmitterHandle emitter;
    float soundDelay; // Seconds until the next idle sound.
    static GameObjectType::Enum sType;
};

const glf::Rtti *Parrot::GetRtti() const
{
    return &sRtti;
}

Parrot *Parrot::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Parrot(unknown);
}

Parrot *Parrot::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Parrot data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

Parrot *Parrot::NewAndLoad(const Structs::Parrot &data, bool unknown)
{
    Parrot *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

Parrot::Parrot(bool unknown) : GameObject(unknown), radius(DEFAULT_RADIUS), soundDelay(0.0f)
{
}

void Parrot::Release()
{
    _cleanupSounds();
    GameObject::Release();
}

void Parrot::Update(int elapsed)
{
    GameObject::Update(elapsed);
    SoundManager *sounds = SoundManager::getInstanceInline();
    const bool active = !destroyed && (flags & FLAG_VISIBLE);
    if (active) {
        soundDelay += elapsed * -0.001f;
        if (soundDelay < 0.0f)
            soundDelay = 0.0f;
        Vector3 position;
        position = GetPosition();
        const float distance = getDistanceSquared(position, Player::s_player->GetPosition());
        if (radius * radius > distance) {
            Player *player = Player::s_player;
            player->setClosestGameObject(this);
            flags &= ~4;
            if (player->getClosestGameObject() == this)
                Player::s_player->clearClosestGameObject();
            destroyed = true;
            _cleanupSounds();
            sounds->play("sfx_parrot_fly", GetPosition(), 0, true, 0.0f);
            soundDelay = 0.0f;
            OnEvent(EVENT_USED, 0);
        } else if (distance < static_cast<float>(HEARING_DISTANCE * HEARING_DISTANCE)) {
            if (!sounds->isSoundPlaying(emitter) && soundDelay == 0.0f) {
                emitter = sounds->play("env_parrot_idle", GetPosition(), 0, true, 0.0f);
                soundDelay = unnamedRand() % 6 + 2;
            }
        }
    } else if (sounds->isSoundPlaying(emitter) && !(flags & FLAG_VISIBLE)) {
        _cleanupSounds();
        soundDelay = 0.0f;
    }
}

void Parrot::OnEvent(GameObject::Event event, void *)
{
    if (event != EVENT_USED)
        return;
    if (animation) {
        animation->setLoop(false);
        animation->setClip("flyaway");
    }
    if (objectFlags & OBJECT_TAGGED_FOR_KILL) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
    }
    AchievementManager::getInstance()->recordAssaultOnParrot(*this);
    if (!unknown_fc)
        unknown_fc = true;
}

void Parrot::clean()
{
    _cleanupSounds();
    GameObject::clean();
}

void Parrot::repair(bool force)
{
    GameObject::repair(force);
}

void Parrot::show()
{
    GameObject::show();
}

int Parrot::applyDamage(int damage, int type, LevelObject *source, int)
{
    if (damage < 0) {
        damage = -damage;
        storedDamage += damage;
    } else if (type == DAMAGE_STORED) {
        damage = storedDamage;
        storedDamage = 0;
    }
    if (!(flags & FLAG_INVINCIBLE)) {
        const int remaining = health - damage;
        health = remaining < 0 ? 0 : remaining;
    }
    OnEvent(EVENT_UNKNOWN_2, source);
    attacker = source;
    if (isDead() && !destroyed) {
        emitter = SoundManager::getInstance()->play("sfx_parrot_fly", GetPosition(), 0, true, 0.0f);
        soundDelay = 0.0f;
        destroyed = true;
        if (source == Player::s_player)
            OnEvent(EVENT_USED, 0);
    }
    return 1;
}

void Parrot::_cleanupSounds()
{
    SoundManager *sounds = SoundManager::getInstanceInline();
    sounds->stop(emitter, 0.0f);
    sounds->resetEmitterHandle(emitter);
}

void Parrot::disable()
{
    _cleanupSounds();
    GameObject::disable();
}

void Parrot::OnDespawn()
{
    _cleanupSounds();
    GameObject::OnDespawn();
}

GameObjectType::Enum Parrot::sType = GameObjectType::PARROT;
