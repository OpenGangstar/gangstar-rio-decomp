// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time
// All functions of GPS in retail order, built as one file, to study which calls GCC 4.4 inlines. The separate files in
// src/game/hud remain the matching sources.
//
// _createGeometry() matches here since round 28, and alone in src/game/hud/GPSCreateGeometry.cpp. What is left in this
// file is the inlining of the other functions, see below. The notes on _createGeometry() stay because they explain how
// the numbers of freed SSA names and the heap of the block reordering pass decide words that no operand explains. No
// fitted parameter is needed: the limit for the growth of one large function (large-function-growth) stops GCC after 13
// of the 22 push_back() calls.
// Round 28: one cause settled both open differences, the operands at 0x1bac and the order of the eleven cold blocks.
// The explicit instance of intrusive_ptr<ITexture>::operator->() keeps GCC from expanding this call before it predicts
// the branches. The block that calls __assert2() then has the frequency 9 instead of 6; blockheap.py --want had named
// this block and the range 7 to 9 as the only single change that gives retail's order. With the call
// expanded late, vrp2 also makes two names less in front of the end pointer 1729: the shift of -2 at 0x1bac.
// The same shift came from getSize() as the difference of two corners with an operator- of vector2d (47 words), but
// not together with the instance. The place of the instance decides which push_back() stays a call.
// Round 17: one push_back() of the corners stays a call, in retail the fifth of the left turn. All of them have the
// same priority, so the position in the inliner's heap decides. Explicit instances of push_back() for the indices
// (retail has it at 0x452d34) and for the points (at 0x3f6804) together give retail's choice, in the place where they
// stand below; either one alone does not.
// Round 18, eleven searches of 38 to 48 forms. What settled a difference:
//   the corner loop ("ble" in front, "bne" at the end): count and last are unsigned, and the signed index is compared
//     with last cast to int; the last row has its own signed index;
//   the map's bounds: a rect of two corner vectors with a copy constructor, the corner copied before getSize();
//   the missing 8 bytes at 0x1800-0x1e00: the normals loop runs from 0 and reads points[i + 1] and points[i].
// Without effect or worse: other operators of the vector class, other orders and forms of the references, the miter and
// the dot product, a variable for the first vertex of a row, the places of edge, inner and outer, a count in front of
// the first test, and -fno-unit-at-a-time, which changes nothing here and is kept because retail was probably built
// with it.
// Round 19, six searches of 44 to 48 forms. The dot product written out in place of dot() settles both fmacs,
// and the copy of the sum "before + after" settles the end test at 0x1724. No form moves the test at 0x1228. The end
// test at 0x1a2c also agrees with a copy of the difference in the normals loop, a dimension2d with a copy constructor
// as the result of getSize() and a named local for each point on the map, all together, but then the bounds have other
// registers (109 words). Named offsets or sums for the arguments of push_back() change nothing; vectors filled field by
// field, named references for the first and last row, and operators with a local result are equal or worse. The real
// headers of libstdc++ give the same code once the instance of ColorList::push_back() is removed, so the cause is in
// the text here.
//
// _filterPath(), update(), drawGPS() and _updatePath() are longer or shorter here because more is inlined than in
// retail: that needs the growth limit of the whole unit. "--param inline-unit-growth=0 --param large-unit-insns=7500"
// imitates it: _createGeometry() stays the same, _filterPath() gets 3,864 bytes (retail 3,604), update() 768 (retail
// 744).
//   _retrievePath    1,184 against 1,156: retail reuses the end pointer of the first copy loop of _M_insert_aux()
//   _attachToPath    1,512 against 1,528: with the two parameters 1,528, and 10 of 382 words differ in insert()
// Round 13: the real headers of libstdc++ 4.4.3 in place of the copy below give the same sizes and the same 12 matches.
// An explicit instance of the iterators' operator- makes push_back() equal to retail's (480 bytes at 0x3f6804), but
// _createGeometry() grows to 11,608 bytes.
// _updatePath() matches in src/game/hud/GPSUpdatePath.cpp with another form of operator!=.
// The constructor, the destructor and clean() match in their own files (atomic helpers, -fno-early-inlining).
// Round 21, five searches of 48 forms, none better. Without effect: "X = Y = Z = 0", constructors that assign in their
// body, helpers for the angle, the order of each product in the projection, and exchanged operands of the outer corner.
// The instance of getLengthSQ() is needed: without it the function gets 9,948 bytes. Retail has no such symbol, so its
// source probably differs there. The form of round 19 that settles 0x1a2c (copy of the difference, dimension2d with a
// copy constructor, a named point filled field by field) keeps 109 words: it exchanges the two loads of the corner at
// 0xa4 and the operands of another end test at 0x201c. No form moves the test at 0x1228.
// Round 24: the instances of vector3d() and rect::getSize() settle 0x1228 and 0x1a2c. Other sets and orders of the
// instances give another size, another call or more differing names.
// Round 25: the product of Z written in front of the two others in dot() settles the product of Y at 0x574. The copy of
// "before" settles the end tests at 0x1738 and 0x1e98 and exchanges the one at 0x1bac. The names changed mainly with
// the number and the place of such vector copies: with the sum copied instead 0x1738 and 0x1e98 stay, with one more
// 0x1a2c, 0x1bac and 0x201c differ. No effect or another size: named offsets, normals and points,
// copies in the first loop, other index expressions, other forms of the vector library, and further instances.
// The eleven cold blocks have equal keys in the heap of the block reordering pass, so the state of the heap decides. A
// replay of the heap gives retail's order with the other blocks in place if one more block of frequency 1 enters while
// the allocation block of the normals loop is placed, or one more beside each of the 13 allocation blocks. No block of
// the source fits: the block on the edge "nothing to copy" gives another order in its natural place. One more key
// change does not help.
// Round 26, 3 attempts: copies of a vector, named values and other forms of the library, none better. Its conclusion
// about the distance in the list was wrong; round 27 replaces it.
// Round 27, 9 calculated variants, no search. The model below was compared with the forms of round 26 that have
// retail's size. It gives the wrong end tests for the shifts 0, -3, -4, -7, -10, -11 and -18, but not for -14, nor
// for the forms that build the extent without getSize():
// - The second value range pass (vrp2) makes its temporary names in the order of the numbers of the values that they
//   stand for, not in the order of the blocks. It takes them from the list of names that the first value range pass
//   released with the five dead slow paths. Seven names belong to each end pointer, the last one to "equal to the
//   copy pointer".
// - At an end test the copy pointer stands first if the end pointer or this last name has a higher number.
// - All of them shift together by the names that dce1 releases: one for each store into a local aggregate that is
//   dead after inlining, and one for each of its PHI nodes. Examples against the form here: no copy of "before" +4, a
//   copy of points[i + 1] -4, a copy of the difference -7, a copy of the sum in place of "before" -3.
//   address  copy pointer  end pointer  place  last name  retail needs  shifts that give it (-20 to 20)
//   0x1e98   1003   940    98   3656   pointer first   all but -17 and -3
//   0x1d0c   2158   1377   147  3787   pointer first   -20, -19, -17..-14, -10..1, 3..5, 17..19
//   0x201c   1528   1465   157  1407   end first       -8, -4..6, 10, 15..18
//   0x1a2c   1654   1591   175  1334   end first       -20..-12, -8, -3..0, 5, 10, 15, 16
//   0x1bac   2284   1729   193  3899   end first       -20..-18, -13, -8, -3, -2, 3, 8, 13..15
//   0x1738   1906   1843   208  1283   end first       -18, -17, -12, -7, -2..0, 13, 17..20
// Only the shift -2 satisfies all six: two more dead stores than here, for example a local vector2d outside the loops
// that a later inlined function takes by reference, or six more than with the form without the copy of "before". Not
// reached: copies of points[0] and normals[0] (9,936 and 9,812 bytes), a helper for the projection on the map
// (inlined early: no shift; delayed with "used": 9,896 bytes), a reference to the texture's size (9,956), two
// separate tests at the start (9,860), += and -= in place of + and - (9,896; with instances of both 9,944 and no
// shift), and an instance of the copy constructor of vector2d (no shift).
typedef __SIZE_TYPE__ size_t;
typedef __PTRDIFF_TYPE__ ptrdiff_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);
extern "C" double atan2(double y, double x);

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

