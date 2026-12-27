// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/persistence/Persistence.cpp. Rio adds the header, 64-bit,
// floating point, time and boolean blocks and keeps the text of BlockString in a GameString.
void CustomFree(void *memory, int type);

// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
};

namespace std {

template <class T> struct char_traits;

// Only the parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        volatile int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        T *text() { return reinterpret_cast<T *>(this + 1); }
        void dispose()
        {
            if (__builtin_expect(this != &empty(), false) && exchangeAndAdd(&references, -1) <= 0)
                CustomFree(this, 0);
        }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { rep()->dispose(); }

    const T *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }
    bool empty() const { return size() == 0; }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }
    T *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class DataStream {
public:
    virtual ~DataStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    bool IsOpen() const { return isOpen; }

    int ReadInt();
    long long ReadInt64();
    float ReadFloat();
    double ReadDouble();
    bool ReadBoolean();
    void WriteInt(int value);
    void WriteInt64(long long value);
    void WriteFloat(float value);
    void WriteDouble(double value);
    void WriteBoolean(bool value);

private:
    bool isOpen;
};

class Persistence {
public:
    struct Block {
        virtual ~Block() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int id;
        int payloadSize;
    };

    // The meaning of the header fields is not known.
    struct BlockHeader : public Block {
        virtual ~BlockHeader() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const { return Block::Size() + 16; }

        int unknown_0c;
        int unknown_10;
        long long unknown_18;
    };

    struct BlockHeader3 : public BlockHeader {
        virtual ~BlockHeader3() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const { return Block::Size() + 32; }

        unsigned char unknown_20[16];
    };

    struct BlockInt : public Block {
        virtual ~BlockInt() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int value;
    };

    struct BlockInt64 : public Block {
        virtual ~BlockInt64() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        long long value;
    };

    struct BlockDouble : public Block {
        virtual ~BlockDouble() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        double value;
    };

    struct BlockTime : public Block {
        virtual ~BlockTime() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int value;
    };

    struct BlockBool : public Block {
        virtual ~BlockBool() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        bool value;
    };

    struct BlockBool1 : public Block {
        virtual ~BlockBool1() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        bool value;
    };

    struct BlockFloat : public Block {
        virtual ~BlockFloat() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        float value;
    };

    struct BlockIntPair : public Block {
        virtual ~BlockIntPair() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int first;
        int second;
    };

    struct BlockString : public Block {
        BlockString();
        virtual ~BlockString();
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        GameString text;
    };

    Persistence();
    virtual ~Persistence();
    void SetDataStream(DataStream *stream);
    bool WriteBlock(const Block &block);
    bool PeekBlock(Block &block);
    bool ReadBlock(Block &block);
    bool SeekBlock(int id);
    bool Reset();

private:
    DataStream *stream;
};

Persistence::Persistence()
    : stream(0)
{
}

Persistence::~Persistence()
{
}

void Persistence::BlockHeader::Read(DataStream *stream)
{
    Block::Read(stream);
    stream->Read(&unknown_0c, sizeof unknown_0c);
    stream->Read(&unknown_10, sizeof unknown_10);
    stream->Read(&unknown_18, sizeof unknown_18);
}

void Persistence::BlockHeader::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->Write(&unknown_0c, sizeof unknown_0c);
    stream->Write(&unknown_10, sizeof unknown_10);
    stream->Write(&unknown_18, sizeof unknown_18);
}

void Persistence::BlockHeader3::Read(DataStream *stream)
{
    BlockHeader::Read(stream);
    stream->Read(unknown_20, sizeof unknown_20);
}

void Persistence::BlockHeader3::Write(DataStream *stream) const
{
    BlockHeader::Write(stream);
    stream->Write(unknown_20, sizeof unknown_20);
}

void Persistence::Block::Read(DataStream *stream)
{
    id = stream->ReadInt();
    payloadSize = stream->ReadInt();
}

