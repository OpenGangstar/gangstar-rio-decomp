// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {
namespace video {

class SColor {
public:
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }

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

class DataStream {
public:
    bool ReadBoolean();
    unsigned char ReadByte();
    float ReadFloat();
    void WriteBoolean(bool value);
    void WriteByte(int value);
    void WriteFloat(float value);
};

class LightValues {
public:
    LightValues();
    void serialize(DataStream &stream);
    void deserialize(DataStream &stream, int version);

private:
    bool m_enabled;
    glitch::video::SColor m_color0;
    glitch::video::SColor m_color1;
    glitch::video::SColor m_color2;
    float unknown_10;
    float unknown_14;
    float unknown_18;
};

LightValues::LightValues()
    : m_enabled(true), m_color0(255, 255, 255, 255), m_color1(255, 255, 255, 255), m_color2(255, 255, 255, 255),
      unknown_10(1.0f), unknown_14(0.0f), unknown_18(0.0f)
{
}

void LightValues::serialize(DataStream &stream)
{
    stream.WriteBoolean(m_enabled);
    stream.WriteByte(m_color0.r);
    stream.WriteByte(m_color0.g);
    stream.WriteByte(m_color0.b);
    stream.WriteByte(m_color1.r);
    stream.WriteByte(m_color1.g);
    stream.WriteByte(m_color1.b);
    stream.WriteByte(m_color2.r);
    stream.WriteByte(m_color2.g);
    stream.WriteByte(m_color2.b);
    stream.WriteFloat(unknown_10);
    stream.WriteFloat(unknown_14);
    stream.WriteFloat(unknown_18);
}

void LightValues::deserialize(DataStream &stream, int version)
{
    m_enabled = stream.ReadBoolean();
    m_color0.r = stream.ReadByte();
    m_color0.g = stream.ReadByte();
    m_color0.b = stream.ReadByte();
    m_color1.r = stream.ReadByte();
    m_color1.g = stream.ReadByte();
    m_color1.b = stream.ReadByte();
    if (version <= 4) {
        m_color2 = m_color1;
    } else {
        m_color2.r = stream.ReadByte();
        m_color2.g = stream.ReadByte();
        m_color2.b = stream.ReadByte();
    }
    unknown_10 = stream.ReadFloat();
    unknown_14 = stream.ReadFloat();
    unknown_18 = stream.ReadFloat();
}