// Unnamed in the retail symbol table: the first adds to a counter, the second takes from it and returns the rest.
extern int atomicAdd(volatile int *value, int amount);
extern int atomicSubtract(volatile int *value, int amount);

inline void *operator new(size_t, void *place) throw() { return place; }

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

// The parts of libstdc++ 4.4.3 that this file uses, with the same division into inline and other functions:
// GCC's choice of the calls that it expands depends on it.
namespace __gnu_cxx {

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator &operator+=(const ptrdiff_t &count)
    {
        current += count;
        return *this;
    }
    __normal_iterator operator+(const ptrdiff_t &count) const { return __normal_iterator(current + count); }
    __normal_iterator operator-(const ptrdiff_t &count) const { return __normal_iterator(current - count); }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator==(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() == b.base();
}

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() != b.base();
}

template <class Pointer, class Container>
inline ptrdiff_t operator-(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() - b.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline void swap(T &a, T &b)
{
    T old = a;
    a = b;
    b = old;
}

template <class T>
inline const T &max(const T &a, const T &b)
{
    if (a < b)
        return b;
    return a;
}

template <class T>
inline T *__niter_base(T *iterator)
{
    return iterator;
}

template <class Pointer, class Container>
inline Pointer __niter_base(__gnu_cxx::__normal_iterator<Pointer, Container> iterator)
{
    return iterator.base();
}

struct __copy_move {
    template <class From, class To>
    static To *__copy_m(From *first, From *last, To *result)
    {
        for (ptrdiff_t count = last - first; count > 0; --count) {
            *result = *first;
            ++first;
            ++result;
        }
        return result;
    }
};

template <class From, class To>
inline To *__copy_move_a(From *first, From *last, To *result)
{
    return __copy_move::__copy_m(first, last, result);
}

template <class InputIterator, class OutputIterator>
inline OutputIterator __copy_move_a2(InputIterator first, InputIterator last, OutputIterator result)
{
    return OutputIterator(std::__copy_move_a(std::__niter_base(first), std::__niter_base(last), std::__niter_base(result)));
}

template <class InputIterator, class OutputIterator>
inline OutputIterator copy(InputIterator first, InputIterator last, OutputIterator result)
{
    return std::__copy_move_a2(first, last, result);
}

template <class T>
inline T *copy_backward(T *first, T *last, T *result)
{
    for (ptrdiff_t count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class InputIterator, class ForwardIterator, class Alloc>
ForwardIterator __uninitialized_copy_a(InputIterator first, InputIterator last, ForwardIterator result, Alloc &allocator)
{
    ForwardIterator current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class InputIterator, class ForwardIterator, class Alloc>
inline ForwardIterator __uninitialized_move_a(InputIterator first, InputIterator last, ForwardIterator result, Alloc &allocator)
{
    return std::__uninitialized_copy_a(first, last, result, allocator);
}

template <class ForwardIterator, class Alloc>
void _Destroy(ForwardIterator first, ForwardIterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class Iterator>
inline ptrdiff_t distance(Iterator first, Iterator last)
{
    return last - first;
}

template <class Iterator, class Distance>
inline void advance(Iterator &iterator, Distance count)
{
    iterator += count;
}

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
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

template <class T, class Alloc>
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;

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

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    const_iterator begin() const { return const_iterator(this->_M_impl._M_start); }
    const_iterator end() const { return const_iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    size_t max_size() const { return this->_M_get_Tp_allocator().max_size(); }
    bool empty() const { return begin() == end(); }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    const T &operator[](size_t index) const { return *(this->_M_impl._M_start + index); }
    void clear() { _M_erase_at_end(this->_M_impl._M_start); }
    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    iterator erase(iterator position);
    iterator erase(iterator from, iterator to);
    template <class InputIterator>
    void insert(iterator position, InputIterator from, InputIterator to)
    {
        _M_insert_dispatch(position, from, to);
    }
    void swap(vector &other)
    {
        std::swap(this->_M_impl._M_start, other._M_impl._M_start);
        std::swap(this->_M_impl._M_finish, other._M_impl._M_finish);
        std::swap(this->_M_impl._M_end_of_storage, other._M_impl._M_end_of_storage);
    }

protected:
    template <class InputIterator>
    void _M_insert_dispatch(iterator position, InputIterator from, InputIterator to)
    {
        _M_range_insert(position, from, to);
    }
    template <class ForwardIterator>
    void _M_range_insert(iterator position, ForwardIterator from, ForwardIterator to);
    void _M_insert_aux(iterator position, const T &value);
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_impl._M_finish = position;
    }
};

template <class T, class Alloc>
typename vector<T, Alloc>::iterator vector<T, Alloc>::erase(iterator position)
{
    if (position + 1 != end())
        std::copy(position + 1, end(), position);
    --this->_M_impl._M_finish;
    this->_M_impl.destroy(this->_M_impl._M_finish);
    return position;
}

template <class T, class Alloc>
typename vector<T, Alloc>::iterator vector<T, Alloc>::erase(iterator from, iterator to)
{
    if (to != end())
        std::copy(to, end(), from);
    _M_erase_at_end(from.base() + (end() - to));
    return from;
}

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
        T *new_start(this->_M_allocate(length));
        T *new_finish(new_start);
        this->_M_impl.construct(new_start + before, value);
        new_finish = 0;
        new_finish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), new_start,
                                                 this->_M_get_Tp_allocator());
        ++new_finish;
        new_finish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, new_finish,
                                                 this->_M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = new_start;
        this->_M_impl._M_finish = new_finish;
        this->_M_impl._M_end_of_storage = new_start + length;
    }
}

