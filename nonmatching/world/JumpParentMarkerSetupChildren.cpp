// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=1300 --param inline-unit-growth=0
// JumpParentMarker::setupChildren, apart from JumpParentMarker.cpp because it needs the editing members of
// the libstdc++ string, which follow libstdc++ 4.4.3 here. Partial layouts; members without a retail name are
// inferred. The two inlining limits stand for the size of the original source file.
//
// Unfinished: 3,556 of 3,556 bytes, 2 of 867 instructions differ (see round 23 of w11 below; the older notes describe earlier states).
// Tried: instances of every string member used (only append(const char *) helps), the forms of the early return,
// of newArray, of the clamp and of the append call; five forms of the clamp with two orders of the comparison; the
// limit, the length and the early return of append(position, count).
// Round 9: the size. Retail has one more instruction in the clamp of the capacity in the loop (+0x3a4: movcc and movcs
// into a third register, here one movcs), two more in the cold block of number.append, which it enters with one jump
// instead of repeating the test, and 4 bytes of padding. Tried: explicit instances or "used" for the vector and
// quaternion helpers, newArray, clear() and the constructors, three spellings of "i != count", and each of the four
// that change the budget with 12 limits from 1265 to 1500. All other spellings leave these places as they are.
// Round 10: an unsigned index in newArray gives retail's "cmp count, i": with a signed index the induction variable pass
// replaces the test and writes the index first. The block of number.append: GCC gives it 450 of 1421 (half of the 900
// that pass the early return, because "limit > 2" has no estimate), so the block layout places it in round 2, before the
// cold blocks of the loop. Retail places it in round 3, which needs less than 284. The registers of the clamp and the
// two exchanged stack slots follow from the same frequencies. Tried: "used" on 14 string members ("_M_copy" makes the
// rest closer, but 3,528 bytes), extern template for the class and for the append members (2,576 to 3,676 bytes), and
// a switch or a helper for the early return as a diagnosis (they raise the frequency instead).
// Round 11, five attempts, none adopted: "used" on size() (no change), no early inlining with the limit (2,312 bytes) and
// without limits (7,912), "used" on eight larger members (3,616), on _M_check and _M_limit (3,548, one exact section
// less) and on _M_copy (3,528). A frequency of 39% instead of 50% for the append block would put it where retail has it.
// Round 12, 1 attempt, not adopted: a scratch copy with the original <string> and <vector> headers and no limits has 8,936
// bytes. No single limit separates retail's calls there, because reserve() and _M_clone() are expanded into operator+ before
// operator+ itself is considered.
// Round 15, section +0x000, 3 attempts, not adopted: single "extern template" declarations for ten larger string members at four
// limits (1) and for fourteen small ones at three limits (2), and that of _M_copy, alone and with _M_limit, at twelve (3).
// Most change nothing at 1248. The one of _M_copy lowers the differing instructions from 276 to 256, but the size to 3,528.
// Round 23, 6 attempts. Adopted: append(string, position, count) is marked "used", so GCC expands it late with its own branch
// estimates. Its cold block is then entered with one jump as in retail, and only the movcc of the clamp in the loop is missing. The
// limit is fitted again: 1285 to 1325 give the same code (one more call is left at 1275, one more is expanded at 1350).
// 1: -fno-unit-at-a-time, -fno-toplevel-reorder and -fno-early-inlining with 16 limits: the first two change nothing. 2: four
// forms of that append, early and late. 3: nine forms of the clamp; std::min's form with references gives retail's 3,556 bytes, but
// by another compare and not by the movcc, so it is not used. 4: twelve small members marked "used": no change, because GCC still
// expands them early. 5: the guard at the start as a helper, early and late: the block falls only to 528. 6: a call inside
// the block (3,344 to 3,828 bytes).
// Round 21 of w11 (after round 23), 4 attempts, 139 builds: still 3,552 bytes, but 45 instead of 223 instructions differ when registers
// are ignored, and the "used" mark on append(string, position, count) is gone. char_traits::length() is expanded late instead, as in
// other files. With that and the clamp as an "if", the cold block of number.append stands where retail has it. 1: fourteen forms of the
// clamp and of the allocators, each with and without the late length(). std::min() with references gives 3,556 bytes here too, but by
// another compare. 2: "used" on 27 string members, no gain. 3: 29 forms of the inverse rotation and of the loop; an argument by
// value loads the rotation in retail's order. 4: 35 forms of the constructor, vector and quaternion helpers, no gain.
// Round 22 of w11, 6 attempts, 158 builds: 3,556 of 3,556 bytes, and every instruction has the retail operation; 6 differ in their
// registers or operand order. The cold blocks, the clamp in the loop, r7 and sl, and the two stack slots had one common cause:
// their order follows from block frequencies, and a replay of the block layout gives retail's order only if all frequencies are
// about a fifth of the earlier ones. So the hottest block is a loop inside a loop that is no longer in the code. An empty loop of four
// passes (diagnosis in a scratch copy only) confirmed it. Its source is the copy constructor of the quaternion, which copies
// the four parts in a loop; GCC unrolls it completely after the frequencies are set. 1: 36 forms of the strings, no gain.
// 2: the diagnosis. 3: 38 forms of the quaternion's copies. 4 to 6: 74 forms of the inverse, the capacity and the calls.
// Assigning the rotation to a default quaternion and negating Z, Y and X in this order gives the last orders but these:
// - +0x154: retail loads the name into r9 and its length over it, here the name goes through r0;
// - +0x928: the four products with the W of the inverse have their operands exchanged. The order in the source does not matter,
//   GCC sorts them by the age of the values; without the separate assignment they are right, but then three other places differ.
// Round 23 of w11, 10 attempts: 2 instructions differ. Four attempts (74 builds) for the products at +0x928, which are solved: the
// quaternion's copy constructor counts down and reads through a pointer, and the rotation is copied by it instead of assigned.
// The W of the inverse is then a younger value than the W of the object, and GCC sorts the operands as in retail.
// Six attempts (109 builds) for +0x154, no gain. Retail loads the name's text into r9, where its address was before the temporary
// string was made, and then the length over it. Here the second load goes through r0. The cause is the path for an empty text: there
// begin == end holds, and the second value range pass replaces begin by end, which is in r0, so the joined value gets r0 too. Retail
// keeps begin. 1: forms of the constructor's end expression and of _S_construct(). 2: getters and other reads of the name. 3: forms of
// the allocators and of the temporary. 4: c_str(), length() and the count of the append. 5: forms of strlen(). 6: "used" on 17
// string members with two limits. -fno-tree-vrp, as a diagnosis, changes most of the function.

