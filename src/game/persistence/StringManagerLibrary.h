#ifndef GAME_PERSISTENCE_STRINGMANAGERLIBRARY_H
#define GAME_PERSISTENCE_STRINGMANAGERLIBRARY_H

// The library containers of the StringManager functions that write the localised texts. The strings and
// vectors follow libstdc++ 4.4.3, because the helper calls decide GCC's inlining and numbering.
// Adapted from core/LibraryContainers.h and rendering/LightZoneInfoLibrary.h.

// GAME_SHEET_COPY gives the copies of StringManager::String the depth of inlined calls that they have in
// retail's Sheet::operator=. GCC reverses the order of the inlined scopes at each level, and that order
// decides the stack slots of the allocator temporaries.

typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);
void operator delete(void *memory) throw();
extern "C" void *memcpy(void *destination, const void *source, size_t size);
extern "C" void *memmove(void *destination, const void *source, size_t size);

inline void *operator new(size_t, void *place) throw() { return place; }

#ifdef GAME_SHEET_COPY
template <class T1, class T2>
inline void constructAt(T1 *place, const T2 &value)
{
    ::new (static_cast<void *>(place)) T1(value);
}

#endif
template <class T>
class GameAllocator {
public:
    template <class U>
    struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    template <class U>
    GameAllocator(const GameAllocator<U> &) throw() {}
    ~GameAllocator() throw() {}

    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
#ifdef GAME_SHEET_COPY
    void construct(T *place, const T &value) { constructAt(place, value); }
#else
    void construct(T *place, const T &value) { ::new (place) T(value); }
#endif
    void destroy(T *object) { object->~T(); }
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

int exchangeAndAdd(int *value, int change); // both unnamed in retail
void atomicAdd(int *value, int change);

namespace __gnu_cxx {

int __exchange_and_add(volatile int *value, int amount);
void __atomic_add(volatile int *value, int amount);

inline int __exchange_and_add_dispatch(int *value, int amount)
{
    return __exchange_and_add(value, amount);
}

inline void __atomic_add_dispatch(int *value, int amount)
{
    __atomic_add(value, amount);
}

template <class Pointer, class Container>
class __normal_iterator {
public:
    typedef __PTRDIFF_TYPE__ difference_type;

    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator operator+(const int &count) const { return __normal_iterator(current + count); }
    __normal_iterator operator-(const int &count) const { return __normal_iterator(current - count); }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }

private:
    Pointer current;
};

template <class LeftPointer, class RightPointer, class Container>
inline int operator-(const __normal_iterator<LeftPointer, Container> &left,
                     const __normal_iterator<RightPointer, Container> &right)
{
    return left.base() - right.base();
}

template <class Pointer, class Container>
inline typename __normal_iterator<Pointer, Container>::difference_type
operator-(const __normal_iterator<Pointer, Container> &left,
                     const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

template <class Pointer, class Container>
inline bool operator==(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() == right.base();
}

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <class T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

template <class T, class Container>
inline T *__niter_base(__gnu_cxx::__normal_iterator<T *, Container> iterator)
{
    return iterator.base();
}

template <class T>
inline T *__niter_base(T *iterator)
{
    return iterator;
}

template <class From, class To>
inline To *__copy_m(From *first, From *last, To *result)
{
    for (int count = last - first; count > 0; --count) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}

template <class InputIterator, class OutputIterator>
inline OutputIterator copy(InputIterator first, InputIterator last, OutputIterator result)
{
    return OutputIterator(std::__copy_m(std::__niter_base(first), std::__niter_base(last), std::__niter_base(result)));
}

template <class T>
inline T *copy_backward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class T>
inline void fill(T *first, T *last, const T &value)
{
    for (; first != last; ++first)
        *first = value;
}

template <class InputIterator, class T, class Alloc>
inline T *__uninitialized_copy_a(InputIterator first, InputIterator last, T *result, Alloc &allocator)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class T, class Alloc>
inline void __uninitialized_fill_n_a(T *first, size_t count, const T &value, Alloc &allocator)
{
    T *current = first;
    for (; count > 0; --count, ++current)
        allocator.construct(&*current, value);
}

template <class Iterator, class Alloc>
inline void _Destroy(Iterator first, Iterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

// Pointers need no destruction. Without the empty loop GCC numbers its temporaries as in retail.
template <class T, class Alloc>
inline void _Destroy(T **, T **, Alloc &)
{
}

void __throw_bad_alloc() __attribute__((noreturn));

template<class T> class allocator {
public:
    template<class U> struct rebind {
        typedef allocator<U> other;
    };

    allocator() throw() {}
    allocator(const allocator &) throw() {}
    template<class U> allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}

    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};

template<class T> struct char_traits {
    static void assign(T &destination, const T &source) { destination = source; }
    static T *copy(T *destination, const T *source, size_t count)
    {
        return static_cast<T *>(__builtin_memcpy(destination, source, count));
    }
    static T *move(T *destination, const T *source, size_t count)
    {
        return static_cast<T *>(__builtin_memmove(destination, source, count));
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
        {
            return !_M_is_leaked() ? _M_refcopy() : _M_clone(first);
        }
        C *_M_clone(const Allocator &allocator, size_t extra = 0)
        {
            const size_t requested = this->_M_length + extra;
            _Rep *copy = _Rep::_S_create(requested, this->_M_capacity, allocator);
#ifdef GAME_SHEET_COPY
            // The test of the source keeps the copy ahead of the shorter paths, as in StringManagerSheet.cpp.
            const _Rep *const source = this;
            if (this->_M_length)
                if (source)
                    _M_copy(copy->_M_refdata(), _M_refdata(), this->_M_length);
#else
            if (this->_M_length)
                _M_copy(copy->_M_refdata(), _M_refdata(), this->_M_length);
#endif
            copy->_M_set_length_and_sharable(this->_M_length);
            return copy->_M_refdata();
        }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            this->_M_refdata()[length] = C();
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator)
        ;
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
#ifdef GAME_SHEET_COPY
    basic_string(const basic_string &other) : _M_dataplus(share(other), other.get_allocator()) {}
    static C *share(const basic_string &other)
    {
        return other._M_rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator());
    }
#else
    basic_string(const basic_string &other)
        : _M_dataplus(other._M_rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator()), other.get_allocator()) {}
#endif
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    basic_string &operator=(const C *text) { return this->assign(text); }
    basic_string &operator=(const basic_string &other) { return this->assign(other); }
    basic_string &assign(const C *text) { return this->assign(text, Traits::length(text)); }
    basic_string &assign(const C *text, size_t count);
    void clear() { _M_mutate(0, this->size(), 0); }
    basic_string &assign(const basic_string &other);

