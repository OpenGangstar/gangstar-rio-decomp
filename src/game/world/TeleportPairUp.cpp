// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include <stddef.h>

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
int exchangeAndAdd(int *value, int change); // Unnamed in retail.

inline void *operator new(size_t, void *place) throw() { return place; }

// Declares no destructor and no copy constructor: with either, GCC keeps a label behind the allocation of a string and
// does not copy that block for an empty source, as retail does.
template <class T>
class GameAllocator {
public:
    template <class U>
    struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() {}
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));
void __throw_out_of_range(const char *message) __attribute__((noreturn));

template <class T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

struct __false_type {};
struct forward_iterator_tag {};

template <class Iterator>
inline ptrdiff_t __distance(Iterator first, Iterator last, forward_iterator_tag)
{
    return last - first;
}

template <class Iterator>
inline ptrdiff_t distance(Iterator first, Iterator last)
{
    return std::__distance(first, last, forward_iterator_tag());
}

template <class T>
inline bool isNull(T *pointer)
{
    return pointer == 0;
}

template <class T>
struct char_traits {
    static void assign(T &destination, const T &source) { destination = source; }
    static bool eq(const T &first, const T &second) { return first == second; }
    static int compare(const T *first, const T *second, size_t count) { return __builtin_memcmp(first, second, count); }
    static size_t length(const T *text) { return __builtin_strlen(text); }
    static T *copy(T *destination, const T *source, size_t count)
    {
        return static_cast<T *>(__builtin_memcpy(destination, source, count));
    }
};

// The library's string, reduced to the members used here. As in the library, the larger members are defined outside the
// class: GCC then expands them later than the small ones.
template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        typedef typename Allocator::template rebind<char>::other _Raw_bytes_alloc;

        static const size_t _S_max_size = ((size_t(-1) - sizeof(_Rep_base)) / sizeof(C) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator);
        C *_M_refdata() throw() { return reinterpret_cast<C *>(this + 1); }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            Traits::assign(this->_M_refdata()[length], C());
        }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw();
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}
        C *_M_p;
    };

public:
    static const size_t npos = size_t(-1);

    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other, size_t position, size_t count);
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    size_t size() const { return _M_rep()->_M_length; }
    Allocator get_allocator() const { return _M_dataplus; }
    size_t find(const C *text, size_t position = 0) const { return this->find(text, position, Traits::length(text)); }
    size_t find(const C *text, size_t position, size_t count) const;
    basic_string substr(size_t position, size_t count) const
    {
        return basic_string(*this, _M_check(position, "basic_string::substr"), count);
    }
    int compare(const basic_string &other) const
    {
        const size_t size = this->size();
        const size_t otherSize = other.size();
        const size_t length = std::min(size, otherSize);
        int result = Traits::compare(_M_data(), other._M_data(), length);
        if (!result)
            result = int(size - otherSize);
        return result;
    }

private:
    template <class Iterator>
    static C *_S_construct_aux(Iterator first, Iterator last, const Allocator &allocator, __false_type)
    {
        return _S_construct(first, last, allocator, forward_iterator_tag());
    }
    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator)
    {
        return _S_construct_aux(first, last, allocator, __false_type());
    }
    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator, forward_iterator_tag);
    static void _S_copy_chars(C *destination, const C *first, const C *last) { _M_copy(destination, first, last - first); }
    static void _M_copy(C *destination, const C *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*destination, *source);
        else
            Traits::copy(destination, source, count);
    }
    size_t _M_check(size_t position, const char *message) const
    {
        if (position > this->size())
            __throw_out_of_range(message);
        return position;
    }
    size_t _M_limit(size_t position, size_t count) const
    {
        const bool isInside = count < this->size() - position;
        return isInside ? count : this->size() - position;
    }
    C *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    _Alloc_hider _M_dataplus;
};

template <class C, class Traits, class Allocator>
typename basic_string<C, Traits, Allocator>::_Rep *basic_string<C, Traits, Allocator>::_Rep::_S_create(
    size_t capacity, size_t oldCapacity, const Allocator &allocator)
{
    if (capacity > _S_max_size)
        __throw_length_error("basic_string::_S_create");
    const size_t pageSize = 4096;
    const size_t headerSize = 4 * sizeof(void *);
    if (capacity > oldCapacity && capacity < 2 * oldCapacity)
        capacity = 2 * oldCapacity;
    size_t size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
    const size_t adjusted = size + headerSize;
    if (adjusted > pageSize && capacity > oldCapacity) {
        const size_t extra = pageSize - adjusted % pageSize;
        capacity += extra / sizeof(C);
        if (capacity > _S_max_size)
            capacity = _S_max_size;
        size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
    }
    void *place = _Raw_bytes_alloc(allocator).allocate(size);
    _Rep *rep = new (place) _Rep;
    rep->_M_capacity = capacity;
    rep->_M_set_sharable();
    return rep;
}

