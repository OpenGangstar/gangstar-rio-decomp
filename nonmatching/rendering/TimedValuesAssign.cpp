// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 872 bytes as in retail, 10 words differ in the two paths of vector::operator= that keep the storage.
// Retail counts the copy loop in r1 and uses the length in sl for the new end; here GCC exchanges the registers and
// loads the start of the array earlier. With one shared assignment of the end, as in libstdc++, these paths agree, but
// GCC merges the store of the end (864 bytes). Tried: explicit instances of the library functions, the implicit
// assignment, the complete helper chain of std::copy, inlining limits, and turning off single optimization passes.
// The store of the end is copied into each path when GCC expects a new array less often, as with pointers instead of
// iterators as arguments of _M_allocate_and_copy, but then GCC copies more than retail does (888 bytes).
#define TIMED_VALUES_COPY
#ifndef GAME_RENDERING_TIMEDVALUES_H
#define GAME_RENDERING_TIMEDVALUES_H

// The library part agrees with LightZoneInfoLibrary.h, whose TimedValues has no types for the colours.

typedef __SIZE_TYPE__ size_t;

extern "C" void *memcpy(void *destination, const void *source, size_t size);

void CustomFree(void *memory, int type);
void *CustomAlloc(size_t size);
void *operator new(size_t size);
void operator delete(void *memory) throw();
inline void *operator new(size_t, void *place) throw() { return place; }

int exchangeAndAdd(int *value, int change); // both unnamed in retail
void atomicAdd(int *value, int change);

// The parts of libstdc++ 4.4 that the light zones instantiate. The helper
// calls follow the library, because they decide GCC's inlining and numbering.
namespace std {

void __throw_bad_alloc() __attribute__((noreturn));
void __throw_length_error(const char *message) __attribute__((noreturn));

template<class T> class allocator {
public:
    template<class U> struct rebind {
        typedef allocator<U> other;
    };

    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}

    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count, const void * = 0)
    {
        if (__builtin_expect(count > this->max_size(), false))
            __throw_bad_alloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

template<class T> inline const T &min(const T &first, const T &second)
{
    if (second < first)
        return second;
    return first;
}

template<class T> struct char_traits {
    static void assign(T &destination, const T &source) { destination = source; }
    static T *copy(T *destination, const T *source, size_t count)
    {
        return static_cast<T *>(__builtin_memcpy(destination, source, count));
    }
    static int compare(const T *first, const T *second, size_t count) { return __builtin_memcmp(first, second, count); }
    static size_t length(const T *text) { return __builtin_strlen(text); }
};

template<class C, class Traits, class Allocator> class basic_string {
public:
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

        C *_M_refdata() throw() { return reinterpret_cast<C *>(this + 1); }
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        C *_M_grab(const Allocator &first, const Allocator &)
#ifdef LIGHT_ZONE_CALLS_GRAB
        ;
#else
        {
            return !_M_is_leaked() ? _M_refcopy() : _M_clone(first);
        }
#endif
        C *_M_clone(const Allocator &allocator, size_t extra = 0)
#ifdef LIGHT_ZONE_STRING_BODIES
        {
            const size_t requested = this->_M_length + extra;
            _Rep *copy = _Rep::_S_create(requested, this->_M_capacity, allocator);
            if (this->_M_length)
                _M_copy(copy->_M_refdata(), _M_refdata(), this->_M_length);
            copy->_M_set_length_and_sharable(this->_M_length);
            return copy->_M_refdata();
        }
#else
        ;
#endif
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            this->_M_refdata()[length] = C();
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator)
#ifdef LIGHT_ZONE_STRING_BODIES
        {
            if (capacity > _S_max_size)
                __throw_length_error("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeader = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            const size_t adjusted = size + mallocHeader;
            if (adjusted > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjusted % pageSize;
                capacity += extra / sizeof(C);
                if (capacity > _S_max_size)
                    capacity = _S_max_size;
                size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            }
            void *place = typename Allocator::template rebind<char>::other(allocator).allocate(size);
            _Rep *result = ::new (place) _Rep;
            result->_M_capacity = capacity;
            result->_M_set_sharable();
            return result;
        }
#else
        ;
#endif
        C *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&this->_M_refcount, 1);
            return _M_refdata();
        }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(C);
            typename Allocator::template rebind<char>::other(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}
        C *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Allocator()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other)
        : _M_dataplus(other._M_rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator()), other.get_allocator()) {}
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    basic_string &operator=(const C *text) { return this->assign(text); }
    basic_string &operator=(const basic_string &other) { return this->assign(other); }
    basic_string &assign(const C *text);
    basic_string &assign(const basic_string &other);

    basic_string &operator+=(const basic_string &other) { return this->append(other); }
    basic_string &operator+=(const C *text) { return this->append(text); }
    basic_string &append(const basic_string &other)
