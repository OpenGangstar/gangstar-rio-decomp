// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 6 of the 137 words of EnvZone::NewAndLoad() differ.
// The stack order of the temporaries needs -fno-early-inlining: retail seems to have inlined the
// larger library functions of its headers only in the later inlining pass.
// Adapted from the Miami Vindication reconstruction of the same class. Partial layouts;
// members named unknown_ and most other member names are inferred.
#include "LevelObject.h"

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
    virtual const glf::Rtti *GetRtti() const;
    virtual ~EnvZone();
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
};

LevelObject *EnvZone::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::EnvZone data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}
