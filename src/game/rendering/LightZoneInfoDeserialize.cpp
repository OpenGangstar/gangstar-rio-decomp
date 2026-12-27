// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Reads a light zone and its settings for each time of the day from a .lzb file.
#define LIGHT_ZONE_CALLS_INSERT
#include "LightZoneInfoLibrary.h"

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

    bool isOpened() const { return isOpen; }

protected:
    bool isOpen;
};

class FileStream : public Stream {
public:
    FileStream(const char *name, int flags);
    virtual ~FileStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

private:
    unsigned char unknown_08[1396];
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian = 0, BigEndian = 1 };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    bool ReadBoolean();
    signed char ReadByte();
    short ReadShort();
    void ReadStringShortSize(GameString &text);

private:
    int unknown_08[2];
};

void LightZoneInfo::deserialize(GameString file)
{
    FileStream input(file.c_str(), 1);
    if (!input.isOpened())
        return;
    DataStream stream(input, DataStream::LittleEndian);
    const int version = stream.ReadShort();
    unknown_08 = stream.ReadBoolean();
    times.resize(stream.ReadByte());
    for (int i = 0; i < times.size(); ++i)
        times[i].deserialize(stream, version);
    stream.ReadStringShortSize(name);
    lightNames.resize(stream.ReadByte());
    for (int i = 0; i < lightNames.size(); ++i)
        stream.ReadStringShortSize(lightNames[i]);
}
