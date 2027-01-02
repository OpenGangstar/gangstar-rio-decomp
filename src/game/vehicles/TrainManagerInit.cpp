// FLAGS: -O3 -fno-ipa-cp -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=900
// TrainManager::init: reads the names of the train paths and creates the trains. The library containers follow libstdc++
// of GCC 4.4.3 and are written out, because retail expands the editing of the path name and the growth of the vector of paths.
//
// What the exact code depends on (each stand-in was removed once after the match, and every removal changes the code):
// - Retail expands TrainPath::read() late. Its own copy still calls _M_mutate() where init() has it expanded, so that
//   call was there when GCC estimated the branches.
// - -fno-ipa-cp is a fitted flag. Without it GCC makes a copy of _M_mutate() for the constant last argument and counts its
//   calls as too rare; retail calls the plain function.
// - The limit for the unit is fitted and stands for the size of retail's file. 900 and 910 match, 890 and 920 do not.
// - The end of the text of a new string comes from a helper that is expanded late and tests for null first.
// - _S_construct() also compares the allocators, as in libstdc++, and getInstance() returns a local pointer.
// - The test of the byte swap is "== 0", as in src/game/core/Endian.cpp.

typedef __SIZE_TYPE__ size_t;

extern "C" {
void *memcpy(void *destination, const void *source, size_t size);
void *memset(void *destination, int value, size_t size);
size_t strlen(const char *text);
}

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);

inline void *operator new(size_t, void *place) throw() { return place; }
inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

template <class T>
class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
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

template <class Pointer, class Container>
class __normal_iterator {
public:
    typedef __PTRDIFF_TYPE__ difference_type;

    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }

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
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <class T>
inline T *copy_backward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class Char>
struct char_traits {
    static void assign(Char &destination, const Char &source) { destination = source; }
    static size_t length(const Char *text) { return strlen(text); }
    static Char *move(Char *destination, const Char *source, size_t count)
    {
        return static_cast<Char *>(__builtin_memmove(destination, source, count));
    }
    static Char *copy(Char *destination, const Char *source, size_t count)
    {
        return static_cast<Char *>(__builtin_memcpy(destination, source, count));
    }
    static Char *assign(Char *destination, size_t count, Char value)
    {
        return static_cast<Char *>(memset(destination, value, count));
    }
};

template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;

        static const size_t _S_max_size = (((size_t(-1) - 12) / sizeof(Char)) - 1) / 4;
        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Alloc &);

        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_leaked() { this->_M_refcount = -1; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            this->_M_refdata()[length] = Char();
        }
        void _M_dispose(const Alloc &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&this->_M_refcount, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc())
        : _M_dataplus(_S_construct(text, _S_end(text), allocator), allocator)
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    size_t size() const { return _M_rep()->_M_length; }
    size_t capacity() const { return _M_rep()->_M_capacity; }
    const Char *c_str() const { return _M_data(); }
    Char *begin()
    {
        _M_leak();
        return _M_data();
    }
    void resize(size_t count, Char value);
    void resize(size_t count) { this->resize(count, Char()); }
    basic_string &append(size_t count, Char value);
    void reserve(size_t count);
    Alloc get_allocator() const { return _M_dataplus; }

private:
    // Inferred helper: the library has this choice in the constructor. "used" is a stand-in that has GCC expand it late.
    __attribute__((used)) static const Char *_S_end(const Char *text)
    {
        if (!text)
            return text + size_t(-1);
        return text + Traits::length(text);
    }
    static Char *_S_construct(const Char *first, const Char *last, const Alloc &allocator);
    static void _M_copy(Char *destination, const Char *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*destination, *source);
        else
            Traits::copy(destination, source, count);
    }
    static void _M_move(Char *destination, const Char *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*destination, *source);
        else
            Traits::move(destination, source, count);
    }
    static void _S_copy_chars(Char *destination, const Char *first, size_t count) { _M_copy(destination, first, count); }
    static void _M_assign(Char *destination, size_t count, Char value)
    {
        if (count == 1)
            Traits::assign(*destination, value);
        else
            Traits::assign(destination, count, value);
    }
    size_t max_size() const { return _Rep::_S_max_size; }
    void _M_check_length(size_t removed, size_t added, const char *message) const
    {
        if (this->max_size() - (this->size() - removed) < added)
            __throw_length_error(message);
    }
    void _M_leak()
    {
        if (!_M_rep()->_M_is_leaked())
            _M_leak_hard();
    }
    void _M_leak_hard();
    void _M_mutate(size_t position, size_t oldLength, size_t newLength);
    Char *_M_data() const { return _M_dataplus._M_p; }
    Char *_M_data(Char *text) { return (_M_dataplus._M_p = text); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    mutable _Alloc_hider _M_dataplus;
};

