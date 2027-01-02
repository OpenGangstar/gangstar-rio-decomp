// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0
// Retail reached GCC's inlining limit in this unit: the strings are released in line in the loop
// and by a call elsewhere. The parameter is fitted and stands in for the size of the retail source file.
#include <stddef.h>

inline void *operator new(size_t, void *place) throw() { return place; }

namespace __gnu_cxx {

int __exchange_and_add(volatile int *value, int amount);

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}

private:
    Pointer current;
};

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

template <class T>
struct char_traits {
    static size_t length(const T *text) { return __builtin_strlen(text); }
};

template <class T, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : text(_Rep::_S_empty_rep().data()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    // Retail expands the destructor everywhere, but _M_dispose only in the loop of clear().
    // Stand-in for the inlining budget of the original file: without always_inline getMacAddressList has 404 bytes in place of
    // 412.
    __attribute__((always_inline)) ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const T *text) { return assign(text); }
    basic_string &assign(const basic_string &other);
    basic_string &assign(const T *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const T *text, size_t length);
    basic_string &append(const T *text);

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *data() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw();
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(text) - 1; }

    T *text;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;
// Stand-in for the same declaration in the library's header: without it getMacAddressList does not match.
extern template class basic_string<char, char_traits<char>, allocator<char> >;

template <class First, class Second>
struct pair {
    pair(const First &first, const Second &second) : first(first), second(second) {}

    First first;
    Second second;
};

template <class T>
inline void _Destroy(T *object)
{
    object->~T();
}

template <class T>
inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        std::_Destroy(first);
}

template <class T, class Allocator = allocator<T> >
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator end() { return iterator(finish); }
    void clear()
    {
        T *const position = start;
        _Destroy(position, finish);
        finish = position;
    }
    void push_back(const T &value)
    {
        if (finish != endOfStorage) {
            ::new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    void _M_insert_aux(iterator position, const T &value);

    T *start;
    T *finish;
    T *endOfStorage;
};

}

inline void addEntry(std::vector<std::pair<std::string, std::string> > &list, const std::string &name,
                     const std::string &address)
{
    list.push_back(std::pair<std::string, std::string>(name, address));
}

// The Android build does not read the real address and always returns one placeholder.
void getMacAddressList(std::vector<std::pair<std::string, std::string> > &list)
{
    list.clear();
    std::string interfaceName("en0");
    std::string address("00:00");
    addEntry(list, interfaceName, address);
}
