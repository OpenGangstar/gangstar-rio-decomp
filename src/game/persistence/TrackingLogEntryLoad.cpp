// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// TrackingLogEntry::load. It has a file of its own because its string functions follow the library more closely than
// those of TrackingLogEntry.cpp and TrackingLogEntrySetStringParam.cpp.
//
// One statistic of the tracking log: an event number, up to seven numbers and a text. The event names come from debug()
// in TrackingLogEntry.cpp. Members named unknown have no known meaning.

typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);

inline void *operator new(size_t, void *place) throw() { return place; }

template <class T> class GameAllocator {
public:
    template <class U> struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() {}
    template <class U> GameAllocator(const GameAllocator<U> &) {}

    T *allocate(size_t count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

namespace __gnu_cxx {
// Unnamed in the retail symbol table.
int __exchange_and_add(volatile int *value, int amount);

static inline int __exchange_and_add_dispatch(int *value, int amount) { return __exchange_and_add(value, amount); }
}

namespace std {
// Unnamed in the retail symbol table.
void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_out_of_range(const char *message) __attribute__((noreturn));

template <class T> struct less {
    bool operator()(const T &a, const T &b) const { return a < b; }
};

template <class C> struct char_traits;

template <> struct char_traits<char> {
    static void assign(char &target, const char &source) { target = source; }
    // The builtins count as cheaper calls than the functions, as in the library.
    static size_t length(const char *text) { return __builtin_strlen(text); }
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

// The part of the copy-on-write string of libstdc++ 4.4.3 that this file uses. The small functions and the calls
// between them follow the library, because they decide what GCC expands and how it numbers its temporaries.
template <class C, class Traits, class Allocator> class basic_string {
public:
    typedef size_t size_type;

private:
    struct _Rep_base {
        size_type _M_length;
        size_type _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        typedef typename Allocator::template rebind<char>::other RawAllocator;

        static const size_type _S_max_size;
        static const C _S_terminal;
        static size_type _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }

        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_leaked() { this->_M_refcount = -1; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_type length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            Traits::assign(this->_M_refdata()[length], _S_terminal);
        }
        C *_M_refdata() throw() { return reinterpret_cast<C *>(this + 1); }

        static _Rep *_S_create(size_type capacity, size_type oldCapacity, const Allocator &allocator);
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw();
        C *_M_clone(const Allocator &allocator, size_type extra = 0);
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *data, const Allocator &allocator) : Allocator(allocator), _M_p(data) {}

        C *_M_p;
    };

    mutable _Alloc_hider _M_dataplus;

    C *_M_data() const { return _M_dataplus._M_p; }
    C *_M_data(C *data) { return (_M_dataplus._M_p = data); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }
    void _M_leak()
    {
        if (!_M_rep()->_M_is_leaked())
            _M_leak_hard();
    }
    size_type _M_check(size_type position, const char *caller) const
    {
        if (position > this->size())
            __throw_out_of_range(caller);
        return position;
    }
    void _M_check_length(size_type removed, size_type added, const char *caller) const
    {
        if (this->max_size() - (this->size() - removed) < added)
            __throw_length_error(caller);
    }
    size_type _M_limit(size_type position, size_type count) const
    {
        const bool fits = count < this->size() - position;
        return fits ? count : this->size() - position;
    }
    bool _M_disjunct(const C *text) const
    {
        return less<const C *>()(text, _M_data()) || less<const C *>()(_M_data() + this->size(), text);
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

    void _M_mutate(size_type position, size_type removed, size_type added);
    void _M_leak_hard();
    basic_string &_M_replace_safe(size_type position, size_type removed, const C *text, size_type added);
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }

public:
    static const size_type npos = static_cast<size_type>(-1);

    basic_string() : _M_dataplus(_S_empty_rep()._M_refdata(), Allocator()) {}
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    basic_string &operator=(const C *text) { return this->assign(text); }
    C &operator[](size_type position)
    {
        _M_leak();
        return _M_data()[position];
    }

    size_type size() const { return _M_rep()->_M_length; }
    size_type max_size() const { return _Rep::_S_max_size; }
    size_type capacity() const { return _M_rep()->_M_capacity; }
    Allocator get_allocator() const { return _M_dataplus; }

    void resize(size_type count, C value);
    void resize(size_type count) { this->resize(count, C()); }
    void reserve(size_type count = 0);
    basic_string &append(size_type count, C value);
    basic_string &assign(const C *text, size_type count);
    basic_string &assign(const C *text) { return this->assign(text, Traits::length(text)); }
    basic_string &erase(size_type position = 0, size_type count = npos)
    {
        _M_mutate(_M_check(position, "basic_string::erase"), _M_limit(position, count), size_type(0));
        return *this;
    }
};

template <class C, class Traits, class Allocator>
const typename basic_string<C, Traits, Allocator>::size_type basic_string<C, Traits, Allocator>::_Rep::_S_max_size =
    (((npos - sizeof(_Rep_base)) / sizeof(C)) - 1) / 4;

template <class C, class Traits, class Allocator>
const C basic_string<C, Traits, Allocator>::_Rep::_S_terminal = C();

// The definition makes the symbol weak, so GCC does not assume that its address is not null.
template <class C, class Traits, class Allocator>
typename basic_string<C, Traits, Allocator>::size_type basic_string<C, Traits, Allocator>::_Rep::_S_empty_rep_storage
    [(sizeof(_Rep_base) + sizeof(C) + sizeof(size_type) - 1) / sizeof(size_type)];

template <class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::assign(const C *text, size_type count)
{
    _M_check_length(this->size(), count, "basic_string::assign");
    if (_M_disjunct(text) || _M_rep()->_M_is_shared()) {
        return _M_replace_safe(size_type(0), this->size(), text, count);
    } else {
        const size_type position = text - _M_data();
        if (position >= count)
            _M_copy(_M_data(), text, count);
        else if (position)
            _M_move(_M_data(), text, count);
        _M_rep()->_M_set_length_and_sharable(count);
        return *this;
    }
}

template <class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::append(size_type count, C value)
{
    if (count) {
        _M_check_length(size_type(0), count, "basic_string::append");
        const size_type length = count + this->size();
        if (length > this->capacity() || _M_rep()->_M_is_shared())
            this->reserve(length);
        _M_assign(_M_data() + this->size(), count, value);
        _M_rep()->_M_set_length_and_sharable(length);
    }
    return *this;
}

template <class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::_Rep::_M_destroy(const Allocator &allocator) throw()
{
    const size_type size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(C);
    RawAllocator(allocator).deallocate(reinterpret_cast<char *>(this), size);
}

template <class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::_M_leak_hard()
{
    if (_M_rep() == &_S_empty_rep())
        return;
    if (_M_rep()->_M_is_shared())
        _M_mutate(0, 0, 0);
    _M_rep()->_M_set_leaked();
}

template <class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::_M_mutate(size_type position, size_type removed, size_type added)
{
    const size_type oldSize = this->size();
    const size_type newSize = oldSize + added - removed;
    const size_type rest = oldSize - position - removed;

    if (newSize > this->capacity() || _M_rep()->_M_is_shared()) {
        const Allocator allocator = get_allocator();
        _Rep *rep = _Rep::_S_create(newSize, this->capacity(), allocator);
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

template <class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::reserve(size_type count)
{
    if (count != this->capacity() || _M_rep()->_M_is_shared()) {
        if (count < this->size())
            count = this->size();
        const Allocator allocator = get_allocator();
        C *copy = _M_rep()->_M_clone(allocator, count - this->size());
        _M_rep()->_M_dispose(allocator);
        _M_data(copy);
    }
}

template <class C, class Traits, class Allocator>
typename basic_string<C, Traits, Allocator>::_Rep *
basic_string<C, Traits, Allocator>::_Rep::_S_create(size_type capacity, size_type oldCapacity,
                                                    const Allocator &allocator)
{
    if (capacity > _S_max_size)
        __throw_length_error("basic_string::_S_create");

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

    void *place = RawAllocator(allocator).allocate(size);
    _Rep *rep = new (place) _Rep;
    rep->_M_capacity = capacity;
    rep->_M_set_sharable();
    return rep;
}

template <class C, class Traits, class Allocator>
C *basic_string<C, Traits, Allocator>::_Rep::_M_clone(const Allocator &allocator, size_type extra)
{
    const size_type requested = this->_M_length + extra;
    _Rep *rep = _Rep::_S_create(requested, this->_M_capacity, allocator);
    if (this->_M_length)
        _M_copy(rep->_M_refdata(), _M_refdata(), this->_M_length);
    rep->_M_set_length_and_sharable(this->_M_length);
    return rep->_M_refdata();
}

template <class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::resize(size_type count, C value)
{
    const size_type length = this->size();
    _M_check_length(length, count, "basic_string::resize");
    if (length < count)
        this->append(count - length, value);
    else if (count < length)
        this->erase(count);
}

template <class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::_M_replace_safe(size_type position,
                                                                                        size_type removed,
                                                                                        const C *text, size_type added)
{
    _M_mutate(position, removed, added);
    if (added)
        _M_copy(_M_data() + position, text, added);
    return *this;
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class FileStream {
public:
    virtual ~FileStream();
    virtual void unknown8();
    virtual int Read(void *data, int size);
    virtual int Write(const void *data, int size);
};

class TrackingLogEntry {
public:
    TrackingLogEntry(const TrackingLogEntry &other);
    void setStringParam(const char *text);
    void save(FileStream &stream);
    void load(FileStream &stream);
    void debug() const;

private:
    enum { PARAMETER_COUNT = 7 };

    struct Parameters {
        int &operator[](int index) { return values[index]; }
        int operator[](int index) const { return values[index]; }

        int values[PARAMETER_COUNT];
    };

    int event;                       // +0
    int timestamp;                   // +4
    int unknown8;
    Parameters parameters;           // +12
    int unknown40;
    int unknown44;
    GameString text;                 // +48
};

// The library has these as shared copies in retail. load() calls the first two in resize() and expands them elsewhere.
// The third is a second caller of assign(), which GCC's inliner takes into account.
template char *GameString::_Rep::_M_clone(const GameAllocator<char> &allocator, size_t extra);
template void GameString::_Rep::_M_dispose(const GameAllocator<char> &allocator);
template GameString &GameString::operator=(const char *text);

void TrackingLogEntry::load(FileStream &stream)
{
    stream.Read(&event, sizeof(event));
    stream.Read(&timestamp, sizeof(timestamp));
    for (int i = 0; i < PARAMETER_COUNT; ++i)
        stream.Read(&parameters[i], sizeof(parameters[i]));
    int length;
    stream.Read(&length, sizeof(length));
    GameString buffer;
    buffer.resize(length);
    if (length > 0) {
        stream.Read(&buffer[0], length);
        text = &buffer[0];
    }
}
