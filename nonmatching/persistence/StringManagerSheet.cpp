// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partly adapted from gangstar-mv-decomp src/game/persistence/StringManager.cpp; the
// layout and most bodies follow the Rio bytes.
// StringManager::Sheet::operator= at 0x54d7e8: 9 of 303 words differ, the first at +0x164.
// They are the operand order of one loop comparison, the choice of r9 and fp in the copy
// limited by size(), and the stack slots of the temporaries in the last loop.
// With the containers of src/game/persistence/StringManagerLibrary.h, explicit instantiations of
// vector::size, _M_dispose, _M_clone and _M_copy, and --param large-unit-insns=464, only the six stack
// slots of the allocator temporaries differ. In retail the temporaries of the name's copy constructor
// come after those of the text, so GCC expanded the name's constructor later than the text's.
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

template <typename T>
class GameAllocator {
public:
    typedef unsigned int size_type;

    T *allocate(size_type count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_type) { CustomFree(memory, 0); }
    void construct(T *at, const T &value) { ::new (static_cast<void *>(at)) T(value); }
    void constructInline(T *at, const T &value) { ::new (static_cast<void *>(at)) T(value, typename T::InlineCopy()); }
    void destroy(T *at) { at->~T(); }
};

extern "C" void *memcpy(void *destination, const void *source, unsigned int size);
void operator delete(void *) throw();
// Unnamed in the retail symbol table: atomic operations of the C++ library. The
// first returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);
extern void atomicAdd(volatile int *value, int amount);

// The parts of the libstdc++ vector that this file uses, in the shape of GCC 4.4's headers.
// Functions that are only declared stay out of line in the game.
namespace __gnu_cxx {

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() - b.base();
}

template <typename Left, typename Right, typename Container>
inline bool operator!=(const __normal_iterator<Left, Container> &a, const __normal_iterator<Right, Container> &b)
{
    return a.base() != b.base();
}

}

