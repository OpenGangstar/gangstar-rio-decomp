// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=3076 --param inline-unit-growth=0
// The constructor of CustomSkyBoxSceneNode (C1 at 0x470b30 and C2 at 0x46f064), started from the constructor in
// gangstar-mv-decomp, src/game/rendering/CustomSkyBoxSceneNode.cpp.
//
// C1 matches (6976 bytes). C2 has retail's 6860 bytes, and 2 of its 1715 words differ since round 30, so the file stays
// here: the compiler makes both from one definition.
// Sections of C2:
//   prologue, base classes, members                                exact
//   scene, far city nodes, cloud nodes, sorting, animator          exact
//   sky node, sun and moon                                         exact
//   star and city vertex loops with push_back                      exact but for two cmp with reversed operands, at +0x131c
//                                                                  (heights) and +0x1854 (second city); both compare the
//                                                                  end of the vector with the position of the insertion
//   map lookup and insertion, copying the heights                  exact
//   assertion blocks at the end                                    exact
// What GCC decided before round 30 (-fdump-rtl-ira-details): it sorts the spill slots by the summed frequencies of their users and then by
// register number. The group of the stream pointer (41, plus 3 for one string of the cloud loop) and that of the strings
// (13 + 13 + 18) both have 44, and the pointer has the lower number. Retail needs 43 or less for the first group. The
// blocks of the pointer are fixed by the order of the assertion blocks, so the string of the cloud loop is the likely
// place: with less than 22% for g_drawSkyBoxTexture (29% here) its part falls to 2.
// The reversed cmp at +0x1854 is in the push_back of the star loop; see round 9 below.
// The calls of the two in retail: C1 expands three calls of vector<unsigned int>::size(), one of _M_insert_()
// (operator new and _Rb_tree_insert_and_rebalance() are called in C1 only), and it joins the
// calls of _M_insert_(0, ...) that C2 keeps apart. C2 has nothing expanded that C1 calls.
// The test before._M_node->_M_right != 0 has the insertion before the hint first. With the branches exchanged, the block
// "mov r2, r0" follows the test, the if-conversion after reload makes it conditional (IF-CASE-1), and the block
// reordering then copies the joined call: 16 bytes more in C1, and no change in C2.
// large-unit-insns=3076 gives both constructors the calls that retail has. Retail expanded the three calls of
// vector<unsigned int>::size() in operator=, the copy constructor of the map value and one _M_insert_ in C1 only.
// The whole class in one file with plain flags inlines more than retail; with a limit near 5350 it gives the same calls.
// Proved on the way:
// - The two city buffers are unmapped by a guard at the end of the scope, not by an explicit statement. That sets the
//   frequencies of the assertion blocks and therefore their order. The position buffer is unmapped by a statement at the
//   end of the constructor (round 30).
// - The loops read the vertex count through a constant member of the mesh buffer.
// - The reference count is initialised in a base class without virtual functions, before the vtable pointer is stored.
// - map::operator[] inserts through map::insert, and vector<unsigned int>::size() is out of line in retail.
// - vector2d<float> copies its elements through an array.
// - The cloud loop has push_back in both branches; every form with one push_back exchanges r8 and sl.
// Tried for the rest: 28 forms of the vertex and height loops, eight forms of the guard's destructor, nine other guards,
// and the other functions of the class added one at a time. Also 14 more forms of the guard (integer or bool member,
// reset, own unmap function, references) and 13 of the cloud loop and of the declarations after it.
// Round 9 (ten forms): the 29% of g_drawSkyBoxTexture is GCC's call heuristic alone (-fdump-tree-profile_estimate).
// A goto adds nothing in C++, and a helper with an early return is too large for the budget and stays a call. The guard's
// 78% is the pointer heuristic (85%) with the early return of the destructor (39%); with 70% (data = 0 after unmap(), or
// SVertexStream::unmap() marked used) the pointer's group falls to 43, but the inlining order changes and no limit gives
// both sizes. cityNode has 70% (pointer 85%, call 29%); 79% or more would also put the strings first.
// The reversed cmp is not decided by the source text: it is a tie that GCC breaks by SSA version. A null test moved into
// a used SVertexStream::unmap(data) turns it round in C2 and turns another one round in C1 (+0x16f0).
// Round 15, six searches, none with both constructors exact. The 14 words have two causes: the two slots (13 words) and the
// cmp at +0x1854 (1 word). 24 forms of a shared helper for the two city blocks, 34 forms of the conditions and loops and 33
// explicit instances of library members leave C2 as it is or change the sizes. Forms of SVertexStream::unmap() with five
// limits, and the unmapping as a statement in place of the guard, give the results of round 9 again; with a used
// unmap(data) C2 keeps only the 13 words of the slots, and 23 forms of the loops and 4 of a map() member on top of it
// do not correct them. C1 then has one wrong cmp (+0x16f0).
// The summed frequencies of the two slots in C2 were 44 and 44 in all seven forms that were read from the dump.
// Round 16, three searches on the two slots, C1 exact throughout and none better in C2:
//   1. 44 forms of the order of declarations, copies and guard members. The order cannot break the tie: the register of the
//      stream pointer (364) is always below those of the strings (1069 and up, made by the loop-invariant pass). Retail's
//      sums must therefore differ.
//   2. 27 forms of the tests of cityNode and unknown_170. With 85% in place of 70% the strings reach 45 in C2 while C1 keeps
//      its order, but the forms that raise the probability move other blocks (434 or more unmatched instructions).
//   3. 48 combinations of these with 12 inlining limits: none better.
// Round 17, two searches with the library functions that retail's unit keeps out of line (tools/instances.py: size() and the
// copy constructor of vector<unsigned int>, size() and push_back() of the vector of nodes, size() of the vector of
// vector2d, the tree's insertion, intrusive_ptr<MyBillboard>::operator->). 40 sets with the limits 3076 and 3300, and two
// sets with 25 limits each: C2 keeps its 14 words or changes its size, and the two sums stay 44 and 44. C1 is exact only
// with this file's set; without the explicit instance of size() the code is the same.
// Round 22, three searches of 48 forms, no gain. The order of the literal addresses is not the cause: with 3 to 144 strings in a
// table before the constructors (test only) C1 stays exact and C2 keeps the same 14 words. A test function before them only
// uses up the inlining limit. -fno-unit-at-a-time with 24 limits gives the same code. So 13 words come from the allocator
// (the slots) and one from the SSA numbers (the cmp), none from the inliner.
// Round 25, five attempts (55 builds), none better. The two slots hold no variables with declaration numbers, but pseudo
// registers that the allocator spills, so the order of declarations cannot decide them.
//   Calculated from the block frequencies: no common factor on all frequencies (entry 20 to 1500, 89 here) brings the sum of
//   the pointer's group below that of the strings. A hidden loop that changes only the scale is therefore not the cause.
//   1. g_drawSkyBoxTexture as an unsigned char that is compared with 1 changes the two sums to 44 and 43 (which group has 43 was not read), but
//      the budget then goes to other calls: 7040 and 6908 bytes. 2. 24 limits from 3000 to 3600 with it: never both sizes.
//   3. The far city nodes in an inline member function, with a nested test or an early return: 6808 and 6492 bytes.
//      4. 24 limits from 2950 to 4200 with it: never both sizes.
//   5. The same function with always_inline: both sizes are right, but the sums stay 44 and 44, and 98 words of C2 and 84 of
//      C1 differ. With -fno-early-inlining both constructors are more than 2000 bytes too small.
// Round 30, six attempts; the two slots are solved, the two cmp are not. Rounds 9 to 25 above describe the form in which a
// guard unmapped the position buffer too.
//   The slots. The group of the stream pointer had 41 + 3, that of the strings 18 + 13 + 13. Equal sums go by register number,
//   and the pointer always has the lower one, so neither the SSA versions nor the declarations can exchange them. C2 needs
//   43 or less for the pointer and C1 needs 42 or more, because its strings have 42. The block with positions->buffer->unmap()
//   counted 7 (frequency 70, from 78.3%: pointer 85%, early return 61%, call 29%). As a statement of the constructor the
//   test has no early return behind it, 69.8%, the block has frequency 62 and counts 6: 43 in both constructors.
//   The guard of the two cities must keep a frequency of 45 or more (half of the entry block, 89), or its blocks go to a
//   later round of the block order. With 69.8% they have 43, so a guard that clears its data after the test is excluded.
//   The cheaper test changes the order in which the inliner takes the calls: C1 then gets what C2 should have. An explicit
//   instance of intrusive_ptr<IMesh>::operator->() or of the one for CVertexStreams corrects that with the limit 3076.
//   1. A guard that maps in its constructor, as SMapVertexStream in BulletTraceManagerConstructor.cpp, 8 forms: both sizes
//      right at best, but operator->() is expanded earlier, its assertion gets 6.7% instead of 10.1% and its blocks move.
//   2. A base class boost::noncopyable for the guard, 5 forms: the same code. 3. Guards with other probabilities, 46
//      builds with limits: the slots right, the calls of C1 and C2 exchanged. An integer member gives the pointer 40, too low
//      for C1. 4. One of them with 38 explicit instances, 33 of which compiled: the calls right, the city blocks wrong.
//   5. The statement for the positions with instances and limits, 33 builds: this file. 6. 42 spellings of the locals and
//      loops on top of it: none better, most give the same code.
//   The two cmp. Their operands follow the SSA versions. The left one is the PHI that the copying of loop headers (ch) makes,
//   and its name comes from those that dce1 has freed, the last freed first. In C2 the names are first_576, compared with
//   634, and first_509, compared with 969; retail needs higher numbers than these two. C1 has the right order with 844 and
//   550. At the end of the list for C2 stand, from the last: 223, 833, 823, 934, 871, 863, 795, 732, 724, 601, 509, 500, 5,
//   1009. The second cmp is therefore right if three more names are taken before it, or three fewer are freed after the 509.
// The name sortClouds is inferred; retail calls an unnamed instance of std::sort at 0x4a1590 that compares with cloudComp.
// The names StreamUnmapper and ReferenceCounter are inferred too.
#define FLT_MAX 3.40282347e+38F
// Declarations shared by the source files of CustomSkyBoxSceneNode that were split by function.
// Adapted from gangstar-mv-decomp, src/game/rendering/CustomSkyBoxSceneNode.cpp. Only consumed members are declared;
// the order of the virtual functions follows the retail vtables, and most return types are uncertain.
// glitch::intrusive_ptr_release(IReferenceCounted) has no body here, because retail calls it in most of these functions.


