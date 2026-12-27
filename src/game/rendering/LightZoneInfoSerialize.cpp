// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Writes a light zone and its settings for each time of the day to a .lzb file.
#define LIGHT_ZONE_STRING_BODIES
#include "LightZoneInfoLibrary.h"

// The original file uses these library functions more than once. GCC inlines a function with a single caller before
// it predicts branches, and the others after it, so the order of the blocks depends on these instances.
template GameString &GameString::append(const GameString &);
template char *GameString::_Rep::_M_clone(const GameAllocator<char> &, size_t);
template GameString::_Rep *GameString::_Rep::_S_create(size_t, size_t, const GameAllocator<char> &);
template std::vector<GameString>::vector(const std::vector<GameString> &);
template void GameString::_M_copy(char *, const char *, size_t);
template GameString::~basic_string();
template char *GameString::_Rep::_M_grab(const GameAllocator<char> &, const GameAllocator<char> &);
template std::_Vector_base<GameString, std::allocator<GameString> >::_Vector_base(
    size_t, const std::allocator<GameString> &);
template std::_Vector_base<GameString, std::allocator<GameString> >::~_Vector_base();
template size_t std::char_traits<char>::length(const char *);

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

    void WriteBoolean(bool value);
    void WriteByte(int value);
    void WriteShort(int value);
    void WriteUTF(const char *text);

private:
    int unknown_08[2];
};

bool LightZoneInfo::serialize(GameString &file)
{
    if (unknown_24)
        return false;
    file += name;
    file += ".lzb";
    FileStream output(file.c_str(), 50);
    DataStream stream(output, DataStream::LittleEndian);
    stream.WriteShort(10);
    stream.WriteBoolean(unknown_08);
    stream.WriteByte(times.size());
    for (int i = 0; i < times.size(); ++i)
        times[i].serialize(stream, lightNames);
    stream.WriteUTF(name.c_str());
    stream.WriteByte(0);
    int count = 0;
    for (int i = 0; i < lightNames.size(); ++i) {
        if (lightNames[i] != "DELETED")
            ++count;
    }
    stream.WriteByte(count);
    for (int i = 0; i < lightNames.size(); ++i) {
        if (lightNames[i] != "DELETED") {
            stream.WriteUTF(lightNames[i].c_str());
            stream.WriteByte(0);
        }
    }
    stream.Close();
    output.Close();
    return true;
}