typedef __SIZE_TYPE__ size_t;

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
}

void *CustomAlloc(size_t size, const char *file, int line, int category);
void CustomFree(void *memory, int hint);
void *GlitchAlloc(size_t size, glitch::memory::E_MEMORY_HINT hint);
void GlitchFree(void *memory);
void atomicAdd(volatile int *value, int amount);

extern "C" {
int atoi(const char *text);
int sprintf(char *text, const char *format, ...);
}

inline void *operator new(size_t, void *place) { return place; }

namespace glitch {
namespace core {

template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    template <typename U>
    struct rebind {
        typedef SAllocator<U, Hint> other;
    };

    SAllocator() {}
    template <typename U>
    SAllocator(const SAllocator<U, Hint> &) {}

    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
};

template <typename T, memory::E_MEMORY_HINT Hint>
inline bool operator==(const SAllocator<T, Hint> &, const SAllocator<T, Hint> &)
{
    return true;
}

}
}

template <typename T>
class GameAllocator {
public:
    template <typename U>
    struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    template <typename U>
    GameAllocator(const GameAllocator<U> &) {}
    ~GameAllocator() {}

    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);

inline int __exchange_and_add_dispatch(int *value, int amount) { return __exchange_and_add(value, amount); }
inline void __atomic_add_dispatch(int *value, int amount) { atomicAdd(value, amount); }
}

namespace std {

void __throw_logic_error(const char *text) __attribute__((noreturn));
void __throw_length_error(const char *text) __attribute__((noreturn));
void __throw_out_of_range(const char *text) __attribute__((noreturn));

template <typename Char>
struct char_traits;

template <>
struct char_traits<char> {
    static void assign(char &target, const char &value) { target = value; }
    // Expanded late, as in the original file; that gives the estimate for the null test of the string constructor.
    __attribute__((used)) static size_t length(const char *text) { return __builtin_strlen(text); }
    static char *copy(char *target, const char *source, size_t count)
    {
        return static_cast<char *>(__builtin_memcpy(target, source, count));
    }
};

struct __false_type {};
struct forward_iterator_tag {};

template <typename T>
inline bool __is_null_pointer(T *pointer)
{
    return pointer == 0;
}

template <typename T>
inline int __distance(const T *first, const T *last)
{
    return last - first;
}

template <typename T>
inline int distance(const T *first, const T *last)
{
    return std::__distance(first, last);
}

template <typename T>
struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        typedef typename Alloc::template rebind<char>::other RawBytesAllocator;