template <class T, class Alloc>
template <class ForwardIterator>
void vector<T, Alloc>::_M_range_insert(iterator position, ForwardIterator from, ForwardIterator to)
{
    if (from != to) {
        const size_t count = std::distance(from, to);
        if (size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_finish) >= count) {
            const size_t elems_after = end() - position;
            T *old_finish(this->_M_impl._M_finish);
            if (elems_after > count) {
                std::__uninitialized_move_a(this->_M_impl._M_finish - count, this->_M_impl._M_finish,
                                            this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count;
                std::copy_backward(position.base(), old_finish - count, old_finish);
                std::copy(from, to, position);
            } else {
                ForwardIterator middle = from;
                std::advance(middle, elems_after);
                std::__uninitialized_copy_a(middle, to, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count - elems_after;
                std::__uninitialized_move_a(position.base(), old_finish, this->_M_impl._M_finish,
                                            this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += elems_after;
                std::copy(from, middle, position);
            }
        } else {
            const size_t length = _M_check_len(count, "vector::_M_range_insert");
            T *new_start(this->_M_allocate(length));
            T *new_finish(new_start);
            new_finish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), new_start,
                                                     this->_M_get_Tp_allocator());
            new_finish = std::__uninitialized_copy_a(from, to, new_finish, this->_M_get_Tp_allocator());
            new_finish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, new_finish,
                                                     this->_M_get_Tp_allocator());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = new_start;
            this->_M_impl._M_finish = new_finish;
            this->_M_impl._M_end_of_storage = new_start + length;
        }
    }
}

}

namespace glitch {

class ReferenceCounter {
public:
    ReferenceCounter() : references(0) {}
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { atomicAdd(&object->references, 1); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace core {

template <class T>
class vector3d {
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
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    bool operator!=(const vector3d &other) const { return X != other.X || Y != other.Y || Z != other.Z; }
    vector3d operator-(const vector3d &other) const
    {
        vector3d result(*this);
        result -= other;
        return result;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    vector3d &operator/=(T divisor)
    {
        const T factor = 1 / divisor;
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    vector3d &operator*=(T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T dot(const vector3d &other) const { return Z * other.Z + (X * other.X + Y * other.Y); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }
    T getDistanceFrom(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength(); }
    T getDistanceFromSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    vector3d &normalize()
    {
        const T length = getLengthSQ();
        if (length != 0)
            *this *= 1 / sqrtf(length);
        return *this;
    }

    T X, Y, Z;
};

template <class T>
class line3d {
public:
    line3d(const vector3d<T> &a, const vector3d<T> &b) : start(a), end(b) {}
    T getLength() const { return start.getDistanceFrom(end); }
    vector3d<T> getClosestPoint(vector3d<T> point) const
    {
        const vector3d<T> offset = point - start;
        vector3d<T> direction = end - start;
        const T length = direction.getLength();
        if (length != 0) {
            direction /= length;
            const T distance = direction.dot(offset);
            if (distance < 0)
                return start;
            if (distance > length)
                return end;
            return start + direction * distance;
        }
        return end;
    }

    vector3d<T> start, end;
};

template <class T>
struct dimension2d {
    T Width, Height;
};

template <class T>
class vector2d {
public:
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}

    T X, Y;
};

template <class T>
class rect {
public:
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }
    vector2d<T> getSize() const { return vector2d<T>(getWidth(), getHeight()); }

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

}

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

namespace glitch {
namespace video {

class SColor {
public:
    SColor() {}
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

class IBuffer : public IReferenceCounted {
public:
    virtual void setData(unsigned int size, const void *data, bool ownsData);

    // The names of the flags are inferred.
    void setChanged()
    {
        if (usage != 4) {
            const unsigned char changed = (flags & 0x10) ? 0 : 4;
            if (data)
                flags |= changed | 2;
            else
                flags |= changed;
        }
    }

private:
    void *data;
    unsigned char unknown_0c[13];
    unsigned char usage;
    unsigned char flags;
};

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown_08[16];
    core::dimension2d<int> size;
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer> &buffer, unsigned int offset, unsigned short type,
                      unsigned short count, unsigned short stride)
        : buffer(buffer), offset(offset), type(type), count(count), stride(stride)
    {
    }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short type;
    unsigned short count;
    unsigned short stride;
};

// The names follow SVertexStreamData.
struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer; // +0x0
    unsigned int offset;                  // +0x4
    unsigned short unknown_08;
    unsigned short type;   // +0xa
    unsigned short count;  // +0xc
    unsigned short stride; // +0xe
};

class CVertexStreams {
public:
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned char unknown, unsigned int attributes);
    ~CVertexStreams();
    void setStream(unsigned int index, const SVertexStreamData &data)
    {
        SVertexStream &stream = getStreams()[index];
        stream.buffer = data.buffer;
        stream.offset = data.offset;
        stream.type = data.type;
        stream.count = data.count;
        stream.stride = data.stride;
        updateHomogeneityInternal(false);
    }
    void setVertexCount(unsigned int count) { vertex_count = count; }
    void grab() const { atomicAdd(&references, 1); }
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            this->~CVertexStreams();
            operator delete(const_cast<CVertexStreams *>(this));
        }
    }

private:
    void updateHomogeneityInternal(bool force);
    SVertexStream *getStreams() { return reinterpret_cast<SVertexStream *>(this + 1); }

    mutable int references;
    unsigned int unknown_04;
    unsigned int vertex_count;
    unsigned char unknown_0c[8];
};

class CMaterialRenderer {
public:
    ~CMaterialRenderer();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            this->~CMaterialRenderer();
            operator delete(const_cast<CMaterialRenderer *>(this));
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams) { streams->grab(); }
inline void intrusive_ptr_release(const CVertexStreams *streams) { streams->drop(); }
void intrusive_ptr_add_ref(const CMaterialRenderer *renderer);
inline void intrusive_ptr_release(const CMaterialRenderer *renderer) { renderer->drop(); }

class IDriverBinding : public IReferenceCounted {
};

// The index range that a call draws.
struct SPrimitiveStream {
    SPrimitiveStream(const boost::intrusive_ptr<IBuffer> &indices, unsigned int offset, unsigned int count,
                     unsigned int minimum, unsigned int vertices, unsigned short index_type, unsigned short type)
        : indices(indices), offset(offset), count(count), minimum(minimum), vertices(vertices), index_type(index_type), type(type)
    {
    }

