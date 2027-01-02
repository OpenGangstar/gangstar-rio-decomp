// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=708
// The inlining limit is fitted and stands for the size of retail's larger source file: without it
// RadioStationController::~RadioStationController() has 1572 bytes in place of 1176.
//
// The destructor of RadioStationController; it needs the library containers in full, while
// RadioStationController.cpp declares only the parts it uses. unknown_ members are named
// after their offset.
//
// The separate copy of ~RadioStation and the limit on inlining make GCC call the destructors
// of m_stations and m_ads, as retail does, instead of expanding them.

#define GAME_INLINE_STRING_RELEASE
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace Structs {
struct RadioStation {
    std::vector<String> jingles;
    std::vector<String> songs;
    String iconAnim;
    int unknown_1c;

    // Stand-in for callers elsewhere in the retail file: without used RadioStationController::~RadioStationController has 1276
    // bytes in place of 1176.
    __attribute__((used)) ~RadioStation() {}
};
}

template <class T>
inline void clear(std::vector<T> &items)
{
    items._M_erase_at_end(&items[0]);
}

// The header that the library stores in front of the characters.
struct StringHeader {
    size_t length;
    size_t capacity;
    int references;

    char *text() { return reinterpret_cast<char *>(this + 1); }
    bool isShared() const { return references > 0; }
    void setSharable() { references = 0; }
    void setLengthAndSharable(size_t size)
    {
        setSharable();
        length = size;
        text()[size] = 0;
    }

    // The growth policy of _Rep::_S_create.
    static StringHeader *create(size_t capacity, size_t oldCapacity)
    {
        if (capacity > 0x3ffffffc)
            std::__throw_length_error("basic_string::_S_create");
        const size_t pageSize = 4096;
        const size_t mallocHeaderSize = 4 * sizeof(void *);
        if (capacity > oldCapacity && capacity < 2 * oldCapacity)
            capacity = 2 * oldCapacity;
        size_t size = (capacity + 1) * sizeof(char) + sizeof(StringHeader);
        const size_t adjustedSize = size + mallocHeaderSize;
        if (adjustedSize > pageSize && capacity > oldCapacity) {
            const size_t extra = pageSize - adjustedSize % pageSize;
            capacity += extra / sizeof(char);
            if (capacity > 0x3ffffffc)
                capacity = 0x3ffffffc;
            size = (capacity + 1) * sizeof(char) + sizeof(StringHeader);
        }
        StringHeader *header = static_cast<StringHeader *>(CustomAlloc(size));
        header->capacity = capacity;
        header->setSharable();
        return header;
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

// basic_string::_M_mutate of the library, which retail expands for clear().
inline void mutate(String &text, size_t position, size_t oldLength, size_t newLength)
{
    const size_t oldSize = text.size();
    const size_t newSize = oldSize + newLength - oldLength;
    const size_t rest = oldSize - position - oldLength;
    if (newSize > getHeader(text)->capacity || getHeader(text)->isShared()) {
        StringHeader *header = StringHeader::create(newSize, getHeader(text)->capacity);
        if (position)
            copyText(header->text(), text.data(), position);
        if (rest)
            copyText(header->text() + position + newLength, text.data() + position + oldLength, rest);
        text.~String();
        *reinterpret_cast<char **>(&text) = header->text();
    } else if (rest && oldLength != newLength) {
        moveText(const_cast<char *>(text.data()) + position + newLength, text.data() + position + oldLength, rest);
    }
    getHeader(text)->setLengthAndSharable(newSize);
}

inline void clear(String &text)
{
    mutate(text, 0, text.size(), 0);
}

class RadioStationController {
public:
    struct RadioUse {
        std::vector<int> songs;
        std::vector<int> jingles;
    };

    ~RadioStationController();

private:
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

RadioStationController::~RadioStationController()
{
    for (int i = 0; i < m_stationCount; ++i) {
        clear(m_stations[i].songs);
        clear(m_stations[i].jingles);
        clear(m_uses[i].songs);
        clear(m_uses[i].jingles);
    }
    clear(m_stations);
    clear(m_uses);
    for (int i = 0; i < m_adCount; ++i)
        clear(m_ads[i]);
    clear(m_ads);
    clear(m_availableAds);
}
