// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same class. Partial layouts;
// members named unknown_ and most other member names are inferred.
#include "LevelObject.h"
#include "GameObjectType.h"

extern "C" int memcmp(const void *left, const void *right, size_t count);

typedef glitch::core::vector3d<float> Vector3;

class DataStream {
public:
    int ReadInt();
    float ReadFloat();
    void ReadString(GameString &text);
};

template <typename T>
inline const T &minimum(const T &a, const T &b)
{
    return b < a ? b : a;
}

// Inline comparison; EnvZone::Mix calls basic_string::compare instead.
inline bool equal(const GameString &left, const GameString &right)
{
    const size_t leftSize = left.size();
    const size_t rightSize = right.size();
    int result = memcmp(left.c_str(), right.c_str(), minimum(leftSize, rightSize));
    if (!result)
        result = leftSize - rightSize;
    return result == 0;
}

namespace glitch {
namespace video {
// Four bytes that are copied and compared as one word.
class SColor {
public:
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        parts.red = red;
        parts.green = green;
        parts.blue = blue;
        parts.alpha = alpha;
    }
    void set(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        parts.alpha = alpha;
        parts.red = red;
        parts.green = green;
        parts.blue = blue;
    }
    bool operator==(const SColor &other) const { return value == other.value; }

private:
    union {
        struct {
            unsigned char red;
            unsigned char green;
            unsigned char blue;
            unsigned char alpha;
        } parts;
        unsigned int value;
    };
};
}
}

using glitch::video::SColor;

void lerpColor(SColor &result, const SColor &from, const SColor &to, float t);

namespace vox {
class EmitterHandle {
public:
    EmitterHandle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    bool isSoundPlaying(vox::EmitterHandle &emitter);
    bool IsSoundPaused(vox::EmitterHandle &emitter);
    void setVolume(vox::EmitterHandle &emitter, float volume);
    void stop(vox::EmitterHandle &emitter, float fadeTime);
    void resetEmitterHandle(vox::EmitterHandle &emitter);
};

// Unnamed in retail.
vox::EmitterHandle playAmbientSound(SoundManager *manager, const char *name, bool loop);

struct LightZone;

class LightsManager {
public:
    static LightsManager *GetInstance();
    LightZone *getLightZone(GameString name);
};

class DayTime {
public:
    static DayTime *Get();
    float getTime() const;
};

class GS3DStuff {
public:
    static bool isInGame();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class Vehicle {
public:
    unsigned char unknown_000[0x1a8];
    bool unknown_1a8;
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

    bool hasState(unsigned long long mask) const { return (states & mask) == mask; }

    static Player *s_player;

private:
    unsigned char unknown_06c[0x8b8 - 0x6c];
    unsigned long long states;
};

class EnvZone;

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();
    void Add(EnvZone *zone);
    void Remove(EnvZone *zone);
};

extern int gEnvZoneTransitionTime;
extern float gEnvZoneNightStart;
extern float gEnvZoneDayStart;

namespace Structs {
// Colours are stored as alpha, blue, green and red.
struct EnvZone : Marker {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        lightColor[0] = stream.ReadInt();
        lightColor[1] = stream.ReadInt();
        lightColor[2] = stream.ReadInt();
        lightColor[3] = stream.ReadInt();
        stream.ReadString(ambientLight);
        stream.ReadString(lightZone);
        stream.ReadString(alternateLightZone);
        fogColor[0] = stream.ReadInt();
        fogColor[1] = stream.ReadInt();
        fogColor[2] = stream.ReadInt();
        fogColor[3] = stream.ReadInt();
        stream.ReadString(unknown_90);
        maxX = stream.ReadInt();
        maxY = stream.ReadInt();
        maxZ = stream.ReadInt();
        minX = stream.ReadInt();
        minY = stream.ReadInt();
        minZ = stream.ReadInt();
        stream.ReadString(daySound);
        stream.ReadString(nightSound);
        ambientColor[0] = stream.ReadInt();
        ambientColor[1] = stream.ReadInt();
        ambientColor[2] = stream.ReadInt();
        ambientColor[3] = stream.ReadInt();
        unknown_c4 = stream.ReadFloat();
    }

    int lightColor[4];
    GameString ambientLight;
    GameString lightZone;
    GameString alternateLightZone;
    int fogColor[4];
    GameString unknown_90;
    int maxX, maxY, maxZ;
    int minX, minY, minZ;
    GameString daySound;
    GameString nightSound;
    int ambientColor[4];
    float unknown_c4;
};
}

class EnvZone : public Transformation {
public:
    EnvZone(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    __attribute__((used, noinline)) virtual ~EnvZone() {} // Retail calls it from the deleting destructor.
    virtual void Release();

    static EnvZone *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::EnvZone &data, bool unknown);
    void Load(const Structs::EnvZone &data);
    bool Contains(const Vector3 &point);
    void Mix(EnvZone *other, float otherVolume, float t, SColor &ambient, SColor &fog, SColor &light);
    void SwitchAmbientSound(bool night);
    void Activate(int fadeTime, bool checkPlayer);
    void Deactivate(int fadeTime);
    bool operator==(const EnvZone &other) const;
    LightZone *getLightZone(bool primary) const;

