// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partly adapted from gangstar-mv-decomp src/game/persistence/StringManager.cpp; the
// layout and most bodies follow the Rio bytes.
// This constructor has its own file: GCC orders it like retail only while no other function
// here copies strings.
extern "C" {
void *memcpy(void *destination, const void *source, unsigned int size);
void *memmove(void *destination, const void *source, unsigned int size);
int memcmp(const void *left, const void *right, unsigned int size);
unsigned int strlen(const char *text);
void *memset(void *destination, int value, unsigned int size);
char *strcat(char *destination, const char *source);
char *strncat(char *destination, const char *source, unsigned int count);
char *strcpy(char *destination, const char *source);
char *strchr(const char *text, int character);
char *strstr(const char *text, const char *pattern);
}

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);
void operator delete(void *) throw();
inline void *operator new(unsigned int, void *place) throw() { return place; }

// Unnamed in the retail symbol table: atomic operations of the C++ library. The
// first returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);
extern void atomicAdd(volatile int *value, int amount);
// Also unnamed: reports a string that would be too long.
extern void throwLengthError(const char *message) __attribute__((noreturn));

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

template <class C> struct ci_traits;

namespace std {
template <class T> class allocator {
public:
    void deallocate(T *memory, unsigned int) { operator delete(memory); }
};

template <class C> struct char_traits {
    static unsigned int length(const C *text) { return strlen(text); }
    static int compare(const C *left, const C *right, unsigned int count) { return memcmp(left, right, count); }
};

// The parts of the libstdc++ copy-on-write string that are used here. The names
// with a leading underscore are fixed by retail symbols.
template <class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    // The same copy with _M_grab in line, as retail has it in the loops over StringManager::String.
    struct InlineCopy {};
    basic_string(const basic_string &other, InlineCopy) : data(other.rep()->grabInline(Allocator())) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const basic_string &other) { return assign(other); }

    basic_string &assign(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator = Allocator();
            C *copy = other.rep()->_M_grab(allocator, Allocator());
            rep()->_M_dispose(allocator);
            data = copy;
        }
        return *this;
    }

    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        static _Rep *_S_create(unsigned int capacity, unsigned int oldCapacity, const Allocator &allocator);

        C *characters() { return reinterpret_cast<C *>(this + 1); }

        void setLength(unsigned int count)
        {
            references = 0;
            length = count;
            characters()[count] = C();
        }

        C *_M_grab(const Allocator &allocator, const Allocator &other);

        C *grabInline(const Allocator &allocator) { return references >= 0 ? share() : _M_clone(allocator); }

        C *share()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&references, 1);
            return characters();
        }

        C *_M_clone(const Allocator &allocator, unsigned int extra = 0)
        {
            _Rep *copy = _S_create(length + extra, capacity, allocator);
            switch (length) {
            case 0:
                break;
            default:
                _M_copy(copy->characters(), characters(), length);
            }
            copy->setLength(length);
            return copy->characters();
        }

        void _M_dispose(const Allocator &allocator);
    };

    static void _M_assign(C &target, const C &value) { target = value; }
    static void _M_copy(C *destination, const C *source, unsigned int count)
    {
        if (count == 1)
            *destination = *source;
        else
            memcpy(destination, source, count);
    }

    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
C *basic_string<C, Traits, Allocator>::_Rep::_M_grab(const Allocator &allocator, const Allocator &)
{
    return references >= 0 ? share() : _M_clone(allocator);
}

template <class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::_Rep::_M_dispose(const Allocator &allocator)
{
    if (__builtin_expect(this != &_S_empty_rep(), false)) {
        if (exchangeAndAdd(&references, -1) <= 0)
            Allocator(allocator).deallocate(reinterpret_cast<C *>(this), 0);
    }
}

// The storage of a vector, released after the elements are destroyed.
template <class T, class Allocator>
struct _Vector_base {
    _Vector_base() : first(0), last(0), capacityEnd(0) {}
    explicit _Vector_base(unsigned int count) : first(0), last(0), capacityEnd(0)
    {
        first = count ? Allocator().allocate(count) : 0;
        last = first;
        capacityEnd = first + count;
    }
    ~_Vector_base()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator>
class vector : private _Vector_base<T, Allocator> {
    using _Vector_base<T, Allocator>::first;
    using _Vector_base<T, Allocator>::last;
    using _Vector_base<T, Allocator>::capacityEnd;

public:
    vector() {}
    vector(const vector &other) : _Vector_base<T, Allocator>(other.size())
    {
        last = constructRange(other.first, other.last, first);
    }
    ~vector()
    {
        destroy(first, last);
    }

    vector &operator=(const vector &other)
    {
        if (&other != this) {
            const unsigned int count = other.size();
            if (count > capacity()) {
                T *const storage = copyRange(count, other.first, other.last);
                destroy(first, last);
                if (first)
                    Allocator().deallocate(first, 0);
                first = storage;
                capacityEnd = first + count;
            } else if (size() >= count) {
                destroy(assignRange(other.first, other.last, first), last);
            } else {
                assignRange(other.first, other.first + size(), first);
                constructRange(other.first + size(), other.last, last);
            }
            last = first + count;
        }
        return *this;
    }

    unsigned int size() const { return last - first; }
    unsigned int capacity() const { return capacityEnd - first; }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }

public:
    static T *copyRange(unsigned int count, const T *source, const T *end)
    {
        T *const result = count ? Allocator().allocate(count) : 0;
        constructRange(source, end, result);
        return result;
    }
    static T *constructRange(const T *source, const T *end, T *destination)
    {
        for (; source != end; ++source, ++destination)
            ::new (static_cast<void *>(destination)) T(*source);
        return destination;
    }
    static T *assignRange(const T *source, const T *end, T *destination)
    {
        for (int count = end - source; count > 0; --count) {
            *destination = *source;
            ++source;
            ++destination;
        }
        return destination;
    }
    static void destroy(T *item, T *end)
    {
        for (; item != end; ++item)
            item->~T();
    }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::basic_string<char, ci_traits<char>, std::allocator<char> > CaseInsensitiveString;

// Retail calls these functions here.
namespace std {
template <> char *GameString::_Rep::_M_grab(const GameAllocator<char> &allocator, const GameAllocator<char> &other);
template <> char *GameString::_Rep::_M_clone(const GameAllocator<char> &allocator, unsigned int extra);
template <> void CaseInsensitiveString::_M_copy(char *destination, const char *source, unsigned int count);
}

class StringManager {
public:
    struct String {
        String(const String &other)
            : name(other.name, GameString::InlineCopy()), text(other.text, CaseInsensitiveString::InlineCopy())
        {
        }
        String &operator=(const String &other)
        {
            name = other.name;
            text = other.text;
            return *this;
        }

        GameString name;
        CaseInsensitiveString text;
    };

    struct Sheet {
        Sheet();
        // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
        __attribute__((used)) Sheet(const Sheet &other)
            : isLoaded(other.isLoaded), name(other.name), strings(other.strings)
        {
        }
        ~Sheet() {}
        Sheet &operator=(const Sheet &other)
        {
            isLoaded = other.isLoaded;
            name = other.name;
            strings = other.strings;
            return *this;
        }

        bool isLoaded;
        GameString name;
        std::vector<String, GameAllocator<String> > strings;
    };
};
