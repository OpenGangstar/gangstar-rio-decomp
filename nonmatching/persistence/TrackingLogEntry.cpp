// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished TrackingLogEntry::load: 2036 bytes against 2040 in retail.
// The header copies of retail are explained: size(), capacity() and the reference tests read through the base class
// of _Rep, the other functions through _Rep, so GCC keeps two registers (this gave the match of setStringParam). What
// still differs: retail leaves the call of _M_set_length_and_sharable once more at the end of the shrinking path of
// resize(), the variant here joins it with the growing path; and retail tests the capacity before the reference count
// in assign(), with the count as the fall-through. The attribute "used" stands for the library's own copies.
// The other functions match in src/game/persistence/TrackingLogEntry.cpp and TrackingLogEntrySetStringParam.cpp.
//
// One statistic of the tracking log: an event number, up to seven numbers and a text. The event names come from debug().
// Members named unknown have no known meaning.

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);

extern "C" {
void *memcpy(void *target, const void *source, unsigned int size);
void *memmove(void *target, const void *source, unsigned int size);
void *memset(void *target, int value, unsigned int size);
unsigned int strlen(const char *text);
int printf(const char *format, ...);
int puts(const char *text);
}

// The next three are unnamed in the retail symbol table.
int exchangeAndAdd(volatile int *value, int amount);
void atomicAdd(volatile int *value, int amount);
void throwLengthError(const char *message) __attribute__((noreturn));

inline void *operator new(unsigned int, void *memory) throw() { return memory; }

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class C> struct char_traits {
    static void assign(C &target, const C &source) { target = source; }
    static unsigned int length(const C *text) { return strlen(text); }
    static C *copy(C *target, const C *source, unsigned int count)
    {
        return static_cast<C *>(memcpy(target, source, count));
    }
    static C *move(C *target, const C *source, unsigned int count)
    {
        return static_cast<C *>(memmove(target, source, count));
    }
    static C *assign(C *target, unsigned int count, C value)
    {
        return static_cast<C *>(memset(target, value, count));
    }
};

template <class T> inline const T &max(const T &a, const T &b)
{
    if (a < b)
        return b;
    return a;
}

// The subset of the libstdc++ copy-on-write string that is used here.
template <class C, class Traits, class Allocator> class basic_string {
public:
    typedef unsigned int size_type;

    basic_string() : pointer(_Rep::_S_empty_rep()._M_refdata()) {}
    basic_string(const basic_string &other) : pointer(other._M_rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { _M_rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const C *text) { return assign(text); }
    C &operator[](size_type position)
    {
        _M_leak();
        return pointer[position];
    }

    size_type size() const { return _M_header()->_M_length; }
    size_type capacity() const { return _M_header()->_M_capacity; }
    bool empty() const { return size() == 0; }
    const C *c_str() const { return pointer; }

    basic_string &assign(const C *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const C *text, size_type count)
    {
        const size_type length = size();
        _M_check_length(length, count, "basic_string::assign");
        if (_M_disjunct(text) || _M_rep()->_M_is_shared())
            return _M_replace_safe(0, length, text, count);
        const size_type position = text - pointer;
        if (position >= count)
            _M_copy(pointer, text, count);
        else if (position)
            _M_move(pointer, text, count);
        _M_rep()->_M_set_length_and_sharable(count);
        return *this;
    }

    void resize(size_type count) { resize(count, C()); }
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
            _M_assign(pointer + size(), count, value);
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
            const Allocator allocator = Allocator();
            C *const copy = _M_rep()->_M_clone(allocator, count - size());
            _M_rep()->_M_dispose(allocator);
            pointer = copy;
        }
    }

