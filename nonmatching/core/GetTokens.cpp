// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=480
// Not matched: 1,076 bytes as in retail, and one of 269 words differs. In the growth of the vector, the first test of the second
// loop that copies strings is "cmp r7, r2" (position, end) in retail and "cmp r2, r7" here.
// Cause: GCC orders the two values of a comparison by their SSA numbers. The copy of the loop header (pass ch) gives the position
// a new number from the list of numbers that earlier passes released. Here it gets 985 and the end has 143. The other
// value in the same place, newFinish, gets 89. Retail's position has a lower number than the end, so one released number
// more or less before that pass would be enough. In vrp1 the position after the first loop is replaced by the first loop's
// counter. Fitted: the limit of 480 (465, 480 and 500 give the same code, 435 and 530 do not), "used" on addToken, its test of a
// negative length and its allocator parameter. Each is explained at its place.
// The notes below up to round 32 speak of an older draft with 1,072 bytes, which had the token block written out in the loop.
// Tried: forms and orders of the skipEmpty test and of the separator comparison, a shared helper for the two blocks,
// int and unsigned counters, both forms of the loop's end, an explicit allocator, __builtin_expect, and, on an earlier
// draft, -O2 and every -fno- flag of -O3.
// Also tried: explicit instances of the vector and string helpers, which make GCC inline them late, with limits of 435
// to 560. None came closer.
// Cause of the second difference: GCC estimates 8 runs of that block here, and it moves blocks of about 4 or fewer. The
// standalone push_back of this file already has retail's order; only the inlined copy differs. Explicit instances of
// max_size, _M_check_len, _M_insert_aux, end and std::max with limits from 200 to 800 did not change it.
// Round 8 (attempts used up): one cause explains both differences. The estimated frequency of the token block is
// 0.645 of the match block here (29 percent for !skipEmpty, 50 for length != 0); retail's must lie between about 0.4 and
// 0.57. With a named bool for the condition it is 0.29: then the block of the smaller length moves behind the function as
// in retail, but GCC no longer moves the load of _S_empty_rep into the growth path (that needs a frequency of 10), and the
// hoisted constant 0 takes fp. Not found: a condition that gives 0.5. Also tried: helpers for the token block (early and
// "used"), a late _M_insert_aux, iterators built in push_back, and inline functions for both comparisons.
// Round 10 (two attempts): the function against the real library headers of the NDK, with three forms of the condition
// and with limits from 440 to 900, gives 1,004 to 1,500 bytes and at most 230 equal instructions; this draft has 242.
// Round 11 (one set): explicit instances of vector::size (no change) and _M_allocate (1,100 bytes), both of which retail
// shares. The test of length gets 50 percent because the token block is not dominated by it, so the call heuristic
// counts only for !skipEmpty. A positive test of a count, which gives the block about 0.5, gives 1,056 bytes, so the
// frequency alone is not the cause.
// Round 12 (two sets): the string cures do not help. Explicit instances of _M_dispose and ~basic_string, _M_dispose outside
// the class, and the file without "extern template", with limits of 435, 470 and 520, give the same code or more
// differences. Thirteen forms of the condition and of the match block (predicates inside "||", a conditional expression,
// a comparison of the pointers, continue) also give the same code or more differences.
// Round 14 (three sets): one parameter at a time. hot-bb-frequency-fraction from 1 to 4000 and inline-unit-growth and
// large-unit-insns around the values above give 432 to 1524 bytes, never retail's code, so no parameter brings the
// missing instruction. It is the jump back from a cold block: retail moves the clamp of the length at 0x294 out of
// line. Other forms of the test of skipEmpty and the length, and a lower probability forced as a diagnosis, give this
// same code or more differences. One frequency alone therefore does not explain it.
// The limits keep the last push_back and the last string release out of line, as in retail.
// Round 17 (one attempt): -fno-unit-at-a-time, which retail seems to use (see the clones of the Character file), gives
// this same code.
// Round 20 (two attempts): the list of calls is explained. With the real library headers, instances of ~basic_string() and
// push_back(), -finline-limit=400 and a growth limit calculated from -fdump-ipa-inline-details (70 percent of 283), GCC
// expands the first push_back and the first release and leaves the second ones, size() and _M_allocate as calls, like
// retail. The size is 1,100 bytes, though, and both differences above stay. 46 combinations of the type of length, the
// condition and the last test under these limits are not closer. The limits are therefore not the cause.
// Round 24 (two attempts): 1: six forms of std::allocator and of new_allocator, with and without own constructors and destructor,
// each with an explicit instance of size, max or _Destroy: this same code, or 960 bytes with _Destroy. The case of a text of
// length zero does not occur here, because the constructor of the string is called. 2: the condition as a predicate with early
// returns, four forms with limits of 435, 450 and 470: 964 to 1,120 bytes, none closer.
// Round 18 (four attempts, w16): one of retail's 266 instructions is missing. "const bool drop = skipEmpty && length == 0; if
// (!drop)" moves the clamp of the length behind the function as in retail, with the same size, but the constant 0 and the load of
// _S_empty_rep then take other registers (shape 34 instead of 25). The opposite bool, "keep", gives 1,048 bytes. A minimum or
// a mutable bool in _M_check_len gives 1,076 bytes and 266 instructions, but not retail's: one block for max_size() serves both
// tests. Limits from 430 to 500 and eleven forms of the loop with "drop" are not closer.
// Round 30 (three attempts of six; read in Ghidra, no sibling has the function): none is closer.
// 1: five forms of the result of _M_check_len (if with return, two tests, inverted tests): this same code, or 1,088 bytes.
// 2: the loops of copy_backward, __uninitialized_copy and _Destroy: this size or 908 bytes. push_back with an early return gives
//    1,076 bytes, but 156 words differ, so its size is chance.
// 3: three orders of the two halves of _M_insert_aux: this same code.
// Calculated from -fdump-tree-profile-details: the block of the growth runs 17 times and the clamp of the length 8 times, always
// about half of it. The load of _S_empty_rep needs 10 and the clamp at most 4, so only a growth of about 10 fits. That asks for
// about 1,000 runs of the token block instead of 1,643. The test of the character gives 28 percent, that of skipEmpty 29 and that
// of length 50; about 18 percent for the character would fit, and no form found gives it.
// Round 31 (six attempts, none closer). The missing instruction is the jump back from the clamp, so no test of retail is missing.
// 1, 3, 5: the whole token block in a late helper (commented "used") with its guard inside, for the loop alone or for both
//    places, with limits of 435 to 800, and 16 forms of its parameters. With limits of 465 to 495 and the loop alone it gives
//    retail's list of calls and moves the clamp behind the function as in retail, and the address of token goes to the stack. It
//    is 1,064 bytes, though: the constant 0 and a copy of &tokens take registers, skipEmpty and text go to the stack.
//    Its estimates: 1,248 for the match block (28 percent for the character and 29 for the call in it give 14), 902 for the token
//    block, 9 for the growth and 5 for the clamp, so a clamp of 5 is moved too.
// 2: the string and vector declarations of Application::LoadProfile with six sets of explicit instances and eight limits: at best
//    this same code (size, _M_allocate, push_back and the release as there, limit 470). The declarations are not the cause.
// 4: a helper that builds the string, late or not, with six limits: this same code or another size.
// 6: eight places of "continue" with three limits: this same code or more differences. GCC 4.4.3 gives "continue" 50 percent, so
//    it does not change an estimate.
// Round 32 (five attempts, none adopted). Estimates as token block / growth / clamp; this draft has 1,643 / 17 / 8. The clamp
//    goes behind the function at 5 or less, and the load of _S_empty_rep comes as in retail with a growth of 11, but not with 9.
// 1, 2: only the test of the length as a late predicate, five bodies, for the loop or both places, limits of 435 to 500: 637 / 7
//    / 4, or 930 / 7 / 4 with "length > 0". The clamp is out of line, but the load is missing; 968 to 1,500 bytes.
// 3: _M_check_len as an explicit instance with six forms of early returns, limits of 435 to 570: 1,643 / 17 / 8 to 11, so the
//    clamp stays in line; 1,088 bytes or more.
// 4: the token block in a late helper with the guard "if (skipEmpty && length <= 0) return;". Calculated before the build: the
//    signed test gives the return 27 percent in addition to 39, so 1,078 / 11 / 5. This is the first form with both the clamp and
//    the load as in retail. For the loop alone, with a limit of 480, it has retail's 1,076 bytes, but 180 words differ: as in
//    round 31 the constant 0 and a copy of &tokens take registers.
//    With the helper in both places and skipEmpty false in the last call (not the right behaviour, the last test is then missing)
//    the registers of the loop are right except for skipEmpty and the address of token, as in this draft.
// 5: the same with the last test in front of the call, four forms and limits of 460 to 570: 1,004 or 1,124 bytes, and the wrong
//    registers of 4. So the last test decides whether the constant 0 gets a register.
// Round 33 (six attempts, decompiled again in Ghidra). Weights of IRA in the form of round 32 with 1,076 bytes, as cost
//    (priority): skipEmpty 1,320 (47), address of token 1,870 (81), constant 0 1,880 (144, it gets fp). skipEmpty needs more than
//    81, so a cost of about 2,270 or more: a match block of about 2,200 runs instead of 1,248, and a token block of at most half
//    of it.
// 1: the whole branch of the separator in a late helper, three conditions and nine limits: a match block of 3,442, but 984 to
//    1,528 bytes.
// 2: the test "!skipEmpty || length > 0" in the loop and the token block in a late helper, with and without an early return for a
//    negative length. The call is no longer in the tested block, which keeps its 2,548 runs, and the token block has 1,304. All
//    registers are right: 6 words differ. Without the early return the clamp of the length stays in line (1,080 bytes).
// 3: the helper without skipEmpty: 3 words. The helper in both places: 996 or 1,124 bytes.
// 4: the same with every limit from 481 to 499: nothing between these two sizes.
// 5: the allocator of the string as a default argument, so that its temporary belongs to GetTokens: both stack slots are right, 1
//    word differs. Six other forms of the last comparison: no effect, or 1,056 bytes.
// 6: six forms of __uninitialized_copy, two of _Destroy and four of _M_insert_aux (47 builds): the same word, or 1,104 bytes.
typedef unsigned int size_t;