        static const size_t _S_max_size = ((size_t(-1) - sizeof(_Rep_base)) / sizeof(Char) - 1) / 4;
        static const Char _S_terminal = Char();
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
            Traits::assign(this->_M_refdata()[length], _S_terminal);
        }
        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        Char *_M_grab(const Alloc &first, const Alloc &second)
        {
            return (!_M_is_leaked() && first == second) ? _M_refcopy() : _M_clone(first);
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Alloc &allocator);
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Alloc &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(Char);
            RawBytesAllocator(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
        Char *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                __gnu_cxx::__atomic_add_dispatch(&this->_M_refcount, 1);
            return _M_refdata();
        }
        Char *_M_clone(const Alloc &allocator, size_t extra = 0);
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const basic_string &other)
        : _M_dataplus(other._M_rep()->_M_grab(Alloc(other.get_allocator()), other.get_allocator()), other.get_allocator())
    {
    }
    basic_string(const Char *text, const Alloc &allocator = Alloc())
        : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + size_t(-1), allocator), allocator)
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    basic_string &operator=(const basic_string &other) { return this->assign(other); }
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

    size_t size() const { return _M_rep()->_M_length; }
    size_t length() const { return _M_rep()->_M_length; }
    size_t capacity() const { return _M_rep()->_M_capacity; }
    static size_t max_size() { return _Rep::_S_max_size; }
    const Char *c_str() const { return _M_data(); }
    Alloc get_allocator() const { return _M_dataplus; }

    void reserve(size_t capacity);
    basic_string &append(const basic_string &other);
    basic_string &append(const basic_string &other, size_t position, size_t count);
    basic_string &append(const Char *text, size_t count);
    basic_string &append(const Char *text) { return this->append(text, Traits::length(text)); }

private:
    Char *_M_data() const { return _M_dataplus._M_p; }
    Char *_M_data(Char *text) { return (_M_dataplus._M_p = text); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }
    size_t _M_check(size_t position, const char *text) const
    {
        if (position > this->size())
            __throw_out_of_range(text);
        return position;
    }
    void _M_check_length(size_t removed, size_t added, const char *text) const
    {
        if (this->max_size() - (this->size() - removed) < added)
            __throw_length_error(text);
    }
    size_t _M_limit(size_t position, size_t offset) const
    {
        const bool isInside = offset < this->size() - position;
        return isInside ? offset : this->size() - position;
    }
    bool _M_disjunct(const Char *text) const
    {
        return less<const Char *>()(text, _M_data()) || less<const Char *>()(_M_data() + this->size(), text);
    }
    static void _M_copy(Char *target, const Char *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*target, *source);
        else
            Traits::copy(target, source, count);
    }
    static void _S_copy_chars(Char *target, const Char *first, const Char *last) { _M_copy(target, first, last - first); }
    template <typename Iterator>
    static Char *_S_construct_aux(Iterator first, Iterator last, const Alloc &allocator, __false_type)
    {
        return _S_construct(first, last, allocator, forward_iterator_tag());
    }
    template <typename Iterator>
    static Char *_S_construct(Iterator first, Iterator last, const Alloc &allocator)
    {
        return _S_construct_aux(first, last, allocator, __false_type());
    }
    template <typename Iterator>
    static Char *_S_construct(Iterator first, Iterator last, const Alloc &allocator, forward_iterator_tag);

    mutable _Alloc_hider _M_dataplus;
};

template <typename Char, typename Traits, typename Alloc>
typename basic_string<Char, Traits, Alloc>::_Rep *
basic_string<Char, Traits, Alloc>::_Rep::_S_create(size_t capacity, size_t oldCapacity, const Alloc &allocator)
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

    void *place = RawBytesAllocator(allocator).allocate(size);
    _Rep *rep = new (place) _Rep;
    rep->_M_capacity = capacity;
    rep->_M_set_sharable();
    return rep;
}

template <typename Char, typename Traits, typename Alloc>
Char *basic_string<Char, Traits, Alloc>::_Rep::_M_clone(const Alloc &allocator, size_t extra)
{
    const size_t requested = this->_M_length + extra;
    _Rep *rep = _Rep::_S_create(requested, this->_M_capacity, allocator);
    if (this->_M_length)
        _M_copy(rep->_M_refdata(), _M_refdata(), this->_M_length);
    rep->_M_set_length_and_sharable(this->_M_length);
    return rep->_M_refdata();
}

