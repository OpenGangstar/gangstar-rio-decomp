// FLAGS: -O3 -finline-limit=300 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time -fstack-protector
// TrackingLog::AddEntry appends one statistic to the log, writes the log to disk and prints the entry in debug
// mode.
//
// The vector and the string are written here with the parts that AddEntry needs. Their calls are nested as deeply as
// in the library of the compiler, because GCC counts the callers and the size of each layer before it expands it.
// Four details decided the match: allocate() ends in __throw_bad_alloc(), operator new has its exception
// specification (without it GCC counts the allocation as four instructions larger), _S_create() allocates through
// the rebound allocator and constructs the block in place, and the counters are in the base class _Rep_base.
// -finline-limit=300 is the value that the build scripts of the NDK pass for ARM code.
typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);

inline void *operator new(size_t, void *place) throw() { return place; }

namespace std {
class bad_alloc {};
void __throw_bad_alloc() __attribute__((noreturn));
}

void *operator new(size_t size) throw(std::bad_alloc);
void operator delete(void *memory) throw();

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
void __atomic_add(volatile int *value, int amount);

inline int __exchange_and_add_dispatch(int *value, int amount) { return __exchange_and_add(value, amount); }

inline void __atomic_add_dispatch(int *value, int amount) { __atomic_add(value, amount); }

// The allocator that hands out single blocks of operator new.
template <class T> class new_allocator {
public:
    new_allocator() throw() {}
    new_allocator(const new_allocator &) throw() {}
    template <class U> new_allocator(const new_allocator<U> &) throw() {}
    ~new_allocator() throw() {}

    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count, const void * = 0)
    {
        if (__builtin_expect(count > this->max_size(), false))
            std::__throw_bad_alloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

template <class Pointer, class Container> class __normal_iterator {
public:
    typedef __PTRDIFF_TYPE__ difference_type;

    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline typename __normal_iterator<Pointer, Container>::difference_type
operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}
}

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T> class allocator : public __gnu_cxx::new_allocator<T> {
public:
    allocator() throw() {}
    allocator(const allocator &other) throw() : __gnu_cxx::new_allocator<T>(other) {}
    template <class U> allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}
};
}

template <class T> class GameAllocator : public std::allocator<T> {
public:
    template <class U> struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &other) throw() : std::allocator<T>(other) {}
    template <class U> GameAllocator(const GameAllocator<U> &) throw() {}

    T *allocate(size_t count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

template <class T> inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &) { return true; }

namespace std {
template <class C> struct char_traits;

template <> struct char_traits<char> {
    static void assign(char &target, const char &source) { target = source; }
    static char *copy(char *target, const char *source, size_t count)
    {
        return static_cast<char *>(__builtin_memcpy(target, source, count));
    }
    static char *move(char *target, const char *source, size_t count)
    {
        return static_cast<char *>(__builtin_memmove(target, source, count));
    }
    static char *assign(char *target, size_t count, char value)
    {
        return static_cast<char *>(__builtin_memset(target, value, count));
    }
};

template <class T> inline const T &max(const T &a, const T &b)
{
    if (a < b)
        return b;
    return a;
}

// The parts of the vector and its algorithms that the log uses, with the same nesting of calls as the library.
template <class T> inline void _Construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }

template <class T> inline void _Destroy(T *object) { object->~T(); }

template <bool> struct _Destroy_aux {
    template <class Iterator> static void __destroy(Iterator first, Iterator last)
    {
        for (; first != last; ++first)
            std::_Destroy(&*first);
    }
};

template <class Iterator> inline void _Destroy(Iterator first, Iterator last)
{
    std::_Destroy_aux<false>::__destroy(first, last);
}

template <class Iterator, class T> inline void _Destroy(Iterator first, Iterator last, allocator<T> &)
{
    std::_Destroy(first, last);
}

template <bool> struct __uninitialized_copy {
    template <class Input, class Output> static Output uninitialized_copy(Input first, Input last, Output result)
    {
        Output current = result;
        for (; first != last; ++first, ++current)
            std::_Construct(&*current, *first);
        return current;
    }
};

template <class Input, class Output> inline Output uninitialized_copy(Input first, Input last, Output result)
{
    return std::__uninitialized_copy<false>::uninitialized_copy(first, last, result);
}

template <class Input, class Output, class T>
inline Output __uninitialized_copy_a(Input first, Input last, Output result, allocator<T> &)
{
    return std::uninitialized_copy(first, last, result);
}