#define GAME_VECTOR_COPY
#define GAME_VECTOR_GROWTH
#define SIZEATTR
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

struct random_access_iterator_tag {};
template <bool IsMove, bool IsSimple, class Category>
struct __copy_move {
    template <class T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

template <class InputIterator, class OutputIterator>
inline OutputIterator copy(InputIterator first, InputIterator last, OutputIterator result)
{
    return OutputIterator(std::__copy_move<false, true, random_access_iterator_tag>::__copy_m(std::__niter_base(first), std::__niter_base(last), std::__niter_base(result)));
}

template <class T>
inline T *copy_backward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

// Simple types are moved as memory.
inline unsigned int *copy_backward(unsigned int *first, unsigned int *last, unsigned int *result)
{
    const int count = last - first;
    __builtin_memmove(result - count, first, sizeof(unsigned int) * count);
    return result - count;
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
    SIZEATTR size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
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

#endif
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);
extern "C" int sprintf(char *text, const char *format, ...);
extern "C" double sin(double value);
extern "C" double cos(double value);
void *operator new(size_t size);
void operator delete(void *memory) throw();
inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}
namespace std {
template <class T>
class allocator {
public:
    allocator() {}
    allocator(const allocator&) {}
    ~allocator() {}

    T* allocate(size_t count) { return static_cast<T*>(::operator new(count * sizeof(T))); }
    void deallocate(T* memory, size_t) { ::operator delete(memory); }
    void construct(T* place, const T& value) { ::new (static_cast<void*>(place)) T(value); }
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    void destroy(T* object) { object->~T(); }
};

template <class T>
struct less {
    bool operator()(const T& left, const T& right) const { return left < right; }
};

template <class First, class Second>
struct pair {
    typedef First first_type;

