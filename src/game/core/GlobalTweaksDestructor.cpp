// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GlobalTweaks::~GlobalTweaks. Retail releases two of the five strings in line and calls
// _M_dispose for the other three; the class InlineString stands for that difference.

// Unnamed in the retail symbol table: returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);

void operator delete(void *memory);

namespace std {
template <class T> class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <class T> struct char_traits;

// The parts of the libstdc++ copy-on-write string that the destructor uses.
template <class C, class Traits, class Allocator> class basic_string {
public:
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator);
        void disposeInline(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
            }
        }

        unsigned int length;
        unsigned int capacity;
        int references;
    };

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

class InlineString {
public:
    ~InlineString() { (&reinterpret_cast<std::string::_Rep *>(data)[-1])->disposeInline(std::allocator<char>()); }

private:
    char *data;
};

namespace glf {
namespace debugger {
// Partial storage.
class Tweakable {
public:
    virtual ~Tweakable();

private:
    char unknown_04[0x54];
};
}
}

namespace glitch {
namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    virtual ~CTweakable() {}
};
}
}

class GlobalTweaks : public glitch::debugger::CTweakable {
public:
    __attribute__((used, noinline)) virtual ~GlobalTweaks() {}

private:
    int factionA;
    int factionB;
    InlineString actorName;
    InlineString unknown_64;
    std::string unknown_68;
    std::string unknown_6c;
    std::string unknown_70;
};
