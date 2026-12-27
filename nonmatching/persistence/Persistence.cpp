// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// BlockString::Read has the right size and instructions, but 21 of 96 words differ: retail places the
// copy that follows _M_mutate behind the copies of the in-place branch, this source places it before.
// Inverted copy tests and three forms of assign were tried. All pairs of twenty optimisation flags were tried without a match.
// Adapted from gangstar-mv-decomp src/game/persistence/Persistence.cpp. Rio adds the header, 64-bit,
// floating point, time and boolean blocks and keeps the text of BlockString in a GameString.
extern "C" {
void *memcpy(void *destination, const void *source, unsigned int size);
void *memmove(void *destination, const void *source, unsigned int size);
unsigned int strlen(const char *text);
}

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void CustomFree(void *memory, int type);

// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
};

namespace std {

void throwLengthError(const char *message) __attribute__((noreturn));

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
        bool isShared() const { return references > 0; }
        void setLengthAndSharable(unsigned int size)
        {
            references = 0;
            length = size;
            text()[size] = 0;
        }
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

    basic_string &operator=(const T *source) { return assign(source, strlen(source)); }
    basic_string &assign(const T *source, unsigned int count)
    {
        checkLength(size(), count, "basic_string::assign");
        if (disjunct(source) || rep()->isShared())
            return replaceSafe(0, size(), source, count);
        const unsigned int position = source - data;
        if (position >= count)
            copy(data, source, count);
        else if (position)
            move(data, source, count);
        rep()->setLengthAndSharable(count);
        return *this;
    }

private:
    static const unsigned int MAX_SIZE = ((static_cast<unsigned int>(-1) - sizeof(_Rep)) / sizeof(T) - 1) / 4;

    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }
    void checkLength(unsigned int removed, unsigned int added, const char *message) const
    {
        if (MAX_SIZE - (size() - removed) < added)
            throwLengthError(message);
    }
    bool disjunct(const T *source) const { return source < data || data + size() < source; }
    static void copy(T *destination, const T *source, unsigned int count)
    {
        if (count == 1)
            *destination = *source;
        else
            memcpy(destination, source, count);
    }
    static void move(T *destination, const T *source, unsigned int count)
    {
        if (count == 1)
            *destination = *source;
        else
            memmove(destination, source, count);
    }
    basic_string &replaceSafe(unsigned int position, unsigned int removed, const T *source, unsigned int count)
    {
        _M_mutate(position, removed, count);
        if (!count)
            return *this;
        copy(data + position, source, count);
        return *this;
    }
    void _M_mutate(unsigned int position, unsigned int oldLength, unsigned int newLength);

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

void Persistence::BlockString::Read(DataStream *stream)
{
    Block::Read(stream);
    int length = stream->ReadInt();
    if (length >= 0) {
        char *buffer = static_cast<char *>(CustomAlloc(
            length + 1, "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Persistence/Persistence.cpp", 216, 2));
        if (length > 0)
            stream->Read(buffer, length);
        buffer[length] = 0;
        text = buffer;
        delete buffer;
    }
}