    boost::intrusive_ptr<IBuffer> indices;
    unsigned int offset;
    unsigned int count;
    unsigned int minimum;
    unsigned int vertices;
    unsigned short index_type;
    unsigned short type;
};

class IVideoDriver {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void draw(const boost::intrusive_ptr<const CVertexStreams> &streams, const SPrimitiveStream &primitives,
                      unsigned int unknown, const boost::intrusive_ptr<IDriverBinding> &binding = boost::intrusive_ptr<IDriverBinding>());
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    // The names of the parameters are uncertain.
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int kind, int usage, unsigned int size, void *data, bool owns_data);
};

}

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_00();
};

}

namespace collada {

class CColladaFactory;
class CRootSceneNode : public scene::ISceneNode {
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *path, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer> constructEffect(video::IVideoDriver *driver, const char *name,
                                                                   const boost::intrusive_ptr<CRootSceneNode> &root) const;

private:
    void *unknown_00[5];
};

}

}

glitch::video::IVideoDriver *GetVideoDriver();

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

class TriangleUID {
public:
    TriangleUID() : value(0xffffffff) {}
    TriangleUID(const TriangleUID &other);
    bool operator==(const TriangleUID &other) const
    {
        return triangle == other.triangle && group == other.group && mesh == other.mesh;
    }
    bool operator!=(const TriangleUID &other) const { return !(*this == other); }

    union {
        unsigned int value;
        struct {
            unsigned short unknown_0 : 1;
            unsigned short mesh : 15;
            unsigned short group : 3;
            unsigned short triangle : 13;
        };
    };
};

class LevelObject;

class PhysicAttributes {
public:
    bool ComputeShortestPath(int unknown1, int unknown2, const Vector3 *start, LevelObject *start_object,
                             TriangleUID *start_triangle, const Vector3 *end, LevelObject *end_object,
                             TriangleUID *end_triangle, bool unknown9, bool unknown10, int unknown11);
    Vector3 GetPathPos(int index, Vector3 fallback, bool unknown);
    bool GetPathPosTriangle(int index, TriangleUID &triangle);
    static TriangleUID GetTriangleFromPos(const Vector3 &position, float &height);

    unsigned char unknown_00[0x54];
    int unknown_54;
    int path_size;
};

class PhysicMgr {
public:
    struct Triangle {
        unsigned char groups[2];
        unsigned char unknown_02[2];
        unsigned char more_groups[2];
        unsigned char group;
        unsigned char unknown_07[29];
    };

    unsigned char unknown_00[12];
    Triangle *triangles;
};

extern PhysicMgr gPhysicMgr;

inline Vector3 flatten(const Vector3 &point) { return Vector3(point.X, point.Y, 0); }
inline bool isEndTriangle(const TriangleUID &uid)
{
    const PhysicMgr::Triangle &triangle = gPhysicMgr.triangles[uid.triangle];
    return uid.group == triangle.groups[0] || uid.group == triangle.more_groups[0] || uid.group == triangle.more_groups[1]
        || uid.group == triangle.groups[1];
}

class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual Vector3 GetPosition();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual LevelObject *getVehicle();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual bool unknown_150();

    unsigned char unknown_004[0x28];
    PhysicAttributes *physics;
};

class Player : public LevelObject {
public:
    static Player *s_player;

    bool hasState(unsigned long long mask) const { return (state & mask) == mask; }
    bool isInVehicle() const { return hasState(0x100) && hasState(0x800000); }

    unsigned char unknown_030[0x8b8 - 0x30];
    unsigned long long state;
};

class Timer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime();
};

