// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=1200
//
// Does not match yet: the size is right (2,192 bytes) and 489 of 538 instructions agree. Retail places the block that
// checks whether the prefix copy is shared before the one that strips '\r', and the block that grows the vector before
// the copies of leaked strings, so two branch probabilities still differ; some stack slots of allocators differ too.
// Tried: both early-inlining modes, seven sets of explicit instances, inline and plain reserve().
// Round 12, four attempts: an explicit instance of append() gives 2,148 bytes, one of _M_insert_aux() 2,292, one of
// _Rep::_M_grab() changes nothing. A scratch copy compiled with the original library headers gives 1,612 bytes with
// large-unit-insns=1000 and 2,848 with 1200, so the headers alone do not decide it.
// Round 13, six attempts, with the block order dumps. Retail has the cold blocks of the loop in the order: shared test (1608 here),
// copy of one character (1217), '\r' (1801 here), empty line (965), leaked copy, one character (949), growth (65 here), other leaked copies.
// The '\r' block falls through into the empty line, so that block can pull it there: its estimate must be below 965, but at least
// 150 to stay in round 2, for example 881, which is the 28 percent of the comparison together with the 29 of a block that calls.
// - append() with an early return, its condition as an inline predicate, and the comparison as a named bool give the same
//   bytes as this form: append() is expanded before the estimates, and the other two are folded.
// - A second strlen in the block does not count as a call, because it has no side effects, and gives 2,148 bytes.
// - A branch hint on '\r' moves the block behind everything (round 4) and gives 2,140 bytes; with large-unit-insns from 1202
//   to 1215 it is 2,184, from 1220 on 2,228 and more (14 values tried). The hint is not used here.
// The growth has 6.7 percent of 965 in _M_insert_aux; retail needs at least 150 there.
// Round 17, two attempts, in LightsManagerMergedDeserialize.cpp: with the neighbours of retail's file and the library's own headers the
// blocks and their order agree with retail, and only stack slots and two comparisons differ. Continue there.
// Round 25: the merged file matches now. Its source form (see there) gives 2,144 bytes here, and 1,528 to 2,860 with 16 other limits, so this
// header lacks something that the library has. This draft keeps its form.
//
// The inlining limits are fitted: they decide that the constructor and push_back() are expanded only inside the loop.
// 1200 instead of 1210 since the library header keeps a copy of _M_dispose.

#include "../../src/game/rendering/LightZoneInfoLibrary.h"

extern "C" char *strtok(char *text, const char *delimiters);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new[](size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 2); }

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline bool operator==(const allocator<T> &, const allocator<T> &) { return true; }

template<class C, class Traits, class Allocator>
inline typename basic_string<C, Traits, Allocator>::_Rep *
basic_string<C, Traits, Allocator>::_Rep::_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
{
    const size_t maximum = (((size_t(-1) - sizeof(_Rep_base)) / sizeof(C)) - 1) / 4;
    if (capacity > maximum)
        __throw_length_error("basic_string::_S_create");
    const size_t pageSize = 4096;
    const size_t headerSize = 4 * sizeof(void *);
    size_t size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
    const size_t adjusted = size + headerSize;
    if (adjusted > pageSize && capacity > oldCapacity) {
        const size_t extra = pageSize - adjusted % pageSize;
        capacity += extra / sizeof(C);
        if (capacity > maximum)
            capacity = maximum;
        size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
    }
    _Rep *rep = static_cast<_Rep *>(CustomAlloc(size));
    rep->_M_capacity = capacity;
    rep->_M_set_sharable();
    return rep;
}

template<class C, class Traits, class Allocator>
inline C *basic_string<C, Traits, Allocator>::_S_construct(const C *first, const C *last, const Allocator &allocator)
{
    if (first == last && allocator == Allocator())
        return _Rep::_S_empty_rep()._M_refdata();
    const size_t length = last - first;
    _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
    _M_copy(rep->_M_refdata(), first, length);
    rep->_M_set_length_and_sharable(length);
    return rep->_M_refdata();
}

template<class C, class Traits, class Allocator>
inline basic_string<C, Traits, Allocator>::basic_string(const C *text, const Allocator &allocator)
    : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + size_t(-1), allocator), allocator) {}

template<class C, class Traits, class Allocator>
inline void basic_string<C, Traits, Allocator>::reserve(size_t wanted)
{
    if (wanted != this->capacity() || _M_rep()->_M_is_shared()) {
        if (wanted < this->size())
            wanted = this->size();
        const Allocator allocator = get_allocator();
        C *copy = _M_rep()->_M_clone(allocator, wanted - this->size());
        _M_rep()->_M_dispose(allocator);
        _M_data(copy);
    }
}

template<class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::append(const basic_string &other)
{
    const size_t count = other.size();
    if (count) {
        const size_t length = count + this->size();
        if (length > this->capacity() || _M_rep()->_M_is_shared())
            this->reserve(length);
        _M_copy(_M_data() + this->size(), other._M_data(), count);
        _M_rep()->_M_set_length_and_sharable(length);
    }
    return *this;
}

template<class C, class Traits, class Allocator>
inline basic_string<C, Traits, Allocator> operator+(const basic_string<C, Traits, Allocator> &first,
                                                    const basic_string<C, Traits, Allocator> &second)
{
    basic_string<C, Traits, Allocator> text(first);
    text.append(second);
    return text;
}

template <> GameString *_Vector_base<GameString, allocator<GameString> >::_M_allocate(size_t count);
}

namespace std {
template GameString::_Rep *GameString::_Rep::_S_create(size_t, size_t, const GameAllocator<char> &);
template void GameString::_M_copy(char *, const char *, size_t);
template GameString::basic_string(const char *, const GameAllocator<char> &);
template void vector<GameString>::push_back(const GameString &);
template void GameString::reserve(size_t);
}
class FileStream {
public:
    FileStream(const char *name, int flags);
    virtual ~FileStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    int Size();
    bool IsOpen() const { return open; }

private:
    bool open;
    char unknown_08[1396];
};

class LightsManager {
public:
    void deserialize();

private:
    std::vector<LightZoneInfo> zones;
    bool unknown_0c;
    float unknown_10;
};
namespace std {
template <> void vector<LightZoneInfo>::resize(size_t count, LightZoneInfo value);
}

void LightsManager::deserialize()
{
    std::vector<GameString> files;
    files.push_back("./LightZones.lzl");
    std::vector<GameString> lines;
    char *text = 0;
    for (int i = 0; static_cast<unsigned int>(i) < files.size(); ++i) {
        FileStream file(files[i].c_str(), 1);
        if (file.IsOpen()) {
            const int size = file.Size();
            text = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Lights/LightsManager.cpp", 1266) char[size + 1];
            text[size] = '\0';
            file.Read(text, size);
            file.Close();
            break;
        }
    }
    if (!text)
        return;

    char *line = strtok(text, "\n");
    GameString prefix("./");
    while (line) {
        const size_t length = __builtin_strlen(line);
        if (line[length - 1] == '\r')
            line[length - 1] = '\0';
        lines.push_back(prefix + GameString(line));
        line = strtok(0, "\n");
    }
    operator delete(text);
    zones.resize(lines.size());
    for (int i = 0; static_cast<unsigned int>(i) < lines.size(); ++i) {
        zones[i].deserialize(lines[i]);
        zones[i].unknown_24 = false;
    }
}