template <typename Char, typename Traits, typename Alloc>
template <typename Iterator>
Char *basic_string<Char, Traits, Alloc>::_S_construct(Iterator first, Iterator last, const Alloc &allocator, forward_iterator_tag)
{
    if (first == last && allocator == Alloc())
        return _Rep::_S_empty_rep()._M_refdata();
    if (__is_null_pointer(first) && first != last)
        __throw_logic_error("basic_string::_S_construct null not valid");

    const size_t length = static_cast<size_t>(std::distance(first, last));
    _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
    _S_copy_chars(rep->_M_refdata(), first, last);
    rep->_M_set_length_and_sharable(length);
    return rep->_M_refdata();
}

template <typename Char, typename Traits, typename Alloc>
void basic_string<Char, Traits, Alloc>::reserve(size_t capacity)
{
    if (capacity != this->capacity() || _M_rep()->_M_is_shared()) {
        if (capacity < this->size())
            capacity = this->size();
        const Alloc allocator = get_allocator();
        Char *text = _M_rep()->_M_clone(allocator, capacity - this->size());
        _M_rep()->_M_dispose(allocator);
        _M_data(text);
    }
}

template <typename Char, typename Traits, typename Alloc>
basic_string<Char, Traits, Alloc> &basic_string<Char, Traits, Alloc>::append(const Char *text, size_t count)
{
    if (count) {
        _M_check_length(size_t(0), count, "basic_string::append");
        const size_t length = count + this->size();
        if (length > this->capacity() || _M_rep()->_M_is_shared()) {
            if (_M_disjunct(text)) {
                this->reserve(length);
            } else {
                const size_t offset = text - _M_data();
                this->reserve(length);
                text = _M_data() + offset;
            }
        }
        _M_copy(_M_data() + this->size(), text, count);
        _M_rep()->_M_set_length_and_sharable(length);
    }
    return *this;
}

template <typename Char, typename Traits, typename Alloc>
basic_string<Char, Traits, Alloc> &basic_string<Char, Traits, Alloc>::append(const basic_string &other)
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

template <typename Char, typename Traits, typename Alloc>
basic_string<Char, Traits, Alloc> &
basic_string<Char, Traits, Alloc>::append(const basic_string &other, size_t position, size_t count)
{
    other._M_check(position, "basic_string::append");
    count = other._M_limit(position, count);
    if (count) {
        const size_t length = count + this->size();
        if (length > this->capacity() || _M_rep()->_M_is_shared())
            this->reserve(length);
        _M_copy(_M_data() + this->size(), other._M_data() + position, count);
        _M_rep()->_M_set_length_and_sharable(length);
    }
    return *this;
}

template <typename Char, typename Traits, typename Alloc>
basic_string<Char, Traits, Alloc> operator+(const Char *left, const basic_string<Char, Traits, Alloc> &right)
{
    const size_t length = Traits::length(left);
    basic_string<Char, Traits, Alloc> result;
    result.reserve(length + right.size());
    result.append(left, length);
    result.append(right);
    return result;
}

template <typename Char, typename Traits, typename Alloc>
inline basic_string<Char, Traits, Alloc> operator+(const basic_string<Char, Traits, Alloc> &left, const Char *right)
{
    basic_string<Char, Traits, Alloc> result(left);
    result.append(right);
    return result;
}

template <typename Char, typename Traits, typename Alloc>
inline basic_string<Char, Traits, Alloc>
operator+(const basic_string<Char, Traits, Alloc> &left, const basic_string<Char, Traits, Alloc> &right)
{
    basic_string<Char, Traits, Alloc> result(left);
    result.append(right);
    return result;
}

template <typename Iterator>
inline void _Destroy(Iterator first, Iterator last)
{
    for (; first != last; ++first)
        first->~basic_string();
}

template <typename T, typename Alloc>
class vector {
public:
    void clear() { _M_erase_at_end(start); }

private:
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, finish);
        finish = position;
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    GlitchString;

template std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > &std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >::append(const char *);

namespace glitch {
namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator-(const vector3d<T> &other) const
    {
        vector3d<T> result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion(const quaternion &other)
    {
        const float *source = &other.X;
        for (int i = 3; i >= 0; --i)
            (&X)[i] = source[i];
    }
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    float X;
    float Y;
    float Z;
    float W;
};

}
}

