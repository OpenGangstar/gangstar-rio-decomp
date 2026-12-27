// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same class. Partial layouts;
// members named unknown_ and most other member names are inferred.
#include "LevelObject.h"

typedef glitch::core::vector3d<float> Vector3;

// Delays the inlining of the copy constructor, which gives retail's order of the temporaries on the stack.
extern template std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::basic_string(const GameString &);

class DataStream {
public:
    int ReadInt();
    float ReadFloat();
    void ReadString(GameString &text);
};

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

struct LightZone;

class LightsManager {
public:
    static LightsManager *GetInstance();
    LightZone *getLightZone(GameString name);
};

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

// Opaque black becomes white, and the day sound replaces a missing night sound.
void EnvZone::Load(const Structs::EnvZone &data)
{
    Transformation::Load(data, CLightFactory::getInstance());
    const Vector3 newMin(data.minX, data.minY, data.minZ);
    const Vector3 newMax(data.maxX, data.maxY, data.maxZ);
    minEdge = newMin;
    maxEdge = newMax;
    colors[AMBIENT].set(data.ambientColor[3], data.ambientColor[2], data.ambientColor[1], data.ambientColor[0]);
    colors[FOG].set(data.fogColor[3], data.fogColor[2], data.fogColor[1], data.fogColor[0]);
    colors[LIGHT].set(data.lightColor[3], data.lightColor[2], data.lightColor[1], data.lightColor[0]);
    const SColor black(0, 0, 0, 255);
    const SColor white(255, 255, 255, 255);
    for (int i = 0; i < 3; ++i) {
        if (colors[i] == black)
            colors[i] = white;
    }
    daySound.assign(data.daySound);
    nightSound.assign(data.nightSound);
    if (nightSound.empty())
        nightSound = daySound;
    ambientLight.assign(data.ambientLight);
    lightZone = LightsManager::GetInstance()->getLightZone(data.lightZone);
    alternateLightZone = LightsManager::GetInstance()->getLightZone(data.alternateLightZone);
    unknown_ec = data.unknown_c4;
}
