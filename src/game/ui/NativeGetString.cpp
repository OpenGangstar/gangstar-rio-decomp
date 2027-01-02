// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Text of a menu movie by pack name and string name.
// The string class follows the bodies of the library. The library defines the storage of the empty string in the template, and the
// comparisons with the empty string depend on this definition.
// Fitted parts: the placement new and "used" at textOrNull(), and the explicit instance of the string's constructor at the end, which
// stands for its other callers in the retail file. Without the instance 20 instructions of NativeGetString() have another place.

typedef __SIZE_TYPE__ size_t;

inline void *operator new(size_t, void *place) throw() { return place; }

extern "C" size_t strlen(const char *text);

template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

// Parts of the library that this function uses. _S_construct(), _M_mutate() and _M_dispose() are calls in retail, so they are only
// declared.
namespace __gnu_cxx {

template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}

    typename Container::reference operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

}

namespace std {

template <class C> struct char_traits {
    static size_t length(const C *text) { return strlen(text); }
};

template <class C, class Traits, class Allocator> class basic_string {
public:
    typedef C &reference;
    typedef __gnu_cxx::__normal_iterator<C *, basic_string> iterator;

private:
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };
    struct _Rep : _Rep_base {
        static size_t _S_empty_rep_storage[4];

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_leaked() { this->_M_refcount = -1; }
        void _M_dispose(const Allocator &allocator);
    };
    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}

        C *_M_p;
    };

public:
    basic_string(const C *text, const Allocator &allocator = Allocator());
    ~basic_string() { _M_rep()->_M_dispose(get_allocator()); }

    iterator begin()
    {
        _M_leak();
        return iterator(_M_data());
    }
    iterator end()
    {
        _M_leak();
        return iterator(_M_data() + this->size());
    }
    size_t size() const { return _M_rep()->_M_length; }
    const C *c_str() const { return _M_data(); }
    Allocator get_allocator() const { return _M_dataplus; }

private:
    C *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    void _M_leak()
    {
        if (!_M_rep()->_M_is_leaked())
            _M_leak_hard();
    }
    void _M_leak_hard()
    {
        if (_M_rep() == &_Rep::_S_empty_rep())
            return;
        if (_M_rep()->_M_is_shared())
            _M_mutate(0, 0, 0);
        _M_rep()->_M_set_leaked();
    }
    void _M_mutate(size_t position, size_t oldLength, size_t newLength);
    template <class Iterator> static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator);

    _Alloc_hider _M_dataplus;
};

template <class C, class Traits, class Allocator> size_t basic_string<C, Traits, Allocator>::_Rep::_S_empty_rep_storage[4];

template <class C, class Traits, class Allocator>
inline basic_string<C, Traits, Allocator>::basic_string(const C *text, const Allocator &allocator)
    : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + static_cast<size_t>(-1), allocator), allocator)
{
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

extern "C" int tolower(int character);

namespace std {

template <class InputIterator, class OutputIterator, class Function>
inline OutputIterator transform(InputIterator first, InputIterator last, OutputIterator result, Function function)
{
    for (; first != last; ++first, ++result)
        *result = function(*first);
    return result;
}

}

namespace gameswf {

class ASValue {
public:
    enum { STRING = 3, STRING_OBJECT = 4 }; // Names inferred.

    ASValue() : m_type(0), m_flags(0) {}
    ASValue(bool value) : m_type(1), m_flags(0) { m_bool = value; }
    ASValue(const char *value) : m_type(0), m_flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    double toNumber() const;
    const char *toCStr() const;
    bool isString() const { return m_type == STRING || m_type == STRING_OBJECT; }
    // The placement new is a stand-in for an expanded operator new of retail that is not known. It emits nothing, but it marks the pointer
    // for GCC's alias analysis, and without the mark 32 bytes are missing. No real code shows it. Other places give the same bytes, but
    // there the mark breaks functions that match. Here it leaves all eight tested functions with such a test unchanged.
    // "used" stands for other callers in retail's file. It puts the two blocks with strlen() in retail's order.
    __attribute__((used)) const char *textOrNull() const { return isString() ? new (const_cast<char *>(toCStr())) char : 0; } // Name inferred.

private:
    unsigned char m_type;
    unsigned char m_flags;
    union {
        bool m_bool;
        double *unknown_04;
    };
    int unknown_08;
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *env;
    int argumentCount;
    int firstArgument;

    ASValue &arg(int index) const { return env->m_stack[firstArgument - index]; }
};

}

class StringManager {
public:
    const char *getString(const char *pack, const char *name) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *m_stringManager;
};

void NativeGetString(const gameswf::FunctionCall &call)
{
    const StringManager *strings = Application::s_application->m_stringManager;
    String pack(call.arg(0).textOrNull());
    String name(call.arg(1).textOrNull());
    std::transform(pack.begin(), pack.end(), pack.begin(), tolower);
    std::transform(name.begin(), name.end(), name.begin(), tolower);
    *call.result = strings->getString(pack.c_str(), name.c_str());
}

// Stand-in for the shared copy of the constructor at 0x3f5048: with it GCC expands the constructor late.
template String::basic_string(const char *, const GameAllocator<char> &);