template <class Char, class Traits, class Alloc>
typename basic_string<Char, Traits, Alloc>::_Rep *basic_string<Char, Traits, Alloc>::_Rep::_S_create(size_t capacity, size_t oldCapacity, const Alloc &)
{
    if (capacity > _S_max_size)
        __throw_length_error("basic_string::_S_create");
    const size_t pageSize = 4096;
    const size_t mallocHeaderSize = 4 * sizeof(void *);
    if (capacity > oldCapacity && capacity < 2 * oldCapacity)
        capacity = 2 * oldCapacity;
    size_t size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
    const size_t adjustedSize = size + mallocHeaderSize;
    if (adjustedSize > pageSize && capacity > oldCapacity) {
        const size_t extra = pageSize - adjustedSize % pageSize;
        capacity += extra / sizeof(Char);
        if (capacity > _S_max_size)
            capacity = _S_max_size;
        size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
    }
    _Rep *const rep = static_cast<_Rep *>(CustomAlloc(size));
    rep->_M_capacity = capacity;
    rep->_M_set_sharable();
    return rep;
}

template <class Char, class Traits, class Alloc>
void basic_string<Char, Traits, Alloc>::resize(size_t count, Char value)
{
    const size_t size = this->size();
    _M_check_length(size, count, "basic_string::resize");
    if (size < count)
        this->append(count - size, value);
    else if (count < size)
        this->_M_mutate(count, size - count, size_t(0));
}

template <class Char, class Traits, class Alloc>
basic_string<Char, Traits, Alloc> &basic_string<Char, Traits, Alloc>::append(size_t count, Char value)
{
    if (count) {
        _M_check_length(size_t(0), count, "basic_string::append");
        const size_t length = count + this->size();
        if (length > this->capacity() || _M_rep()->_M_is_shared())
            this->reserve(length);
        _M_assign(_M_data() + this->size(), count, value);
        _M_rep()->_M_set_length_and_sharable(length);
    }
    return *this;
}

template <class Char, class Traits, class Alloc>
Char *basic_string<Char, Traits, Alloc>::_S_construct(const Char *first, const Char *last, const Alloc &allocator)
{
    if (first == last && allocator == Alloc())
        return _Rep::_S_empty_rep()._M_refdata();
    if (__builtin_expect(first == 0 && first != last, 0))
        __throw_logic_error("basic_string::_S_construct NULL not valid");
    const size_t count = size_t(last - first);
    _Rep *const rep = _Rep::_S_create(count, size_t(0), allocator);
    _S_copy_chars(rep->_M_refdata(), first, count);
    rep->_M_set_length_and_sharable(count);
    return rep->_M_refdata();
}

template <class Char, class Traits, class Alloc>
void basic_string<Char, Traits, Alloc>::_M_leak_hard()
{
    if (_M_rep() == &_Rep::_S_empty_rep())
        return;
    if (_M_rep()->_M_is_shared())
        _M_mutate(0, 0, 0);
    _M_rep()->_M_set_leaked();
}

template <class Char, class Traits, class Alloc>
void basic_string<Char, Traits, Alloc>::_M_mutate(size_t position, size_t oldLength, size_t newLength)
{
    const size_t oldSize = this->size();
    const size_t newSize = oldSize + newLength - oldLength;
    const size_t moved = oldSize - position - oldLength;
    if (newSize > this->capacity() || _M_rep()->_M_is_shared()) {
        const Alloc allocator = get_allocator();
        _Rep *const rep = _Rep::_S_create(newSize, this->capacity(), allocator);
        if (position)
            _M_copy(rep->_M_refdata(), _M_data(), position);
        if (moved)
            _M_copy(rep->_M_refdata() + position + newLength, _M_data() + position + oldLength, moved);
        _M_rep()->_M_dispose(allocator);
        _M_data(rep->_M_refdata());
    } else if (moved && oldLength != newLength) {
        _M_move(_M_data() + position + newLength, _M_data() + position + oldLength, moved);
    }
    _M_rep()->_M_set_length_and_sharable(newSize);
}

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;

        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&this->_M_impl); }
    const Alloc &_M_get_Tp_allocator() const { return *static_cast<const Alloc *>(&this->_M_impl); }
    T *_M_allocate(size_t count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class InputIterator, class ForwardIterator, class Alloc>
inline ForwardIterator __uninitialized_move_a(InputIterator first, InputIterator last, ForwardIterator result, Alloc &allocator)
{
    ForwardIterator current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class T, class Alloc>
inline void _Destroy(T *first, T *last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class T, class Alloc>
inline void _Destroy(T **, T **, Alloc &)
{
}

template <class T, class Alloc = GameAllocator<T> >
class vector : protected _Vector_base<T, Alloc> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    size_t max_size() const { return this->_M_get_Tp_allocator().max_size(); }
    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    void _M_insert_aux(iterator position, const T &value);
};

template <class T, class Alloc>
void vector<T, Alloc>::_M_insert_aux(iterator position, const T &value)
{
    if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
        this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
        ++this->_M_impl._M_finish;
        T copy = value;
        std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
        *position.base() = copy;
        return;
    }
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

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;
// Stand-ins for the shared copies of retail: GCC expands these two late, and the last call of _M_dispose() stays a call.
extern template void String::_Rep::_M_dispose(const GameAllocator<char> &);
extern template String::basic_string(const char *, const GameAllocator<char> &);

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    T X;
    T Y;
    T Z;
};
}
}