template <class Input, class Output, class Allocator>
inline Output __uninitialized_move_a(Input first, Input last, Output result, Allocator &allocator)
{
    return std::__uninitialized_copy_a(first, last, result, allocator);
}

template <bool> struct __uninitialized_fill_n {
    template <class Output, class Size, class T> static void uninitialized_fill_n(Output first, Size count, const T &value)
    {
        Output current = first;
        for (; count > 0; --count, ++current)
            std::_Construct(&*current, value);
    }
};

template <class Output, class Size, class T> inline void uninitialized_fill_n(Output first, Size count, const T &value)
{
    std::__uninitialized_fill_n<false>::uninitialized_fill_n(first, count, value);
}

template <class Output, class Size, class T, class U>
inline void __uninitialized_fill_n_a(Output first, Size count, const T &value, allocator<U> &)
{
    std::uninitialized_fill_n(first, count, value);
}

template <class T> inline T *__niter_base(T *iterator) { return iterator; }

template <class T> inline T *__miter_base(T *iterator) { return iterator; }

struct __copy_backward_loop {
    template <class Input, class Output> static Output __copy_move_b(Input first, Input last, Output result)
    {
        for (__PTRDIFF_TYPE__ count = last - first; count > 0; --count)
            *--result = *--last;
        return result;
    }
};

template <class Input, class Output> inline Output __copy_move_backward_a(Input first, Input last, Output result)
{
    return std::__copy_backward_loop::__copy_move_b(first, last, result);
}

template <class Input, class Output> inline Output __copy_move_backward_a2(Input first, Input last, Output result)
{
    return Output(std::__copy_move_backward_a(std::__niter_base(first), std::__niter_base(last), std::__niter_base(result)));
}

template <class Input, class Output> inline Output copy_backward(Input first, Input last, Output result)
{
    return std::__copy_move_backward_a2(std::__miter_base(first), std::__miter_base(last), result);
}

template <class Iterator, class T> inline void __fill_a(Iterator first, Iterator last, const T &value)
{
    for (; first != last; ++first)
        *first = value;
}

template <class Iterator, class T> inline void fill(Iterator first, Iterator last, const T &value)
{
    std::__fill_a(std::__niter_base(first), std::__niter_base(last), value);
}

template <class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : Allocator {
        _Vector_impl() : Allocator(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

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

template <class T, class Allocator = allocator<T> > class vector : protected _Vector_base<T, Allocator> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    size_t max_size() const { return _M_get_Tp_allocator().max_size(); }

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

private:
    using _Vector_base<T, Allocator>::_M_get_Tp_allocator;

    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    void _M_insert_aux(iterator position, const T &value);
    void _M_fill_insert(iterator position, size_t count, const T &value);
};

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
        newFinish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), newStart,
                                                this->_M_get_Tp_allocator());
        ++newFinish;
        newFinish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, newFinish,
                                                this->_M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}

template <class T, class Alloc>
void vector<T, Alloc>::_M_fill_insert(iterator position, size_t count, const T &value)
{
    if (count != 0) {
        if (size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_finish) >= count) {
            T copy = value;
            const size_t after = end() - position;
            T *oldFinish(this->_M_impl._M_finish);
            if (after > count) {
                std::__uninitialized_move_a(this->_M_impl._M_finish - count, this->_M_impl._M_finish,
                                            this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count;
                std::copy_backward(position.base(), oldFinish - count, oldFinish);
                std::fill(position.base(), position.base() + count, copy);
            } else {
                std::__uninitialized_fill_n_a(this->_M_impl._M_finish, count - after, copy, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count - after;
                std::__uninitialized_move_a(position.base(), oldFinish, this->_M_impl._M_finish,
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
            newFinish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), newStart,
                                                    this->_M_get_Tp_allocator());
            newFinish += count;
            newFinish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, newFinish,
                                                    this->_M_get_Tp_allocator());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = newStart;
            this->_M_impl._M_finish = newFinish;
            this->_M_impl._M_end_of_storage = newStart + length;
        }
    }
}

