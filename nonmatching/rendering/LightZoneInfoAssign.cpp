// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=872
// LightZoneInfo::operator= does not match: 2,484 of 2,452 bytes; TimedValues::operator= is matched in TimedValues.h.
// The calls agree in number: _M_grab() and _M_dispose() are called once each and expanded at the other places.
// Sections of retail:
//   +0x0000..+0x0060  different: the assignment of the name. Here its two calls stay calls; retail expands them.
//   +0x0060..+0x0560  same instructions, other registers; one comparison has its operands swapped (+0x01c0).
//   +0x0560..+0x05c0  different: the loop that assigns the names when the vector grows within its capacity.
//                     Retail keeps the two calls here, this file expands them.
//   +0x05c0..+0x0994  same instructions, other registers, apart from the cold blocks of these two places.
// The inliner takes the calls by frequency. GCC estimates 0.783 for the name and 1.684 for that loop, so the name
// loses. Retail needs an estimate below 0.783 for the loop. __builtin_expect on the test of the size makes the branch
// cold: the calls stay, but the blocks move to the end of the function.
// __attribute__((used)) on _M_grab() and _M_dispose() stands for their copies in other files of retail. The inlining
// limits are fitted; every value from 872 to 936 gives the same code.
// Round 9: an explicit instance or __attribute__((used)) on __copy_m(), on copy() or on operator= of the string does not
// make the second loop lose (2,180 to 4,072 bytes over limits from 700 to 1,100). The copy of the names behind that loop
// is expanded in retail although its frequency is lower, so retail met the two calls of the loop later than all others.
// Round 10: ten attempts (searches of up to 50 limits each), which is four over the limit; the function is closed.
// Scratch copies with the original <string> and <vector> give the second loop a frequency of 0.593, below the 0.783 of
// the name, because vector::operator= uses two instances of __copy_m(): const T * in the first loop, T * in the second.
// The estimate in this file (1.684) is therefore an error of its shorter library layers.
// With explicit instances of _M_grab(), _M_dispose() and operator= of the string and another caller of the copy
// constructor of TimedValues, the order of the calls becomes that of retail. At large-unit-insns=745 the name is
// expanded and the second loop keeps both calls, as in retail, but the copy behind that loop keeps its _M_grab() too
// (464 of 613 words in place, 598 words). At 805 everything is expanded (413 words in place, 648 words). Retail expands
// the copy behind the loop and not the loop, although the inliner rates that _M_grab() worst (3,864 against 1,915 for
// the name). Explicit instances of the copy constructor, get_allocator(), _M_refcopy(), push_back(), _M_insert_aux() and
// extern templates of uninitialized_copy() do not change that. The layers were not carried over into this file.
// Round 14, one attempt of 33 variants: two more layers in copy() give the same 2,484 bytes (limits 872 to 940), and calls
// of size() in place of the written sizes stay calls (816 bytes). Retail's file keeps none of _M_grab(), _M_dispose() or
// __copy_m() for the names, but keeps ~vector(), push_back() and insert() of their vector.
// Round 17, three attempts, no gain. Extern templates of _M_grab() and _M_dispose() give the same code as the marks. With
// them: nine other members of the string, the vector and the copy helpers (45 variants), the two helpers of the second
// loop (48 variants, 2,120 to 2,772 bytes) and six forms of the branches (48 variants) at limits from 745 to 940.
// Round 19, six attempts, no gain; the code is unchanged.
// - The merged file LightsManagerMergedDeserialize.cpp with the original library gives 2,500 bytes at its own limit, 2,372
//   at 5,650 and 2,576 from 5,875, never 2,452.
// - Cause: retail expands every string helper but _M_grab() and _M_dispose() in the second loop (names assigned when the
//   vector grows within its capacity). Here these two calls have frequency 0.46 and are expanded before _M_grab() of the
//   copy behind the loop, which has 0.41. Retail needs the opposite order. The loop has 0.59 * 0.783 (pointer, early
//   return and call in the assignment of the string), the copy 0.59 * 0.698 (pointer and call).
// - In the merged file, 46 sets of extern templates and explicit instances: only a late copy helper of the vector
//   (__uninitialized_copy_a, uninitialized_copy or __uninitialized_copy<false>) takes the copy's _M_grab() out of the
//   order. With these and 45 limits the helper itself stays a call; 2,436 or 2,440 bytes at best.
// - Two attempts with the assignment of the string expanded early (scratch header, 42 and 41 variants): loop and copy tie at
//   0.41, but the calls of the loop come first. 2,372, 2,504 and 2,576 bytes.
// - The layers of this draft with a specialised copy helper for the second loop, 12 forms of its test: GCC folds all of
//   them back to a comparison of pointers.
#ifndef LIGHT_ZONE_INFO_ASSIGN
#define LIGHT_ZONE_INFO_ASSIGN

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
        __attribute__((used)) C *_M_grab(const Allocator &first, const Allocator &)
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
        __attribute__((used)) void _M_dispose(const Allocator &allocator)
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

// The sizes are written out: calls of size() and capacity() stay calls at this inlining limit.
template<class T, class Allocator>
vector<T, Allocator> &vector<T, Allocator>::operator=(const vector &other)
{
    if (&other != this) {
        const size_t length = size_t(other._M_impl._M_finish - other._M_impl._M_start);
        if (length > size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_start)) {
            T *storage = _M_allocate_and_copy(length, other.begin(), other.end());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = storage;
            this->_M_impl._M_end_of_storage = this->_M_impl._M_start + length;
        } else if (size_t(this->_M_impl._M_finish - this->_M_impl._M_start) >= length) {
            std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), this->_M_get_Tp_allocator());
        } else {
            std::copy(other._M_impl._M_start, other._M_impl._M_start + size_t(this->_M_impl._M_finish - this->_M_impl._M_start), this->_M_impl._M_start);
            std::__uninitialized_copy_a(other._M_impl._M_start + size_t(this->_M_impl._M_finish - this->_M_impl._M_start), other._M_impl._M_finish, this->_M_impl._M_finish,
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
    LightZoneInfo &operator=(const LightZoneInfo &other);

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

// Not matching, see the top of the file. Written as a memberwise copy.
LightZoneInfo &LightZoneInfo::operator=(const LightZoneInfo &other)
{
    unknown_00 = other.unknown_00;
    name = other.name;
    unknown_08 = other.unknown_08;
    lightNames = other.lightNames;
    times = other.times;
    unknown_24 = other.unknown_24;
    return *this;
}