    basic_string &operator+=(const basic_string &other) { return this->append(other); }
    basic_string &operator+=(const C *text) { return this->append(text); }
    basic_string &append(const basic_string &other)
    ;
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
            Traits::copy(destination, source, count);
    }
    static void _M_move(C *destination, const C *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*destination, *source);
        else
            Traits::move(destination, source, count);
    }
    void _M_mutate(size_t position, size_t oldLength, size_t newLength);
    basic_string &_M_replace_safe(size_t position, size_t oldLength, const C *text, size_t count);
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

template<class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::assign(const C *text, size_t count)
{
    _M_check_length(this->size(), count, "basic_string::assign");
    if (_M_disjunct(text) || _M_rep()->_M_is_shared())
        return _M_replace_safe(size_t(0), this->size(), text, count);
    else {
        const size_t position = text - _M_data();
        if (position >= count)
            _M_copy(_M_data(), text, count);
        else if (position)
            _M_move(_M_data(), text, count);
        _M_rep()->_M_set_length_and_sharable(count);
        return *this;
    }
}

template<class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::_M_mutate(size_t position, size_t oldLength, size_t newLength)
{
    const size_t oldSize = this->size();
    const size_t newSize = oldSize + newLength - oldLength;
    const size_t tail = oldSize - position - oldLength;
    if (newSize > this->capacity() || _M_rep()->_M_is_shared()) {
        const Allocator allocator = get_allocator();
        _Rep *copy = _Rep::_S_create(newSize, this->capacity(), allocator);
        if (position)
            _M_copy(copy->_M_refdata(), _M_data(), position);
        if (tail)
            _M_copy(copy->_M_refdata() + position + newLength, _M_data() + position + oldLength, tail);
        _M_rep()->_M_dispose(allocator);
        _M_data(copy->_M_refdata());
    } else if (tail && oldLength != newLength) {
        _M_move(_M_data() + position + newLength, _M_data() + position + oldLength, tail);
    }
    _M_rep()->_M_set_length_and_sharable(newSize);
}