#ifdef LIGHT_ZONE_STRING_BODIES
    {
        const size_t size = other.size();
        if (size) {
            const size_t length = size + this->size();
            if (length > this->capacity() || _M_rep()->_M_is_shared())
                this->reserve(length);
            _M_copy(_M_data() + this->size(), other._M_data(), size);
            _M_rep()->_M_set_length_and_sharable(length);
        }
        return *this;
    }
#else
    ;
#endif
    basic_string &append(const C *text) { return this->append(text, Traits::length(text)); }
    basic_string &append(const C *text, size_t count)
    {
        if (count) {
            _M_check_length(size_t(0), count, "basic_string::append");
            const size_t length = count + this->size();
            if (length > this->capacity() || _M_rep()->_M_is_shared()) {
                if (_M_disjunct(text)) {
                    this->reserve(length);
                } else {
                    const size_t offset = text - _M_data();
                    this->reserve(length);
                    text = _M_data() + offset;
                }
            }
            _M_copy(_M_data() + this->size(), text, count);
            _M_rep()->_M_set_length_and_sharable(length);
        }
        return *this;
    }
    size_t max_size() const { return _Rep::_S_max_size; }
    void reserve(size_t capacity);

    size_t size() const { return _M_rep()->_M_length; }
    size_t capacity() const { return _M_rep()->_M_capacity; }
    bool empty() const { return this->size() == 0; }
    const C *c_str() const { return _M_data(); }
    const C *data() const { return _M_data(); }
    Allocator get_allocator() const { return _M_dataplus; }

    int compare(const basic_string &other) const
    {
        const size_t size = this->size();
        const size_t otherSize = other.size();
        const size_t length = std::min(size, otherSize);
        int result = Traits::compare(_M_data(), other.data(), length);
        if (!result)
            result = _S_compare(size, otherSize);
        return result;
    }

    int compare(const C *text) const
    {
        const size_t size = this->size();
        const size_t otherSize = Traits::length(text);
        const size_t length = std::min(size, otherSize);
        int result = Traits::compare(_M_data(), text, length);
        if (!result)
            result = _S_compare(size, otherSize);
        return result;
    }

public:
    void _M_check_length(size_t removed, size_t added, const char *message) const
    {
        if (this->max_size() - (this->size() - removed) < added)
            __throw_length_error(message);
    }
    bool _M_disjunct(const C *text) const { return text < _M_data() || _M_data() + this->size() < text; }
    static C *_S_construct(const C *first, const C *last, const Allocator &allocator);
    static void _M_copy(C *destination, const C *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*destination, *source);
        else
            memcpy(destination, source, count);
    }
    static int _S_compare(size_t size, size_t otherSize)
    {
        const int difference = int(size - otherSize);
        return difference;
    }
    C *_M_data() const { return _M_dataplus._M_p; }
    C *_M_data(C *text) { return (_M_dataplus._M_p = text); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    mutable _Alloc_hider _M_dataplus;
};

template<class C, class Traits, class Allocator>
inline basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::assign(const basic_string &other)
{
    if (_M_rep() != other._M_rep()) {
        const Allocator allocator = this->get_allocator();
        C *copy = other._M_rep()->_M_grab(allocator, other.get_allocator());
        _M_rep()->_M_dispose(allocator);
        _M_data(copy);
    }
    return *this;
}

template<class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &first,
                       const basic_string<C, Traits, Allocator> &second)
{
    return first.compare(second) == 0;
}

template<class C, class Traits, class Allocator>
inline bool operator!=(const basic_string<C, Traits, Allocator> &first, const C *second)
{
    return first.compare(second) != 0;
}

template<class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &first, const C *second)
{
    return first.compare(second) == 0;
}

typedef basic_string<char, char_traits<char>, allocator<char> > string;

}

namespace __gnu_cxx {

template<class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : _M_current(pointer) {}
    __normal_iterator operator+(const int &offset) const { return __normal_iterator(_M_current + offset); }
    __normal_iterator operator-(const int &offset) const { return __normal_iterator(_M_current - offset); }
    __typeof__(*Pointer()) &operator*() const { return *_M_current; }
    __normal_iterator &operator++()
    {
        ++_M_current;
        return *this;
    }
    const Pointer &base() const { return _M_current; }

private:
    Pointer _M_current;
};

template<class Pointer, class Container>
inline int operator-(const __normal_iterator<Pointer, Container> &first, const __normal_iterator<Pointer, Container> &second)
{
    return first.base() - second.base();
}

template<class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &first, const __normal_iterator<Pointer, Container> &second)
{
    return first.base() != second.base();
}

}

