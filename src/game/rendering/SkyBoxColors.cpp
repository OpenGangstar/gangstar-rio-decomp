// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Member names are inferred from their offsets; only their types and order are known.
class DataStream {
public:
    bool ReadBoolean();
    int ReadByte();
    float ReadFloat();
    void WriteBoolean(bool value);
    void WriteByte(int value);
    void WriteFloat(float value);
};

namespace glitch {
namespace video {
class SColor {
public:
    SColor() {}
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a) : red(r), green(g), blue(b), alpha(a) {}
    SColor &operator=(const SColor &other)
    {
        value = other.value;
        return *this;
    }

    union {
        struct {
            unsigned char red;
            unsigned char green;
            unsigned char blue;
            unsigned char alpha;
        };
        unsigned int value;
    };
};
}
}

using glitch::video::SColor;

void lerpColor(SColor &result, const SColor &from, const SColor &to, float amount);

// Name inferred. Written as an inline function because the operand order of the product depends on it.
inline float mix(float from, float to, float amount)
{
    return from + amount * (to - from);
}

class SkyBoxColors {
public:
    SkyBoxColors();
    SkyBoxColors &operator=(const SkyBoxColors &other);
    static void lerp(SkyBoxColors &result, SkyBoxColors &from, SkyBoxColors &to, float amount);
    void serialize(DataStream &stream);
    void deserialize(DataStream &stream, int version);

private:
    bool unknown_00;
    SColor color04;
    SColor color08;
    SColor color0c;
    SColor color10;
    SColor color14;
    SColor color18;
    SColor color1c;
    SColor color20;
    SColor color24;
    SColor color28;
    SColor color2c;
    float nearDistance;
    float farDistance;
};

SkyBoxColors::SkyBoxColors()
{
    unknown_00 = false;
    color04 = SColor(255, 255, 255, 255);
    color08 = SColor(255, 255, 255, 255);
    color0c = SColor(255, 255, 255, 255);
    color10 = SColor(255, 255, 255, 255);
    color14 = SColor(255, 255, 255, 255);
    color18 = SColor(255, 255, 255, 255);
    color1c = SColor(255, 255, 255, 255);
    color20 = SColor(255, 255, 255, 255);
    color24 = SColor(255, 255, 255, 255);
    color28 = SColor(255, 255, 255, 255);
    color2c = SColor(255, 255, 255, 255);
    nearDistance = 15000.0f;
    farDistance = 90000.0f;
}

SkyBoxColors &SkyBoxColors::operator=(const SkyBoxColors &other)
{
    unknown_00 = other.unknown_00;
    color04 = other.color04;
    color08 = other.color08;
    color0c = other.color0c;
    color10 = other.color10;
    color14 = other.color14;
    color18 = other.color18;
    color1c = other.color1c;
    color20 = other.color20;
    color24 = other.color24;
    color28 = other.color28;
    color2c = other.color2c;
    nearDistance = other.nearDistance;
    farDistance = other.farDistance;
    return *this;
}

void SkyBoxColors::lerp(SkyBoxColors &result, SkyBoxColors &from, SkyBoxColors &to, float amount)
{
    lerpColor(result.color04, from.color04, to.color04, amount);
    lerpColor(result.color08, from.color08, to.color08, amount);
    lerpColor(result.color0c, from.color0c, to.color0c, amount);
    lerpColor(result.color10, from.color10, to.color10, amount);
    lerpColor(result.color14, from.color14, to.color14, amount);
    lerpColor(result.color18, from.color18, to.color18, amount);
    lerpColor(result.color1c, from.color1c, to.color1c, amount);
    lerpColor(result.color20, from.color20, to.color20, amount);
    lerpColor(result.color24, from.color24, to.color24, amount);
    lerpColor(result.color28, from.color28, to.color28, amount);
    lerpColor(result.color2c, from.color2c, to.color2c, amount);
    result.nearDistance = mix(from.nearDistance, to.nearDistance, amount);
    result.farDistance = mix(from.farDistance, to.farDistance, amount);
}

static inline void writeColor(DataStream &stream, const SColor &color)
{
    stream.WriteByte(color.red);
    stream.WriteByte(color.green);
    stream.WriteByte(color.blue);
}

static inline void readColor(DataStream &stream, SColor &color)
{
    color.red = stream.ReadByte();
    color.green = stream.ReadByte();
    color.blue = stream.ReadByte();
}

void SkyBoxColors::serialize(DataStream &stream)
{
    stream.WriteBoolean(unknown_00);
    writeColor(stream, color04);
    writeColor(stream, color08);
    writeColor(stream, color0c);
    writeColor(stream, color10);
    writeColor(stream, color14);
    writeColor(stream, color18);
    writeColor(stream, color1c);
    writeColor(stream, color20);
    writeColor(stream, color24);
    writeColor(stream, color28);
    writeColor(stream, color2c);
    stream.WriteFloat(nearDistance);
    stream.WriteFloat(farDistance);
}

void SkyBoxColors::deserialize(DataStream &stream, int version)
{
    unknown_00 = stream.ReadBoolean();
    readColor(stream, color04);
    readColor(stream, color08);
    readColor(stream, color0c);
    readColor(stream, color10);
    readColor(stream, color14);
    if (version <= 7) {
        // Older files hold fewer colours; the missing ones are copied from their neighbours.
        if (version > 3) {
            color18 = color14;
            color14 = color10;
            readColor(stream, color1c);
            readColor(stream, color20);
        } else {
            color14 = color10;
            color18 = color0c;
            color1c = color08;
            color20 = color04;
        }
        readColor(stream, color24);
        color28 = color24;
    } else {
        readColor(stream, color18);
        readColor(stream, color1c);
        readColor(stream, color20);
        readColor(stream, color24);
        readColor(stream, color28);
    }
    readColor(stream, color2c);
    nearDistance = stream.ReadFloat();
    farDistance = stream.ReadFloat();
}