template<class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::_M_replace_safe(
    size_t position, size_t oldLength, const C *text, size_t count)
{
    _M_mutate(position, oldLength, count);
    if (count)
        _M_copy(_M_data() + position, text, count);
    return *this;
}

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;

        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
        _Vector_impl(const Alloc &allocator) : Alloc(allocator), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&this->_M_impl); }
    const Alloc &_M_get_Tp_allocator() const { return *static_cast<const Alloc *>(&this->_M_impl); }

    _Vector_base() : _M_impl() {}
    _Vector_base(size_t count, const Alloc &allocator) : _M_impl(allocator)
    {
        this->_M_impl._M_start = this->_M_allocate(count);
        this->_M_impl._M_finish = this->_M_impl._M_start;
        this->_M_impl._M_end_of_storage = this->_M_impl._M_start + count;
    }
    ~_Vector_base()
    {
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
    }

    T *_M_allocate(size_t count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Alloc = GameAllocator<T> >
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() : _Base() {}
    vector(const vector &other);
    ~vector() { std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator()); }
    vector &operator=(const vector &other);

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    const_iterator begin() const { return const_iterator(this->_M_impl._M_start); }
    const_iterator end() const { return const_iterator(this->_M_impl._M_finish); }
    void clear() { _M_erase_at_end(this->_M_impl._M_start); }
    void reserve(size_t count)
#ifdef GAME_VECTOR_RESERVE
    {
        if (count > this->max_size())
            __throw_length_error("vector::reserve");
        if (this->capacity() < count) {
            const size_t oldSize = size();
            T *storage = _M_allocate_and_copy(count, this->_M_impl._M_start, this->_M_impl._M_finish);
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = storage;
            this->_M_impl._M_finish = storage + oldSize;
            this->_M_impl._M_end_of_storage = this->_M_impl._M_start + count;
        }
    }
#else
        ;
#endif
    size_t max_size() const { return this->_M_get_Tp_allocator().max_size(); }
    size_t capacity() const { return size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_start); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    // The same for functions in which retail inlined only some of the calls of size().
    size_t inlineSize() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    bool empty() const { return begin() == end(); }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    const T &operator[](size_t index) const { return *(this->_M_impl._M_start + index); }
    void resize(size_t count, T value = T())
    {
#ifdef GAME_VECTOR_SIZE_CALLED
        if (count < inlineSize())
            _M_erase_at_end(this->_M_impl._M_start + count);
        else
            insert(end(), count - inlineSize(), value);
#else
        if (count < size())
            _M_erase_at_end(this->_M_impl._M_start + count);
        else
            insert(end(), count - size(), value);
#endif
    }
    T &back() { return *(end() - 1); }
    const T &back() const { return *(end() - 1); }
    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    void insert(iterator position, size_t count, const T &value) { _M_fill_insert(position, count, value); }
    void _M_fill_insert(iterator position, size_t count, const T &value);
    void _M_insert_aux(iterator position, const T &value);
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_impl._M_finish = position;
    }

private:
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    template <class Iterator>
    T *_M_allocate_and_copy(size_t count, Iterator first, Iterator last)
    {
        T *result = this->_M_allocate(count);
        std::__uninitialized_copy_a(first, last, result, this->_M_get_Tp_allocator());
        return result;
    }
};

#ifdef GAME_VECTOR_COPY
template <class T, class Alloc>
inline vector<T, Alloc>::vector(const vector &other) : _Base(other.size(), other._M_get_Tp_allocator())
{
    this->_M_impl._M_finish =
        std::__uninitialized_copy_a(other.begin(), other.end(), this->_M_impl._M_start, this->_M_get_Tp_allocator());
}

template <class T, class Alloc>
vector<T, Alloc> &vector<T, Alloc>::operator=(const vector &other)
{
    if (&other != this) {
        const size_t length = other.size();
        if (length > capacity()) {
            T *storage = _M_allocate_and_copy(length, other.begin(), other.end());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = storage;
            this->_M_impl._M_end_of_storage = this->_M_impl._M_start + length;
        } else if (size() >= length) {
            std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), this->_M_get_Tp_allocator());
        } else {
            std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), this->_M_impl._M_start);
            std::__uninitialized_copy_a(other._M_impl._M_start + size(), other._M_impl._M_finish,
                                        this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        }
        this->_M_impl._M_finish = this->_M_impl._M_start + length;
    }
    return *this;
}
#endif

#ifdef GAME_VECTOR_GROWTH
template <class T, class Alloc>
void vector<T, Alloc>::_M_insert_aux(iterator position, const T &value)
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
        newFinish = std::__uninitialized_copy_a(this->_M_impl._M_start, position.base(), newStart,
                                                this->_M_get_Tp_allocator());
        ++newFinish;
        newFinish = std::__uninitialized_copy_a(position.base(), this->_M_impl._M_finish, newFinish,
                                                this->_M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}