namespace std {

struct random_access_iterator_tag;

template <typename T>
struct __niter_base {
    static T get(T it) { return it; }
};

template <typename Iterator, typename Container>
struct __niter_base<__gnu_cxx::__normal_iterator<Iterator, Container> > {
    static Iterator get(__gnu_cxx::__normal_iterator<Iterator, Container> it) { return it.base(); }
};

template <typename T>
inline T *copy_pointers(const T *first, const T *last, T *result)
{
    for (int count = last - first; count > 0; --count) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}

template <typename From, typename To>
inline To copy(From first, From last, To result)
{
    return To(copy_pointers(__niter_base<From>::get(first), __niter_base<From>::get(last),
                            __niter_base<To>::get(result)));
}

template <typename From, typename To>
To copy_backward(From first, From last, To result);

template <typename Iterator, typename T>
inline void fill(Iterator first, Iterator last, const T &value)
{
    const T copied = value;
    for (; first != last; ++first)
        *first = copied;
}

template <typename Iterator, typename Alloc>
inline void _Destroy(Iterator first, Iterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <typename From, typename To, typename T>
inline To __uninitialized_copy_a(From first, From last, To result, GameAllocator<T> &allocator)
{
    To current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <typename From, typename To, typename T>
inline To __uninitialized_copy_inline(From first, From last, To result, GameAllocator<T> &allocator)
{
    To current = result;
    for (; first != last; ++first, ++current)
        allocator.constructInline(&*current, *first);
    return current;
}

template <typename From, typename To, typename Alloc>
inline To __uninitialized_move_a(From first, From last, To result, Alloc &allocator)
{
    return __uninitialized_copy_a(first, last, result, allocator);
}

template <typename Iterator, typename T, typename U>
inline void __uninitialized_fill_n_a(Iterator first, unsigned int count, const T &value, GameAllocator<U> &allocator)
{
    Iterator current = first;
    for (; count > 0; --count, ++current)
        allocator.construct(&*current, value);
}

template <typename T, typename Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    _Vector_base(unsigned int count)
    {
        _M_impl._M_start = _M_allocate(count);
        _M_impl._M_finish = _M_impl._M_start;
        _M_impl._M_end_of_storage = _M_impl._M_start + count;
    }
    ~_Vector_base() { _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start); }

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&_M_impl); }
    T *_M_allocate(unsigned int count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, unsigned int count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;
    using _Base::_M_allocate;
    using _Base::_M_impl;
    using _Base::_M_get_Tp_allocator;

public:
    typedef unsigned int size_type;
    typedef T *pointer;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector(const vector &other) : _Base(other.sizeInline())
    {
        _M_impl._M_finish = std::__uninitialized_copy_inline(other.begin(), other.end(), _M_impl._M_start, _M_get_Tp_allocator());
    }
    ~vector() { std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator()); }

    vector &operator=(const vector &other)
    {
        if (&other != this) {
            const size_type length = other.sizeInline();
            if (length > capacity()) {
                pointer copied = _M_allocate_and_copy(length, other.begin(), other.end());
                std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
                _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
                _M_impl._M_start = copied;
                _M_impl._M_end_of_storage = _M_impl._M_start + length;
            } else if (size() >= length) {
                std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), _M_get_Tp_allocator());
            } else {
                std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), _M_impl._M_start);
                std::__uninitialized_move_a(other._M_impl._M_start + size(), other._M_impl._M_finish,
                                            _M_impl._M_finish, _M_get_Tp_allocator());
            }
            _M_impl._M_finish = _M_impl._M_start + length;
        }
        return *this;
    }

    template <typename Iterator>
    pointer _M_allocate_and_copy(size_type count, Iterator first, Iterator last)
    {
        pointer result = _M_allocate(count);
        std::__uninitialized_copy_inline(first, last, result, _M_get_Tp_allocator());
        return result;
    }

    iterator begin() { return iterator(_M_impl._M_start); }
    const_iterator begin() const { return const_iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    const_iterator end() const { return const_iterator(_M_impl._M_finish); }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }
    T &back() { return *(_M_impl._M_finish - 1); }
    size_type size() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    size_type sizeInline() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    size_type capacity() const { return size_type(_M_impl._M_end_of_storage - _M_impl._M_start); }
};

}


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
    ~basic_string() { rep()->disposeInline(Allocator()); }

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

        void disposeInline(const Allocator &allocator)
        {
            if (__builtin_expect(&_S_empty_rep() != this, false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    Allocator(allocator).deallocate(reinterpret_cast<C *>(this), 0);
            }
        }

        C *share()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&references, 1);
            return characters();
        }

        C *_M_clone(const Allocator &allocator, unsigned int extra = 0)
        {
            _Rep *copy = _S_create(length + extra, capacity, allocator);
            if (length) {
                const _Rep *const source = this;
                if (source)
                    _M_copy(copy->characters(), characters(), length);
            }
            copy->setLength(length);
            return copy->characters();
        }

        void _M_dispose(const Allocator &allocator);
    };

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
void basic_string<C, Traits, Allocator>::_Rep::_M_dispose(const Allocator &allocator)
{
    disposeInline(allocator);
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::basic_string<char, ci_traits<char>, std::allocator<char> > CaseInsensitiveString;

// Retail calls these functions here.
namespace std {
template <> void GameString::_Rep::_M_dispose(const GameAllocator<char> &allocator);
template <> char *GameString::_Rep::_M_clone(const GameAllocator<char> &allocator, unsigned int extra);
template <> void CaseInsensitiveString::_M_copy(char *destination, const char *source, unsigned int count);
}

class StringManager {
public:
    struct String {
        struct InlineCopy {};
        __attribute__((used)) String(const String &other) : name(other.name), text(other.text) {}
        String(const String &other, InlineCopy)
            : name(other.name, GameString::InlineCopy()), text(other.text, CaseInsensitiveString::InlineCopy())
        {
        }
        __attribute__((used, noinline)) String &operator=(const String &other)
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
        __attribute__((used)) Sheet(const Sheet &other)
            : isLoaded(other.isLoaded), name(other.name), strings(other.strings)
        {
        }
        __attribute__((used)) ~Sheet() {}
        __attribute__((used)) Sheet &operator=(const Sheet &other)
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

namespace std {
// Retail calls this function in the assignment.
template <> unsigned int vector<StringManager::String, GameAllocator<StringManager::String> >::size() const;
}

// Not a function of the game: a second use of sizeInline changes how GCC orders operator=.
unsigned int probeSize(const std::vector<StringManager::String, GameAllocator<StringManager::String> > &strings) { return strings.sizeInline(); }
