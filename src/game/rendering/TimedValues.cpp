// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "TimedValues.h"

TimedValues::TimedValues()
{
    hour = 0;
    enabled = true;
    time = 0;
    color.set(255, 255, 255, 255);
    vector = glitch::core::vector4d<float>(1.0f, 1.0f, 1.0f, 0.0f);
    fromAmount = 1.0f;
    toAmount = 1.0f;
    fromFirst = glitch::core::vector3d<float>(0.5f, 0.5f, 0.5f);
    toFirst = glitch::core::vector3d<float>(0.2f, 0.2f, 0.2f);
    second = glitch::core::vector3d<float>(0.5f, 0.5f, 0.5f);
    third = glitch::core::vector3d<float>(1.0f, 1.0f, 1.0f);
}

void TimedValues::copyParams(TimedValues &other)
{
    color = other.color;
    vector = other.vector;
    fromAmount = other.fromAmount;
    toAmount = other.toAmount;
    fromFirst = other.fromFirst;
    toFirst = other.toFirst;
    second = other.second;
    third = other.third;
    for (int i = 0; i < lights.size(); ++i)
        lights[i] = other.lights[i];
}

void TimedValues::serialize(DataStream &stream, std::vector<GameString> names)
{
    stream.WriteInt(hour);
    stream.WriteBoolean(enabled);
    stream.WriteByte(color.r);
    stream.WriteByte(color.g);
    stream.WriteByte(color.b);
    stream.WriteFloat(vector.X);
    stream.WriteFloat(vector.Y);
    stream.WriteFloat(vector.Z);
    stream.WriteFloat(vector.W);
    stream.WriteFloat(fromAmount);
    stream.WriteFloat(toAmount);
    stream.WriteFloat(fromFirst.X);
    stream.WriteFloat(fromFirst.Y);
    stream.WriteFloat(fromFirst.Z);
    stream.WriteFloat(toFirst.X);
    stream.WriteFloat(toFirst.Y);
    stream.WriteFloat(toFirst.Z);
    stream.WriteFloat(second.X);
    stream.WriteFloat(second.Y);
    stream.WriteFloat(second.Z);
    stream.WriteFloat(third.X);
    stream.WriteFloat(third.Y);
    stream.WriteFloat(third.Z);
    skyBox.serialize(stream);
    cubeMap.serialize(stream);
    spec.serialize(stream);
    int count = 0;
    for (int i = 0; i < lights.size(); ++i) {
        if (names[i] != "DELETED")
            ++count;
    }
    stream.WriteByte(count);
    for (int i = 0; i < lights.size(); ++i) {
        if (names[i] != "DELETED")
            lights[i].serialize(stream);
    }
}

void TimedValues::deserialize(DataStream &stream, int version)
{
    hour = stream.ReadInt();
    time = hour * DayTime::OneHour;
    enabled = stream.ReadBoolean();
    color.r = stream.ReadByte();
    color.g = stream.ReadByte();
    color.b = stream.ReadByte();
    vector.X = stream.ReadFloat();
    vector.Y = stream.ReadFloat();
    vector.Z = stream.ReadFloat();
    if (version > 8)
        vector.W = stream.ReadFloat();
    fromAmount = stream.ReadFloat();
    if (version > 1)
        toAmount = stream.ReadFloat();
    else
        toAmount = fromAmount;
    if (version > 5) {
        fromFirst.X = stream.ReadFloat();
        fromFirst.Y = stream.ReadFloat();
        fromFirst.Z = stream.ReadFloat();
    }
    toFirst.X = stream.ReadFloat();
    toFirst.Y = stream.ReadFloat();
    toFirst.Z = stream.ReadFloat();
    second.X = stream.ReadFloat();
    second.Y = stream.ReadFloat();
    second.Z = stream.ReadFloat();
    third.X = stream.ReadFloat();
    third.Y = stream.ReadFloat();
    third.Z = stream.ReadFloat();
    if (version > 2)
        skyBox.deserialize(stream, version);
    if (version > 6)
        cubeMap.deserialize(stream, version);
    if (version > 9)
        spec.deserialize(stream, version);
    char count = stream.ReadByte();
    if (count > 0)
        lights.resize(count);
    for (int i = 0; i < lights.size(); ++i)
        lights[i].deserialize(stream, version);
}

bool TimedValues::operator<(const TimedValues &other)
{
    return hour < other.hour;
}
