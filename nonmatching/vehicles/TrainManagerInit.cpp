// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=810
// Reads the names of the train paths and creates the trains.
// The library containers are written out here as in libstdc++ 4.4.3, because retail inlines the
// editing of the path name and the growth of the vector of paths. The parameters of the inliner stand
// for the size of the original file: with them retail's choice of inlined members is reproduced.
//
// Not matching: 2312 bytes as retail, all 562 instructions in the same order, 14 words differ (round 30, see the last notes): r7 and
// sl are exchanged in the copy of the text that _M_leak_hard() makes. The list and the older notes describe the earlier form with 353
// words:
// - the locals of TrainPath::read() (the length and the byte order test) lie above the two iterators of
//   vector::_M_insert_aux() in the frame, in retail below them (+0x100, +0x570). This shows the order in which
//   GCC inlined the two;
// - in _S_create() for the copy of "name" the new capacity has a register of its own in retail (+0x3b0);
// - in _M_check_len() for the paths retail keeps the length in one register and clamps it to max_size()
//   out of line (+0x6ec to +0x708); here it is spilled and clamped in line. That moves the later blocks;
// - r5, r6 and r7 are exchanged in most of the function.
//
// The test "count == 1" in _M_copy is that of libstdc++ and places both copies of a single character as retail does.
// The opposite test gives 2312 bytes, but more differences.
// Tried: three forms of the clamp in _M_check_len and of the one in _S_create, both orders of the locals of init(), the
// body of read() as a member, a helper, a template, outside the class and written out in init(), limits of the
// inliner from 480 to 880, single optimization flags; _S_copy_chars() with an end pointer and _Destroy() without the
// overload for pointers (both change nothing).
// Round 8: six attempts, all used.
// - __attribute__((used)) on swapInline() and on _Rep::_M_dispose() with large-unit-insns=640 puts the locals of read()
//   below the iterators as in retail. A named iterator type for the result of __uninitialized_move_a() and a
//   constructed _Rep leave 336 different lines in the trial listing instead of 411, but give 2320 bytes. Those are
//   two more hints, so they are not used here.
// - The clamp of _M_check_len() stays in line in all seven forms that were tried, and with the original headers of
//   libstdc++ 4.4.3 too. It is therefore not caused by the containers that are written out here.
// - With the original headers and no parameters for the inliner _M_mutate() is expanded in resize() as well.
// Round 10: six attempts, all used.
// - With -finline-functions at -O2 instead of -O3 the size is that of retail. The difference is -fgcse-after-reload.
// - Explicit instances of the string and vector members that retail shares, alone and together, change which members
//   are expanded. With the limit of the inliner that gives the calls of retail again, the code is the same as before.
// - Bodies with explicit instances instead of the four declared specializations also give the same code. The clamp
//   of _M_check_len() leaves the line only if size() is expanded, but retail calls size().
// Round 13, three attempts: -O3 -finline-limit=300 without the parameters expands one _M_dispose() too many (2356
// bytes); all other calls agree. Second users of 21 inline members, instances of six string members, and the limit
// of the unit from 560 to 1000 together with them give no better form. A copy_backward() with memmove changes nothing with these flags.
// Round 15, six attempts. The first value in another register is the address of the global offset table: retail r5, here
// r6. In the loop its cost is 6680 against 7840 for the text of the new name, so the text is coloured first and gets r5.
// With a string type of its own for the local name the table gets r5, but the shared address of the empty string is no
// longer kept and 84 instructions differ in shape instead of 42. The length in _M_check_len() is saved in r3 around the
// last size() here and stays in fp in retail. Later expansion of 16 inline members, seven forms of the clamp and six hints on
// it do not move the clamp out of line.
// Round 17, five attempts. The clamp of _M_check_len() leaves the line, and the length stays in fp as in retail, if the second
// half is a minimum: "if (length < size()) return max_size(); return length < max_size() ? length : max_size();". GCC then
// joins both tests into one block for max_size(), so the size is 2304 and 37 instead of 42 instructions differ in shape.
// Retail keeps the minimum itself out of line. __builtin_expect() on any of the tests, other forms of init() and of the
// byte swap, and a bool for the guards do not give that.
// Round 18, five attempts. Without literal pools this source has retail's 562 instructions; the form with the minimum has 560: the
// conditional "mvncc" and the jump back from the clamp are missing. The cause lies far above: the frequencies are scaled to the
// loop of the byte swap. The loop over the paths gets 1,798 of 10,000 and the clamp 9. With "!= 1" as the test of the byte order
// it is 1,248 and 6; if the test is forced to true as a diagnosis, 899 and 5, and then the length stays in fp and the compare with
// size() is that of retail (301 instead of 369 words differ). Retail's estimate must be lower still, so its byte swap weighs more
// than here. Nine other forms of the swap loop and ten of _M_insert_aux() do not give that.
// Round 19, six attempts. Retail holds instances of the byte swap as functions. With explicit instances GCC expands the swap later,
// which puts the locals of read() below the iterators as in retail. "== 1" as the test of the byte order then gives the loop over
// the paths 1,122 and the clamp 6: the length stays in fp and its compare with size() is that of retail. An extern template of
// _M_dispose() and the limit 632 for the unit give retail's calls. Open: retail keeps the second half of the clamp out of line
// (+0x708, +0x7ec), the block that throws the logic error comes later, and r5 and r6 (the table of addresses and the stream) are
// exchanged. Five other forms of the clamp and seven of the swap do not correct that; out-of-class or instantiated _M_dispose()
// is not expanded at all.
// The limit 660 for the unit was fitted to the form of this round. It stands for the size of retail's unit; 656 to 665 give the same code.
// Round 20, six attempts. Shared copies of getInstance(), of the string's constructor and of resize() are expanded late and put the
// table of addresses into r5 as in retail. Without resize() the size is that of retail (2312 bytes, 562 instructions), but 206
// words differ. The clamp stays in line in 25 forms of _M_check_len(), early or late. GCC expands it before the estimate, so both
// of its arms get 50 percent; a late copy gives the first arm 33, 39 or 50. In the replay of the traces the second arm would leave
// the line with a weight of at most 3 (5 percent of the 62 of the entry), against 6 here. The block that throws the logic error
// weighs 168 against 75 for the block that creates the SoundManager; retail's order needs at most the same weight.
// Round 21, two attempts (9 and 11 variants): a weight of at most 3 is not sufficient. "count == 0 ||" in the clamp gives its
// second arm 3, and a repeated test of the free space around the growth gives it 1, but the arm stays in line. The two arms
// share the weight evenly in all these forms; retail's second arm probably has at most a third of it. Helpers for the free space,
// for the clamp and for the length test change nothing.
// Weights that retail needs, by the replay: the loop over the paths has 1,122, the growth 11 and the entry 62. The second arm of the clamp
// must have at most a third of the weight of the edge around it (here both have 6), so the first arm needs about two
// thirds of the growth. The block that throws the logic error needs at most the 75 of the block that creates the SoundManager
// (here 168). Worth a try: a test that is expanded late from a function with a bool, as in src/game/world/PhysicInfo.cpp.
// Round 30, from 185 to 14 words:
// - "== 0" as the test of the byte swap, as in src/game/core/Endian.cpp, moves the clamp of _M_check_len() out of line;
// - the end of the text comes from a helper that is expanded late and tests for null first;
// - _S_construct() also compares the allocators, as in libstdc++;
// - getInstance() returns a local pointer, which gives two compares retail's operand order;
// - a late copy of read() puts its locals below the iterators of _M_insert_aux(). The explicit instances of the byte swap are then
//   not needed. The limit for the unit is fitted again: 810, or 829 with an instance for int.
// Open: the address of the empty text is in r7 and the length in sl in retail, here the other way round (+0x270 to +0x340). GCC colours
// the one with more weight first. The length has 337 here and the address 317; retail needs the length to be at most the same.
// With read() expanded early the sums are 286 and 285, so one unit is missing, but then the stack slots are wrong (24 words).
// By a model of the weights the loop over the paths would need 1,507 to 1,517 or 1,740 to 1,743 of 10,000 there; the forms of the swap
// give 1,123, 1,249, 1,475 and 1,799. A late _M_mutate() gives the right registers, but its copies of the characters or of
// _M_dispose() are then not expanded as in retail ("used" and extern template, limits 660 to 2000). No effect: seven forms of
// _S_empty_rep() and _M_leak_hard(), four of __uninitialized_move_a(), the order of the tests in _M_mutate(), locals in init().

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
    static Char *copyCalled(Char *destination, const Char *source, size_t count)
    {
        return static_cast<Char *>(memcpy(destination, source, count));
    }
    static size_t length(const Char *text) { return strlen(text); }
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
        Char *_M_clone(const Alloc &allocator, size_t extra = 0);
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
    // The same function; retail calls it from resize, but inlines it in _M_leak_hard.
    void _M_mutateInline(size_t position, size_t oldLength, size_t newLength);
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
Char *basic_string<Char, Traits, Alloc>::_Rep::_M_clone(const Alloc &allocator, size_t extra)
{
    const size_t requested = this->_M_length + extra;
    _Rep *const rep = _S_create(requested, this->_M_capacity, allocator);
    if (this->_M_length)
        _M_copy(rep->_M_refdata(), _M_refdata(), this->_M_length);
    rep->_M_set_length_and_sharable(this->_M_length);
    return rep->_M_refdata();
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
        _M_mutateInline(0, 0, 0);
    _M_rep()->_M_set_leaked();
}

template <class Char, class Traits, class Alloc>
void basic_string<Char, Traits, Alloc>::_M_mutateInline(size_t position, size_t oldLength, size_t newLength)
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
        memcpy(_M_data() + position + newLength, _M_data() + position + oldLength, moved);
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

template <class InputIterator, class T, class Alloc>
inline T *__uninitialized_move_a(InputIterator first, InputIterator last, T *result, Alloc &allocator)
{
    T *current = result;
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
// Retail calls the shared copy of this member once and expands the other calls.
extern template void String::_Rep::_M_dispose(const GameAllocator<char> &);
// Retail shares these two as well.
extern template String::basic_string(const char *, const GameAllocator<char> &);
extern template void String::resize(size_t);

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

namespace Data {
class TrainPath {
public:
    virtual void finalize();
    // "used" is a stand-in for the shared copy, which has GCC expand this one late.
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