    static const glf::Rtti sRtti;

private:
    enum { AMBIENT, FOG, LIGHT };

    Vector3 minEdge;
    Vector3 maxEdge;
    SColor colors[3];
    GameString daySound;
    GameString nightSound;
    GameString currentSound;
    vox::EmitterHandle emitter;
    GameString ambientLight;
    LightZone *lightZone;
    LightZone *alternateLightZone; // Not set by the constructor.
    float unknown_ec;
    static GameObjectType::Enum sType;
};

EnvZone *EnvZone::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) EnvZone(unknown);
}

LevelObject *EnvZone::NewAndLoad(const Structs::EnvZone &data, bool unknown)
{
    EnvZone *zone = New(unknown);
    zone->Load(data);
    zone->WarmUp();
    return zone;
}

EnvZone::EnvZone(bool unknown)
    : Transformation(unknown), minEdge(3.40282347e+38f, 3.40282347e+38f, 3.40282347e+38f),
      maxEdge(-3.40282347e+38f, -3.40282347e+38f, -3.40282347e+38f), lightZone(0), unknown_ec(1.0f)
{
    EnvZoneMgr::Get()->Add(this);
}

void EnvZone::Release()
{
    EnvZoneMgr::Get()->Remove(this);
    LevelObject::Release();
}

bool EnvZone::Contains(const Vector3 &point)
{
    return (minEdge.X <= point.X && point.X <= maxEdge.X) & (minEdge.Y <= point.Y && point.Y <= maxEdge.Y) &
           (minEdge.Z <= point.Z && point.Z <= maxEdge.Z);
}

void EnvZone::Mix(EnvZone *other, float otherVolume, float t, SColor &ambient, SColor &fog, SColor &light)
{
    SoundManager *manager = SoundManager::getInstance();
    if (other) {
        const bool sameSound = other->currentSound.compare(currentSound) == 0;
        t = sameSound ? 1.0f : t;
        otherVolume = sameSound ? 1.0f : otherVolume;
        manager->setVolume(other->emitter, otherVolume);
    } else {
        other = this;
    }
    manager->setVolume(emitter, t);
    lerpColor(ambient, other->colors[AMBIENT], colors[AMBIENT], t);
    lerpColor(fog, other->colors[FOG], colors[FOG], t);
    lerpColor(light, other->colors[LIGHT], colors[LIGHT], t);
}

void EnvZone::SwitchAmbientSound(bool)
{
    if (!equal(nightSound, daySound)) {
        Deactivate(gEnvZoneTransitionTime);
        Activate(gEnvZoneTransitionTime, true);
    }
}

// Starts the ambience of the time of day unless one is playing or, on request, the
// player sits in a vehicle that suppresses it.
void EnvZone::Activate(int, bool checkPlayer)
{
    if (!GS3DStuff::isInGame() && !ScriptManager::getInstance()->isInCinematic())
        return;
    SoundManager *manager = SoundManager::getInstance();
    const float time = DayTime::Get()->getTime();
    GameString sound;
    if (time >= gEnvZoneNightStart || time < gEnvZoneDayStart)
        sound = nightSound;
    else
        sound = daySound;
    if (!sound.empty() && !manager->isSoundPlaying(emitter)) {
        currentSound = sound;
        if (!StateMachine::s_isInMainMenu) {
            const unsigned long long driving = 0x100;
            const unsigned long long inVehicle = 0x800000;
            if (!checkPlayer || !Player::s_player->hasState(driving) || !Player::s_player->hasState(inVehicle) ||
                Player::s_player->getVehicle()->unknown_1a8)
                emitter = playAmbientSound(manager, currentSound.c_str(), true);
        }
    }
}

void EnvZone::Deactivate(int)
{
    SoundManager *manager = SoundManager::getInstance();
    if (!currentSound.empty() && (manager->isSoundPlaying(emitter) || manager->IsSoundPaused(emitter)))
        manager->stop(emitter, 0.2f);
    manager->resetEmitterHandle(emitter);
}

bool EnvZone::operator==(const EnvZone &other) const
{
    return equal(daySound, other.daySound) && colors[AMBIENT] == other.colors[AMBIENT] &&
           colors[FOG] == other.colors[FOG] && colors[LIGHT] == other.colors[LIGHT];
}

LightZone *EnvZone::getLightZone(bool primary) const
{
    if (!primary && alternateLightZone)
        return alternateLightZone;
    return lightZone;
}

GameObjectType::Enum EnvZone::sType = GameObjectType::ENV_ZONE;
