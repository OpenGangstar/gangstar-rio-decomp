// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {
namespace video {

class SColor {
public:
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha) {}

    union {
        struct {
            unsigned char r;
            unsigned char g;
            unsigned char b;
            unsigned char a;
        };
        unsigned int color;
    };
};

}
}

void lerpColor(glitch::video::SColor &result, const glitch::video::SColor &from,
               const glitch::video::SColor &to, float t);

static inline float lerpFloat(float from, float to, float t)
{
    return t * (to - from) + from;
}

class DataStream {
public:
    bool ReadBoolean();
    unsigned char ReadByte();
    float ReadFloat();
    void WriteBoolean(bool value);
    void WriteByte(int value);
    void WriteFloat(float value);
};

class CubeMapValues {
public:
    CubeMapValues();
    CubeMapValues &operator=(const CubeMapValues &other);
    static void lerp(CubeMapValues &result, CubeMapValues &from, CubeMapValues &to, float t);
    void serialize(DataStream &stream);
    void deserialize(DataStream &stream, int version);

private:
    bool m_enabled;
    glitch::video::SColor m_color0;
    glitch::video::SColor m_color1;
    float unknown_0c;
    float unknown_10;
};

CubeMapValues::CubeMapValues()
    : m_enabled(false), unknown_0c(1.0f), unknown_10(1.0f)
{
    m_color0 = glitch::video::SColor(0, 0, 0, 255);
    m_color1 = glitch::video::SColor(255, 255, 255, 255);
}

CubeMapValues &CubeMapValues::operator=(const CubeMapValues &other)
{
    m_enabled = other.m_enabled;
    m_color0 = other.m_color0;
    m_color1 = other.m_color1;
    unknown_0c = other.unknown_0c;
    unknown_10 = other.unknown_10;
    return *this;
}

void CubeMapValues::lerp(CubeMapValues &result, CubeMapValues &from, CubeMapValues &to, float t)
{
    lerpColor(result.m_color0, from.m_color0, to.m_color0, t);
    lerpColor(result.m_color1, from.m_color1, to.m_color1, t);
    result.unknown_0c = lerpFloat(from.unknown_0c, to.unknown_0c, t);
    result.unknown_10 = lerpFloat(from.unknown_10, to.unknown_10, t);
}

void CubeMapValues::serialize(DataStream &stream)
{
    stream.WriteBoolean(m_enabled);
    stream.WriteByte(m_color0.r);
    stream.WriteByte(m_color0.g);
    stream.WriteByte(m_color0.b);
    stream.WriteByte(m_color1.r);
    stream.WriteByte(m_color1.g);
    stream.WriteByte(m_color1.b);
    stream.WriteFloat(unknown_0c);
    stream.WriteFloat(unknown_10);
}

void CubeMapValues::deserialize(DataStream &stream, int)
{
    m_enabled = stream.ReadBoolean();
    m_color0.r = stream.ReadByte();
    m_color0.g = stream.ReadByte();
    m_color0.b = stream.ReadByte();
    m_color1.r = stream.ReadByte();
    m_color1.g = stream.ReadByte();
    m_color1.b = stream.ReadByte();
    unknown_0c = stream.ReadFloat();
    unknown_10 = stream.ReadFloat();
}