    pair(const First& first, const Second& second) : first(first), second(second) {}

    First first;
    Second second;
};

template <class Pair>
struct _Select1st {
    const typename Pair::first_type& operator()(const Pair& value) const { return value.first; }
};

enum _Rb_tree_color { _S_red, _S_black };

struct _Rb_tree_node_base {
    _Rb_tree_color _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};

_Rb_tree_node_base* _Rb_tree_increment(_Rb_tree_node_base* node);
const _Rb_tree_node_base* _Rb_tree_increment(const _Rb_tree_node_base* node);
const _Rb_tree_node_base* _Rb_tree_decrement(const _Rb_tree_node_base* node);
_Rb_tree_node_base* _Rb_tree_rebalance_for_erase(_Rb_tree_node_base* node, _Rb_tree_node_base& header);
void _Rb_tree_insert_and_rebalance(bool insertLeft, _Rb_tree_node_base* node,
                                   _Rb_tree_node_base* parent, _Rb_tree_node_base& header) throw();

template <class Value>
struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;
};

template <class Value>
struct _Rb_tree_iterator {
    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _M_node(node) {}
    Value& operator*() const { return static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field; }
    Value* operator->() const { return &static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field; }
    _Rb_tree_iterator& operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    _Rb_tree_iterator operator++(int)
    {
        _Rb_tree_iterator previous = *this;
        _M_node = _Rb_tree_increment(_M_node);
        return previous;
    }
    bool operator==(const _Rb_tree_iterator& other) const { return _M_node == other._M_node; }
    bool operator!=(const _Rb_tree_iterator& other) const { return _M_node != other._M_node; }

    _Rb_tree_node_base* _M_node;
};

template <class Value>
struct _Rb_tree_const_iterator {
    explicit _Rb_tree_const_iterator(const _Rb_tree_node_base* node) : _M_node(node) {}
    _Rb_tree_const_iterator(const _Rb_tree_iterator<Value>& other) : _M_node(other._M_node) {}
    _Rb_tree_const_iterator& operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    _Rb_tree_const_iterator& operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }

    const _Rb_tree_node_base* _M_node;
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc = allocator<Value> >
class _Rb_tree {
    typedef _Rb_tree_node_base* BasePtr;
    typedef const _Rb_tree_node_base* ConstBasePtr;
    typedef _Rb_tree_node<Value> Node;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    typedef _Rb_tree_const_iterator<Value> const_iterator;

    _Rb_tree() : compare(), header(), count(0)
    {
        header._M_color = _S_red;
        header._M_parent = 0;
        header._M_left = &header;
        header._M_right = &header;
    }
    ~_Rb_tree() { _M_erase(root()); }

    iterator begin() { return iterator(header._M_left); }
    iterator end() { return iterator(&header); }

    iterator lower_bound(const Key& key) { return lower(root(), headerNode(), key); }
    iterator find(const Key& key)
    {
        iterator position = lower(root(), headerNode(), key);
        return position == end() || Compare()(key, keyOf(position._M_node)) ? end() : position;
    }
    pair<iterator, iterator> equal_range(const Key& key)
    {
        Node* x = root();
        Node* y = headerNode();
        while (x != 0) {
            if (Compare()(keyOf(x), key))
                x = right(x);
            else if (Compare()(key, keyOf(x))) {
                y = x;
                x = left(x);
            } else {
                Node* upperNode = right(x);
                Node* upperParent = y;
                y = x;
                x = left(x);
                return pair<iterator, iterator>(lower(x, y, key), upper(upperNode, upperParent, key));
            }
        }
        return pair<iterator, iterator>(iterator(y), iterator(y));
    }
    void erase(iterator position)
    {
        Node* node = static_cast<Node*>(_Rb_tree_rebalance_for_erase(position._M_node, header));
        destroy(node);
        --count;
    }
    void erase(iterator first, iterator last)
    {
        if (first == begin() && last == end())
            clear();
        else
            while (first != last)
                erase(first++);
    }
    size_t erase(const Key& key)
    {
        pair<iterator, iterator> range = equal_range(key);
        const size_t before = count;
        erase(range.first, range.second);
        return before - count;
    }
    void clear()
    {
        _M_erase(root());
        header._M_left = &header;
        header._M_parent = 0;
        header._M_right = &header;
        count = 0;
    }