class Device {
public:
    unsigned char unknown_00[0x1c];
    Timer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

class MiniMap {
public:
    void deregisterForMapTracking(int id);
};

class CHudManager {
public:
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    CHudManager();
    ~CHudManager();
    void deregisterForMapTracking(int id)
    {
        if (mini_map != 0)
            mini_map->deregisterForMapTracking(id);
    }

    unsigned char unknown_00[200];
    MiniMap *mini_map;
};

// Partial layout of the map that the GPS draws on.
class Map {
public:
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    unsigned char unknown_04[44];
    glitch::core::rect<float> bounds;
};

class GPS {
public:
    GPS();
    ~GPS();
    bool setDestination(const Vector3 &position, Map *map);
    void update(bool forced);
    void disableGPS();
    void clean();
    bool isGPSEnabled() const;
    void setWidth(float width);
    void setColor(const glitch::video::SColor &color);
    void show(bool forced);
    void hide(bool forced);
    float getPathLength();
    void drawGPS();

private:
    void _retrievePath(const Vector3 &position, PointList &path, bool unknown);
    void _filterPath(const Vector3 &position, PointList &path);
    void _createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices);
    void _computeNewPath(const Vector3 &position);
    void _attachToPath(const Vector3 &position);
    void _updatePath(const Vector3 &position, bool &changed);
    Vector3 _getMapCoordinates(const Vector3 &position);
    void _getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index);
    // The name is inferred. The two returns keep the arrival block of update in line.
    bool hasArrived(const Vector3 &position) const
    {
        if (position.getDistanceFromSQ(destination) < arrival_distance_squared)
            return true;
        return false;
    }
    void _updatePhysicAttributes();

    PhysicAttributes *physics;
    Map *map;
    Vector3 destination;
    Vector3 unknown_14;
    Vector3 last_position;
    Vector3 path_position;
    bool unknown_38;
    bool enabled;
    bool visible;
    bool force_visible;
    float width;
    int first_quad;
    int unknown_44;
    glitch::video::SColor color;
    PointList path;
    PointList positions;
    ColorList colors;
    IndexList indices;
    PointList unknown_7c;
    PointList unknown_88;
    PointList unknown_94;
    PointList unknown_a0;
    PointList unknown_ac;
    boost::intrusive_ptr<glitch::video::IBuffer> position_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> color_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> index_buffer;
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams;
    float update_distance_squared;
    float attach_distance_squared;
    unsigned int attach_interval;
    unsigned int next_attach_time;
    int attach_attempts;
    float arrival_distance_squared;
};

namespace lines {

// The names are inferred. Parallel lines count as crossing. The explicit instance keeps GCC from inlining crosses()
// before it predicts the branches: the call then makes the test in front of it unlikely to reach it, as in retail.
template <typename T>
struct Line2 {
    Line2(const Vector3 &a, const Vector3 &b) : startX(a.X), startY(a.Y), endX(b.X), endY(b.Y) {}
    bool crosses(const Line2 &o) const
    {
        const T denominator = (o.endY - o.startY) * (endX - startX) - (o.endX - o.startX) * (endY - startY);
        if (denominator == 0)
            return true;
        const T a = ((o.endX - o.startX) * (startY - o.startY) - (o.endY - o.startY) * (startX - o.startX)) / denominator;
        if (!(a <= 1) || a < 0)
            return false;
        const T b = ((endX - startX) * (startY - o.startY) - (endY - startY) * (startX - o.startX)) / denominator;
        if (!(b <= 1) || b < 0)
            return false;
        return true;
    }

    T startX, startY, endX, endY;
};

}

typedef lines::Line2<float> Line;

// Many files of the game use these members, so GCC does not inline them before the other optimizations. The instances
// have the same effect here.
// The constructor vector3d() and rect::getSize() are stand-ins: retail has no symbol for either, and they are here
// because they give the SSA names of _createGeometry() that settle 0x1228 and 0x1a2c.
// So is operator->() of the pointer to the texture, which settles 0x1bac and the order of the cold blocks.
template size_t PointList::_M_check_len(size_t count, const char *message) const;
template void ColorList::push_back(const glitch::video::SColor &value);
template Vector3::vector3d();
template float Vector3::getDistanceFromSQ(const Vector3 &) const;
template float Vector3::getLengthSQ() const;
template void IndexList::push_back(const unsigned short &value);
template void PointList::push_back(const Vector3 &value);
template float Vector3::getLength() const;
template Vector3 Vector3::operator+(const Vector3 &) const;
template Vector3 Vector3::operator-(const Vector3 &) const;
template glitch::core::vector2d<float> glitch::core::rect<float>::getSize() const;
template glitch::video::ITexture *boost::intrusive_ptr<glitch::video::ITexture>::operator->() const;
template Vector3 Vector3::operator*(float) const;
template Vector3 &Vector3::operator/=(float);
template Vector3 &Vector3::normalize();

namespace {

const float PI = 3.14159265359f;

}

GPS::GPS()
    : physics(0), unknown_38(false), enabled(false), visible(true), force_visible(true), first_quad(0),
      unknown_44(0), attach_attempts(0)
{
    width = 1.5f;
    color = glitch::video::SColor(255, 0, 0, 255);
    attach_interval = 1000;
    update_distance_squared = 600.0f * 600.0f;
    attach_distance_squared = 3500.0f * 3500.0f;
    arrival_distance_squared = 3000.0f * 3000.0f;
    next_attach_time = Application::s_application->device->timer->getTime();
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    position_buffer = driver->createBuffer(0, 4, 0, 0, true);
    color_buffer = driver->createBuffer(0, 4, 0, 0, true);
    index_buffer = driver->createBuffer(1, 4, 0, 0, true);
    streams = glitch::video::CVertexStreams::allocate(0, 0x40000);
    streams->setStream(0, glitch::video::SVertexStreamData(position_buffer, 0, 6, 3, 12));
    streams->setStream(1, glitch::video::SVertexStreamData(color_buffer, 0, 1, 4, 4));

    glitch::collada::CColladaDatabase effects("./CustomNonTextured.bdae", 0);
    const boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer = effects.constructEffect(
        driver, "Custom Non Textured Blend No Depth", boost::intrusive_ptr<glitch::collada::CRootSceneNode>());
}

