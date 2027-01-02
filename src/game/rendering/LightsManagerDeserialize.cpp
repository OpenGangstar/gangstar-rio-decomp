// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=1130
//
// LightsManager::deserialize reads the list of the light zones and loads each zone.
//
// The limit of the inliner is fitted (1,080 to 1,185 give the same bytes). It stands for retail's larger file, in which GCC used up its
// limit for the growth of a file. It decides which calls of the string constructor, push_back() and the destructors stay.

typedef __SIZE_TYPE__ size_t;

extern "C" char *strtok(char *text, const char *delimiters);

void CustomFree(void *memory, int type);
void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new[](size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 2); }
inline void *operator new(size_t, void *place) throw() { return place; }

int exchangeAndAdd(int *value, int change); // both unnamed in retail
void atomicAdd(int *value, int change);

// The parts of libstdc++ 4.4 that this function instantiates. The helper calls follow the library, because they decide
// GCC's inlining and numbering. Functions without a body stay calls in retail.
namespace std {

void __throw_logic_error(const char *message) __attribute__((noreturn));
void __throw_length_error(const char *message) __attribute__((noreturn));

template<class T> class allocator {
public:
    template<class U> struct rebind {
        typedef allocator<U> other;
    };

    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}

    void deallocate(T *memory, size_t) { ::operator delete(memory); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
};

template<class T> inline bool operator==(const allocator<T> &, const allocator<T> &) { return true; }

template<class T> struct char_traits {
    static void assign(T &destination, const T &source) { destination = source; }
    static size_t length(const T *text) { return __builtin_strlen(text); }
};

template<class T> inline bool isNullPointer(T *pointer) { return pointer == 0; }

template<class C, class Traits, class Allocator> class basic_string {
public:
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        typedef typename Allocator::template rebind<char>::other ByteAllocator;

        static const size_t _S_max_size = ((size_t(-1) - sizeof(_Rep_base)) / sizeof(C) - 1) / 4;
        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }

        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            Traits::assign(this->_M_refdata()[length], C());
        }
        C *_M_refdata() throw() { return reinterpret_cast<C *>(this + 1); }
        C *_M_grab(const Allocator &first, const Allocator &second)
        {
            return (!_M_is_leaked() && first == second) ? _M_refcopy() : _M_clone(first);
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator);
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw();
        C *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&this->_M_refcount, 1);
            return _M_refdata();
        }
        C *_M_clone(const Allocator &allocator, size_t extra = 0);
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}
        C *_M_p;
    };

    static const size_t npos = static_cast<size_t>(-1);

    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    basic_string &operator=(const basic_string &other) { return this->assign(other); }
    basic_string &assign(const basic_string &other);
    basic_string &append(const basic_string &other);
    void reserve(size_t capacity);

    size_t size() const { return _M_rep()->_M_length; }
    size_t capacity() const { return _M_rep()->_M_capacity; }
    const C *c_str() const { return _M_data(); }
    Allocator get_allocator() const { return _M_dataplus; }

private:
    mutable _Alloc_hider _M_dataplus;

    C *_M_data() const { return _M_dataplus._M_p; }
    C *_M_data(C *text) { return (_M_dataplus._M_p = text); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }
    static void _M_copy(C *destination, const C *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*destination, *source);
        else
            __builtin_memcpy(destination, source, count);
    }
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }
    static C *_S_construct(const C *first, const C *last, const Allocator &allocator);
};

template<class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::_Rep::_M_destroy(const Allocator &allocator) throw()
{
    const size_t size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(C);
    ByteAllocator(allocator).deallocate(reinterpret_cast<char *>(this), size);
}

template<class C, class Traits, class Allocator>
typename basic_string<C, Traits, Allocator>::_Rep *
basic_string<C, Traits, Allocator>::_Rep::_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator)
{
    if (capacity > _S_max_size)
        __throw_length_error("basic_string::_S_create");
    const size_t pageSize = 4096;
    const size_t mallocHeader = 4 * sizeof(void *);
    size_t size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
    const size_t adjusted = size + mallocHeader;
    if (adjusted > pageSize && capacity > oldCapacity) {
        const size_t extra = pageSize - adjusted % pageSize;
        capacity += extra / sizeof(C);
        if (capacity > _S_max_size)
            capacity = _S_max_size;
        size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
    }
    void *place = ByteAllocator(allocator).allocate(size);
    _Rep *result = new (place) _Rep;
    result->_M_capacity = capacity;
    result->_M_set_sharable();
    return result;
}