namespace std {

template<class T> inline T *__addressof(T &object) { return &object; }

template<class T, class Container> inline T *__niter_base(__gnu_cxx::__normal_iterator<T *, Container> iterator)
{
    return iterator.base();
}
template<class T> inline T *__niter_base(T *iterator) { return iterator; }

template<class From, class To> inline To *__copy_m(From *first, From *last, To *result)
{
    for (int count = last - first; count > 0; --count) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}

template<class Input, class Output> inline Output copy(Input first, Input last, Output result)
{
    return Output(std::__copy_m(std::__niter_base(first), std::__niter_base(last), std::__niter_base(result)));
}

template<class T> inline T *copy_backward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template<class T> inline void _Destroy(T *object) { object->~T(); }

template<bool> struct _Destroy_aux {
    template<class Iterator> static void __destroy(Iterator, Iterator) {}
};
template<class Iterator> inline void _Destroy(Iterator first, Iterator last)
{
    std::_Destroy_aux<true>::__destroy(first, last);
}
template<class Iterator, class T> inline void _Destroy(Iterator first, Iterator last, allocator<T> &)
{
    std::_Destroy(first, last);
}

template<class Iterator> struct iterator_value;
template<class T> struct iterator_value<T *> {
    typedef T type;
};

template<class Input, class Output, class Allocator>
inline Output __uninitialized_copy_a(Input first, Input last, Output result, Allocator &)
{
    Output current = result;
    for (; first != last; ++first, ++current)
        ::new (static_cast<void *>(&*current)) typename iterator_value<Output>::type(*first);
    return current;
}

template<class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : public Allocator {
        _Vector_impl() : Allocator(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
        _Vector_impl(const Allocator &allocator) : Allocator(allocator), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    _Vector_base() : _M_impl() {}
    _Vector_base(size_t count, const Allocator &allocator) : _M_impl(allocator)
    {
        this->_M_impl._M_start = this->_M_allocate(count);
        this->_M_impl._M_finish = this->_M_impl._M_start;
        this->_M_impl._M_end_of_storage = this->_M_impl._M_start + count;
    }
    ~_Vector_base()
    {
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
    }

    Allocator &_M_get_Tp_allocator() { return *static_cast<Allocator *>(&this->_M_impl); }
    const Allocator &_M_get_Tp_allocator() const { return *static_cast<const Allocator *>(&this->_M_impl); }
    T *_M_allocate(size_t count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template<class Input, class Output, class Allocator>
Output __uninitialized_move_a(Input first, Input last, Output result, Allocator &allocator);

template<class T, class Allocator = allocator<T> > class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> _Base;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() : _Base() {}
    vector(const vector &other) : _Base(other.size(), other._M_get_Tp_allocator())
    {
        this->_M_impl._M_finish = std::__uninitialized_copy_a(other.begin(), other.end(), this->_M_impl._M_start,
                                                              this->_M_get_Tp_allocator());
    }
    ~vector() { std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator()); }
    vector &operator=(const vector &other);

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    const_iterator begin() const { return const_iterator(this->_M_impl._M_start); }
    const_iterator end() const { return const_iterator(this->_M_impl._M_finish); }
    size_t capacity() const { return size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_start); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    const T &operator[](size_t index) const { return *(this->_M_impl._M_start + index); }

    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    void resize(size_t count, T value = T());
    void insert(iterator position, size_t count, const T &value) { _M_fill_insert(position, count, value); }

private:
    void _M_fill_insert(iterator position, size_t count, const T &value);
    void _M_insert_aux(iterator position, const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
            ++this->_M_impl._M_finish;
            T copy = value;
            std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
            *position = copy;
        } else {
            const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
            const size_t before = position - begin();
            T *newStart(this->_M_allocate(length));
            T *newFinish(newStart);
            this->_M_impl.construct(newStart + before, value);
            newFinish = 0;
            newFinish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), newStart, this->_M_get_Tp_allocator());
            ++newFinish;
            newFinish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, newFinish, this->_M_get_Tp_allocator());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = newStart;
            this->_M_impl._M_finish = newFinish;
            this->_M_impl._M_end_of_storage = newStart + length;
        }
    }
    size_t _M_check_len(size_t count, const char *message) const;
    template<class Input> T *_M_allocate_and_copy(size_t count, Input first, Input last)
    {
        T *result = this->_M_allocate(count);
        std::__uninitialized_copy_a(first, last, result, this->_M_get_Tp_allocator());
        return result;
    }
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_impl._M_finish = position;
    }
};