void Persistence::Block::Write(DataStream *stream) const
{
    stream->WriteInt(id);
    stream->WriteInt(Size() - Block::Size());
}

int Persistence::Block::Size() const
{
    return 8;
}

void Persistence::BlockInt::Read(DataStream *stream)
{
    Block::Read(stream);
    value = stream->ReadInt();
}

void Persistence::BlockInt::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(value);
}

int Persistence::BlockInt::Size() const
{
    return Block::Size() + 4;
}

void Persistence::BlockInt64::Read(DataStream *stream)
{
    Block::Read(stream);
    value = stream->ReadInt64();
}

void Persistence::BlockInt64::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt64(value);
}

int Persistence::BlockInt64::Size() const
{
    return Block::Size() + 8;
}

void Persistence::BlockDouble::Read(DataStream *stream)
{
    Block::Read(stream);
    value = stream->ReadDouble();
}

void Persistence::BlockDouble::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteDouble(value);
}

int Persistence::BlockDouble::Size() const
{
    return Block::Size() + 8;
}

void Persistence::BlockTime::Read(DataStream *stream)
{
    Block::Read(stream);
    value = stream->ReadInt();
}

void Persistence::BlockTime::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(value);
}

int Persistence::BlockTime::Size() const
{
    return Block::Size() + 4;
}

void Persistence::BlockBool::Read(DataStream *stream)
{
    Block::Read(stream);
    value = stream->ReadBoolean();
}

void Persistence::BlockBool::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteBoolean(value);
}

int Persistence::BlockBool::Size() const
{
    return Block::Size() + 1;
}

void Persistence::BlockBool1::Read(DataStream *stream)
{
    Block::Read(stream);
    value = stream->ReadBoolean();
}

void Persistence::BlockBool1::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteBoolean(value);
}

int Persistence::BlockBool1::Size() const
{
    return Block::Size() + 1;
}

void Persistence::BlockFloat::Read(DataStream *stream)
{
    Block::Read(stream);
    value = stream->ReadFloat();
}

void Persistence::BlockFloat::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteFloat(value);
}

int Persistence::BlockFloat::Size() const
{
    return Block::Size() + 4;
}

void Persistence::BlockIntPair::Read(DataStream *stream)
{
    Block::Read(stream);
    first = stream->ReadInt();
    second = stream->ReadInt();
}

void Persistence::BlockIntPair::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(first);
    stream->WriteInt(second);
}

int Persistence::BlockIntPair::Size() const
{
    return Block::Size() + 8;
}

Persistence::BlockString::BlockString()
{
}

Persistence::BlockString::~BlockString()
{
}

void Persistence::BlockString::Write(DataStream *stream) const
{
    Block::Write(stream);
    stream->WriteInt(text.size());
    if (!text.empty())
        stream->Write(text.c_str(), text.size());
}

int Persistence::BlockString::Size() const
{
    return Block::Size() + 4 + text.size();
}

void Persistence::SetDataStream(DataStream *value)
{
    stream = value;
}

bool Persistence::WriteBlock(const Block &block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Write(stream);
    int end = stream->Tell();
    return end - start == block.Size();
}

bool Persistence::PeekBlock(Block &block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Read(stream);
    int end = stream->Tell();
    stream->Seek(start - end, 1);
    return block.Size() == end - start;
}

bool Persistence::ReadBlock(Block &block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Read(stream);
    int end = stream->Tell();
    return end - start == block.Size();
}

// Skips blocks until one with the requested id is next in the stream. The local
// Block's Size() call is devirtualized.
bool Persistence::SeekBlock(int id)
{
    if (!stream || !stream->IsOpen()) return false;
    Block block;
    while (PeekBlock(block)) {
        if (block.id == id) return true;
        stream->Seek(block.Size() + block.payloadSize, 1);
    }
    return false;
}

bool Persistence::Reset()
{
    if (!stream || !stream->IsOpen()) return false;
    stream->Seek(0, 0);
    return true;
}