// The subset of the libstdc++ copy-on-write string that is used here.
template <class C, class Traits, class Allocator> class basic_string {
public:
    typedef size_t size_type;

    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Allocator()) {}
    basic_string(const basic_string &other)
        : _M_dataplus(other._M_rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator()), other.get_allocator())
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    Allocator get_allocator() const { return _M_dataplus; }

    basic_string &operator=(const basic_string &other) { return this->assign(other); }
    basic_string &assign(const basic_string &other)
    {
        if (_M_rep() != other._M_rep()) {
            const Allocator allocator = this->get_allocator();
            C *const text = other._M_rep()->_M_grab(allocator, other.get_allocator());
            _M_rep()->_M_dispose(allocator);
            _M_data(text);
        }
        return *this;
    }

    size_type size() const { return _M_rep()->_M_length; }
    size_type capacity() const { return _M_rep()->_M_capacity; }
    void resize(size_type count, C value)
    {
        const size_type length = size();
        _M_check_length(length, count, "basic_string::resize");
        if (length < count)
            append(count - length, value);
        else if (count < length)
            erase(count);
    }

    basic_string &append(size_type count, C value)
    {
        if (count) {
            _M_check_length(0, count, "basic_string::append");
            const size_type length = count + size();
            if (length > capacity() || _M_rep()->_M_is_shared())
                reserve(length);
            _M_assign(_M_data() + size(), count, value);
            _M_rep()->_M_set_length_and_sharable(length);
        }
        return *this;
    }

    basic_string &erase(size_type position)
    {
        _M_mutate(position, size() - position, 0);
        return *this;
    }

    void reserve(size_type count)
    {
        if (count != capacity() || _M_rep()->_M_is_shared()) {
            if (count < size())
                count = size();
            const Allocator allocator = get_allocator();
            C *const copy = _M_rep()->_M_clone(allocator, count - size());
            _M_rep()->_M_dispose(allocator);
            _M_data(copy);
        }
    }

private:
    struct _Rep_base {
        size_type _M_length;
        size_type _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        static const size_type _S_max_size = 0x3ffffffc;
        static size_type _S_empty_rep_storage[];

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_type length)
        {
            _M_set_sharable();
            this->_M_length = length;
            Traits::assign(_M_refdata()[length], C());
        }
        C *_M_refdata() { return reinterpret_cast<C *>(this + 1); }
        C *_M_grab(const Allocator &first, const Allocator &second)
        {
            return (!_M_is_leaked() && first == second) ? _M_refcopy() : _M_clone(first);
        }
        C *_M_refcopy()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                __gnu_cxx::__atomic_add_dispatch(&this->_M_refcount, 1);
            return _M_refdata();
        }

        static _Rep *_S_create(size_type capacity, size_type oldCapacity, const Allocator &allocator)
        {
            if (capacity > _S_max_size)
                std::__throw_length_error("basic_string::_S_create");
            const size_type pageSize = 4096;
            const size_type mallocHeaderSize = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_type size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            const size_type adjustedSize = size + mallocHeaderSize;
            if (adjustedSize > pageSize && capacity > oldCapacity) {
                const size_type extra = pageSize - adjustedSize % pageSize;
                capacity += extra / sizeof(C);
                if (capacity > _S_max_size)
                    capacity = _S_max_size;
                size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            }
            void *const place = typename Allocator::template rebind<char>::other(allocator).allocate(size);
            _Rep *const rep = new (place) _Rep;
            rep->_M_capacity = capacity;
            rep->_M_set_sharable();
            return rep;
        }

        C *_M_clone(const Allocator &allocator, size_type extra = 0);
        void _M_dispose(const Allocator &);
        void _M_destroy(const Allocator &allocator) throw()
        {
            const size_type size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(C);
            typename Allocator::template rebind<char>::other(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
    };

    _Rep *_M_rep() const { return &(reinterpret_cast<_Rep *>(_M_data()))[-1]; }
    void _M_check_length(size_type removed, size_type added, const char *message) const
    {
        if (_Rep::_S_max_size - (size() - removed) < added)
            std::__throw_length_error(message);
    }
    static void _M_copy(C *target, const C *source, size_type count)
    {
        if (count == 1)
            Traits::assign(*target, *source);
        else
            Traits::copy(target, source, count);
    }
    static void _M_move(C *target, const C *source, size_type count)
    {
        if (count == 1)
            Traits::assign(*target, *source);
        else
            Traits::move(target, source, count);
    }
    static void _M_assign(C *target, size_type count, C value)
    {
        if (count == 1)
            Traits::assign(*target, value);
        else
            Traits::assign(target, count, value);
    }

    void _M_mutate(size_type position, size_type removed, size_type added)
    {
        const size_type oldSize = size();
        const size_type newSize = oldSize + added - removed;
        const size_type rest = oldSize - position - removed;
        if (newSize > capacity() || _M_rep()->_M_is_shared()) {
            const Allocator allocator = get_allocator();
            _Rep *const rep = _Rep::_S_create(newSize, capacity(), allocator);
            if (position)
                _M_copy(rep->_M_refdata(), _M_data(), position);
            if (rest)
                _M_copy(rep->_M_refdata() + position + added, _M_data() + position + removed, rest);
            _M_rep()->_M_dispose(allocator);
            _M_data(rep->_M_refdata());
        } else if (rest && removed != added) {
            _M_move(_M_data() + position + added, _M_data() + position + removed, rest);
        }
        _M_rep()->_M_set_length_and_sharable(newSize);
    }

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}

        C *_M_p;
    };

    C *_M_data() const { return _M_dataplus._M_p; }
    C *_M_data(C *text) { return (_M_dataplus._M_p = text); }

    _Alloc_hider _M_dataplus;
};