    Node* createNode(const Value& value)
    {
        Node* node = allocator<Node>().allocate(1);
        allocator<Value>().construct(&node->_M_value_field, value);
        return node;
    }
    iterator _M_insert_(ConstBasePtr x, ConstBasePtr p, const Value& value)
    {
        bool insertLeft = (x != 0 || p == headerNode() || Compare()(KeyOfValue()(value), keyOf(p)));
        Node* node = createNode(value);
        _Rb_tree_insert_and_rebalance(insertLeft, node, const_cast<BasePtr>(p), header);
        ++count;
        return iterator(node);
    }
    pair<iterator, bool> _M_insert_unique(const Value& value);
    // Inserts next to a hint, as the map subscript operator does.
    iterator _M_insert_unique_(const_iterator hint, const Value& value)
    {
        if (hint._M_node == headerNode()) {
            if (count > 0 && Compare()(keyOf(header._M_right), KeyOfValue()(value)))
                return _M_insert_(0, header._M_right, value);
            else
                return _M_insert_unique(value).first;
        } else if (Compare()(KeyOfValue()(value), keyOf(hint._M_node))) {
            const_iterator before = hint;
            if (hint._M_node == header._M_left)
                return _M_insert_(header._M_left, header._M_left, value);
            else if (Compare()(keyOf((--before)._M_node), KeyOfValue()(value))) {
                if (before._M_node->_M_right != 0)
                    return _M_insert_(hint._M_node, hint._M_node, value);
                else
                    return _M_insert_(0, before._M_node, value);
            } else
                return _M_insert_unique(value).first;
        } else if (Compare()(keyOf(hint._M_node), KeyOfValue()(value))) {
            const_iterator after = hint;
            if (hint._M_node == header._M_right)
                return _M_insert_(0, header._M_right, value);
            else if (Compare()(KeyOfValue()(value), keyOf((++after)._M_node))) {
                if (hint._M_node->_M_right == 0)
                    return _M_insert_(0, hint._M_node, value);
                else
                    return _M_insert_(after._M_node, after._M_node, value);
            } else
                return _M_insert_unique(value).first;
        } else
            return iterator(const_cast<BasePtr>(hint._M_node));
    }

    void _M_erase(Node* node);

private:
    static const Key& keyOf(ConstBasePtr node)
    {
        return KeyOfValue()(static_cast<const Node*>(node)->_M_value_field);
    }
    static Node* left(BasePtr node) { return static_cast<Node*>(node->_M_left); }
    static Node* right(BasePtr node) { return static_cast<Node*>(node->_M_right); }
    Node* headerNode() { return static_cast<Node*>(&header); }
    Node* root() { return static_cast<Node*>(header._M_parent); }

    void destroy(Node* node)
    {
        allocator<Value>().destroy(&node->_M_value_field);
        allocator<Node>().deallocate(node, 1);
    }
    iterator lower(Node* x, Node* y, const Key& key)
    {
        while (x != 0) {
            if (!Compare()(keyOf(x), key)) {
                y = x;
                x = left(x);
            } else
                x = right(x);
        }
        return iterator(y);
    }
    iterator upper(Node* x, Node* y, const Key& key)
    {
        while (x != 0) {
            if (Compare()(key, keyOf(x))) {
                y = x;
                x = left(x);
            } else
                x = right(x);
        }
        return iterator(y);
    }

    Compare compare;
    _Rb_tree_node_base header;
    size_t count;
};

template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > >
class map {
public:
    typedef pair<const Key, T> value_type;
    typedef _Rb_tree<Key, value_type, _Select1st<value_type>, Compare, Alloc> Tree;
    typedef typename Tree::iterator iterator;

    iterator begin() { return tree.begin(); }
    iterator end() { return tree.end(); }
    iterator find(const Key& key) { return tree.find(key); }
    size_t erase(const Key& key) { return tree.erase(key); }
    iterator insert(iterator position, const value_type& value) { return tree._M_insert_unique_(position, value); }
    iterator lower_bound(const Key& key) { return tree.lower_bound(key); }
    T& operator[](const Key& key)
    {
        iterator position = lower_bound(key);
        if (position == end() || Compare()(key, (*position).first))
            position = insert(position, value_type(key, T()));
        return (*position).second;
    }

private:
    Tree tree;
};

}
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {

class ReferenceCounter {
public:
    ReferenceCounter() : references(0) {}
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    IReferenceCounted() : ReferenceCounter() {}
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object)
{
    object->grab();
}

void intrusive_ptr_release(const IReferenceCounted *object);

namespace video {

class CMaterialRenderer;
class CMaterial;
class CVertexStreams;

void intrusive_ptr_add_ref(const CMaterial *material);
void intrusive_ptr_release(const CMaterial *material);
void intrusive_ptr_add_ref(const CVertexStreams *streams);
void intrusive_ptr_release(const CVertexStreams *streams);

}
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <typename U>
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
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *old = px;
        px = other.px;
        other.px = old;
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }

private:
    T *px;
};

