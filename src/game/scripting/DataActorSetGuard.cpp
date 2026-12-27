// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ActorSetGuard::read needs signed byte pointers in the inlined swap, while five
// readers in Data.cpp need unsigned ones, so it has its own file.
// Script command records: the data that each script command reads from the
// script stream. Field names shared with Miami Vindication's records are
// provisional; the others are unknown. Four-byte fields without an observed
// use are declared as int, although some may be enumerations or floats.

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

void* CustomAlloc(unsigned int size, const char* file, int line, int type);
void operator delete[](void* pointer);

template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

namespace std {

template <class C> struct char_traits;

template <class C, class Traits, class Allocator> class basic_string {
public:
    ~basic_string() { reinterpret_cast<_Rep*>(data)[-1]._M_dispose(Allocator()); }

    void resize(unsigned int length);
    C* begin();

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        void _M_dispose(const Allocator& allocator);
    };

    C* data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Endian {

template <class T> void SwapFromLittleToSystem(T* value);

template <class T> ALWAYS_INLINE void swapInline(T* value)
{
    int one = 1;
    if (*reinterpret_cast<char*>(&one) == 0) {
        char* first = reinterpret_cast<char*>(value);
        // Written from the end of the value: for one-byte values the compiler then
        // drops the loop only after inlining, which decides the operand order of
        // the comparison in the other loops of the same reader.
        char* last = reinterpret_cast<char*>(value + 1) - 1;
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

ALWAYS_INLINE void readFlag(IStreamBase* stream, bool& value)
{
    readRaw(stream, value);
    Endian::swapInline(&value);
}

// Retail calls SwapFromLittleToSystem in some places and expands it in others.
// The choice looks like the inliner's budget for the original unit, which this
// file cannot reproduce, so the two forms are spelled out here.
template <class T> ALWAYS_INLINE void readValue(IStreamBase* stream, T& value)
{
    readRaw(stream, value);
    Endian::SwapFromLittleToSystem(&value);
}

template <class T> ALWAYS_INLINE void readValueInline(IStreamBase* stream, T& value)
{
    readRaw(stream, value);
    Endian::swapInline(&value);
}

ALWAYS_INLINE void readString(IStreamBase* stream, GameString& value, unsigned int& length)
{
    readValue(stream, length);
    value.resize(length);
    StreamReader::readStringEx(stream, value.begin(), length);
}

namespace Data {

class ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int type;
};

class ActorSetGuard : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    bool unknown_10;
    GameString unknown_14;
};

void ActorSetGuard::read(IStreamBase* stream)
{
    unsigned int unknown_14Length;

    readValue(stream, type);
    readValueInline(stream, unknown_08);
    readValueInline(stream, unknown_0c);
    readFlag(stream, unknown_10);
    readString(stream, unknown_14, unknown_14Length);
}

}
