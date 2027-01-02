// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=60
//
// Does not match yet: same size (1988 bytes) and the same code up to the cold blocks at the end; 20 words differ
// because GCC places those blocks in another order (first branch to one at +0x194). Retail releases the strings of the
// end time, the server date, "now" and the start time, and throws the length errors for end, now and start; ours
// releases now, start, date and end and throws end, start and now.
// The null test of the string constructor is a helper, as in libstdc++; this gives the three null errors one frequency
// and made 29 more words equal. The remaining blocks have equal or nearly equal frequencies (2 for the length errors,
// 4 for the releases), so the order in which the heap of the block reordering pass returns equal keys decides.
// The inlining limit only selects that the first two StringI constructors stay calls, as in retail.
// Tried: forms of the promotion test and of the loop, explicit instances of the string helpers in 45 combinations,
// growth limits from 10 to 130 with and without early inlining, more callers of the constructor, named strings for the
// times, and other forms of the null test in the string constructor; five forms of the loop, five of the promotion test
// and three of the first return in all combinations; a construct() that dispatches on the iterator category, distance(),
// an allocator base for the text pointer, and the string helpers marked as used, one and two at a time.
// Round 8: the string of the original libstdc++ 4.4.3 headers in a scratch copy gives 1512 to 2136 bytes with four
// settings of the inliner, so its layers do not explain the order.
// Round 9, four attempts. The dump of the block reordering pass shows equal frequencies within each group: 580 for the null
// errors, 4 for the releases, 2 for the length errors. Tried: nine helpers of gameswf and of this function marked as used,
// one and two at a time (the same 20 words, or other sizes); 18 forms of the loop; a guarded do loop with 14 growth limits
// (1360 to 2136 bytes), and the same loop with nine settings of the helpers and five limits. None has the right size and
// another order.
// Round 10, two attempts: "extern template class basic_string" for std::string and for the game string, each with and
// without the instance of _M_dispose(), growth limits from 20 to 160: 1344 to 2140 bytes, never 1988.
// Round 12, one attempt and a model of the heap of the block reordering pass. The model reproduces our order, and gives
// retail's order of all nine blocks when one of the two cold blocks with a frequency of 361 is absent from the list of
// its first round. These blocks release the heap text of the two names inside the loop. The layout points to the
// second one: its frequency would be at least 746, a probability of 29% instead of 13.7%. 17 forms of the end of the
// loop, of the names and of ~String() leave both at 361 (20 words or more, or other sizes) or lower both to 181.
// Partial layouts; the names are inferred where the binary has none.
#include <stddef.h>

extern "C" size_t strlen(const char *text);
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

inline void *operator new(size_t, void *place) throw() { return place; }

template <class T>
class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

// The parts of libstdc++ 4.4.3 that this file uses.
namespace std {

template <class T>
class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};


void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits;

template <class T, class Traits, class Allocator>
class basic_string {
public:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - 3 * sizeof(size_t)) / sizeof(T) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *text() { return reinterpret_cast<T *>(this + 1); }
        void setSharable() { references = 0; }
        void setLengthAndSharable(size_t size)
        {
            setSharable();
            length = size;
            text()[size] = 0;
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
        {
            if (capacity > MAX_SIZE)
                __throw_length_error("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeaderSize = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            const size_t adjustedSize = size + mallocHeaderSize;
            if (adjustedSize > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjustedSize % pageSize;
                capacity += extra / sizeof(T);
                if (capacity > MAX_SIZE)
                    capacity = MAX_SIZE;
                size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            }
            _Rep *rep = static_cast<_Rep *>(CustomAlloc(size));
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator())
        : data(construct(text, text ? text + __builtin_strlen(text) : text + size_t(-1), allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Allocator()); }

public:
    static T *construct(const T *first, const T *last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return _Rep::empty().text();
        if (__builtin_expect(isNull(first) && first != last, false))
            __throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        copy(rep->text(), first, length);
        rep->setLengthAndSharable(length);
        return rep->text();
    }
    static bool isNull(const T *text) { return text == 0; }
    static void copy(T *destination, const T *source, size_t count)
    {
        if (count != 1)
            __builtin_memcpy(destination, source, count);
        else
            *destination = *source;
    }
    const T *c_str() const { return data; }
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

}

namespace std {
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace std {
template <>
inline void GameString::_Rep::_M_destroy(const GameAllocator<char> &) throw()
{
    CustomFree(this, 0);
}
}



template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);

namespace gameswf {

void free_internal(void *pointer, unsigned int size);
int Strcpy_s(char *destination, unsigned int size, const char *source);

// A 20-byte string that keeps short text inline. A length of -1 marks text on the heap.
class String {
public:
    String(const char *text)
    {
        local.length = 1;
        local.text[0] = 0;
        unsigned int length = strlen(text);
        resize(length);
        Strcpy_s(buffer(), length + 1, text);
        hash = -1;
        unknown_13_0 = 0;
    }
    ~String()
    {
        if (isOnHeap())
            free_internal(heap.text, heap.capacity);
    }
    void resize(int length);

private:
    bool isOnHeap() const { return local.length == -1; }
    char *buffer() { return isOnHeap() ? heap.text : local.text; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    };
    int hash : 24;
    unsigned int unknown_13_0 : 1;
};

class StringI : public String {
public:
    __attribute__((used)) StringI(const char *text) : String(text) {}
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(double number) : type(NUMBER), flags(0) { __builtin_memcpy(value.words, &number, sizeof(number)); }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();

private:
    enum Type { UNDEFINED, BOOLEAN, NUMBER };

    unsigned char type;
    unsigned char flags;
    union {
        int words[2];  // An unaligned double.
    } value;
};

class ASObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);
};

}

namespace glitch {
namespace os {
class Timer {
public:
    static unsigned int getRealTime();
};
}
}

namespace iap {

class Promotion {
public:
    const char *GetStartTime() const;
    const char *GetEndTime() const;
    const char *GetDescription(const char *language) const;
};

class InAppStore {
public:
    static InAppStore *GetStoreInstance();

    unsigned int GetPromotionCount() const;
    const Promotion *GetPromotion(unsigned int index) const;
    std::string GetLastServerDate();
};

}

// Partial layout.
struct CashStore {
    unsigned char unknown_00[20];
    unsigned int serverDateTime;  // Name inferred: when the last date of the server arrived.
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[97020];
    CashStore *cashStore;
};

int GetSecondsFromTimeString(const GameString &text);

// Gives a menu the title of the promotion that is running and the seconds until it ends.
void SetPromotion(gameswf::ASObject *object)
{
    object->setMember("title", "");
    object->setMember("seconds", 0.0);
    if (Application::s_application->cashStore->serverDateTime == 0)
        return;
    for (int i = 0; static_cast<unsigned int>(i) < iap::InAppStore::GetStoreInstance()->GetPromotionCount(); ++i) {
        const iap::Promotion *const promotion = iap::InAppStore::GetStoreInstance()->GetPromotion(i);
        const int start = GetSecondsFromTimeString(promotion->GetStartTime());
        const int end = GetSecondsFromTimeString(promotion->GetEndTime());
        const int now = GetSecondsFromTimeString(iap::InAppStore::GetStoreInstance()->GetLastServerDate().c_str())
            + (glitch::os::Timer::getRealTime() - Application::s_application->cashStore->serverDateTime) / 1000;
        if (start <= now && now <= end) {
            object->setMember("title", promotion->GetDescription("en"));
            object->setMember("seconds", end - now);
        }
    }
}