template <bool Condition, typename T = void>
struct enable_if_c {
    typedef T type;
};
template <typename Condition, typename T = void>
struct enable_if : enable_if_c<Condition::value, T> {
};

}

namespace glitch {
namespace collada { class CMeshSceneNode; class CColladaFactory; }

namespace core {

float reciprocal_squareroot(float value);

template <typename T>
class vector2d {
public:
    vector2d(const vector2d<T> &other)
    {
        v[0] = other.v[0];
        v[1] = other.v[1];
    }

    T v[2];
};

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d<T> &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (__builtin_expect(length != 0, true)) {
            length = reciprocal_squareroot(length);
            X *= length;
            Y *= length;
            Z *= length;
        }
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template <typename T>
class vector4d {
public:
    vector4d(T x, T y, T z, T w) : X(x), Y(y), Z(z), W(w) {}

    T X;
    T Y;
    T Z;
    T W;
};

class quaternion {
public:
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    // Sets the rotation from Euler angles in radians.
    quaternion(float x, float y, float z)
    {
        double angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);
        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);
        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);

        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;

        X = static_cast<float>(sr * cpcy - cr * spsy);
        Y = static_cast<float>(cr * spcy + sr * cpsy);
        Z = static_cast<float>(cr * cpsy - sr * spcy);
        W = static_cast<float>(cr * cpcy + sr * spsy);
        normalize();
    }
    quaternion &normalize()
    {
        float length = X * X + Y * Y + Z * Z + W * W;
        if (__builtin_expect(length != 0.0f, true)) {
            length = reciprocal_squareroot(length);
            X *= length;
            Y *= length;
            Z *= length;
            W *= length;
        }
        return *this;
    }

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class CMatrix4;

template <typename T>
class aabbox3d {
public:
    aabbox3d() : MinEdge(FLT_MAX, FLT_MAX, FLT_MAX), MaxEdge(-FLT_MAX, -FLT_MAX, -FLT_MAX) {}
    void reset(T x, T y, T z)
    {
        MaxEdge.X = x; MaxEdge.Y = y; MaxEdge.Z = z;
        MinEdge.X = x; MinEdge.Y = y; MinEdge.Z = z;
    }
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *, SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(IAttributes *, SAttributeReadWriteOptions *);
    virtual ~IAttributeExchangingObject() {}
};
}

template <typename T>
class ISharedMemoryBlockHeader;

namespace video {

struct SColor {
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : red(red), green(green), blue(blue), alpha(alpha)
    {
    }

    union {
        struct {
            unsigned char red;
            unsigned char green;
            unsigned char blue;
            unsigned char alpha;
        };
        unsigned int value;
    };
};

}
}

namespace boost {

// Retail calls this destructor out of line in this file.
template <>
intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();

}

namespace glitch {
namespace video {

enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2, ESPT_UNKNOWN_5 = 5, ESPT_UNKNOWN_6 = 6, ESPT_FLOAT = 12 };
enum E_TEXTURE_COORD { ETC_U, ETC_V, ETC_W };
enum E_TEXTURE_CLAMP { ETC_REPEAT = 0 };
enum E_VERTEX_ATTRIBUTE { EVA_POSITION = 0, EVA_UNKNOWN_1 = 1, EVA_COLOR0 = 18 };
enum E_BUFFER_MAP_ACCESS { EBMA_UNKNOWN_5 = 5 };

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
};

namespace detail {

template <typename T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <typename Material, typename Header>
class IMaterialParameters {
public:
    template <typename T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};

}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    const boost::intrusive_ptr<CMaterialRenderer> &getMaterialRenderer() const { return renderer; }

    mutable int references;

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_add_ref(const CMaterial *material)
{
    __sync_add_and_fetch(&material->references, 1);
}

class ITexture : public IReferenceCounted {
public:
    void setWrap(E_TEXTURE_COORD coordinate, E_TEXTURE_CLAMP clamp);
    void setWrap(E_TEXTURE_CLAMP clamp)
    {
        setWrap(ETC_U, clamp);
        setWrap(ETC_V, clamp);
        setWrap(ETC_W, clamp);
    }
};

}
}

namespace boost {

// Retail calls this destructor out of line in this file.
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();

}

namespace glitch {
namespace video {

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *name, const char *unknown);
};

class IBuffer : public IReferenceCounted {
public:
    const unsigned char *getData() const { return data; } // Name inferred.
    void *map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);
    void unmap() const;

private:
    unsigned char *data;
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short attribute;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    unsigned int getVertexCount() const { return vertexCount; }
    SVertexStream *getStream(E_VERTEX_ATTRIBUTE attribute, SVertexStream *begin, SVertexStream *end);
    const SVertexStream *getStreams() const { return reinterpret_cast<const SVertexStream *>(this + 1); }
    SVertexStream *getStream(E_VERTEX_ATTRIBUTE attribute)
    {
        return getStream(attribute, reinterpret_cast<SVertexStream *>(this + 1), streamsEnd);
    }

    mutable int references;

private:
    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned int unknown_0c;
    SVertexStream *streamsEnd;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams)
{
    __sync_add_and_fetch(&streams->references, 1);
}

inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    if (__sync_sub_and_fetch(&streams->references, 1) == 0) {
        streams->~CVertexStreams();
        ::operator delete(const_cast<CVertexStreams *>(streams));
    }
}

class IVideoDriver {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void setOption(unsigned int option, bool enabled);
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void setDepthRange(float nearValue, float farValue);