GPS::~GPS()
{
}

bool GPS::setDestination(const Vector3 &position, Map *map_)
{
    clean();
    map = map_;
    _updatePhysicAttributes();
    if (physics != 0) {
        Vector3 above(position);
        above.Z = 999999.0f;
        float height;
        TriangleUID triangle = physics->GetTriangleFromPos(above, height);
        if (triangle != TriangleUID() && triangle.group != gPhysicMgr.triangles[triangle.triangle].group) {
            enabled = true;
            destination = position;
        }
    }
    if (enabled)
        update(true);
    return enabled;
}

void GPS::_retrievePath(const Vector3 &position, PointList &path, bool unknown)
{
    _updatePhysicAttributes();
    if (physics) {
        physics->unknown_54 = -1;
        Vector3 target(position);
        target.Z = 999999.0f;
        unknown = !unknown;
        LevelObject *object = Player::s_player;
        if (Player::s_player->isInVehicle())
            object = object->getVehicle();
        physics->ComputeShortestPath(0, 1, 0, object, 0, &target, 0, 0, false, unknown, 500);
        int first = 0;
        TriangleUID triangle;
        int last = physics->path_size - 1;
        while (first < last && physics->GetPathPosTriangle(first, triangle) && !isEndTriangle(triangle))
            ++first;
        while (last > first && physics->GetPathPosTriangle(last, triangle) && !isEndTriangle(triangle))
            --last;
        path.clear();
        for (int i = last; i >= first; --i) {
            Vector3 point(0, 0, 0);
            point = physics->GetPathPos(i, point, true);
            path.push_back(Vector3(point.X, point.Y, 0));
        }
    } else {
        clean();
    }
}

void GPS::_filterPath(const Vector3 &position, PointList &path)
{
    int count = path.size();
    if (count > 1) {
        PointList points(path);
        count = points.size();
        bool changed;
        do {
            changed = false;
            if (count > 2) {
                if (points[0].getDistanceFromSQ(points[1]) < 1000.0f * 1000.0f) {
                    points.erase(points.begin() + 1);
                    --count;
                    changed = true;
                }
                if (points[count - 1].getDistanceFromSQ(points[count - 2]) < 1000.0f * 1000.0f) {
                    points.erase(points.begin() + count - 2);
                    --count;
                    changed = true;
                }
            }
            for (int i = 0; i < count - 1; ++i) {
                if (points[i].getDistanceFromSQ(points[i + 1]) < 1000.0f * 1000.0f) {
                    const Vector3 middle = (points[i] + points[i + 1]) * 0.5f;
                    points.erase(points.begin() + i);
                    points[i] = middle;
                    --count;
                    changed = true;
                }
                continue;
            }
        } while (changed);

        changed = true;
        while (count > 2 && changed) {
            changed = false;
            for (int i = 1; i < count - 1 && count > 2; ++i) {
                Vector3 next = points[i + 1] - points[i];
                next.normalize();
                Vector3 previous = points[i - 1] - points[i];
                previous.normalize();
                if (previous.dot(next) > 0.5f) {
                    points.erase(points.begin() + i);
                    --count;
                    changed = true;
                }
                continue;
            }
        }

        float best = points[0].getDistanceFromSQ(points[count - 1]);
        Vector3 closest;
        if (count > 2) {
            int index = -1;
            bool passed = false;
            float previous = 0;
            for (int i = 0; i < count - 1; ++i) {
                const glitch::core::line3d<float> line(points[i], points[i + 1]);
                const Vector3 point = line.getClosestPoint(points[0]);
                const float distance = point.getDistanceFromSQ(points[0]);
                if (!passed && distance < previous && previous > 300.0f * 300.0f)
                    passed = true;
                if (passed && distance < best && distance < 1000.0f * 1000.0f) {
                    best = distance;
                    index = i;
                    closest = point;
                }
                previous = distance;
            }
            if (index != -1 && index < count - 2) {
                points.erase(points.begin(), points.begin() + index);
                if (closest.getDistanceFromSQ(points[0]) < 1000.0f * 1000.0f)
                    points.erase(points.begin());
                points[0] = closest;
            }
        }

        count = points.size();
        best = points[0].getDistanceFromSQ(points[count - 1]);
        if (count > 2) {
            int index = -1;
            bool passed = false;
            float previous = 0;
            for (int i = count - 2; i >= 0; --i) {
                const glitch::core::line3d<float> line(points[i], points[i + 1]);
                const Vector3 point = line.getClosestPoint(points[count - 1]);
                const float distance = point.getDistanceFromSQ(points[count - 1]);
                if (!passed && distance < previous && previous > 300.0f * 300.0f)
                    passed = true;
                if (passed && distance < best && distance < 1000.0f * 1000.0f) {
                    best = distance;
                    index = i;
                    closest = point;
                }
                previous = distance;
            }
            if (index > 1 && index < count) {
                points.erase(points.begin() + index + 1, points.begin() + count - 1);
                if (closest.getDistanceFromSQ(points[points.size() - 1]) < 1000.0f * 1000.0f)
                    points.erase(points.end() - 1);
                points.push_back(closest);
            }
        }

        count = points.size();
        for (int i = 0; i < count - 1; ++i) {
            if (points[i] == points[i + 1]) {
                points.erase(points.begin() + i);
                --count;
            }
        }

        Vector3 start;
        unsigned int start_index = 0;
        _getClosestPointFrom(position, points, start, start_index);
        if (start_index != 0)
            points.erase(points.begin(), points.begin() + start_index - 1);
        count = points.size();
        points[0] = start;
        bool cut = false;
        for (int i = 0; i < count - 1 && !cut; ++i) {
            const Vector3 &p = points[i];
            const Vector3 &q = points[i + 1];
            for (int j = count - 2; j > 0 && j > i + 1 && !cut; --j) {
                const Line a(p, q);
                const Line b(points[j], points[j + 1]);
                if (p.getDistanceFromSQ(points[j]) < 1500.0f * 1500.0f || a.crosses(b)) {
                    if (i < j) {
                        points.erase(points.begin() + i + 1, points.begin() + j);
                        cut = true;
                    }
                }
            }
        }
        path.swap(points);
    }
}