template <class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::_Rep::_M_destroy(const Allocator &allocator) throw()
{
    const size_t size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(C);
    _Raw_bytes_alloc(allocator).deallocate(reinterpret_cast<char *>(this), size);
}

template <class C, class Traits, class Allocator>
template <class Iterator>
C *basic_string<C, Traits, Allocator>::_S_construct(Iterator first, Iterator last, const Allocator &allocator,
                                                    forward_iterator_tag)
{
    if (first == last && allocator == Allocator())
        return _Rep::_S_empty_rep()._M_refdata();
    if (__builtin_expect(isNull(first) && first != last, 0)) // The hint is the library's.
        __throw_logic_error("basic_string::_S_construct NULL not valid");
    const size_t count = static_cast<size_t>(std::distance(first, last));
    _Rep *rep = _Rep::_S_create(count, size_t(0), allocator);
    _S_copy_chars(rep->_M_refdata(), first, last);
    rep->_M_set_length_and_sharable(count);
    return rep->_M_refdata();
}

template <class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator>::basic_string(const C *text, const Allocator &allocator)
    : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator), allocator)
{
}

template <class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator>::basic_string(const basic_string &other, size_t position, size_t count)
    : _M_dataplus(_S_construct(other._M_data() + other._M_check(position, "basic_string::basic_string"),
                               other._M_data() + other._M_limit(position, count) + position, Allocator()),
                  Allocator())
{
}

template <class C, class Traits, class Allocator>
size_t basic_string<C, Traits, Allocator>::find(const C *text, size_t position, size_t count) const
{
    const size_t size = this->size();
    const C *data = _M_data();
    if (count == 0)
        return position <= size ? position : npos;
    if (count <= size) {
        for (; position <= size - count; ++position)
            if (Traits::eq(data[position], text[0]) && Traits::compare(data + position + 1, text + 1, count - 1) == 0)
                return position;
    }
    return npos;
}

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &first, const basic_string<C, Traits, Allocator> &second)
{
    return first.compare(second) == 0;
}

} // namespace std

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// Explicit instances make GCC expand these two late, which gives retail's order of blocks and operands.
template void GameString::_M_copy(char *, const char *, size_t);
template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);

class Teleport;

template <class T>
class PointerIterator {
public:
    explicit PointerIterator(T *const &position) : position(position) {}
    T &operator*() const { return *position; }
    PointerIterator &operator++()
    {
        ++position;
        return *this;
    }
    T *const &base() const { return position; }

private:
    T *position;
};

template <class T>
inline bool operator!=(const PointerIterator<T> &first, const PointerIterator<T> &second)
{
    return first.base() != second.base();
}

struct TeleportList {
    typedef PointerIterator<Teleport *> iterator;

    iterator begin() const { return iterator(first); }
    iterator end() const { return iterator(last); }

    Teleport **first;
    Teleport **last;
    Teleport **limit;
};

// The full class is in Teleport.cpp.
class Teleport {
public:
    static void PairUpTeleports();

    static TeleportList s_teleports;

private:
    unsigned char unknown_00[0x30];
    const char *name;
    unsigned char unknown_34[0x70];
    Teleport *partner;
};

// Connects every "...Enter..." teleport with the "...Exit..." one whose name begins alike.
void Teleport::PairUpTeleports()
{
    for (TeleportList::iterator it = s_teleports.begin(); it != s_teleports.end(); ++it) {
        const GameString name((*it)->name);
        const size_t enter = name.find("Enter");
        for (TeleportList::iterator other = s_teleports.begin();
             other != s_teleports.end(); ++other) {
            const GameString otherName((*other)->name);
            const size_t exit = otherName.find("Exit");
            if (enter != GameString::npos && exit != GameString::npos) {
                const GameString place = name.substr(0, enter);
                const GameString otherPlace = otherName.substr(0, exit);
                if (place == otherPlace) {
                    (*it)->partner = *other;
                    (*other)->partner = *it;
                }
            }
        }
    }
}
