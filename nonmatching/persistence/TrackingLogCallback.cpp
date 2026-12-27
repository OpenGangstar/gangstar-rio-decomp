// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 1596 of 1596 bytes, 1 of 399 words differs, at +0x274: retail compares the header of the empty
// string with the header being released (cmp r8, r9), this file the other way round (cmp r9, r8).
// The string helpers are marked as used because GCC must expand them only after it has estimated the branch
// probabilities, as it does for the library's own functions; that moves the cloning of a string behind the loops.
//
// TrackingLog::TrackingLogCallback handles the answer of the tracking server.

#define GAME_INLINE_STRING_RELEASE
#include "../../src/game/core/LibraryContainers.h"

extern "C" char *strstr(const char *text, const char *part);
extern "C" int sprintf(char *buffer, const char *format, ...);

void operator delete(void *memory) throw();

namespace std {
template <class T> class allocator {
public:
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
    void deallocate(T *memory, size_t) { operator delete(memory); }
};

template <class Char>
__attribute__((used)) inline void copyCharacters(Char *to, const Char *from, size_t count)
{
    if (count == 1)
        *to = *from;
    else
        __builtin_memcpy(to, from, count);
}

template <class Char, class Header>
inline Char *copyReference(Header *header, const Header *empty)
{
    if (__builtin_expect(header != empty, false))
        __gnu_cxx::__atomic_add_dispatch(&header->_M_refcount, 1);
    return header->_M_refdata();
}

// _S_create and _M_clone of the library string.
template <class Char, class Traits, class Alloc>
__attribute__((used)) Char *basic_string<Char, Traits, Alloc>::_Rep::_M_clone(const Alloc &allocator, size_t extra)
{
    const size_t requested = this->_M_length + extra;
    const size_t oldCapacity = this->_M_capacity;
    size_t capacity = requested;
    const size_t maximum = ((size_t(-1) - sizeof(_Rep_base)) / sizeof(Char) - 1) / 4;
    if (capacity > maximum)
        __throw_length_error("basic_string::_S_create");
    const size_t pageSize = 4096;
    const size_t mallocHeaderSize = 4 * sizeof(void *);
    if (capacity > oldCapacity && capacity < 2 * oldCapacity)
        capacity = 2 * oldCapacity;
    size_t size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
    const size_t adjusted = size + mallocHeaderSize;
    if (adjusted > pageSize && capacity > oldCapacity) {
        const size_t room = pageSize - adjusted % pageSize;
        capacity += room / sizeof(Char);
        if (capacity > maximum)
            capacity = maximum;
        size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
    }
    void *place = Alloc(allocator).allocate(size);
    _Rep *copy = reinterpret_cast<_Rep *>(place);
    copy->_M_capacity = capacity;
    copy->_M_refcount = 0;
    if (this->_M_length) {
        copyCharacters(copy->_M_refdata(), _M_refdata(), this->_M_length);
    }
    const size_t length = this->_M_length;
    copy->_M_refcount = 0;
    copy->_M_length = length;
    copy->_M_refdata()[length] = Char();
    return copy->_M_refdata();
}

template <class Char, class Traits, class Alloc>
__attribute__((used)) inline Char *basic_string<Char, Traits, Alloc>::_Rep::_M_grab(const Alloc &first, const Alloc &second)
{
    return (!_M_is_leaked() && first == second) ? copyReference<Char>(this, &_S_empty_rep()) : _M_clone(first);
}

template <class Char, class Traits, class Alloc>
__attribute__((used)) inline basic_string<Char, Traits, Alloc> &
basic_string<Char, Traits, Alloc>::assign(const basic_string &other)
{
    if (_M_rep() != other._M_rep()) {
        const Alloc allocator = this->get_allocator();
        Char *const text = other._M_rep()->_M_grab(allocator, other.get_allocator());
        _M_rep()->_M_dispose(allocator);
        _M_data(text);
    }
    return *this;
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class TrackingLogEntry {
public:
    int event;
    int date;  // name inferred
    unsigned int time;
    int parameters[7];
    int source;
    int unknown_2c;
    GameString text;
};

// The vector with the library erase of a range.
class EntryList : public std::vector<TrackingLogEntry, std::allocator<TrackingLogEntry> > {
public:
    iterator erase(iterator first, iterator last)
    {
        if (last != end())
            std::copy(last, end(), first);
        _M_erase_at_end(first.base() + (end() - last));
        return first;
    }
};

class TrackingLog {
public:
    static void TrackingSenderCallback(char *response, int size, void *context);
    void TrackingLogCallback(char *response);
    void SaveLog();

    static TrackingLog *s_trackingLog;
    static char m_szRecievedResponse[32];

private:
    int unknown_00;
    EntryList entries;
    int sentCount;  // name inferred
    bool unknown_14;
    bool sending;  // name inferred
};

char TrackingLog::m_szRecievedResponse[32];

void TrackingLog::TrackingLogCallback(char *response)
{
    if (strstr(response, "200") == response) {
        if (s_trackingLog->sentCount > 0)
            s_trackingLog->entries.erase(s_trackingLog->entries.begin(), s_trackingLog->entries.begin() + s_trackingLog->sentCount);
        s_trackingLog->sentCount = 0;
        s_trackingLog->SaveLog();
        __builtin_strcpy(m_szRecievedResponse, "sent");
    } else if (strstr(response, "408") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "409") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "410") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "411") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "412") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "413") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "414") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "415") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "500") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "501") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else if (strstr(response, "502") == response) {
        sprintf(m_szRecievedResponse, "Resp: %s", response);
    } else {
        __builtin_strcpy(m_szRecievedResponse, "Resp: nimic");
    }
    s_trackingLog->sending = false;
}