// Only the position of the two getters in the virtual table is used.
class LevelObject {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual void unknown_slot_44();
    virtual void unknown_slot_48();
    virtual void unknown_slot_4c();
    virtual void unknown_slot_50();
    virtual void unknown_slot_54();
    virtual void unknown_slot_58();
    virtual void unknown_slot_5c();
    virtual void unknown_slot_60();
    virtual void unknown_slot_64();
    virtual void unknown_slot_68();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;

protected:
    unsigned char unknown_04[44];
    GameString name;
    unsigned char unknown_34[84];
};

class GameObjectManager {
public:
    void Add(LevelObject *object, int type);
    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
    void Remove(LevelObject *object);

    static GameObjectManager sGom;
};

class ParentMarker : public LevelObject {
public:
    // The place of a child as seen from the marker.
    struct ChildrenInfo {
        ChildrenInfo() : object(0) {}
        ChildrenInfo(LevelObject *child, LevelObject *parent);
        ChildrenInfo &operator=(const ChildrenInfo &other)
        {
            object = other.object;
            offset = other.offset;
            rotation = other.rotation;
            return *this;
        }

        LevelObject *object;
        glitch::core::vector3d<float> offset;
        glitch::core::quaternion rotation;
    };

protected:
    std::vector<GameString, GameAllocator<GameString> > childNames;
    ChildrenInfo *children;
    int childCount;
};

inline glitch::core::quaternion operator*(const glitch::core::quaternion &left, const glitch::core::quaternion &right)
{
    return glitch::core::quaternion(right.W * left.X + left.W * right.X + right.Y * left.Z - right.Z * left.Y,
                                    right.W * left.Y + left.W * right.Y + right.Z * left.X - right.X * left.Z,
                                    right.W * left.Z + left.W * right.Z + right.X * left.Y - right.Y * left.X,
                                    right.W * left.W - right.X * left.X - right.Y * left.Y - right.Z * left.Z);
}

inline glitch::core::quaternion getInverse(glitch::core::quaternion rotation)
{
    rotation.Z = -rotation.Z;
    rotation.Y = -rotation.Y;
    rotation.X = -rotation.X;
    return rotation;
}

class JumpParentMarker : public ParentMarker {
public:
    void setupChildren();

private:
    enum { FIRST_LANDING_CHILD = 2, OBJECT_TYPE_2 = 2 };

    glitch::core::vector3d<float> minimum;
    glitch::core::vector3d<float> maximum;
    int index;
};

// The game's helper for arrays of objects, inline in retail; its name is inferred.
template <class T>
inline T *newArray(unsigned int count, const char *file, int line, int category)
{
    T *items = static_cast<T *>(CustomAlloc(count * sizeof(T), file, line, category));
    for (unsigned int i = 0; i != count; ++i)
        new (&items[i]) T;
    return items;
}

// Finds the objects of a jump by name. The last two characters of the marker's own name are the number of the
// jump: the first child is its camera, the second its start area and the others its landing areas.
void JumpParentMarker::setupChildren()
{
    children = 0;
    if (childCount <= 0)
        return;
    children = newArray<ChildrenInfo>(childCount, "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/ParentMarker.cpp", 145, 2);

    char text[4];
    GlitchString childName;
    GlitchString number;
    number.append(name.c_str(), name.length() - 2, 2);
    index = atoi(number.c_str());

    childName = "SceneCamera_Jump_" + number;
    children[0] = ChildrenInfo(GameObjectManager::sGom.GetGameObjectByName(childName.c_str(), false), this);
    childName = "JumpParentMarker_Start_" + number;
    children[1] = ChildrenInfo(GameObjectManager::sGom.GetGameObjectByName(childName.c_str(), false), this);
    for (int i = 0; i < childCount - FIRST_LANDING_CHILD; ++i) {
        sprintf(text, "%u", i);
        childName = "JumpParentMarker_End" + GlitchString(text) + "_" + number;
        ChildrenInfo &child = children[i + FIRST_LANDING_CHILD];
        LevelObject *object = GameObjectManager::sGom.GetGameObjectByName(childName.c_str(), false);
        const glitch::core::vector3d<float> offset = object->GetPosition() - GetPosition();
        const glitch::core::quaternion own = GetRotation();
        const glitch::core::quaternion inverse = getInverse(own);
        const glitch::core::quaternion rotation = object->GetRotation() * inverse;
        child.object = object;
        child.offset = offset;
        child.rotation = rotation;
    }

    for (int i = 0; i < childCount; ++i) {
        GameObjectManager::sGom.Remove(children[i].object);
        GameObjectManager::sGom.Add(children[i].object, OBJECT_TYPE_2);
    }
    childNames.clear();
}
