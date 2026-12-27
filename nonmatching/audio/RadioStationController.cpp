// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// FLAGS: --param large-unit-insns=0 --param inline-unit-growth=76
//
// The constructor of RadioStationController; it needs the library containers in full, while
// RadioStationController.cpp declares only the parts it uses. unknown_ members are named
// after their offset.
//
// Not matching. With the two fitted inlining limits above, the complete
// constructor is one word short (2064 bytes against 2068): the single-character copy of replaceSafe and the cold blocks
// of the inline string assign lie elsewhere, and one compare in a string release has its operands
// exchanged. The base constructor differs more; no one limit gives both copies.

#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_EDITING
#include "../../src/game/core/LibraryContainers.h"

inline void *operator new[](size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 2); }

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();

private:
    bool m_isOpen;
};

class BufferStream : public Stream {
public:
    virtual void Close();
};

class ResStream : public BufferStream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_08[1048];
};

class DataStream : public Stream {
public:
    enum endian { LITTLE, BIG };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    int ReadInt();
    void ReadString(String &text);
    char *ReadAndAllocateString();

private:
    Stream *m_stream;
    int unknown_0c;
};

namespace Structs {
struct RadioStation {
    std::vector<String> jingles;
    std::vector<String> songs;
    String iconAnim;
    int unknown_1c;

    void Read(DataStream &stream)
    {
        jingles.resize(stream.ReadInt());
        for (int i = 0; i < jingles.size(); ++i)
            stream.ReadString(jingles[i]);
        songs.resize(stream.ReadInt());
        for (int i = 0; i < songs.size(); ++i)
            stream.ReadString(songs[i]);
        stream.ReadString(iconAnim);
        unknown_1c = stream.ReadInt();
    }
};
}

// The header that the library stores in front of the characters.
struct StringHeader {
    size_t length;
    size_t capacity;
    int references;

    char *text() { return reinterpret_cast<char *>(this + 1); }
    bool isShared() const { return references > 0; }
    void setLengthAndSharable(size_t size)
    {
        references = 0;
        length = size;
        text()[size] = 0;
    }
};

inline StringHeader *getHeader(const String &text)
{
    return reinterpret_cast<StringHeader *>(const_cast<char *>(text.data())) - 1;
}

inline void copyText(char *target, const char *source, size_t count)
{
    if (count == 1)
        *target = *source;
    else
        __builtin_memcpy(target, source, count);
}

inline void moveText(char *target, const char *source, size_t count)
{
    if (count == 1)
        *target = *source;
    else
        __builtin_memmove(target, source, count);
}

// basic_string::assign of the library, which retail expands here.
inline String &assign(String &target, const char *source, size_t count)
{
    const size_t replaced = target.size();
    if (0x3ffffffc - (target.size() - replaced) < count)
        std::__throw_length_error("basic_string::assign");
    if (source < target.data() || target.data() + target.size() < source || getHeader(target)->isShared()) {
        target._M_mutate(0, target.size(), count);
        if (count)
            copyText(const_cast<char *>(target.data()), source, count);
        return target;
    }
    const size_t position = source - target.data();
    if (position >= count)
        copyText(const_cast<char *>(target.data()), source, count);
    else if (position)
        moveText(const_cast<char *>(target.data()), source, count);
    getHeader(target)->setLengthAndSharable(count);
    return target;
}

struct PlayFrequencies {
    int songs;
    int jingles;
    int ads;
};

class RadioStationController {
public:
    struct RadioUse {
        std::vector<int> songs;
        std::vector<int> jingles;
    };

    RadioStationController(const char *stationFile, const char *adFile);

    static const PlayFrequencies s_playFreqs;

private:
    void _resetFrequencies();

    int unknown_00;
    std::vector<int> m_availableAds;
    std::vector<String> m_ads;
    int m_adCount;
    std::vector<RadioUse> m_uses;
    std::vector<Structs::RadioStation> m_stations;
    int m_stationCount;
    int m_frequencyCount;
    int *m_frequencies;
    int m_frequenciesRemaining;
    int m_station;
    bool m_adSkipped;
};

// Retail calls the separate copies of these.
namespace std {
template <>
void vector<Structs::RadioStation>::resize(size_t count, Structs::RadioStation value);
template <>
void vector<RadioStationController::RadioUse>::resize(size_t count, RadioStationController::RadioUse value);
template <>
vector<String>::~vector();
}

// Stands for the copy of std::vector<int>::resize that GCC specialized for the value 0.
static __attribute__((noinline)) void resize(std::vector<int> &items, size_t count)
{
    items.resize(count);
}

RadioStationController::RadioStationController(const char *stationFile, const char *adFile)
    : unknown_00(0),
      m_frequencyCount(s_playFreqs.songs + s_playFreqs.jingles + s_playFreqs.ads),
      m_frequencies(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/IO/Audio/RadioStationController.cpp", 20) int[m_frequencyCount]),
      m_frequenciesRemaining(m_frequencyCount),
      m_station(0),
      m_adSkipped(false)
{
    ResStream stationResource(stationFile, 1);
    DataStream stationStream(stationResource, DataStream::LITTLE);
    m_stationCount = stationStream.ReadInt();
    m_stations.resize(m_stationCount);
    m_uses.resize(m_stationCount);
    for (int i = 0; i < m_stationCount; ++i) {
        m_stations[i].Read(stationStream);
        resize(m_uses[i].songs, m_stations[i].songs.size());
        for (int j = 0; j < m_stations[i].songs.size(); ++j)
            m_uses[i].songs[j] = j;
        resize(m_uses[i].jingles, m_stations[i].jingles.size());
        for (int j = 0; j < m_stations[i].jingles.size(); ++j)
            m_uses[i].jingles[j] = j;
    }
    stationStream.Close();
    stationResource.Close();

    ResStream adResource(adFile, 1);
    DataStream adStream(adResource, DataStream::LITTLE);
    m_adCount = adStream.ReadInt();
    m_ads.resize(m_adCount);
    resize(m_availableAds, m_adCount);
    for (int i = 0; i < m_adCount; ++i) {
        char *name = adStream.ReadAndAllocateString();
        assign(m_ads[i], name, __builtin_strlen(name));
        m_availableAds[i] = i;
        delete[] name;
    }
    adStream.Close();
    adResource.Close();
    _resetFrequencies();
}