template<class C, class Traits, class Allocator>
C *basic_string<C, Traits, Allocator>::_S_construct(const C *first, const C *last, const Allocator &allocator)
{
    if (first == last && allocator == Allocator())
        return _S_empty_rep()._M_refdata();
    if (__builtin_expect(std::isNullPointer(first) && first != last, 0))
        __throw_logic_error("basic_string::_S_construct NULL not valid");
    const size_t length = last - first;
    _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
    _M_copy(rep->_M_refdata(), first, length);
    rep->_M_set_length_and_sharable(length);
    return rep->_M_refdata();
}

template<class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator>::basic_string(const C *text, const Allocator &allocator)
    : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator), allocator) {}

template<class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator>::basic_string(const basic_string &other)
    : _M_dataplus(other._M_rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator()), other.get_allocator()) {}

template<class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::assign(const basic_string &other)
{
    if (_M_rep() != other._M_rep()) {
        const Allocator allocator = this->get_allocator();
        C *copy = other._M_rep()->_M_grab(allocator, other.get_allocator());
        _M_rep()->_M_dispose(allocator);
        _M_data(copy);
    }
    return *this;
}

template<class C, class Traits, class Allocator> inline void basic_string<C, Traits, Allocator>::reserve(size_t wanted)
{
    if (wanted != this->capacity() || _M_rep()->_M_is_shared()) {
        if (wanted < this->size())
            wanted = this->size();
        const Allocator allocator = get_allocator();
        C *copy = _M_rep()->_M_clone(allocator, wanted - this->size());
        _M_rep()->_M_dispose(allocator);
        _M_data(copy);
    }
}

template<class C, class Traits, class Allocator>
inline basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::append(const basic_string &other)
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

template<class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> operator+(const basic_string<C, Traits, Allocator> &first,
                                             const basic_string<C, Traits, Allocator> &second)
{
    basic_string<C, Traits, Allocator> text(first);
    text.append(second);
    return text;
}

}

namespace __gnu_cxx {

template<class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : _M_current(pointer) {}
    __typeof__(*Pointer()) &operator*() const { return *_M_current; }
    const Pointer &base() const { return _M_current; }

private:
    Pointer _M_current;
};

template<class Pointer, class Container>
inline int operator-(const __normal_iterator<Pointer, Container> &first, const __normal_iterator<Pointer, Container> &second)
{
    return first.base() - second.base();
}

}

namespace std {

template<class T> inline void _Destroy(T *object) { object->~T(); }

template<class Iterator> inline void _Destroy(Iterator first, Iterator last)
{
    for (; first != last; ++first)
        std::_Destroy(&*first);
}
template<class Iterator, class T> inline void _Destroy(Iterator first, Iterator last, allocator<T> &)
{
    _Destroy(first, last);
}

template<class Input, class Output> Output copy_backward(Input first, Input last, Output result);
template<class Iterator, class T> void fill(Iterator first, Iterator last, const T &value);
template<class Iterator, class T, class Allocator>
void __uninitialized_fill_n_a(Iterator first, size_t count, const T &value, Allocator &allocator);
template<class Input, class Output, class Allocator>
Output __uninitialized_move_a(Input first, Input last, Output result, Allocator &allocator);

template<class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : public Allocator {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;

        _Vector_impl() : Allocator(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    Allocator &_M_get_Tp_allocator() { return *static_cast<Allocator *>(&this->_M_impl); }
    _Vector_base() : _M_impl() {}
    ~_Vector_base()
    {
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
    }

    _Vector_impl _M_impl;

    T *_M_allocate(size_t count);
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }
};

template<class T, class Allocator = allocator<T> > class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> _Base;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : _Base() {}
    ~vector() { std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, _M_get_Tp_allocator()); }

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    void resize(size_t count, T value = T());
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    const T &operator[](size_t index) const { return *(this->_M_impl._M_start + index); }
    void insert(iterator position, size_t count, const T &value) { _M_fill_insert(position, count, value); }
    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

protected:
    using _Base::_M_allocate;
    using _Base::_M_deallocate;
    using _Base::_M_get_Tp_allocator;

    void _M_insert_aux(iterator position, const T &value);
    void _M_fill_insert(iterator position, size_t count, const T &value);
    size_t _M_check_len(size_t count, const char *message) const;
};

template<class T, class Allocator> void vector<T, Allocator>::_M_insert_aux(iterator position, const T &value)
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
        newFinish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), newStart, _M_get_Tp_allocator());
        ++newFinish;
        newFinish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, newFinish, _M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, _M_get_Tp_allocator());
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}

