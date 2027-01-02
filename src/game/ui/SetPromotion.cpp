// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=67
// Gives a menu the promotion of the in-app store that is running now.
// The growth limit stands for the size of the original file: 65 to 69 expand the two constructors of StringI inside the
// loop and leave the two before it as calls, as in retail.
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
struct char_traits {
    static size_t length(const T *text) { return __builtin_strlen(text); }
};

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
        : data(_S_construct(text, text ? text + Traits::length(text) : text + size_t(-1), allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Allocator()); }

public:
    static T *_S_construct(const T *first, const T *last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return _Rep::empty().text();
        if (__builtin_expect(isNull(first) && first != last, false))
            __throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        _M_copy(rep->text(), first, length);
        rep->setLengthAndSharable(length);
        return rep->text();
    }
    static bool isNull(const T *text) { return text == 0; }
    static void _M_copy(T *destination, const T *source, size_t count)
    {
        if (count == 1)
            *destination = *source;
        else
            __builtin_memcpy(destination, source, count);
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

// Shared by other functions of the original file; retail has a copy of each. They keep the constructor, the copying and the
// release of the text out of early inlining, which decides the estimates and so the order of the rarely used blocks.
template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);
template GameString::basic_string(const char *, const GameAllocator<char> &);
template void GameString::_M_copy(char *, const char *, size_t);

namespace gameswf {

void free_internal(void *pointer, unsigned int size);
int Strcpy_s(char *destination, unsigned int size, const char *source);

// A 20-byte string that keeps short text inline. A length of -1 marks text on the heap.
class String {
public:
    ~String()
    {
        if (isOnHeap())
            free_internal(heap.text, heap.capacity);
    }
    void resize(int length);

protected:
    String() {}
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
    // Stands for the other callers in the original file, which keep the first two calls here as calls.
    __attribute__((used)) StringI(const char *text)
    {
        local.length = 1;
        local.text[0] = 0;
        unsigned int length = strlen(text);
        resize(length);
        Strcpy_s(buffer(), length + 1, text);
        hash = -1;
        unknown_13_0 = 0;
    }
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
