// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char
#include <stddef.h>

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
int exchangeAndAdd(int *value, int change); // Unnamed in retail.

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

template <class T>
class allocator {
};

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

// The library's string, reduced to the members used here.
template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        static const size_t _S_max_size = ((size_t(-1) - sizeof(_Rep_base)) / sizeof(C) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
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
            void *const place = CustomAlloc(size);
            _Rep *const rep = static_cast<_Rep *>(place);
            rep->_M_capacity = capacity;
            rep->_M_set_sharable();
            return rep;
        }
        C *_M_refdata() throw() { return reinterpret_cast<C *>(this + 1); }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t length)
        {
            _M_set_sharable();
            this->_M_length = length;
            Traits::assign(_M_refdata()[length], C());
        }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->_M_refcount, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}
        C *_M_p;
    };

public:
    static const size_t npos = size_t(-1);

    basic_string(const C *text, const Allocator &allocator = Allocator())
        : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator), allocator) {}
    basic_string(const basic_string &other, size_t position, size_t count)
        : _M_dataplus(_S_construct(other._M_data() + position, other._M_data() + position + other._M_limit(position, count),
                                   Allocator()),
                      Allocator()) {}
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    size_t size() const { return _M_rep()->_M_length; }
    Allocator get_allocator() const { return _M_dataplus; }
    size_t find(const C *text, size_t position = 0) const { return find(text, position, Traits::length(text)); }
    size_t find(const C *text, size_t position, size_t count) const
    {
        const size_t size = this->size();
        const C *const data = _M_data();
        if (count <= size)
            for (; position <= size - count; ++position)
                if (Traits::eq(data[position], text[0])
                    && Traits::compare(data + position + 1, text + 1, count - 1) == 0)
                    return position;
        return npos;
    }
    basic_string substr(size_t position, size_t count) const { return basic_string(*this, position, count); }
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
    static C *_S_construct(const C *first, const C *last, const Allocator &allocator)
    {
        if (first == last)
            return _Rep::_S_empty_rep()._M_refdata();
        if (first == 0)
            if (last != 0) // Written like this, GCC keeps the test as retail does.
                __throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t count = last - first;
        _Rep *const rep = _Rep::_S_create(count, size_t(0), allocator);
        _M_copy(rep->_M_refdata(), first, count);
        rep->_M_set_length_and_sharable(count);
        return rep->_M_refdata();
    }
    static void _M_copy(C *destination, const C *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*destination, *source);
        else
            Traits::copy(destination, source, count);
    }
    size_t _M_limit(size_t position, size_t count) const
    {
        const bool isInside = count < size() - position;
        return isInside ? count : size() - position;
    }
    C *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    _Alloc_hider _M_dataplus;
};

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &first, const basic_string<C, Traits, Allocator> &second)
{
    return first.compare(second) == 0;
}

} // namespace std

template <class T>
class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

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

// Not matching: 1768 bytes, retail 1784. The code has retail's blocks, but GCC keeps the constant zero and the list's
// address in registers across the inner loop, where retail loads them again.
// Tried: 17 sets of flags (with early inlining the frame has the 44 bytes of retail, but the code has 1772), and four
// forms of the string terminator and the inner loop.
//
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
