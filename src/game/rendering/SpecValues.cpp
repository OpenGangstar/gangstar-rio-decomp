// FLAGS: -O3 -fno-strict-aliasing
class DataStream {
public:
    void WriteFloat(float value);
    void WriteByte(int value);
    float ReadFloat();
    int ReadByte();
};

namespace glitch {
namespace video {

struct SColor {
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        this->alpha = alpha;
        this->red = red;
        this->green = green;
        this->blue = blue;
    }

    unsigned char red;
    unsigned char green;
    unsigned char blue;
    unsigned char alpha;
};

}
}

void lerpColor(glitch::video::SColor &result, const glitch::video::SColor &from,
               const glitch::video::SColor &to, float amount);

// Field meanings are not established, so only their offsets are named.
class SpecValues {
public:
    SpecValues();
    SpecValues &operator=(const SpecValues &other);
    void serialize(DataStream &stream);
    void deserialize(DataStream &stream, int version);
    static void lerp(SpecValues &result, SpecValues &from, SpecValues &to, float amount);

private:
    static float lerpFloat(float from, float to, float amount) { return from + amount * (to - from); }

    float unknown_00;
    float unknown_04;
    glitch::video::SColor color;
    float unknown_0c;
    float unknown_10;
    float unknown_14;
    float unknown_18;
};

SpecValues::SpecValues()
    : unknown_00(0.699999988079071f), unknown_04(4.0f), color(255, 255, 255, 255), unknown_0c(0.5f), unknown_10(2.0f),
      unknown_14(0.0f), unknown_18(0.0f)
{
}

void SpecValues::serialize(DataStream &stream)
{
    stream.WriteFloat(unknown_00);
    stream.WriteFloat(unknown_04);
    stream.WriteFloat(unknown_0c);
    stream.WriteFloat(unknown_10);
    stream.WriteFloat(unknown_14);
    stream.WriteFloat(unknown_18);
    stream.WriteByte(color.red);
    stream.WriteByte(color.green);
    stream.WriteByte(color.blue);
}

void SpecValues::deserialize(DataStream &stream, int)
{
    unknown_00 = stream.ReadFloat();
    unknown_04 = stream.ReadFloat();
    unknown_0c = stream.ReadFloat();
    unknown_10 = stream.ReadFloat();
    unknown_14 = stream.ReadFloat();
    unknown_18 = stream.ReadFloat();
    color.red = stream.ReadByte();
    color.green = stream.ReadByte();
    color.blue = stream.ReadByte();
}

SpecValues &SpecValues::operator=(const SpecValues &other)
{
    unknown_00 = other.unknown_00;
    unknown_04 = other.unknown_04;
    unknown_0c = other.unknown_0c;
    unknown_10 = other.unknown_10;
    unknown_14 = other.unknown_14;
    unknown_18 = other.unknown_18;
    color = other.color;
    return *this;
}

void SpecValues::lerp(SpecValues &result, SpecValues &from, SpecValues &to, float amount)
{
    lerpColor(result.color, from.color, to.color, amount);
    result.unknown_00 = lerpFloat(from.unknown_00, to.unknown_00, amount);
    result.unknown_04 = lerpFloat(from.unknown_04, to.unknown_04, amount);
    result.unknown_0c = lerpFloat(from.unknown_0c, to.unknown_0c, amount);
    result.unknown_10 = lerpFloat(from.unknown_10, to.unknown_10, amount);
    result.unknown_14 = lerpFloat(from.unknown_14, to.unknown_14, amount);
    result.unknown_18 = lerpFloat(from.unknown_18, to.unknown_18, amount);
}
