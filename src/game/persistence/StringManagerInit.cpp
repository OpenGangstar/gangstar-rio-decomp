// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=1100
// StringManager::init, apart from the other sources of the class because it needs the complete
// library containers. Retail inlined _M_mutate only in the innermost loop, because the growth
// limit of the complete file was reached there; the two parameters set the same limit here.
#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_EDITING
#include "../core/LibraryContainers.h"

void operator delete(void *) throw();
extern "C" int tolower(int character);

template <class Char> struct ci_traits;

namespace std {
template <class T> class allocator {
public:
    template <class U> struct rebind { typedef allocator<U> other; };
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    template <class U> allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};

template <class Input, class Output, class Operation>
inline Output transform(Input first, Input last, Output result, Operation operation)
{
    for (; first != last; ++first, ++result)
        *result = operation(*first);
    return result;
}

// The storage of a string with room for more than the requested length: at least twice the old
// capacity, and whole pages for large blocks.
template <class Char, class Traits, class Alloc>
inline void *createStorage(size_t capacity, size_t oldCapacity, const Alloc &allocator)
{
    const size_t maximum = 0x3ffffffc;
    if (capacity > maximum)
        __throw_length_error("basic_string::_S_create");
    const size_t pageSize = 4096;
    const size_t mallocHeader = 4 * sizeof(void *);
    if (capacity > oldCapacity && capacity < 2 * oldCapacity)
        capacity = 2 * oldCapacity;
    size_t size = (capacity + 1) * sizeof(Char) + 3 * sizeof(size_t);
    const size_t adjusted = size + mallocHeader;
    if (adjusted > pageSize && capacity > oldCapacity) {
        const size_t extra = pageSize - adjusted % pageSize;
        capacity += extra / sizeof(Char);
        if (capacity > maximum)
            capacity = maximum;
        size = (capacity + 1) * sizeof(Char) + 3 * sizeof(size_t);
    }
    size_t *memory = reinterpret_cast<size_t *>(typename Alloc::template rebind<char>::other(allocator).allocate(size));
    memory[1] = capacity;
    memory[2] = 0;
    return memory;
}

template <class Char>
inline void copyCharacters(Char *to, const Char *from, size_t count)
{
    if (count == 1)
        *to = *from;
    else
        __builtin_memcpy(to, from, count);
}

template <class Char>
inline void moveCharacters(Char *to, const Char *from, size_t count)
{
    if (count == 1)
        *to = *from;
    else
        __builtin_memmove(to, from, count);
}

template <class Char, class Traits, class Alloc>
inline void basic_string<Char, Traits, Alloc>::_M_mutate(size_t position, size_t oldLength, size_t newLength)
{
    const size_t oldSize = this->size();
    const size_t newSize = oldSize + newLength - oldLength;
    const size_t tail = oldSize - position - oldLength;
    if (newSize > _M_rep()->_M_capacity || _M_rep()->_M_is_shared()) {
        const Alloc allocator = get_allocator();
        _Rep *copy = static_cast<_Rep *>(createStorage<Char, Traits, Alloc>(newSize, _M_rep()->_M_capacity, allocator));
        if (position)
            copyCharacters(copy->_M_refdata(), _M_data(), position);
        if (tail)
            copyCharacters(copy->_M_refdata() + position + newLength, _M_data() + position + oldLength, tail);
        _M_rep()->_M_dispose(allocator);
        _M_data(copy->_M_refdata());
    } else if (tail && oldLength != newLength) {
        moveCharacters(_M_data() + position + newLength, _M_data() + position + oldLength, tail);
    }
    _Rep *const rep = _M_rep();
    rep->_M_refcount = 0;
    rep->_M_length = newSize;
    rep->_M_refdata()[newSize] = Char();
}
}

typedef String GameString;
typedef std::basic_string<char, ci_traits<char>, std::allocator<char> > CaseInsensitiveString;

class Stream {
public:
    virtual ~Stream() {}
    virtual void unknown_08();

private:
    bool isOpen;
};

class ResStream : public Stream {
public:
    ResStream(const char *path, int mode);
    virtual ~ResStream();

private:
    char unknown_08[0x418];
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual void unknown_08();
    int Read(void *buffer, int size);
    bool ReadStringShortSize(GameString &text);

private:
    Stream *stream;
    bool swapBytes;
};

class StringManager {
public:
    struct String {
        GameString name;
        CaseInsensitiveString text;
    };

    struct Sheet {
        Sheet() {}
        ~Sheet() {}

        bool isLoaded;
        GameString name;
        std::vector<String> strings;
    };

    virtual ~StringManager();
    bool init();

private:
    std::vector<GameString> packNames; // +0x04
    std::vector<Sheet> sheets;         // +0x10
    int currentPack;                   // +0x1c
};

namespace std {
// Retail calls this one.
template <> void vector<GameString>::resize(size_t count, GameString value);
}

// Explicit instances: GCC does not inline these early into their callers. That gives retail's
// block order around the copies and its choice of the calls that are inlined.
template void GameString::_M_mutate(size_t, size_t, size_t);
template void std::copyCharacters<char>(char *, const char *, size_t);
template void *std::createStorage<char, std::char_traits<char>, GameAllocator<char> >(
    size_t, size_t, const GameAllocator<char> &);
template void GameAllocator<StringManager::Sheet>::destroy(StringManager::Sheet *);

// Reads the names of the packs, the sheets and the strings, all in lower case.
bool StringManager::init()
{
    std::vector<GameString> &names = packNames;
    ResStream file("str_info.bin", 1);
    DataStream stream(file, DataStream::LittleEndian);
    unsigned short count;
    stream.Read(&count, sizeof(count));
    names.resize(count);
    for (unsigned int i = 0; i < packNames.size(); ++i) {
        stream.ReadStringShortSize(packNames[i]);
        GameString &name = packNames[i];
        std::transform(name.begin(), name.end(), name.begin(), tolower);
    }
    stream.Read(&count, sizeof(count));
    sheets.resize(count);
    for (unsigned int i = 0; i < sheets.size(); ++i) {
        Sheet &sheet = sheets[i];
        sheet.isLoaded = false;
        stream.ReadStringShortSize(sheet.name);
        std::transform(sheet.name.begin(), sheet.name.end(), sheet.name.begin(), tolower);
        stream.Read(&count, sizeof(count));
        sheet.strings.resize(count);
        for (unsigned int j = 0; j < sheet.strings.size(); ++j) {
            String &string = sheet.strings[j];
            stream.ReadStringShortSize(string.name);
            std::transform(string.name.begin(), string.name.end(), string.name.begin(), tolower);
        }
    }
    return true;
}