    bool getOption(unsigned int option) const { return (options & option) != 0; }

private:
    unsigned char unknown_04[116];
    unsigned int options;
    unsigned char unknown_7c[76];

public:
    CTextureManager *textureManager;
};

}

namespace scene {

class ISceneNode;
class ISceneNodeAnimator;
class ITimelineController;
class ITriangleSelector;
class SRenderTree;
class CSceneManager;
enum E_CULLING_TYPE { EAC_OFF };

class ICullingDataConsumer {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void addNode(ISceneNode *node, int unknown); // Name inferred.
};

class IRenderList { // Name inferred.
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void registerNode(ISceneNode *node, const void *unknown, const boost::intrusive_ptr<video::CMaterial> &material,
                              int technique, int pass, int unknown_5, int maximumDistance);
};

class CSceneManager {
public:
    void registerNode(ISceneNode *node, const boost::intrusive_ptr<video::CMaterial> &material, int technique, int pass,
                      int unknown_5, int maximumDistance)
    {
        renderList->registerNode(node, 0, material, technique, pass, unknown_5, maximumDistance);
    }

    unsigned char unknown_00[44];
    IRenderList *renderList;
};

// Names inferred.
class CloudAnimator {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void setTimeline(int unknown);
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual ITimelineController *&getTimeline();
};
struct AnimatorListNode {
    AnimatorListNode *next;
    AnimatorListNode *previous;
    CloudAnimator *value;
};

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(void const*);
    virtual void onRegisterSceneNodeCompile(void const*);
    virtual void onAnimate(float);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*) = 0;
    virtual void renderCompile(void*);
    virtual void getRenderTree(SRenderTree*);
    virtual void getRenderVertexCount(void*) const;
    virtual const char *getName() const;
    virtual void setName(char const*);
    virtual void setNameString(const void *name); // overload of setName taking a string
    virtual const core::aabbox3d<float> &getBoundingBox() const = 0;
    virtual const core::aabbox3d<float> &getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(void const*, core::aabbox3d<float>&) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool);
    virtual bool isVisible(void const*) const;
    virtual void getCullingData(ICullingDataConsumer&);
    virtual int getID() const;
    virtual void setID(int);
    virtual void getUID() const;
    virtual void getScopeID() const;
    virtual void addChild(boost::intrusive_ptr<ISceneNode> const&);
    virtual void removeChild(boost::intrusive_ptr<ISceneNode> const&);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const&);
    virtual void removeAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const&);
    virtual void removeAnimators();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::vector3d<float> &getScale() const;
    virtual void setScale(core::vector3d<float> const&);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(core::quaternion const&);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(core::vector3d<float> const&);
    virtual void setAutomaticCulling(void const*, E_CULLING_TYPE);
    virtual void getAutomaticCulling(void const*) const;
    virtual void getUserProperty() const;
    virtual void getUserPropertyStr() const;
    virtual void setTriangleSelector(boost::intrusive_ptr<ITriangleSelector> const&);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual boost::intrusive_ptr<ISceneNode> clone() const;
    virtual void setCameraOffset(float);
    virtual void getCameraOffset() const;
    virtual void setRenderingLayer(int);
    virtual void getRenderingLayer() const;
    virtual void resetTransform(bool);
    virtual void setAsShadowCaster(bool);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager*);
    virtual void onVisibilityChange(bool);
    virtual void onChangedSceneManager();

    ISceneNode(int id, const core::vector3d<float> &position, const core::quaternion &rotation,
               const core::vector3d<float> &scale);
    void setAutomaticCulling(E_CULLING_TYPE culling);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    const AnimatorListNode &getAnimators() const;
    void cloneMembers(const ISceneNode *source);
    void updateAbsolutePosition(bool recursive);
    core::vector3d<float> getAbsolutePosition() const;
    // Meaning inferred: both bits are set while the node and its parents are visible.
    bool isTrulyVisible() const { return (visibility & 24) == 24; }

protected:
    unsigned char unknown_04[236];
    CSceneManager *sceneManager;
    int unknown_f4;
    unsigned int visibility;
    int unknown_fc[3];
};

class SAnimateAndUpdateAbsolutePositionTraversal {
public:
    SAnimateAndUpdateAbsolutePositionTraversal(float time) : time(time) {}
    int traverse(ISceneNode *node); // The return type is uncertain.

private:
    float time;
};

class CMeshBuffer : public IReferenceCounted {
public:
    void setFlag(bool f) { flag = f; }
    const boost::intrusive_ptr<video::CVertexStreams> &getVertexStreams() { return vertexStreams; }
    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return vertexStreams; }
    unsigned int getVertexCount() const { return getVertexStreams()->getVertexCount(); }

private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
    unsigned char unknown_0c[29];
    bool flag;
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual unsigned int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(unsigned int index) const;
};

class IMeshSceneNode : public ISceneNode {
public:
    virtual void slot_f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual const core::vector3d<float> &getTarget() const;
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual float getAspectRatio() const;
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void setFarValue(float value);
};

// Drives the clips of an animated object; the names of the class and its functions are inferred.
class ITimelineController {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void setTime(float time);
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual float getLength(int unknown) const;
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void setSpeed(float speed);
};

class IBillboard {
public:
    virtual ~IBillboard() {}
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void render(void *unknown);
};

}
}

struct GraphicsDevice {
    int unknown_00[2];
    glitch::video::IVideoDriver *driver;
};

