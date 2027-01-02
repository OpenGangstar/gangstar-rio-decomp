// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining --param inline-unit-growth=0 --param large-unit-insns=581
#ifndef GAME_RENDERING_LIGHTZONEINFO_H
#define GAME_RENDERING_LIGHTZONEINFO_H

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
    static int compare(const T *first, const T *second, size_t count) { return __builtin_memcmp(first, second, count); }
    static size_t length(const T *text) { return __builtin_strlen(text); }
};

template<class C, class Traits, class Allocator> class basic_string {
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
        C *_M_clone(const Allocator &allocator, size_t extra = 0);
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

    size_t size() const { return _M_rep()->_M_length; }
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

private:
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

template<class Iterator, class Allocator> inline void _Destroy(Iterator first, Iterator last, Allocator &)
{
    for (; first != last; ++first)
        std::_Destroy(&*first);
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
    void resize(size_t count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(this->_M_impl._M_start + count);
        else
            insert(end(), count - size(), value);
    }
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
            this->_M_impl._M_end_of_storage = this->_M_impl._M_start + length;
        } else if (size() >= length) {
            std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), this->_M_get_Tp_allocator());
        } else {
            std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), this->_M_impl._M_start);
            std::__uninitialized_copy_a(other._M_impl._M_start + size(), other._M_impl._M_finish, this->_M_impl._M_finish,
                                        this->_M_get_Tp_allocator());
        }
        this->_M_impl._M_finish = this->_M_impl._M_start + length;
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

    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

}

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

template<class T> class vector4d;

template<class T> void heapsort(T *elements, int count);

}

namespace video {

class SColor;

}

}

class DataStream;
class ZonePostEffectsParam;
class SpecValues;

struct LightValues {
    LightValues();

    bool enabled; // name inferred
    int first;
    int second;
    int third;
    glitch::core::vector3d<float> position;
};

struct CubeMapValues {
    int unknown_00[5];
};

struct SkyBoxColors {
    int unknown_00[14];
};

struct ZoneColor {
    int unknown_00[4];
};

struct ZoneEffects {
    int unknown_00[7];
};

// Settings of the zone for one time of the day.
struct TimedValues {
    TimedValues();
    void serialize(DataStream &stream, const std::vector<GameString> &names);
    void deserialize(DataStream &stream, int version);
    void copyParams(const TimedValues &other);
#ifdef LIGHT_ZONE_TIMED_VALUES_COPY
    TimedValues(const TimedValues &other);
#endif

    int hour; // both names inferred
    long long time;
    std::vector<LightValues> lights;
    bool unknown_1c;
    int unknown_20;
    ZoneColor unknown_24;
    float unknown_34;
    float unknown_38;
    float unknown_3c;
    float unknown_40;
    float unknown_44;
    float unknown_48;
    float unknown_4c;
    float unknown_50;
    float unknown_54;
    float unknown_58;
    float unknown_5c;
    float unknown_60;
    float unknown_64;
    float unknown_68;
    SkyBoxColors skyBox;
    CubeMapValues cubeMap;
    ZoneEffects unknown_b8;
};

class LightZoneInfo {
public:
    LightZoneInfo();

    bool serialize(GameString &file);
    void deserialize(GameString file);
    void addLight(std::string name);
    void renameLight(int index, std::string name);
    void deleteLight(int index);
    int addTime(int hour);
    int removeTime(int index);

private:
    int unknown_00;
    GameString name;
    bool unknown_08;
    std::vector<GameString> lightNames;
    std::vector<TimedValues> times;
    bool unknown_24;
};

#endif


namespace std {

template<> LightValues *_Vector_base<LightValues, allocator<LightValues> >::_M_allocate(size_t count);
template<> void vector<GameString>::push_back(const GameString &value);

}