void GPS::_createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices)
{
    positions.clear();
    indices.clear();
    colors.clear();
    if (!map || path.size() <= 1)
        return;

    const glitch::core::rect<float> &bounds = map->bounds;
    const glitch::core::vector2d<float> corner = bounds.UpperLeftCorner;
    const glitch::core::vector2d<float> extent = bounds.getSize();
    const glitch::core::dimension2d<int> size = map->texture->size;
    PointList points;
    const size_t count = path.size();
    for (int i = 0; i < static_cast<int>(count); ++i)
        points.push_back(Vector3((path[i].X - corner.X) / extent.X * size.Width,
                                 (1.0f - (path[i].Y - corner.Y) / extent.Y) * size.Height, 0.0f));

    const glitch::video::SColor edge(0, 0, 0, 0);
    const size_t last = count - 1;
    PointList normals;
    for (int i = 0; i < static_cast<int>(last); ++i) {
        Vector3 direction = points[i + 1] - points[i];
        direction.normalize();
        normals.push_back(Vector3(-direction.Y, direction.X, 0.0f));
    }

    const float inner = width;
    const float outer = width + 1.0f;
    positions.push_back(points[0] - normals[0] * outer);
    positions.push_back(points[0] - normals[0] * inner);
    positions.push_back(points[0] + normals[0] * inner);
    positions.push_back(points[0] + normals[0] * outer);
    colors.push_back(edge);
    colors.push_back(color);
    colors.push_back(color);
    colors.push_back(edge);

    for (int i = 1; i < static_cast<int>(last); ++i) {
        const Vector3 &point = points[i];
        const Vector3 &before = normals[i - 1];
        const Vector3 &after = normals[i];
        const Vector3 first = before;
        Vector3 miter = first + after;
        miter.normalize();
        const float projection = before.dot(miter);
        if (projection != 0)
            miter *= 1.0f / projection;
        float angle = atan2(after.Y, after.X) - atan2(before.Y, before.X);
        while (angle < -PI)
            angle += 2 * PI;
        while (angle > PI)
            angle -= 2 * PI;
        if (angle >= 0) {
            positions.push_back(point - before * outer);
            positions.push_back(point - before * inner);
            colors.push_back(edge);
            colors.push_back(color);
            positions.push_back(point - after * outer);
            positions.push_back(point - after * inner);
            positions.push_back(point + miter * inner);
            positions.push_back(point + miter * outer);
            colors.push_back(edge);
            colors.push_back(color);
            colors.push_back(color);
            colors.push_back(edge);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 3);
            indices.push_back((i - 1) * 6 + 6);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 8);
        } else {
            positions.push_back(point + before * inner);
            positions.push_back(point + before * outer);
            colors.push_back(color);
            colors.push_back(edge);
            positions.push_back(point - miter * outer);
            positions.push_back(point - miter * inner);
            positions.push_back(point + after * inner);
            positions.push_back(point + after * outer);
            colors.push_back(edge);
            colors.push_back(color);
            colors.push_back(color);
            colors.push_back(edge);
            indices.push_back((i - 1) * 6 + 6);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 3);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 5);
        }
    }

    const int row = last - 1;
    positions.push_back(points[last] - normals[last - 1] * outer);
    positions.push_back(points[last] - normals[last - 1] * inner);
    positions.push_back(points[last] + normals[last - 1] * inner);
    positions.push_back(points[last] + normals[last - 1] * outer);
    colors.push_back(edge);
    colors.push_back(color);
    colors.push_back(color);
    colors.push_back(edge);
    indices.push_back(row * 6 + 4);
    indices.push_back(row * 6);
    indices.push_back(row * 6 + 5);
    indices.push_back(row * 6 + 5);
    indices.push_back(row * 6);
    indices.push_back(row * 6 + 1);
    indices.push_back(row * 6 + 5);
    indices.push_back(row * 6 + 1);
    indices.push_back(last * 6);
    indices.push_back(last * 6);
    indices.push_back(row * 6 + 1);
    indices.push_back(row * 6 + 2);
    indices.push_back(last * 6);
    indices.push_back(row * 6 + 2);
    indices.push_back(row * 6 + 7);
    indices.push_back(row * 6 + 7);
    indices.push_back(row * 6 + 2);
    indices.push_back(row * 6 + 3);
}

void GPS::_computeNewPath(const Vector3 &position)
{
    _retrievePath(position, path, false);
    _filterPath(position, path);
    _createGeometry(path, positions, colors, indices);
}

void GPS::_attachToPath(const Vector3 &position)
{
    if (path.empty()) {
        _computeNewPath(destination);
        return;
    }
    const int count = path.size();
    Vector3 target = path[0];
    float best = 3.40282347e+38f;
    float travelled = 0.0f;
    int index = -1;
    for (int i = 0; i < count - 1; ++i) {
        const glitch::core::line3d<float> segment(path[i], path[i + 1]);
        Vector3 point;
        point = segment.getClosestPoint(position);
        const float along = travelled + path[i].getDistanceFrom(point) / 1000.0f;
        const float distance = position.getDistanceFrom(point) / 1000.0f;
        const float cost = distance * 0.7f + along * 0.3f;
        if (cost < best) {
            best = cost;
            index = i;
            target = point;
        }
        travelled += segment.getLength() / 1000.0f;
    }

    target.Z = 999999.0f;
    PointList connection;
    _retrievePath(target, connection, false);
    if (!connection.empty()) {
        if (connection[0] == path[0]) {
            path.swap(connection);
            _filterPath(destination, path);
            _createGeometry(path, positions, colors, indices);
        } else if (physics->path_size <= 10000) {
            if (index > 0 && index < count - 2)
                path.erase(path.end() - (count - index), path.end());
            _filterPath(target, connection);
            path.insert(path.end(), connection.begin(), connection.end());
            _filterPath(destination, path);
            _createGeometry(path, positions, colors, indices);
        }
    }
}

