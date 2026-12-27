// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// BlockString::Read, apart from the rest of Persistence: its block order depends on how often this
// file uses the string's character copy. With only two uses GCC inlines that copy early and joins it
// with the test before it. Retail's file held more of the string's members, so the four instances
// below are the library members that supply the other uses.
// Adapted from gangstar-mv-decomp src/game/persistence/Persistence.cpp. Rio keeps the text of
// BlockString in a GameString.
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
        static _Rep *_S_create(unsigned int capacity, unsigned int oldCapacity, const Allocator &allocator);
        void _M_dispose(const Allocator &allocator);
        T *_M_clone(const Allocator &allocator, unsigned int extra)
        {
            _Rep *other = _S_create(length + extra, capacity, allocator);
            if (length)
                copy(other->text(), text(), length);
            other->setLengthAndSharable(length);
            return other->text();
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
    // Retail calls this one.
    __attribute__((noinline)) void _M_mutate(unsigned int position, unsigned int oldLength, unsigned int newLength)
    {
        const unsigned int oldSize = size();
        const unsigned int newSize = oldSize + newLength - oldLength;
        const unsigned int tail = oldSize - position - oldLength;
        if (newSize > rep()->capacity || rep()->isShared()) {
            const Allocator allocator = Allocator();
            _Rep *other = _Rep::_S_create(newSize, rep()->capacity, allocator);
            if (position)
                copy(other->text(), data, position);
            if (tail)
                copy(other->text() + position + newLength, data + position + oldLength, tail);
            rep()->_M_dispose(allocator);
            data = other->text();
        } else if (tail && oldLength != newLength) {
            move(data + position + newLength, data + position + oldLength, tail);
        }
        rep()->setLengthAndSharable(newSize);
    }
    void reserve(unsigned int capacity);
    basic_string &append(const T *text, unsigned int count)
    {
        if (count) {
            checkLength(0, count, "basic_string::append");
            const unsigned int total = count + size();
            if (total > rep()->capacity || rep()->isShared()) {
                if (disjunct(text))
                    reserve(total);
                else {
                    const unsigned int offset = text - data;
                    reserve(total);
                    text = data + offset;
                }
            }
            copy(data + size(), text, count);
            rep()->setLengthAndSharable(total);
        }
        return *this;
    }
    basic_string &insert(unsigned int position, const T *text, unsigned int count)
    {
        checkLength(0, count, "basic_string::insert");
        if (disjunct(text) || rep()->isShared())
            return replaceSafe(position, 0, text, count);
        const unsigned int offset = text - data;
        _M_mutate(position, 0, count);
        text = data + offset;
        T *const place = data + position;
        if (text + count <= place)
            copy(place, text, count);
        else if (text >= place)
            copy(place, text + count, count);
        else {
            const unsigned int left = place - text;
            copy(place, text, left);
            copy(place + left, place + count, count - left);
        }
        return *this;
    }
    basic_string &append(const basic_string &other)
    {
        const unsigned int count = other.size();
        if (count) {
            const unsigned int total = count + size();
            if (total > rep()->capacity || rep()->isShared())
                reserve(total);
            copy(data + size(), other.data, count);
            rep()->setLengthAndSharable(total);
        }
        return *this;
    }

    T *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

template GameString &GameString::insert(unsigned int, const char *, unsigned int);
template char *GameString::_Rep::_M_clone(const GameAllocator<char> &, unsigned int);
template GameString &GameString::append(const char *, unsigned int);
template GameString &GameString::append(const GameString &);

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