namespace vox {
class EmitterHandle {
public:
    EmitterHandle(const EmitterHandle &other);
    virtual ~EmitterHandle();

private:
    long long unknown_08[4];
};

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};
}

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    // "used" stands for the shared copy of this function that retail holds.
    __attribute__((used)) static SoundManager *getInstance()
    {
        SoundManager *manager = s_soundManager;
        if (!manager) {
            manager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(vox::VoxEngine::GetVoxEngine());
            s_soundManager = manager;
        }
        return manager;
    }
    vox::EmitterHandle getEmitter(const char *name, const glitch::core::vector3d<float> *position);

    static SoundManager *s_soundManager;

private:
    unsigned char unknown_000[344];
};

class LevelObject;
class Path;
class EngineCar;

class GameObjectManager {
public:
    static GameObjectManager sGom;

    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
};

namespace std {
// Retail calls the shared copies of these.
template <>
size_t vector<Path *>::size() const;
template <>
size_t vector<vox::EmitterHandle>::_M_check_len(size_t count, const char *message) const;
template <>
vox::EmitterHandle *__uninitialized_move_a(vox::EmitterHandle *first, vox::EmitterHandle *last,
                                           vox::EmitterHandle *result, GameAllocator<vox::EmitterHandle> &allocator);
}
namespace __gnu_cxx {
template <>
int operator-(const __normal_iterator<vox::EmitterHandle *, std::vector<vox::EmitterHandle> > &left,
              const __normal_iterator<vox::EmitterHandle *, std::vector<vox::EmitterHandle> > &right);
}

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char *destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char *source, unsigned long long size) = 0;
};

class StreamReader {
public:
    static bool readStringEx(IStreamBase *stream, char *text, unsigned long long length);
};

// Partial interface; the names of the virtual functions are inferred.
class FileSystemBase {
public:
    static FileSystemBase *s_fileSystemBase;

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void close(IStreamBase *&stream);
    virtual void unknown_18();
    virtual IStreamBase *open(const char *name);
};

namespace Endian {
// Retail holds instances of this as SwapFromLittleToSystem; the name here is inferred.
template <class T>
inline void swapInline(T *value)
{
    int one = 1;
    if (*reinterpret_cast<char *>(&one) == 0) {
        unsigned char *first = reinterpret_cast<unsigned char *>(value);
        unsigned char *last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}
}

template <class T>
inline void readValue(IStreamBase *stream, T &value)
{
    stream->read(reinterpret_cast<unsigned char *>(&value), sizeof(value));
    Endian::swapInline(&value);
}

// The code of TrainPath is in src/game/world/Data.cpp, where both functions match. The pragma is a stand-in for the
// shared copies that the linker dropped from this file: GCC may expand the inline functions below, but emits no code for them.
#pragma interface

namespace Data {
class TrainPath {
public:
    virtual void finalize();
    // "used" is a stand-in for the table of virtual functions, which keeps a copy of read() in retail. GCC therefore
    // expands it late and counts how often its calls run from the loop in init().
    __attribute__((used)) virtual void read(IStreamBase *stream)
    {
        unsigned int nameLength;
        readValue(stream, nameLength);
        name.resize(nameLength);
        StreamReader::readStringEx(stream, name.begin(), nameLength);
    }

    String name;
};
}

class TrainManager {
public:
    bool init();
    void createAllTrains();

private:
    // All member names are inferred.
    std::vector<Path *> paths;
    std::vector<EngineCar *> trains;
    std::vector<vox::EmitterHandle> sounds;
    bool initialized;
};

bool TrainManager::init()
{
    if (initialized)
        return initialized;
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open("./TrainPath.pyarray");
    int count;
    readValue(stream, count);
    Data::TrainPath data;
    for (int i = 0; i < count; ++i) {
        data.TrainPath::read(stream);
        const String name(data.name.c_str());
        paths.push_back(
            reinterpret_cast<Path *>(GameObjectManager::sGom.GetGameObjectByName(name.c_str(), false)));
        sounds.push_back(SoundManager::getInstance()->getEmitter("sfx_monorail_ride_loop", 0));
    }
    FileSystemBase::s_fileSystemBase->close(stream);
    createAllTrains();
    initialized = true;
    return true;
}