template<class T, class Allocator>
void vector<T, Allocator>::_M_fill_insert(iterator position, size_t count, const T &value)
{
    if (count == 0)
        return;
    if (size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_finish) >= count) {
        T copy = value;
        const size_t after = end() - position;
        T *oldFinish(this->_M_impl._M_finish);
        if (after > count) {
            std::__uninitialized_move_a(this->_M_impl._M_finish - count, this->_M_impl._M_finish, this->_M_impl._M_finish,
                                        _M_get_Tp_allocator());
            this->_M_impl._M_finish += count;
            std::copy_backward(position.base(), oldFinish - count, oldFinish);
            std::fill(position.base(), position.base() + count, copy);
        } else {
            std::__uninitialized_fill_n_a(this->_M_impl._M_finish, count - after, copy, _M_get_Tp_allocator());
            this->_M_impl._M_finish += count - after;
            std::__uninitialized_move_a(position.base(), oldFinish, this->_M_impl._M_finish, _M_get_Tp_allocator());
            this->_M_impl._M_finish += after;
            std::fill(position.base(), oldFinish, copy);
        }
    } else {
        const size_t length = _M_check_len(count, "vector::_M_fill_insert");
        const size_t before = position - begin();
        T *newStart(this->_M_allocate(length));
        T *newFinish(newStart);
        std::__uninitialized_fill_n_a(newStart + before, count, value, _M_get_Tp_allocator());
        newFinish = 0;
        newFinish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), newStart, _M_get_Tp_allocator());
        newFinish += count;
        newFinish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, newFinish, _M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, _M_get_Tp_allocator());
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}

}

template<class T> class GameAllocator : public std::allocator<T> {
public:
    template<class U> struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &other) throw() : std::allocator<T>(other) {}

    T *allocate(size_t count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

struct TimedValues;

class LightZoneInfo {
public:
    LightZoneInfo();
    LightZoneInfo(const LightZoneInfo &other);
    ~LightZoneInfo();
    void deserialize(GameString file);

    int unknown_00;
    GameString name;
    bool unknown_08;
    std::vector<GameString> lightNames;
    std::vector<TimedValues> times;
    bool unknown_24;
};

class FileStream {
public:
    FileStream(const char *name, int flags);
    virtual ~FileStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    int Size();
    bool isOpened() const { return isOpen; }

private:
    bool isOpen;
    unsigned char unknown_08[1396];
};

class LightsManager {
public:
    void deserialize();

private:
    std::vector<LightZoneInfo> zones;
    bool unknown_0c;
    float unknown_10;
};

// Stand-ins for the other users of these members in retail's file: LightZoneInfo also appends, copies and resizes strings there.
// Without them GCC expands the members before it estimates the branches.
template GameString &GameString::append(const GameString &);
template void GameString::_M_copy(char *, const char *, size_t);
template void GameString::reserve(size_t);
template void std::vector<GameString>::insert(iterator, size_t, const GameString &);

// getLine() and addLine() are inferred. "used" is a stand-in for a second caller: it makes GCC expand them late, which decides the
// stack slots of the allocators and the order of two comparisons. Both are needed.
__attribute__((used)) static inline GameString getLine(const std::vector<GameString> &lines, int index)
{
    return lines[index];
}

__attribute__((used)) static inline void addLine(std::vector<GameString> &lines, const GameString &prefix, const char *line)
{
    lines.push_back(prefix + GameString(line));
}

void LightsManager::deserialize()
{
    std::vector<GameString> files;
    files.push_back("./LightZones.lzl");
    std::vector<GameString> lines;
    char *text = 0;
    for (int i = 0; static_cast<unsigned int>(i) < files.size(); ++i) {
        FileStream file(files[i].c_str(), 1);
        if (file.isOpened()) {
            const int size = file.Size();
            text = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Lights/LightsManager.cpp", 1266) char[size + 1];
            text[size] = '\0';
            file.Read(text, size);
            file.Close();
            break;
        }
    }
    if (!text)
        return;

    char *line = strtok(text, "\n");
    GameString prefix("./");
    while (line) {
        const size_t length = __builtin_strlen(line);
        if (line[length - 1] == '\r')
            line[length - 1] = '\0';
        addLine(lines, prefix, line);
        line = strtok(0, "\n");
    }
    if (text)
        delete text;
    zones.resize(lines.size());
    for (int i = 0; static_cast<unsigned int>(i) < lines.size(); ++i) {
        zones[i].deserialize(getLine(lines, i));
        zones[i].unknown_24 = false;
    }
}