void GPS::_updatePath(const Vector3 &position, bool &changed)
{
    changed = false;
    if (path.size() <= 1)
        return;
    Vector3 closest;
    unsigned int index;
    _getClosestPointFrom(position, path, closest, index);
    if (closest != path[path.size() - 1]
        && (closest.Y - position.Y) * (closest.Y - position.Y) + (closest.X - position.X) * (closest.X - position.X)
                + (closest.Z - position.Z) * (closest.Z - position.Z)
            < 1500.0f * 1500.0f) {
        // Without the hint the compiler moves the test of "changed" in front of the last calls.
        if (__builtin_expect(index < path.size() - 1, 1)) {
            path.erase(path.begin() + index + 1, path.end());
            changed = true;
        }
        if (changed && closest.getDistanceFromSQ(path[path.size() - 1]) > 500.0f * 500.0f)
            path.push_back(closest);
        _filterPath(destination, path);
        _createGeometry(path, positions, colors, indices);
    }
}

void GPS::update(bool forced)
{
    Player *player = Player::s_player;
    Vector3 position = player->GetPosition();
    if (!player->isInVehicle() || !player->getVehicle()->unknown_150())
        return;
    position = player->getVehicle()->GetPosition();
    position.Z = 0.0f;
    destination.Z = 0.0f;
    unsigned int now;
    if (!forced) {
        now = Application::s_application->device->timer->getTime();
        if (hasArrived(position)) {
            clean();
            return;
        }
    } else {
        _computeNewPath(destination);
        last_position = path_position = position;
        now = Application::s_application->device->timer->getTime();
    }
    if (!visible)
        return;
    if (position.getDistanceFromSQ(path_position) > attach_distance_squared) {
        // The references make the compiler compare the stored time with the current one.
        const unsigned int &next_time = next_attach_time;
        const unsigned int &current_time = now;
        if (next_time < current_time) {
            if (attach_attempts > 5) {
                _computeNewPath(destination);
                attach_attempts = 0;
            } else {
                _attachToPath(position);
            }
            ++attach_attempts;
            next_attach_time = now + attach_interval;
            last_position = path_position = position;
        }
    } else if (visible && position.getDistanceFromSQ(last_position) > update_distance_squared) {
        bool changed;
        _updatePath(position, changed);
        last_position = position;
        if (changed)
            path_position = position;
    }
}

void GPS::drawGPS()
{
    if (path.size() <= 1)
        return;
    if (!visible)
        return;
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    const unsigned int vertices = positions.size();
    const unsigned int first = first_quad * 27;
    const unsigned int count = indices.size();
    position_buffer->setData(vertices * sizeof(Vector3), &positions[0], false);
    position_buffer->setChanged();
    color_buffer->setData(vertices * sizeof(glitch::video::SColor), &colors[0], false);
    color_buffer->setChanged();
    index_buffer->setData(count * sizeof(unsigned short), &indices[first], false);
    index_buffer->setChanged();
    streams->setVertexCount(vertices);
    const boost::intrusive_ptr<const glitch::video::CVertexStreams> source(streams);
    const glitch::video::SPrimitiveStream primitives(index_buffer, 0, count, 0, vertices, 1, 6);
    driver->draw(source, primitives, 0);
}

void GPS::disableGPS()
{
    clean();
    enabled = false;
}

void GPS::clean()
{
    destination = Vector3();
    unknown_38 = false;
    enabled = false;
    first_quad = 0;
    unknown_44 = 0;
    path.clear();
    positions.clear();
    colors.clear();
    indices.clear();
    CHudManager::getInstance()->deregisterForMapTracking(42);
}

bool GPS::isGPSEnabled() const
{
    return enabled;
}

void GPS::setWidth(float width_)
{
    width = width_;
}

void GPS::setColor(const glitch::video::SColor &color_)
{
    color = color_;
}

Vector3 GPS::_getMapCoordinates(const Vector3 &position)
{
    const float left = map->bounds.UpperLeftCorner.X;
    const float top = map->bounds.UpperLeftCorner.Y;
    const float width = map->bounds.LowerRightCorner.X - left;
    const float height = map->bounds.LowerRightCorner.Y - top;
    const glitch::core::dimension2d<int> size = map->texture->size;
    Vector3 result((position.X - left) / width, 1.0f - (position.Y - top) / height, 0.0f);
    result.X *= size.Width;
    result.Y *= size.Height;
    return result;
}

void GPS::show(bool forced)
{
    if (forced)
        force_visible = true;
    if (force_visible)
        visible = true;
}

void GPS::hide(bool forced)
{
    if (forced)
        force_visible = false;
    visible = false;
}

void GPS::_getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index)
{
    if (path.empty()) {
        index = -1;
        closest = Vector3();
        return;
    }
    const unsigned int count = path.size() - 1;
    closest = path[0];
    float best = (position - closest).getLengthSQ();
    index = 0;
    int next = 0;
    while (next < int(count)) {
        const unsigned int i = next++;
        if (path[i] != path[next]) {
            const Vector3 point = glitch::core::line3d<float>(path[i], path[next]).getClosestPoint(position);
            const float distance = (position - point).getLengthSQ();
            if (distance < best) {
                best = distance;
                closest = point;
                index = i;
                if (closest == path[next])
                    index = next;
            }
        }
    }
}

void GPS::_updatePhysicAttributes()
{
    if (Player::s_player != 0 && Player::s_player->isInVehicle())
        physics = Player::s_player->getVehicle()->physics;
    else
        physics = Player::s_player->physics;
}

float GPS::getPathLength()
{
    float length = 0.0f;
    if (path.begin() != path.end()) {
        PointList::iterator point = path.begin();
        Vector3 previous = *point;
        for (++point; point != path.end(); ++point) {
            length += (previous - *point).getLength();
            previous = *point;
        }
    }
    return length;
}
