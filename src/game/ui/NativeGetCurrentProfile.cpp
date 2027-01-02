// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 5 of the 153 words of NativeGetCurrentProfile() differ.

#include <stddef.h>

extern "C" size_t strlen(const char *text);

namespace gameswf {

class ASValue {
public:
    enum Type { NUMBER = 2 };

    ASValue(double value) : type(NUMBER), flags(0) { __builtin_memcpy(number, &value, sizeof(number)); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    signed char type;
    unsigned char flags;
    int number[2]; // An unaligned double.
};

struct FunctionCall {
    ASValue *result;
};

}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int change);
}

namespace std {

// Partial declarations of the GNU library: only the parts that are used here.
template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

template <typename Char, typename Traits = char_traits<Char>, typename Alloc = allocator<Char> >
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *text() { return reinterpret_cast<Char *>(this + 1); }
        void _M_destroy(const Alloc &allocator) throw();
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    basic_string() : text(_Rep::empty().text()) {}
    ~basic_string() { (reinterpret_cast<_Rep *>(text) - 1)->_M_dispose(Alloc()); }
    basic_string &append(const Char *other, size_t length);
    basic_string &operator+=(const Char *other) { return append(other, strlen(other)); }
    size_t size() const { return (reinterpret_cast<_Rep *>(text) - 1)->length; }
    const Char *data() const { return text; }

private:
    Char *text;
};

typedef basic_string<char> string;

template <typename T, typename Alloc = allocator<T> >
class vector {
public:
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *endOfStorage;
};

class ostream {
public:
    ostream &operator<<(int value);

private:
    void *vtable;
};

ostream &__ostream_insert(ostream &stream, const char *text, long length);

inline ostream &operator<<(ostream &stream, const char *text)
{
    __ostream_insert(stream, text, strlen(text));
    return stream;
}

inline ostream &operator<<(ostream &stream, const string &text)
{
    return __ostream_insert(stream, text.data(), text.size());
}

class istream {
    void *vtable;
    int count;
};

class iostream : public istream, public ostream {
};

class stringstream : public iostream {
public:
    stringstream();
    ~stringstream();

private:
    unsigned char unknown_0c[176];
};

}

// The names of the members are inferred.
struct PerfProfile {
    unsigned char unknown_000[172];
    std::vector<const char *> devices;
    unsigned char unknown_0b8[108];
};

extern std::vector<PerfProfile> gPerfProfiles;
extern PerfProfile *gPhonePerf;

// Returns the number of the performance profile that is in use. The list of all profiles is built, but not used.
void NativeGetCurrentProfile(const gameswf::FunctionCall &call)
{
    std::stringstream list;
    for (size_t i = 0; i < gPerfProfiles.size(); ++i) {
        std::string devices;
        for (size_t j = 0; j < gPerfProfiles[i].devices.size(); ++j) {
            devices += gPerfProfiles[i].devices[j];
            devices += "-";
        }
        list << static_cast<int>(i) << "=" << devices << ";";
        if (gPhonePerf == &gPerfProfiles[i])
            *call.result = gameswf::ASValue(static_cast<double>(static_cast<int>(i)));
    }
}