// Not matching: same size (772 bytes); 16 words differ. The loop compares "cmp r5, r9; beq" where retail has
// "cmp r9, r5; bls", min() compares r4 with r7 in the other order, the capacity test is swapped too, and the
// spill slots sp+8 and sp+12 are exchanged. Six forms tried.
// Cause: the inliner takes _M_dispose() at the early returns first, then the one at the final release, then
// _M_insert_aux(). Retail needs _M_insert_aux() before the final release and the limit right after it. No limit gives
// that order here: the estimated growth of _M_insert_aux() is too large.
// With early inlining and large-unit-insns=350 the string comparisons are exact, but the insertion into the vector
// gets other registers (776 bytes). Keeping _M_insert_aux() for the late inliner repairs that and loses the rest.
// With LightZoneInfoLibrary.h, early inlining and __attribute__((used)) on push_back() and _M_insert_aux(), everything
// matches except that retail calls _M_dispose() at the last release of newName (780 bytes). Retail expanded
// _M_insert_aux() late although its budget no longer allowed _M_dispose(); no combination of limits gives both.
// Round 9 (limit reached): in one file with renameLight() and LightZoneInfoLibrary.h, with early inlining, an explicit
// instance of _Vector_base<LightValues>::_M_allocate(), __attribute__((used)) on push_back() and large-unit-insns from
// 570 to 650, renameLight() matches and addLight() makes the same calls as retail (776 bytes). What is left are the
// registers of the growth part: retail needs a frequency of 682 for the call of _M_check_len() and 46 for the blocks
// after it, which GCC gives only when _M_insert_aux() is expanded after the branch prediction; here all of them have
// 46. With only the growing half of _M_insert_aux() and large-unit-insns=460 all have 682: 772 bytes, 31 words differ,
// only r9/fp, r2/r3 and the two spill slots.
// A scratch copy with the original <string> and <vector> and early inlining gives the loop test and min() exactly, so
// those words come from the flags and not from the layers of the library. Its size is 772 bytes at large-unit-insns=295
// to 310, but it expands _M_dispose() at the last release and not at the early returns, the reverse of retail, and it
// spills the address of times[i].lights, where retail spills the message and the factor of the division. A second
// caller of push_back() and max-inline-insns-auto=110 expand _M_insert_aux() late and leave both differences.
// Round 10, five attempts in scratch copies with the original <string> and <vector>, early inlining, and explicit
// instances of _M_dispose(), push_back(), _M_check_len() and __uninitialized_move_a(): at large-unit-insns=690 to 710
// the calls are those of retail, in the same order, and everything up to +0x00f4 and after the growth part is exact
// (157 of 193 words in place, 194 words). The explicit instance of _M_dispose() is what keeps its last call.
// The rest is the growth part, as in round 9: GCC expands _M_insert_aux() early, so _M_check_len() gets a frequency of
// 46 instead of 682 and the registers differ. Its size is between 100 and 102; below that value of max-inline-insns-auto
// it is never expanded, and above it always early. With a second user it stays a call. What made retail expand its only
// call late is not known.
void LightZoneInfo::addLight(std::string name)
{
    GameString newName(name.c_str());
    if (newName.empty()) {
        glf::Console::Println("Light Name is empty, make sure to press \"enter\" on the name field before pressing the "
                              "create button\n");
        return;
    }
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == newName) {
            glf::Console::Println("Light Name is a duplicate, Light not Created!\n");
            return;
        }
    }
    lightNames.push_back(newName);
    for (int i = 0; static_cast<unsigned int>(i) < times.size(); ++i)
        times[i].lights.push_back(LightValues());
}

void LightZoneInfo::renameLight(int index, std::string name)
{
    GameString newName(name.c_str());
    if (newName.empty()) {
        glf::Console::Println("Light Name is empty, make sure to press \"enter\" on the name field before pressing the "
                              "rename button\n");
        return;
    }
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == newName) {
            glf::Console::Println("Light Name is a duplicate, Light not renamed!\n");
            return;
        }
    }
    lightNames[index] = newName;
}
