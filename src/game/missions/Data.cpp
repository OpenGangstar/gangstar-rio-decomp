// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The random encounter record of the script data. No field has a known meaning.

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

class RandomEncounter {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

private:
    int cars; // Name inferred.
    int others; // Name inferred.
    int people; // Name inferred.
    int parentMarker; // Name inferred.
    int spot; // Name inferred.
    int script; // Name inferred.
};

void RandomEncounter::finalize()
{
}

void RandomEncounter::read(IStreamBase* stream)
{
    readValue(stream, cars);
    readValue(stream, others);
    readValue(stream, people);
    readValue(stream, parentMarker);
    readValue(stream, spot);
    readValue(stream, script);
}

}