private:
    struct _Rep_base {
        size_type _M_length;
        size_type _M_capacity;
        int _M_refcount;

        bool _M_is_shared() const { return this->_M_refcount > 0; }
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
    };

    struct _Rep : _Rep_base {

        static const size_type _S_max_size = 0x3ffffffc;
        static size_type _S_empty_rep_storage[];

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        void _M_set_leaked() { this->_M_refcount = -1; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_type length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            Traits::assign(this->_M_refdata()[length], C());
        }
        C *_M_refdata() { return reinterpret_cast<C *>(this + 1); }
        C *_M_grab(const Allocator &first, const Allocator &)
        {
            return !this->_M_is_leaked() ? _M_refcopy() : _M_clone(first);
        }
        C *_M_refcopy()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&this->_M_refcount, 1);
            return this->_M_refdata();
        }

        __attribute__((used)) static _Rep *_S_create(size_type capacity, size_type oldCapacity, const Allocator &)
        {
            if (capacity > _S_max_size)
                throwLengthError("basic_string::_S_create");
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
            _Rep *const rep = static_cast<_Rep *>(CustomAlloc(size));
            rep->_M_capacity = capacity;
            rep->_M_set_sharable();
            return rep;
        }

        __attribute__((used)) C *_M_clone(const Allocator &allocator, size_type extra = 0);
        __attribute__((used)) void _M_dispose(const Allocator &);
        void _M_destroy(const Allocator &) { CustomFree(this, 0); }
    };

    _Rep_base *_M_header() const { return &reinterpret_cast<_Rep_base *>(pointer)[-1]; }
    _Rep *_M_rep() const { return static_cast<_Rep *>(_M_header()); }
    void _M_check_length(size_type removed, size_type added, const char *message) const
    {
        if (_Rep::_S_max_size - (static_cast<const _Rep_base *>(_M_rep())->_M_length - removed) < added)
            throwLengthError(message);
    }
    bool _M_disjunct(const C *text) const { return text < pointer || pointer + size() < text; }

    __attribute__((used)) static void _M_copy(C *target, const C *source, size_type count)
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

    void _M_leak()
    {
        if (!_M_header()->_M_is_leaked())
            _M_leak_hard();
    }
    void _M_leak_hard()
    {
        if (_M_rep() == &_Rep::_S_empty_rep())
            return;
        if (_M_header()->_M_is_shared())
            _M_mutate(0, 0, 0);
        _M_rep()->_M_set_leaked();
    }

    __attribute__((used)) basic_string &_M_replace_safe(size_type position, size_type removed, const C *text, size_type added)
    {
        _M_mutate(position, removed, added);
        if (added)
            _M_copy(pointer + position, text, added);
        return *this;
    }
    void _M_mutate(size_type position, size_type removed, size_type added)
    {
        const size_type oldSize = size();
        const size_type newSize = oldSize + added - removed;
        const size_type rest = oldSize - position - removed;
        if (newSize > capacity() || _M_header()->_M_is_shared()) {
            const Allocator allocator = Allocator();
            _Rep *const rep = _Rep::_S_create(newSize, capacity(), allocator);
            if (position)
                _M_copy(rep->_M_refdata(), pointer, position);
            if (rest)
                _M_copy(rep->_M_refdata() + position + added, pointer + position + removed, rest);
            _M_rep()->_M_dispose(allocator);
            pointer = rep->_M_refdata();
        } else if (rest && removed != added) {
            _M_move(pointer + position + added, pointer + position + removed, rest);
        }
        _M_rep()->_M_set_length_and_sharable(newSize);
    }

    C *pointer;
};

template <class C, class Traits, class Allocator>
C *basic_string<C, Traits, Allocator>::_Rep::_M_clone(const Allocator &allocator, size_type extra)
{
    const size_type requested = this->_M_length + extra;
    _Rep *const rep = _S_create(requested, this->_M_capacity, allocator);
    if (this->_M_length)
        _M_copy(rep->_M_refdata(), this->_M_refdata(), this->_M_length);
    rep->_M_set_length_and_sharable(this->_M_length);
    return rep->_M_refdata();
}

template <class C, class Traits, class Allocator>
inline void basic_string<C, Traits, Allocator>::_Rep::_M_dispose(const Allocator &allocator)
{
    if (__builtin_expect(this != &_S_empty_rep(), false))
        if (exchangeAndAdd(&this->_M_refcount, -1) <= 0)
            _M_destroy(allocator);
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
    enum { PARAMETER_COUNT = 7, MAX_TEXT_LENGTH = 128 };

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
