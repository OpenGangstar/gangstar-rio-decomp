// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 1664 bytes, retail 1596. Retail places the blocks that clone a string behind the loops, so its
// register allocation differs as well. With __builtin_expect on _M_is_leaked the size is 1600, but then the clone
// comes too late.
//
// TrackingLog::TrackingLogCallback handles the answer of the tracking server.

#define GAME_INLINE_STRING_GRAB
#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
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

// _S_create and _M_clone of the library string.
template <class Char, class Traits, class Alloc>
Char *basic_string<Char, Traits, Alloc>::_Rep::_M_clone(const Alloc &allocator, size_t extra)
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
        if (this->_M_length == 1)
            *copy->_M_refdata() = *_M_refdata();
        else
            __builtin_memcpy(copy->_M_refdata(), _M_refdata(), this->_M_length);
    }
    const size_t length = this->_M_length;
    copy->_M_refcount = 0;
    copy->_M_length = length;
    copy->_M_refdata()[length] = Char();
    return copy->_M_refdata();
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
