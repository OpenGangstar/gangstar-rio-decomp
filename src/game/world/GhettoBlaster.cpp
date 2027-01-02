// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=0
// The two limits are fitted, a stand-in for the inlining budget of the original file: without them 3 functions do not match.
#include "GameObject.h"
#include "GameObjectType.h"

typedef glitch::core::vector3d<float> Vector3;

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
    static SoundManager *getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    bool isSoundPlaying(vox::EmitterHandle &handle);
    bool IsSoundPaused(vox::EmitterHandle &handle);
    void setSourcePos(vox::EmitterHandle &handle, const Vector3 &position);
    void setVolume(vox::EmitterHandle &handle, float volume);
    float getSfxVolume() const;
    void stop(vox::EmitterHandle &handle, float fade);
    void resetEmitterHandle(vox::EmitterHandle &handle);
    vox::EmitterHandle play(const char *name, const Vector3 &position, int unknown_3, bool unknown_4, float unknown_5);

    static SoundManager *s_soundManager;

private:
    unsigned char unknown_00[344];
};

class RadioStationController {
public:
    RadioStationController(const char *stations, const char *advertisements);
    ~RadioStationController();
    const char *getNextTrackId();
    void setStation(int index)
    {
        station = index;
        if (station < 0)
            station = 0;
        if (station >= stationCount)
            station = stationCount - 1;
    }

private:
    int unknown_00[14];
    int stationCount;
    int unknown_3c[3];
    int station;
    int unknown_4c;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    const Vector3 &getPosition() const;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class Vehicle : public GameObject {
public:
    int getMetatype() const { return metatype; }
};

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class Player : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;
    bool hasStateFlags(unsigned long long mask) const { return (stateFlags & mask) == mask; }

    static Player *s_player;

private:
    unsigned char unknown_6c[2124];
    unsigned long long stateFlags;
};

inline float getDistanceSquared(Vector3 a, Vector3 b)
{
    float x = b.X - a.X;
    float y = b.Y - a.Y;
    float z = b.Z - a.Z;
    return x * x + y * y + z * z;
}

// A radio that plays music in the world and can be destroyed.
class GhettoBlaster : public GameObject {
public:
    GhettoBlaster(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual void disable();
    virtual ~GhettoBlaster() {}
    virtual void Release();
    virtual void OnDespawn();
    virtual void Update(int elapsed);
    virtual void clean();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void OnEvent(GameObject::Event event, void *source);
    virtual void repair(bool force);

    static GhettoBlaster *New(bool unknown);
    static GhettoBlaster *NewAndLoad(DataStream &stream, bool unknown);
    static GhettoBlaster *NewAndLoad(const Structs::GhettoBlaster &data, bool unknown);
    void lockTune(const char *name);
    void unlockTune();

    static const glf::Rtti sRtti;

private:
    void _cleanupSounds();


    RadioStationController radio;
    vox::EmitterHandle emitter;
    float previousVolume;
    float volume;
    bool volumeChanged;
    bool tuneLocked;
    GameString lockedTune;
    static GameObjectType::Enum sType;
};

const glf::Rtti *GhettoBlaster::GetRtti() const
{
    return &sRtti;
}

GhettoBlaster *GhettoBlaster::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) GhettoBlaster(unknown);
}

GhettoBlaster *GhettoBlaster::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::GhettoBlaster data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

GhettoBlaster *GhettoBlaster::NewAndLoad(const Structs::GhettoBlaster &data, bool unknown)
{
    GhettoBlaster *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

GhettoBlaster::GhettoBlaster(bool unknown)
    : GameObject(unknown), radio("./RadioBlasterStation.gmap", "./RadioBlasterAds.array"), previousVolume(1.0f),
      volume(1.0f), volumeChanged(false), tuneLocked(false)
{
}

void GhettoBlaster::Release()
{
    _cleanupSounds();
    GameObject::Release();
}

void GhettoBlaster::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    GameObject::Load(data, factory);
    radio.setStation(data.unknown_bc);
    volume = data.unknown_68;
}

void GhettoBlaster::OnEvent(GameObject::Event event, void *)
{
    if (event != EVENT_DESTROYED)
        return;
    if (animation) {
        animation->setLoop(false);
        animation->setClip("explosion");
    }
    SoundManager::getInstance()->play("blaster_destroyed", GetPosition(), 0, true, 0.0f);
    if (objectFlags & OBJECT_TAGGED_FOR_KILL) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
        _cleanupSounds();
    } else {
        _cleanupSounds();
    }
}

void GhettoBlaster::clean()
{
    GameObject::clean();
}

void GhettoBlaster::disable()
{
    _cleanupSounds();
    GameObject::disable();
}

void GhettoBlaster::OnDespawn()
{
    _cleanupSounds();
    GameObject::OnDespawn();
}

void GhettoBlaster::repair(bool force)
{
    GameObject::repair(force);
}

void GhettoBlaster::_cleanupSounds()
{
    SoundManager *sounds = SoundManager::getInstance();
    sounds->stop(emitter, 0.0f);
    sounds->resetEmitterHandle(emitter);
}

void GhettoBlaster::lockTune(const char *name)
{
    _cleanupSounds();
    tuneLocked = true;
    lockedTune = name;
}

void GhettoBlaster::unlockTune()
{
    _cleanupSounds();
    tuneLocked = false;
}

GameObjectType::Enum GhettoBlaster::sType = GameObjectType::GHETTO_BLASTER;