#endif

#ifdef GAME_VECTOR_FILL
template <class T, class Alloc>
void vector<T, Alloc>::_M_fill_insert(iterator position, size_t count, const T &value)
{
    if (count != 0) {
        if (size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_finish) >= count) {
            T copy = value;
            const size_t after = end() - position;
            T *oldFinish(this->_M_impl._M_finish);
            if (after > count) {
                std::__uninitialized_copy_a(this->_M_impl._M_finish - count, this->_M_impl._M_finish,
                                            this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count;
                std::copy_backward(position.base(), oldFinish - count, oldFinish);
                std::fill(position.base(), position.base() + count, copy);
            } else {
                std::__uninitialized_fill_n_a(this->_M_impl._M_finish, count - after, copy, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count - after;
                std::__uninitialized_copy_a(position.base(), oldFinish, this->_M_impl._M_finish,
                                            this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += after;
                std::fill(position.base(), oldFinish, copy);
            }
        } else {
            const size_t length = _M_check_len(count, "vector::_M_fill_insert");
            const size_t before = position - begin();
            T *newStart(this->_M_allocate(length));
            T *newFinish(newStart);
            std::__uninitialized_fill_n_a(newStart + before, count, value, this->_M_get_Tp_allocator());
            newFinish = 0;
            newFinish = std::__uninitialized_copy_a(this->_M_impl._M_start, position.base(), newStart,
                                                    this->_M_get_Tp_allocator());
            newFinish += count;
            newFinish = std::__uninitialized_copy_a(position.base(), this->_M_impl._M_finish, newFinish,
                                                    this->_M_get_Tp_allocator());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = newStart;
            this->_M_impl._M_finish = newFinish;
            this->_M_impl._M_end_of_storage = newStart + length;
        }
    }
}
#endif

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

template <class C> struct ci_traits : std::char_traits<C> {};
typedef String GameString;
typedef std::basic_string<char, ci_traits<char>, std::allocator<char> > CaseInsensitiveString;

class StringManager {
public:
#ifdef GAME_SHEET_COPY
    struct Named { // name inferred
        GameString name;
    };
    struct String : Named {
        CaseInsensitiveString text;
    };
#else
    struct String {
        GameString name;
        CaseInsensitiveString text;
    };
#endif

    struct Sheet {
#ifdef GAME_SHEET_COPY
        Sheet &operator=(const Sheet &other);

#endif
        bool isLoaded;
        GameString name;
        std::vector<String, GameAllocator<String> > strings;
    };

    StringManager();
    virtual ~StringManager();

    void init();
    const char *getCurrentPackString() const;
    const char *getPackString(int pack) const;
    static int Str2Lang(const char *name);
    const char *getFontName() const;
    static bool isAsian(int language);
    static bool isRussian(int language);
    static bool isKorean(int language);
    static bool isJapanese(int language);
    static bool isChinese(int language);
    bool isAsian() const;
    bool isPackLoaded(unsigned int pack) const;
    bool isPackSheetLoaded(unsigned int pack, unsigned int sheet) const;
    int getNumberOfLoadedPack() const;
    const Sheet *getTableByName(const char *name) const;
    int getStringId(const char *table, const char *name) const;
    const char *getString(const char *path) const;
    const char *getString(const char *table, const char *name) const;
    const char *getString(int id) const;
    int loadPackSheet(unsigned int pack, unsigned int sheet);
    int loadPack(unsigned int pack);
    void unloadPack(unsigned int pack);
    void unloadPackSheet(unsigned int pack, unsigned int sheet);
    bool switchPack(unsigned int pack);
    static int GetLanguagePackId(const GameString &language, bool useCurrent);
    static bool haveToShowLanguageSelectionScreen();
    static void showLanguageSelectionScreen(bool show);
    const char *formatAmount(int amount, bool html, bool currency) const;
    static bool isURL(const char *text);
    static void formatURL(const char *text, char *output);

private:
    static bool m_showLanguageSelectionScreen;

    enum { PACK_COUNT = 10 };

    std::vector<GameString, GameAllocator<GameString> > packNames; // +0x04
    std::vector<Sheet, GameAllocator<Sheet> > sheets;              // +0x10
    int currentPack;                                               // +0x1c
};

#endif
