// FLAGS: -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication and West Coast Hustle reconstructions of the same class.
extern "C" unsigned int strlen(const char* text);

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

// Shared buffer for empty strings.
extern char gEmptyChar[];

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

// Only the parts of the reference-counted libstdc++ string that this file uses.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        bool isLeaked() const { return references < 0; }
        bool isShared() const { return references > 0; }
        void setLeaked() { references = -1; }
    };

public:
    void resize(unsigned int size);
    Char &operator[](unsigned int index)
    {
        leak();
        return data[index];
    }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }
    void leak()
    {
        if (!rep()->isLeaked())
            leakHard();
    }
    void leakHard()
    {
        if (rep() == &_Rep::empty())
            return;
        if (rep()->isShared())
            _M_mutate(0, 0, 0);
        rep()->setLeaked();
    }
    void _M_mutate(unsigned int position, unsigned int oldLength, unsigned int newLength);

    Char *data;
};

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

    signed char Read();
    void Write(char value);

protected:
    bool isOpen;    // +4
    friend class DataStream;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian = 0, BigEndian = 1 };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    void Skip(int size);
    int ReadUnsignedShort();
    short ReadShort();
    int ReadInt();
    float ReadFloat();
    char* ReadUTF(char* text, int capacity);
    char* ReadString(char* text, int capacity);
    void WriteShort(int value);
    void WriteInt(int value);
    void WriteFloat(float value);
    unsigned char Peek1();
    int Peek2();
    int Peek4();
    void WriteUTF(const char* text);
    void WriteByte(int value);
    void WriteBoolean(bool value);
    char* ReadAndAllocateString();
    long long ReadInt64();
    double ReadDouble();
    void WriteInt64(long long value);
    void WriteDouble(double value);
    void SkipWhite();
    bool ReadStringShortSize(GameString &text);
    void ReadString(GameString &text);
    unsigned char ReadUnsignedByte();
    signed char ReadByte();
    bool ReadBoolean();

private:
    Stream* stream;   // +8
    bool swapBytes;   // +12
};

static inline unsigned int swap32(unsigned int value)
{
    return (value >> 24) | (value << 24) | ((value & 0x00ff0000) >> 8) | ((value & 0x0000ff00) << 8);
}

int DataStream::Read(void* destination, int size)
{
    return stream->Read(destination, size);
}

int DataStream::Write(const void* source, int size)
{
    return stream->Write(source, size);
}

void DataStream::Seek(int offset, int origin)
{
    stream->Seek(offset, origin);
}

int DataStream::Tell() const
{
    return stream->Tell();
}

void DataStream::Skip(int size)
{
    Seek(size, 1);
}

int DataStream::ReadUnsignedShort()
{
    unsigned short value = 0;
    Read(&value, 2);
    return swapBytes ? static_cast<unsigned short>(
        (static_cast<unsigned int>(value) >> 8) |
        (static_cast<unsigned int>(value) << 8)) : value;
}

short DataStream::ReadShort()
{
    return static_cast<short>(ReadUnsignedShort());
}

int DataStream::ReadInt()
{
    int value = 0;
    Read(&value, 4);
    return swapBytes ? swap32(value) : value;
}

float DataStream::ReadFloat()
{
    union { float f; int i; } value;
    Read(&value.f, 4);
    value.i = swapBytes ? swap32(value.i) : value.i;
    return value.f;
}

char* DataStream::ReadUTF(char* text, int)
{
    int length = ReadShort();
    Read(text, length);
    text[length] = 0;
    return text;
}

char* DataStream::ReadString(char* text, int)
{
    int length = ReadInt();
    Read(text, length);
    text[length] = 0;
    return text;
}

void DataStream::WriteShort(int value)
{
    unsigned short word = swapBytes ?
        (static_cast<unsigned int>(static_cast<unsigned short>(value)) >> 8) |
        (static_cast<unsigned int>(static_cast<unsigned short>(value)) << 8) : value;
    Write(&word, 2);
}

void DataStream::WriteInt(int value)
{
    value = swapBytes ? swap32(value) : value;
    Write(&value, 4);
}

// The pun is on the store: GCC then keeps the word in memory until both branches have read it.
void DataStream::WriteFloat(float value)
{
    unsigned int word;
    reinterpret_cast<float &>(word) = value;
    word = swapBytes ? swap32(word) : word;
    Write(&word, 4);
}

unsigned char DataStream::Peek1()
{
    unsigned char value;
    stream->Peek(&value, 1);
    return value;
}

int DataStream::Peek2()
{
    unsigned short value;
    stream->Peek(&value, 2);
    return swapBytes ? static_cast<unsigned short>(
        (static_cast<unsigned int>(value) >> 8) |
        (static_cast<unsigned int>(value) << 8)) : value;
}

int DataStream::Peek4()
{
    int value;
    stream->Peek(&value, 4);
    return swapBytes ? swap32(value) : value;
}

void DataStream::WriteUTF(const char* text)
{
    int length = strlen(text);
    WriteShort(length);
    Write(text, length);
}

void DataStream::WriteByte(int value)
{
    stream->Write(static_cast<char>(value));
}

void DataStream::WriteBoolean(bool value)
{
    stream->Write(static_cast<char>(value));
}

// Reads a length and that many bytes into a new terminated buffer. Allocations are
// tagged with the function name, line 221 and memory hint 2.
char* DataStream::ReadAndAllocateString()
{
    int length = ReadInt();
    char* text;
    if (length == 0)
        text = gEmptyChar;
    else
        text = static_cast<char*>(CustomAlloc(length + 1, "ReadAndAllocateString", 221, 2));
    Read(text, length);
    text[length] = 0;
    return text;
}

unsigned char DataStream::ReadUnsignedByte()
{
    return stream->Read();
}

signed char DataStream::ReadByte()
{
    return stream->Read();
}

bool DataStream::ReadBoolean()
{
    int value = stream->Read();
    return value == 0 ? 0 : 1;
}

DataStream::DataStream(Stream& source, endian order)
    : stream(&source)
{
    isOpen = source.isOpen;
    int one = 1;
    swapBytes = (order == BigEndian) ^ (*reinterpret_cast<unsigned char*>(&one) == 0);
}

long long DataStream::ReadInt64()
{
    long long value = 0;
    Read(&value, 8);
    return value;
}

double DataStream::ReadDouble()
{
    double value = 0;
    Read(&value, 8);
    return value;
}

void DataStream::WriteInt64(long long value)
{
    Write(&value, 8);
}

void DataStream::WriteDouble(double value)
{
    Write(&value, 8);
}

void DataStream::SkipWhite()
{
    while (Peek1() == 0)
        Skip(1);
}

// Returns whether the terminator follows a complete string.
bool DataStream::ReadStringShortSize(GameString &text)
{
    int length = ReadUnsignedShort();
    text.resize(length);
    int count = Read(&text[0], length);
    ReadByte();
    return length == count;
}

void DataStream::ReadString(GameString &text)
{
    int length = ReadInt();
    if (length != 0) {
        text.resize(length);
        Read(&text[0], length);
    }
}