class Application {
public:
    glitch::video::IVideoDriver *getVideoDriver() const { return device->driver; }

    static Application *s_application;

private:
    unsigned char unknown_00[96956];
    GraphicsDevice *device;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ICameraSceneNode *getCamera() const;
};

class DayTime {
public:
    static const int OneDay;
};

// A billboard that follows the camera.
class MyBillboard : public glitch::scene::IBillboard, public glitch::scene::ISceneNode {
public:
    void setPositionHack();
    float getHeight() const { return offset.Z; }

private:
    unsigned char unknown_10c[188];
    float size[2];
    glitch::core::vector3d<float> offset;
};

struct SkyBoxColors {
    int unknown_00;
    glitch::video::SColor colors[8];
};

void lerpColor(glitch::video::SColor &result, const glitch::video::SColor &from, const glitch::video::SColor &to,
               float amount);
glitch::video::IVideoDriver *GetVideoDriver();
float GetHiResFarPlaneDistance();
extern bool gDrawSkybox;
extern float g_midZVal;

namespace std {
template <> size_t vector<glitch::core::vector2d<float>, GameAllocator<glitch::core::vector2d<float> > >::size() const;
template <> void vector<glitch::collada::CMeshSceneNode *, allocator<glitch::collada::CMeshSceneNode *> >::push_back(glitch::collada::CMeshSceneNode *const &);
}
class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    CustomSkyBoxSceneNode(const char *texture, int id);
    virtual ~CustomSkyBoxSceneNode();
    virtual bool onRegisterSceneNode(const void *unknown);
    virtual void render(void *unknown);
    virtual const glitch::core::aabbox3d<float> &getBoundingBox() const;
    virtual void getCullingData(glitch::scene::ICullingDataConsumer &consumer);
    virtual unsigned int getMaterialCount() const;
    virtual int getType() const { return 's' | ('k' << 8) | ('y' << 16) | ('_' << 24); }
    virtual boost::intrusive_ptr<glitch::scene::ISceneNode> clone() const;
    virtual boost::intrusive_ptr<glitch::video::CMaterial> &getMaterial(unsigned int index);

    void setNightState(bool night);
    void setTex(const char *name);
    void setCityColor(glitch::video::SColor *colors);
    void setSunColor(glitch::video::SColor color);
    void setSkyColor(SkyBoxColors &colors, float amount, float first, float second, float third);
    void UpdateSkyboxLighting();
    void updateAnim(long long time);

private:
    typedef std::vector<unsigned int, GameAllocator<unsigned int> > IndexVector;

    boost::intrusive_ptr<MyBillboard> sun;
    boost::intrusive_ptr<MyBillboard> moon;
    IndexVector *cells[8]; // The vertices of the sky at each height.
    std::vector<glitch::core::vector2d<float>, GameAllocator<glitch::core::vector2d<float> > > cityVertexHeights;
    std::vector<glitch::core::vector2d<float>, GameAllocator<glitch::core::vector2d<float> > > unknown_13c;
    glitch::core::aabbox3d<float> box;
    boost::intrusive_ptr<glitch::video::CMaterial> nightMaterial;
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    glitch::scene::IMeshSceneNode *skyNode;
    glitch::scene::IMeshSceneNode *cityNode;
    glitch::scene::IMeshSceneNode *unknown_170;
    std::vector<glitch::collada::CMeshSceneNode *, std::allocator<glitch::collada::CMeshSceneNode *> > meshNodes;
    glitch::scene::CloudAnimator *unknown_180;
    boost::intrusive_ptr<glitch::scene::ISceneNode> animatedNode;
    glitch::scene::ITimelineController *animation;
    float unknown_18c[2];
    bool nightState;
    GameString textureName;
};


extern bool g_drawSkyBoxTexture;
extern bool g_drawSkyBoxSun;
extern bool g_drawSkyBoxMoon;
boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *file, glitch::collada::CColladaFactory *factory);
MyBillboard *SunMoonBillboardSetup(glitch::video::IVideoDriver *driver, CustomSkyBoxSceneNode *sky, const char *texture, bool moon);
class GS3DStuff {
public:
    static void ChangeMaterialType(glitch::collada::CMeshSceneNode *node, int unknown, unsigned int type);
};
void sortClouds(glitch::collada::CMeshSceneNode **first, glitch::collada::CMeshSceneNode **last);
namespace boost {
template <>
intrusive_ptr<MyBillboard> &intrusive_ptr<MyBillboard>::operator=(MyBillboard *);
template <>
intrusive_ptr<glitch::scene::ISceneNode> &intrusive_ptr<glitch::scene::ISceneNode>::operator=(const intrusive_ptr<glitch::scene::ISceneNode> &);
}

struct StreamUnmapper {
    StreamUnmapper(glitch::video::SVertexStream *stream, unsigned char *data) : stream(stream), data(data) {}
    ~StreamUnmapper()
    {
        if (data)
            stream->buffer->unmap();
    }

    glitch::video::SVertexStream *stream;
    unsigned char *data;
};