extern "C" void *memcpy(void *destination, const void *source, size_t size);

void operator delete(void *memory);
void operator delete[](void *memory);
inline void *operator new(size_t, void *place) throw() { return place; }

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);

template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline int operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

template <class T> class new_allocator {
public:
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};
}

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T> struct char_traits;

template <class T> class allocator : public __gnu_cxx::new_allocator<T> {
public:
    allocator() throw() {}
    ~allocator() throw() {}
};

template <class T> inline const T &max(const T &left, const T &right)
{
    if (left < right)
        return right;
    return left;
}

// The reference-counted string of libstdc++, reduced to what this file needs.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int referenceCount;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        bool _M_is_leaked() const { return referenceCount < 0; }
        void _M_destroy(const Allocator &) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&referenceCount, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    basic_string(const basic_string &other);
    basic_string(const T *text, const Allocator &allocator = Allocator());
    basic_string &operator=(const basic_string &other) { return this->assign(other); }
    basic_string &assign(const basic_string &other);
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    size_t size() const { return _M_rep()->length; }
    T &operator[](size_t position)
    {
        _M_leak();
        return _M_p[position];
    }
    Allocator get_allocator() const { return Allocator(); }

private:
    _Rep *_M_rep() const { return &(reinterpret_cast<_Rep *>(_M_p))[-1]; }
    void _M_leak()
    {
        if (!_M_rep()->_M_is_leaked())
            _M_leak_hard();
    }
    void _M_leak_hard();

    T *_M_p;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;
