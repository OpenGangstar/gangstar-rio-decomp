// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining -fno-tree-copy-prop --param large-unit-insns=0 --param inline-unit-growth=5
//
// PerfTweak::Create with the constructor of PerfTweak in line. It is kept apart from PerfTweak.cpp
// because it needs the string streams.
//
// -fno-tree-copy-prop is fitted: without it one word differs, the operand order of the comparison
// with the empty string in the loop (retail "cmp r2, r4"). Only the matching bytes support it.
// The debugger panels: glf's Tweakable, glitch's CTweakable and the parts of the standard library that they expand
// in line. The names of the members are inferred. The containers follow the layout of the GNU library.

#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *left, const void *right, size_t size);
int sprintf(char *buffer, const char *format, ...);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

namespace std {
template <class T> class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};

template <class T> inline const T &min(const T &left, const T &right) { return right < left ? right : left; }

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class Char, class Traits, class Alloc> class basic_string {
    struct _Rep {
        void _M_destroy(const Alloc &allocator) throw();
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *_M_refdata() { return reinterpret_cast<Char *>(this + 1); }

        size_t length;
        size_t capacity;
        int references;
        static size_t _S_empty_rep_storage[];
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    basic_string(const basic_string &other);
    ~basic_string() { _M_rep()->_M_dispose(get_allocator()); }
    basic_string &operator=(const Char *text) { return assign(text); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &assign(const basic_string &other);
    basic_string &assign(const Char *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const Char *text, size_t count);
    size_t size() const { return _M_rep()->length; }
    basic_string &append(const Char *text, size_t count);
    basic_string &operator+=(const Char *text) { return append(text, Traits::length(text)); }
    // Compares the common part first, then the lengths.
    int compare(const basic_string &other) const
    {
        const size_t ownSize = size();
        const size_t otherSize = other.size();
        const size_t length = min(ownSize, otherSize);
        int result = Traits::compare(_M_dataplus._M_p, other._M_dataplus._M_p, length);
        if (!result)
            result = ownSize - otherSize;
        return result;
    }
    const Char *c_str() const { return _M_dataplus._M_p; }
    Alloc get_allocator() const { return _M_dataplus; }

private:
    _Rep *_M_rep() const { return reinterpret_cast<_Rep *>(_M_dataplus._M_p) - 1; }

    _Alloc_hider _M_dataplus;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
// Retail calls the library's copy where it does not expand the function in line.
extern template void basic_string<char, char_traits<char>, allocator<char> >::_Rep::_M_dispose(const allocator<char> &);

template <class Char, class Traits, class Alloc>
inline bool operator<(const basic_string<Char, Traits, Alloc> &left, const basic_string<Char, Traits, Alloc> &right)
{
    return left.compare(right) < 0;
}

template <class T, class Alloc = allocator<T> > class vector {
public:
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *capacity;
};

class stringbuf {
public:
    string str() const;

private:
    int unknown_00[10];
};

template <class Char, class Traits> class basic_ostream {
public:
    basic_ostream &operator<<(int value);
    basic_ostream &operator<<(unsigned int value);

private:
    void *vtable;
};
typedef basic_ostream<char, char_traits<char> > ostream;

template <class Char, class Traits>
basic_ostream<Char, Traits> &__ostream_insert(basic_ostream<Char, Traits> &stream, const Char *text, ptrdiff_t size);

inline ostream &operator<<(ostream &stream, const char *text)
{
    __ostream_insert(stream, text, static_cast<ptrdiff_t>(char_traits<char>::length(text)));
    return stream;
}
inline ostream &operator<<(ostream &stream, const string &text)
{
    return __ostream_insert(stream, text.c_str(), static_cast<ptrdiff_t>(text.size()));
}

// Offsets follow the retail call sites; the stream has no names in retail.
class stringstream {
public:
    stringstream();
    ~stringstream();
    ostream &output() { return output_stream; }
    string str() const { return buffer.str(); }

private:
    int unknown_00[2];
    ostream output_stream;
    stringbuf buffer;
    int unknown_34[34];
};
}

namespace glitch {
class IDevice;
}

namespace glf {
namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

protected:
    // A node of the tree that groups the tweaks.
    struct Group {
        unsigned char unknown_00[28];
        Group *parent;
    };

    unsigned char unknown_04[56];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};
}
}

namespace glitch {
namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, std::string &value);
    void setRangeDesc(const char *name, const char *range, const char *description);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
}
}

void *CustomAlloc(unsigned int size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

// One of the performance profiles that the phone can use.
struct PhonePerf {
    unsigned char unknown_000[172];
    std::vector<const char *> devices; // name inferred
    unsigned char unknown_0b8[108];
};

extern std::vector<PhonePerf> gPerfProfiles;
extern PhonePerf *gPhonePerf;

// Debugger panel for the performance profile.
class PerfTweak : public glitch::debugger::CTweakable {
public:
    static PerfTweak *Create(glitch::IDevice *device);
    virtual ~PerfTweak() {}
    virtual void onSetValue(const std::string &name);
    void registerValues();

private:
    PerfTweak(glitch::IDevice *device) : CTweakable(device)
    {
        instanceName = "Perf";
        profile = 0;
        std::stringstream profiles;
        for (unsigned int i = 0; i < gPerfProfiles.size(); ++i) {
            std::string devices;
            for (unsigned int j = 0; j < gPerfProfiles[i].devices.size(); ++j) {
                devices += gPerfProfiles[i].devices[j];
                devices += "-";
            }
            profiles.output() << i << "=" << devices << ";";
            if (gPhonePerf == &gPerfProfiles[i])
                profile = i;
        }
        registerVariable("profile", profile);
        setRangeDesc("profile", profiles.str().c_str(), "");
        registerValues();
    }

    int profile; // name inferred
};

PerfTweak *PerfTweak::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/States/GS3DStuff.cpp", 4926, 1) PerfTweak(device);
}