template<class T, class Allocator>
vector<T, Allocator> &vector<T, Allocator>::operator=(const vector &other)
{
    if (&other != this) {
        const size_t length = other.size();
        if (length > capacity()) {
            T *storage = _M_allocate_and_copy(length, other.begin(), other.end());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = storage;
            this->_M_impl._M_finish = this->_M_impl._M_start + length;
            this->_M_impl._M_end_of_storage = this->_M_impl._M_start + length;
        } else if (size() >= length) {
            std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), this->_M_get_Tp_allocator());
            this->_M_impl._M_finish = this->_M_impl._M_start + length;
        } else {
            std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), this->_M_impl._M_start);
            std::__uninitialized_copy_a(other._M_impl._M_start + size(), other._M_impl._M_finish, this->_M_impl._M_finish,
                                        this->_M_get_Tp_allocator());
            this->_M_impl._M_finish = this->_M_impl._M_start + length;
        }
    }
    return *this;
}

}

template<class T> class GameAllocator : public std::allocator<T> {
public:
    template<class U> struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}

    T *allocate(size_t count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class DayTime {
public:
    static const int OneHour; // milliseconds
};

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template<class T> class vector4d {
public:
    vector4d() : X(0), Y(0), Z(0), W(0) {}
    vector4d(T x, T y, T z, T w) : X(x), Y(y), Z(z), W(w) {}
    vector4d &operator=(const vector4d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    T X;
    T Y;
    T Z;
    T W;
};

}

namespace video {

class SColor {
public:
    SColor() {}
    void set(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }

    union {
        struct {
            unsigned char r;
            unsigned char g;
            unsigned char b;
            unsigned char a;
        };
        unsigned int color;
    };
};

}

}

class DataStream {
public:
    bool ReadBoolean();
    unsigned char ReadByte();
    int ReadInt();
    float ReadFloat();
    void WriteBoolean(bool value);
    void WriteByte(int value);
    void WriteInt(int value);
    void WriteFloat(float value);
};

class LightValues {
public:
    LightValues();
    void serialize(DataStream &stream);
    void deserialize(DataStream &stream, int version);

private:
    bool m_enabled;
    glitch::video::SColor m_color0;
    glitch::video::SColor m_color1;
    glitch::video::SColor m_color2;
    glitch::core::vector3d<float> unknown_10;
};

class SkyBoxColors {
public:
    SkyBoxColors();
    SkyBoxColors &operator=(const SkyBoxColors &other);
    void serialize(DataStream &stream);
    void deserialize(DataStream &stream, int version);

private:
    int unknown_00[14];
};

class CubeMapValues {
public:
    CubeMapValues();
    CubeMapValues &operator=(const CubeMapValues &other);
    void serialize(DataStream &stream);
    void deserialize(DataStream &stream, int version);

private:
    int unknown_00[5];
};

class SpecValues {
public:
    SpecValues();
    SpecValues &operator=(const SpecValues &other);
    void serialize(DataStream &stream);
    void deserialize(DataStream &stream, int version);

private:
    int unknown_00[7];
};

// The settings of a light zone for one time of the day. The member names are inferred.
class TimedValues {
public:
    TimedValues();
#ifdef TIMED_VALUES_COPY
    TimedValues(const TimedValues &other);
    TimedValues &operator=(const TimedValues &other);
#endif
    void copyParams(TimedValues &other);
    void serialize(DataStream &stream, std::vector<GameString> names);
    void deserialize(DataStream &stream, int version);
    bool operator<(const TimedValues &other);

private:
    int hour;
    long long time;
    std::vector<LightValues> lights;
    bool enabled;
    glitch::video::SColor color;
    glitch::core::vector4d<float> vector;
    float toAmount;
    float fromAmount;
    glitch::core::vector3d<float> fromFirst;
    glitch::core::vector3d<float> toFirst;
    glitch::core::vector3d<float> second;
    glitch::core::vector3d<float> third;
    SkyBoxColors skyBox;
    CubeMapValues cubeMap;
    SpecValues spec;
};

#endif

// The constructor is here because it changes the code of the assignment.
TimedValues::TimedValues(const TimedValues &other)
    : hour(other.hour), time(other.time), lights(other.lights), enabled(other.enabled), color(other.color), vector(other.vector), toAmount(other.toAmount), fromAmount(other.fromAmount), fromFirst(other.fromFirst), toFirst(other.toFirst), second(other.second), third(other.third), skyBox(other.skyBox), cubeMap(other.cubeMap), spec(other.spec)
{
}

TimedValues &TimedValues::operator=(const TimedValues &other)
{
    hour = other.hour;
    time = other.time;
    lights = other.lights;
    enabled = other.enabled;
    color = other.color;
    vector = other.vector;
    toAmount = other.toAmount;
    fromAmount = other.fromAmount;
    fromFirst = other.fromFirst;
    toFirst = other.toFirst;
    second = other.second;
    third = other.third;
    skyBox = other.skyBox;
    cubeMap = other.cubeMap;
    spec = other.spec;
    return *this;
}