CustomSkyBoxSceneNode::CustomSkyBoxSceneNode(const char *texture, int id)
    : glitch::scene::ISceneNode(id, glitch::core::vector3d<float>(0, 0, 0), glitch::core::quaternion(0, 0, 0, 1),
                                glitch::core::vector3d<float>(1, 1, 1)),
      skyNode(0), cityNode(0), unknown_170(0)
{
    using namespace glitch;
    typedef std::map<unsigned int, IndexVector> HeightMap;

    video::IVideoDriver *driver = Application::s_application->getVideoDriver();
    nightState = false;
    ISceneNode::setAutomaticCulling(scene::EAC_OFF);
    animatedNode = ConstructScene("./skybox_skinned.bdae", 0);
    ISceneNode::addChild(animatedNode);
    if (g_drawSkyBoxTexture) {
        cityNode = static_cast<scene::IMeshSceneNode *>(animatedNode->getSceneNodeFromUID("farcity-mesh").get());
        unknown_170 = static_cast<scene::IMeshSceneNode *>(animatedNode->getSceneNodeFromUID("farcity2-mesh").get());
        collada::CMeshSceneNode *cloud = 0;
        int index = 0;
        do {
            char name[128];
            sprintf(name, "clouds_%2.2d-mesh", index);
            cloud = reinterpret_cast<collada::CMeshSceneNode *>(animatedNode->getSceneNodeFromUID(name).get());
            if (cloud) {
                meshNodes.push_back(cloud);
            } else {
                sprintf(name, "clouds_%2.2d-mesh-skin", index);
                cloud = reinterpret_cast<collada::CMeshSceneNode *>(animatedNode->getSceneNodeFromUID(name).get());
                if (cloud)
                    meshNodes.push_back(cloud);
            }
            ++index;
        } while (cloud);
        sortClouds(meshNodes.begin().base(), meshNodes.end().base());
        unknown_180 = animatedNode->getAnimators().next->value;
        unknown_180->setTimeline(0);
        animation = unknown_180->getTimeline();
    }
    skyNode = static_cast<scene::IMeshSceneNode *>(animatedNode->getSceneNodeFromUID("sky-mesh").get());
    GS3DStuff::ChangeMaterialType(reinterpret_cast<collada::CMeshSceneNode *>(skyNode), 0, 0);
    moon = 0;
    skyNode->getMesh()->getMeshBuffer(0)->setFlag(true);
    box.reset(0, 0, 0);
    unknown_18c[1] = 0;
    unknown_18c[0] = 0;
    sun = 0;
    if (texture && cityNode)
        setTex(texture);
    if (g_drawSkyBoxSun)
        sun = SunMoonBillboardSetup(driver, this, "./add-sun.tga", false);
    if (g_drawSkyBoxMoon)
        moon = SunMoonBillboardSetup(driver, this, "./add-moon.tga", true);
    for (int i = 0; i < 8; ++i)
        cells[i] = 0;

    boost::intrusive_ptr<scene::IMesh> mesh = skyNode->getMesh();
    boost::intrusive_ptr<scene::CMeshBuffer> buffer(mesh->getMeshBuffer(0));
    boost::intrusive_ptr<video::CVertexStreams> streams = buffer->getVertexStreams();
    streams->getStream(video::EVA_COLOR0);

    HeightMap heights;
    video::SVertexStream *positions = streams->getStream(video::EVA_POSITION);
    unsigned char *positionData =
        static_cast<unsigned char *>(positions->buffer->map(video::EBMA_UNKNOWN_5)) + positions->offset;
    for (unsigned int i = 0; i < streams->getVertexCount(); ++i) {
        const core::vector3d<float> *position =
            reinterpret_cast<core::vector3d<float> *>(positionData + i * positions->stride);
        heights[static_cast<unsigned int>(position->Z * 255.0f)].push_back(i);
    }

    int index = 0;
    for (HeightMap::iterator it = heights.begin(); it != heights.end(); ++it, ++index) {
        cells[index] = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/GLitchExtensions/CustomSkyBoxSceneNode.cpp", 317, 1) IndexVector;
        *cells[index] = it->second;
    }

    if (cityNode) {
        mesh = cityNode->getMesh();
        buffer = mesh->getMeshBuffer(0);
        streams = buffer->getVertexStreams();
        video::SVertexStream *stream = streams->getStream(video::EVA_UNKNOWN_1);
        unsigned char *data =
            static_cast<unsigned char *>(stream->buffer->map(video::EBMA_UNKNOWN_5)) + stream->offset;
        StreamUnmapper unmapper(stream, data);
        for (unsigned int i = 0; i < buffer->getVertexCount(); ++i)
            cityVertexHeights.push_back(*reinterpret_cast<core::vector2d<float> *>(data + i * stream->stride));
    }
    if (unknown_170) {
        mesh = unknown_170->getMesh();
        buffer = mesh->getMeshBuffer(0);
        streams = buffer->getVertexStreams();
        video::SVertexStream *stream = streams->getStream(video::EVA_UNKNOWN_1);
        unsigned char *data =
            static_cast<unsigned char *>(stream->buffer->map(video::EBMA_UNKNOWN_5)) + stream->offset;
        StreamUnmapper unmapper(stream, data);
        for (unsigned int i = 0; i < buffer->getVertexCount(); ++i)
            unknown_13c.push_back(*reinterpret_cast<core::vector2d<float> *>(data + i * stream->stride));
    }
    UpdateSkyboxLighting();
    if (positionData)
        positions->buffer->unmap();
}

// Fitted: this explicit instance only changes the order in which GCC expands the calls of C1 and C2. Without it the two
// constructors exchange three calls of size() and one of _M_insert_(). Retail is not known to have a copy of this function.
template glitch::scene::IMesh *boost::intrusive_ptr<glitch::scene::IMesh>::operator->() const;
