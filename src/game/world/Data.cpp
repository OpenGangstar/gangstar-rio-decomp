// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Train path and prop records of the script data. The reader of Prop is adapted from gangstar-mv-decomp
// src/game/scripting/ScriptManager.cpp. Fields without a known use keep their offsets as names.
//
// Retail has the two records in different files. The members ending in Inline are used by TrainPath only, so
// that the inliner treats each reader as it did there.

// Keeps the readers independent of the inliner's budget for this file.
#define ALWAYS_INLINE inline __attribute__((always_inline))

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
};

class StreamReader {
public:
    static bool readStringEx(IStreamBase* stream, char* text, unsigned long long length);
};

extern "C" void* memset(void* destination, int value, unsigned int size);

template <class T> class GameAllocator;

namespace std {

void throwLengthError(const char* message) __attribute__((noreturn));

template <class T> struct char_traits;

// Only the parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep& empty() { return *reinterpret_cast<_Rep*>(&_S_empty_rep_storage); }

        T* text() { return reinterpret_cast<T*>(this + 1); }
        bool isLeaked() const { return references < 0; }
        bool isShared() const { return references > 0; }
        void setLeaked() { references = -1; }
        void setLengthAndSharable(unsigned int size)
        {
            references = 0;
            length = size;
            text()[size] = 0;
        }
    };

public:
    unsigned int size() const { return rep()->length; }
    unsigned int capacity() const { return rep()->capacity; }
    T* begin()
    {
        leak();
        return data;
    }
    ALWAYS_INLINE T* beginInline()
    {
        if (!rep()->isLeaked())
            leakHardInline();
        return data;
    }
    void resize(unsigned int count);
    void resizeInline(unsigned int count)
    {
        const unsigned int oldSize = size();
        checkLength(oldSize, count, "basic_string::resize");
        if (oldSize < count)
            append(count - oldSize, T());
        else if (count < oldSize)
            _M_mutate(count, oldSize - count, 0);
    }
    basic_string& append(unsigned int count, T character)
    {
        if (count) {
            checkLength(0, count, "basic_string::append");
            const unsigned int length = count + size();
            if (length > capacity() || rep()->isShared())
                reserve(length);
            assign(data + size(), count, character);
            rep()->setLengthAndSharable(length);
        }
        return *this;
    }
    void reserve(unsigned int count);

private:
    static const unsigned int MAX_SIZE = ((static_cast<unsigned int>(-1) - sizeof(_Rep)) / sizeof(T) - 1) / 4;

    _Rep* rep() const { return &reinterpret_cast<_Rep*>(data)[-1]; }
    void checkLength(unsigned int removed, unsigned int added, const char* message) const
    {
        if (MAX_SIZE - (size() - removed) < added)
            throwLengthError(message);
    }
    static void assign(T* destination, unsigned int count, T character)
    {
        if (count == 1)
            *destination = character;
        else
            memset(destination, character, count);
    }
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
    ALWAYS_INLINE void leakHardInline()
    {
        if (rep() == &_Rep::empty())
            return;
        if (rep()->isShared())
            _M_mutate(0, 0, 0);
        rep()->setLeaked();
    }
    void _M_mutate(unsigned int position, unsigned int oldLength, unsigned int newLength);

    T* data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Endian {

template <class T> ALWAYS_INLINE void swapInline(T* value)
{
    int one = 1;
    if (*reinterpret_cast<char*>(&one) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

}

template <class T> ALWAYS_INLINE void readRaw(IStreamBase* stream, T& value)
{
    stream->read(reinterpret_cast<unsigned char*>(&value), sizeof(value));
}

template <class T> ALWAYS_INLINE void readValue(IStreamBase* stream, T& value)
{
    readRaw(stream, value);
    Endian::swapInline(&value);
}

namespace Data {

class TrainPath {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

private:
    GameString name;
};

void TrainPath::finalize()
{
}

void TrainPath::read(IStreamBase* stream)
{
    unsigned int nameLength;

    readValue(stream, nameLength);
    name.resizeInline(nameLength);
    StreamReader::readStringEx(stream, name.beginInline(), nameLength);
}

class Prop {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

private:
    GameString unknown_04;
    GameString unknown_08;
    GameString unknown_0c;
};

void Prop::finalize()
{
}

void Prop::read(IStreamBase* stream)
{
    unsigned int unknown_04Length;
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;

    readValue(stream, unknown_04Length);
    unknown_04.resize(unknown_04Length);
    StreamReader::readStringEx(stream, unknown_04.begin(), unknown_04Length);
    readValue(stream, unknown_08Length);
    unknown_08.resize(unknown_08Length);
    StreamReader::readStringEx(stream, unknown_08.begin(), unknown_08Length);
    readValue(stream, unknown_0cLength);
    unknown_0c.resize(unknown_0cLength);
    StreamReader::readStringEx(stream, unknown_0c.begin(), unknown_0cLength);
}

}
