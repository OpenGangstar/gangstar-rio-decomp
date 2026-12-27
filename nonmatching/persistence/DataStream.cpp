// FLAGS: -fno-strict-aliasing -fsigned-char
// Not matching: 92 bytes in both, 12 of 23 words differ, first at +0x18. Retail loads the word
// into r2 or ip and keeps the result in ip; this source loads r1 or r2 and keeps it in r2.
// Reason: retail stores the result as an integer to a stack slot that GCC can tell apart from the object, so the store
// may follow the load of the vtable and the result has to stay in ip. Here the store is either a float store, which is
// issued early, or goes through a cast pointer, which conflicts with the vtable load. An integer result gives retail's
// tail exactly, but then the parameter does not go through memory (84 bytes).
// Tried: 16 forms (union, references, helpers on int and float, assignment inside the call) with -O2, -O3 and strict aliasing.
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

void DataStream::WriteFloat(float value)
{
    float copy = value;
    unsigned int word = swapBytes ? swap32(reinterpret_cast<unsigned int &>(copy)) : reinterpret_cast<unsigned int &>(copy);
    copy = reinterpret_cast<float &>(word);
    Write(&copy, 4);
}
