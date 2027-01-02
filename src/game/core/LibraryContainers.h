#ifndef RIO_CORE_CONTAINERS_H
#define RIO_CORE_CONTAINERS_H

// The parts of libstdc++ 4.4.3 that the game containers instantiate, laid out like the library:
// the allocator bases and helper calls decide how GCC numbers its temporaries.

typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);

inline void *operator new(size_t, void *place) throw() { return place; }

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
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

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

#ifdef GAME_COPY_TWO_ITERATORS
// The library's own parameters: the target is an iterator type of its own, which shows in the name of the instance.
template <class InputIterator, class ForwardIterator, class Alloc>
inline ForwardIterator __uninitialized_copy_a(InputIterator first, InputIterator last, ForwardIterator result, Alloc &allocator)
{
    ForwardIterator current(result);
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}
#else
template <class InputIterator, class T, class Alloc>
inline T *__uninitialized_copy_a(InputIterator first, InputIterator last, T *result, Alloc &allocator)
{
#ifdef GAME_COPY_ADVANCES_RESULT
    // The same loop without a second pointer, as SetInteraction needs it.
    for (; first != last; ++first, ++result)
        allocator.construct(&*result, *first);
    return result;
#else
    T *current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
#endif
}
#endif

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
// Some files need the loop: GCC removes it, but it counts for the estimated frequencies of the blocks.
#ifndef GAME_POINTER_DESTROY_LOOP
template <class T, class Alloc>
inline void _Destroy(T **, T **, Alloc &)
{
}
#endif

template <class Char>
struct char_traits;

template <>
struct char_traits<char> {
    static size_t length(const char *text) { return __builtin_strlen(text); }
    static int compare(const char *first, const char *second, size_t count) { return __builtin_memcmp(first, second, count); }
};

template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }

        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        void _M_dispose(const Alloc &allocator)
#ifdef GAME_INLINE_STRING_RELEASE
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Alloc &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(Char);
            typename Alloc::template rebind<char>::other(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
#else
        ;
#endif
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_leaked() { this->_M_refcount = -1; }
        Char *_M_clone(const Alloc &allocator, size_t extra = 0);
#ifdef GAME_INLINE_STRING_GRAB
        Char *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                __gnu_cxx::__atomic_add_dispatch(&this->_M_refcount, 1);
            return _M_refdata();
        }
        Char *_M_grab(const Alloc &first, const Alloc &second)
        {
            return (!_M_is_leaked() && first == second) ? _M_refcopy() : _M_clone(first);
        }
#else
        Char *_M_grab(const Alloc &first, const Alloc &second);
#endif
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const basic_string &other)
        : _M_dataplus(other._M_rep()->_M_grab(Alloc(other.get_allocator()), other.get_allocator()), other.get_allocator()) {}
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    basic_string &operator=(const basic_string &other) { return this->assign(other); }
#ifdef GAME_INLINE_STRING_ASSIGN
    basic_string &assign(const basic_string &other)
    {
        if (_M_rep() != other._M_rep()) {
            const Alloc allocator = this->get_allocator();
            Char *const text = other._M_rep()->_M_grab(allocator, other.get_allocator());
            _M_rep()->_M_dispose(allocator);
            _M_data(text);
        }
        return *this;
    }
#else
    basic_string &assign(const basic_string &other);
#endif
#ifdef GAME_INLINE_STRING_EDITING
    basic_string(const Char *text, const Alloc &allocator = Alloc())
        : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + size_t(-1), allocator), allocator) {}
    template <class Iterator>
    static Char *_S_construct(Iterator first, Iterator last, const Alloc &allocator);
    typedef __gnu_cxx::__normal_iterator<Char *, basic_string> iterator;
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
    const Char *c_str() const { return _M_data(); }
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
#else
    basic_string(const Char *text, const Alloc &allocator = Alloc());
#endif
    basic_string &operator=(const Char *text);
    const Char *data() const { return _M_data(); }
    size_t size() const { return _M_rep()->_M_length; }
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
#ifdef GAME_INLINE_STRING_COMPARE
    int compare(const Char *text) const
    {
        const size_t size = this->size();
        const size_t otherSize = Traits::length(text);
        const size_t length = std::min(size, otherSize);
        int result = Traits::compare(_M_data(), text, length);
        if (!result)
            result = _S_compare(size, otherSize);
        return result;
    }
#else
    int compare(const Char *text) const;
#endif
    Alloc get_allocator() const { return _M_dataplus; }

private:
    static int _S_compare(size_t size, size_t otherSize)
    {
        const int difference = int(size - otherSize);
        return difference;
    }
    Char *_M_data() const { return _M_dataplus._M_p; }
    Char *_M_data(Char *text) { return (_M_dataplus._M_p = text); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    mutable _Alloc_hider _M_dataplus;
};

#ifdef GAME_STRING_COMPARE_BODY
// Not inline, so that GCC inlines only the calls in loops.
template <class Char, class Traits, class Alloc>
int basic_string<Char, Traits, Alloc>::compare(const Char *text) const
{
    const size_t size = this->size();
    const size_t otherSize = Traits::length(text);
    const size_t length = std::min(size, otherSize);
    int result = Traits::compare(_M_data(), text, length);
    if (!result)
        result = _S_compare(size, otherSize);
    return result;
}
#endif

template <class Char, class Traits, class Alloc>
inline bool operator==(const basic_string<Char, Traits, Alloc> &left, const basic_string<Char, Traits, Alloc> &right)
{
    return left.compare(right) == 0;
}

template <class Char, class Traits, class Alloc>
inline bool operator==(const basic_string<Char, Traits, Alloc> &left, const Char *right)
{
    return left.compare(right) == 0;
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
#ifdef GAME_VECTOR_FILL_INLINE
// For a file that declares the instance extern: GCC can then inline it without emitting a copy.
inline
#endif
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

#endif