template <class C, class Traits, class Allocator>
C *basic_string<C, Traits, Allocator>::_Rep::_M_clone(const Allocator &allocator, size_type extra)
{
    const size_type requested = this->_M_length + extra;
    _Rep *const rep = _S_create(requested, this->_M_capacity, allocator);
    if (this->_M_length)
        _M_copy(rep->_M_refdata(), _M_refdata(), this->_M_length);
    rep->_M_set_length_and_sharable(this->_M_length);
    return rep->_M_refdata();
}

template <class C, class Traits, class Allocator>
inline void basic_string<C, Traits, Allocator>::_Rep::_M_dispose(const Allocator &allocator)
{
    if (__builtin_expect(this != &_S_empty_rep(), false))
        if (__gnu_cxx::__exchange_and_add_dispatch(&this->_M_refcount, -1) <= 0)
            _M_destroy(allocator);
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class FileStream {
public:
    FileStream(const char *path, int mode);
    virtual ~FileStream();
    virtual void unknown8();
    virtual int Read(void *data, int size);
    virtual int Write(const void *data, int size);
    bool IsValid() const;

private:
    char unknown_004[1400];
};

// One statistic: an event number and up to seven numbers and a text.
class TrackingLogEntry {
public:
    TrackingLogEntry(int event = 0) : event(event), time(0)
    {
        for (int i = 0; i < 7; ++i)
            parameters[i] = -1;
    }

    TrackingLogEntry(const TrackingLogEntry &other);
    void load(FileStream &stream);
    void debug() const;

    int event;
    long timestamp;
    unsigned int time;
    struct Parameters {
        int &operator[](int index) { return values[index]; }

        int values[7];
    } parameters;
    int source;
    int unknown_2c;
    GameString text;
};

// The copy constructor is a function of its own in retail (0x55dd4c), and its source is TrackingLogEntry.cpp. Its
// body is visible here because push_back() expands it in one place and calls it in the others; gnu_inline emits no
// second copy.
extern inline __attribute__((gnu_inline, used)) TrackingLogEntry::TrackingLogEntry(const TrackingLogEntry &other)
    : event(other.event), timestamp(other.timestamp), time(other.time), parameters(other.parameters), source(other.source),
      unknown_2c(other.unknown_2c), text(other.text)
{
}

typedef std::vector<TrackingLogEntry> EntryList;

// Stand-ins for the other functions of the retail unit. Retail keeps insert() at 0x55eb74, which LoadLog calls, and
// resize() of the string, which TrackingLogEntry::load calls. Their copies raise the number of callers of the small
// functions that they share with AddEntry, and that decides which of them GCC expands in AddEntry. An
// `extern template` of the same members is not enough: it gives 316 or 508 bytes, because no copy is compiled.
template void EntryList::insert(EntryList::iterator, size_t, const TrackingLogEntry &);
template void GameString::resize(size_t, char);


extern bool g_debugTracking;

class TrackingLog {
public:
    void AddEntry(TrackingLogEntry &entry);
    void LoadLog();
    void SaveLog();

private:
    enum { MAX_ENTRIES = 1000 };

    int unknown_00;
    EntryList entries;
};

void GetCurrentDate(long &date);

void TrackingLog::AddEntry(TrackingLogEntry &entry)
{
    if (entries.size() >= MAX_ENTRIES)
        return;
    GetCurrentDate(entry.timestamp);
    entries.push_back(entry);
    SaveLog();
    if (g_debugTracking)
        entry.debug();
}