extern template class basic_string<char, char_traits<char>, allocator<char> >;

template <class T> inline void _Destroy(T *object) { object->~T(); }
template <class T> inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        std::_Destroy(first);
}

template <class T> inline T *__uninitialized_copy(T *first, T *last, T *result)
{
    for (; first != last; ++first, ++result)
        ::new (static_cast<void *>(result)) T(*first);
    return result;
}

template <class T> inline T *copy_backward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class T, class Alloc> struct _Vector_base {
    struct _Vector_impl : public Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    _Vector_base() : _M_impl() {}
    ~_Vector_base();
    T *_M_allocate(size_t count);
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Alloc = allocator<T> > class vector : protected _Vector_base<T, Alloc> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() {}
    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    vector(const vector &other);
    ~vector();
    size_t size() const; // called, not inlined, in retail
    size_t max_size() const { return this->_M_impl.max_size(); }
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
            newFinish = std::__uninitialized_copy(this->_M_impl._M_start, position.base(), newStart);
            ++newFinish;
            newFinish = std::__uninitialized_copy(position.base(), this->_M_impl._M_finish, newFinish);
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish);
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = newStart;
            this->_M_impl._M_finish = newFinish;
            this->_M_impl._M_end_of_storage = newStart + length;
        }
    }
};
}

// Retail holds this copy, which the last call of push_back in GetTokens uses.
template void std::vector<std::string>::push_back(const std::string &);

typedef std::vector<std::string> Tokens;

// Adds the first characters of text as a token. Three stand-ins, all fitted: "used" makes GCC expand the call late, as it does
// with a helper that other functions call. The test of a negative length is never true; it lowers the estimate of the block,
// and GCC removes it. The allocator is a parameter so that its temporary belongs to the caller, as the stack slots show.
inline __attribute__((used)) void addToken(Tokens &tokens, const char *text, int length,
    const std::allocator<char> &allocator = std::allocator<char>())
{
    if (length < 0)
        return;
    char *copy = new char[length + 1];
    memcpy(copy, text, length);
    copy[length] = '\0';
    std::string token(copy, allocator);
    delete[] copy;
    tokens.push_back(token);
}

// Splits text at every character that separators holds. skipEmpty drops the tokens without characters.
std::vector<std::string> GetTokens(const char *text, std::string separators, bool skipEmpty)
{
    std::vector<std::string> tokens;
    const char *current = text;
    int length = 0;
    while (*current) {
        bool found = false;
        for (int i = 0; i < separators.size(); ++i) {
            if (*current == separators[i]) {
                if (!skipEmpty || length > 0)
                    addToken(tokens, text, length);
                found = true;
                ++current;
                text = current;
                length = 0;
            }
        }
        if (!found) {
            ++current;
            ++length;
        }
    }
    if (length > 0) {
        char *copy = new char[length + 1];
        memcpy(copy, text, length);
        copy[length] = '\0';
        std::string token(copy);
        delete[] copy;
        tokens.push_back(token);
    }
    return tokens;
}
