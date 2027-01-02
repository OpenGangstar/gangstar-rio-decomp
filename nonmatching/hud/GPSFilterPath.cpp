// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=1559
// The two parameters are fitted: retail inlines only some of the calls, and this limit gives the right set. Values
// from 1558 to 1585 gave the same code in round 37, measured with -fno-unit-at-a-time, which was still set then; 1556
// gives 3,504 bytes and 1600 gives 3,720. Without either parameter GCC inlines nearly every call (4,448 bytes).
//
// GPS::_filterPath does not match yet: 3,604 bytes, 1 of 901 words differs, at +0xbdc. All blocks stand as in
// retail. Instructions in sections of 512 bytes by retail offset, as exact / other registers, offsets or targets /
// different:
//   0x0000 128/  0/  0
//   0x0200 128/  0/  0
//   0x0400 128/  0/  0
//   0x0600 128/  0/  0
//   0x0800 128/  0/  0
//   0x0a00 127/  1/  0
//   0x0c00 128/  0/  0
//   0x0e00   5/  0/  0
// Open: the operands of the product of the two Y at the sharp turn (+0xbdc): retail has previous.Y first.
//
// Round 40 (w14), six attempts (171 builds), still 1 word.
// Calculated: in 076t the parts are named in the order next.Z, next.Y, next.X, previous.Z, previous.Y, previous.X (the
// vector declared first comes first), each with the next name of the list of released names. That list is here 1710, 611,
// 1088, 1091, 1031, 1084, 1085, 414, 14, 20. Retail needs previous below next in all three parts. With next declared
// first that takes a list that begins two to five names later. With previous declared first, Y is right (611), and the
// first name has to be smaller than the fourth, the third smaller than the sixth. The first two names are those of the
// loop in the vector's destructor.
// 1. copy() and swap() divided as in libstdc++ 4.4.3, with __miter_base, __niter_base and __alloc_swap (13): the list
//    stays the same.
// 2. One variable for the closest point, declared with next and previous (22): its parts come after them in the list all
//    the same, because the result of getClosestPoint() is a temporary value of its own.
// 3. The end of the function and the iterators, next first (15): no change.
// 4. isShortcut() and crosses(), previous first (39): an early return in isShortcut() puts X right too; only Z is left
//    (+0xbe4, 1710 against 1088).
// 5. Other statements, previous first, with and without that return (42): no change.
// 6. Scope and place of closest and start, and the temporary values of the two closest loops (40): a copy of the point
//    gives the same 1 word (Z), the scopes another size.
//
// Round 39 (w14), six attempts (140 builds), 11 words to 1.
// 1. The difference "next" in two steps (34, limits of 1559, 1585 and 1620). GCC gives r1 to the address whose last
//    load stands last in the block. A copy of points[i + 1] loads that point as a whole first, so the address of points[i]
//    comes last. The copy needs a name of its own: then the differences keep the names next.X to next.Z, and s16 to
//    s18 are right as well. 3 words.
// 2. The pool (3). The two constants were not exchanged by the compiler: they were misread here. All loads in retail show
//    1000 squared where this file had 300 squared, and the other way round. 1 word.
// 3. The names of previous and next (19): declared in the other order, X and Z are wrong in place of Y.
// 4. Forms of other statements (18): only an early return in isShortcut() moves the names, 2 words.
// 5. Place and order of the declarations (20): with closest in front of the loop 3,624 bytes; next and previous in front
//    of "changed" 3 words.
// 6. Copies of points[i - 1] and points[i] as well, with limits of 1575, 1595 and 1615 (46): a copy of points[i - 1]
//    gives the same 1 word at 1575, the others 9 words or another size.
// Calculated for that word: the operands stand by the number of their SSA names. The second scalar replacement (076t) gives
// the values after normalize() released names. The vector declared first gets 1088, 611 and 1710 for X, Y and Z, the
// second one 1084, 1031 and 1091. Retail needs previous below next in all three, so its list of released names is shifted
// against this one: something in front of the turn names or releases a value more or less.
//
// Round 38 (w14), six attempts (67 builds), 42 words to 11.
// 1. The best forms of round 37 again, with the flags as they are now (6): 42 words at best.
// 2. Other returns in crosses() (10): none better. One return more or less takes the block of "i < j" from the weight 90
//    to 0, which showed where that weight comes from.
// 3. An int or an enumeration as the result of crosses() (9): the same code.
// 4. The test as a function of its own (10), isShortcut(): 17 words. In the last double loop i had the sum 176 and
//    needs 229 to 248 by the order of retail, or slightly more. GCC takes weight away from the block of "i < j" when it
//    joins the paths of the two tests. With the test in a function that block keeps 180 in place of 90, so i has 266,
//    and all registers of the loop are those of retail. Both lines have to stand in front of the distance test.
// 5. The order of the members of Line2 and of the two lines (14): X before Y, and the line of the two later points
//    first: 12 words, and the loop is complete. The change of round 36 (Y before X) is no longer needed.
// 6. The sharp turn on that text (18): next declared before previous gives 11 words. "next = points[i + 1]; next -=
//    points[i];" gives r0 and r1 as in retail, but exchanges s16 and s18. The test as a function: 225 words or more.
//
// Round 37 (w14), six attempts (123 builds), 50 words to 42.
// 1. Limits from 1500 to 1750 together with an explicit instance of Line2::crosses() (27): 832 exact instructions at
//    best (3,600 bytes at 1630 and 1640). These were two changes in one attempt.
// 2. The destination of the last erase() (13): an iterator of its own, either order of the two iterators or a kept
//    begin() give the same 50 words, "++from" 51; "&q" gives 3,608 bytes, an iterator from p 3,652.
// 3. A second counter for i + 1 (17): 3,668 to 3,732 bytes.
// 4. The sharp turn (20, and three that did not compile): "next = points[i + 1]; next -= points[i];" gives r0 and r1 the
//    roles of retail, but exchanges s16 and s18: 51 words.
// 5. That form with other forms of previous and of the product (16): 51 words at best.
// 6. The flags (30): -fno-unit-at-a-time, a fitted flag, is not needed. Without it s8 and s9 are right as well, 42
//    words. -fsigned-char changes nothing; without -fno-strict-aliasing the size is 3,560.
// Calculated: GCC colours the loop over i as a region of its own, then the loop over j. In the first, i is not given up
// early; it stands by its sum (176) between the destination (180) and q (153). In the second it is given up early and
// then gets the register that it has in the first. So retail's r6 for i must come from the region of the loop over i or
// from the one around it.
//
// Round 36 (w14), six attempts (152 builds), 54 words to 50. The window of the growth limits was not measured.
// 1. Sharp turn (20): both vectors declared in front of the loop give the product the operands of retail, and "index
//    < count" (+0x7a8) as well: 52 words.
// 2. Conditions of the last double loop (37): all three conditions in the inner for are right; a break or another
//    order changes the size.
// 3. Its body (22): none better. A "continue" in place of the nested test moves the crossing test, 195 words.
// 4. crosses() (28): Y in front of X in the members of Line2 puts q.X into s5 and q.Y into s6, but loads q.Y first:
//    50 words.
// 5. The points, indexes and limits of that loop (26): none better.
// 6. Forms of "index < count" and of the loop in front of it (19), which attempt 1 had already put right: none
//    better.
// Calculated for the last loop: GCC colours by the sum of the references. Here: size of the copy 228, p 225,
// destination of the copy 180, i 176, q 153. Retail's registers need the order i, size, p, q, destination. That does
// not follow from any one weight for the blocks: "size before p" and "q before destination" contradict each other, so
// the order in which GCC gives up values must differ as well (i is given up early here).
//
// Round 35 (w14), six attempts (129 builds), 346 words to 54, with plain code:
// 1. --param hot-bb-frequency-fraction from 20 to 700 in place of the two fitted limits (23): the calls come close,
//    but 531 exact instructions at best.
// 2. A second test in the merge loop, to get its body below 22 percent (11): none better. "i >= 0" in the loop's
//    condition changes nothing.
// 3. -fno-early-inlining with limits from 1400 to 2900 (20): 264 exact instructions at best.
// 4. Forms of the sharp turn (19), on the text with before() of round 44: the same or worse.
// 5. The second loop (20), on that text. A value of its body had the weight 66 against 60 although both stand once in
//    the loop: the body's estimate was not consistent. The "continue" at the end of the body, a fitted form, was the
//    cause. Without it next, 0.5 and previous have the registers of retail, and 827 instructions are exact in place
//    of 769.
// 6. The first loop on the text without that "continue" (36). "changed = true; while (changed)", as in the second
//    loop, in place of do-while, and no "continue" in the merge loop either: 54 words. Each alone gives 405 or 445
//    exact instructions in place of 848.
// The "continue" statements and the do-while loop had been fitted early, and the notes below measure everything
// against them: their results on the first loop, the sharp turn and the limits hold only for that text.
//
// Round 18, four attempts (searches of 40 to 50 forms). The form above uses the container code and the explicit
// instances of GPSWhole.cpp, among them both push_back() instances, with vector operators that build their result
// directly and the constructor of line3d as before; the earlier form had 3,640 bytes and 624 exact instructions.
// Without the other instances, or with the operators on top of += and -=, fewer instructions agree at every limit. An
// unsigned count, which settled the loops of _createGeometry(), makes this function worse, so the count is signed
// here.
//
// Round 20. Crossing test, one attempt (48 forms): retail branches with "blt" and "bge" after the comparisons with
// zero, so crosses() asks for the accepted range in nested tests. This adds the missing instruction and 28 exact
// ones.
// Sharp turn, one attempt (48 forms): with both differences taken before the two normalize() calls the operands of
// the dot product agree, but the size is 3,580 and 105 fewer instructions are exact. The dot product written out, and
// other orders of the stores in the constructors, do not change them.
// First loop, four attempts (46, 42, 36 and 45 forms). GCC gives "count > 2" and "i < count - 1" 29% each, because a
// call follows both tests. A helper that returns true or false for "count > 2" makes that 50%, and GCC then does not
// rotate the loop, although the blocks of both erase() calls come into retail's order. Also without success: a helper
// for the distance test, for the limit of the merge loop and for both ends, expanded early or late, and the last one
// with 15 other limits.
//
// Notes on the earlier form with its own copy of the vector:
// The block order in the first loop depends on branch probabilities. GCC rotates the outer loop as in retail only if
// "count > 2" is more frequent than the body of the merge loop. Here the probabilities are 29% for both; retail needs
// about 34-47% for "count > 2", or less than 22% for the body. With points.front() in the first test it is 50%, and
// GCC does not rotate. The erase() priorities point the same way.
// Tried for this: while and do-while loops, "continue" at the end, a second condition in the merge loop, inverted
// tests and jumps over the first block.
// Round 12: nested tests in crosses() instead of early returns give the same code; vector operators built on -= and
// += give 3,548 bytes. With all GPS functions in one file, this crosses() and this getClosestPoint(), and a growth
// limit after the corner calls of _createGeometry(), it has 3,728 bytes.
// Round 13: with the real headers of libstdc++ 4.4.3 in place of the vector below it has 4,524 bytes, because the
// fitted limit then expands other calls. No section work was done on that form.
// Round 14. Section 0x114-0x2d4, three attempts (searches of 30 to 44 forms): helpers with an early return for the
// merge and for both ends, also expanded late and with the limit fitted again, and forms of "count > 2" and of the
// merge loop. None changes the first difference (+0x40) without breaking other sections; without the "continue" the
// frame differs.
// Section 0x7b8-0x84c, two attempts: with *(points.end() - 1) as the argument getDistanceFromSQ() stays a call and
// the size is 3,604, but retail does compute size() - 1 and far fewer instructions agree, so this is not the source.
// Forms with size() - 1 expand the call at every limit that also expands the erase() calls as retail does.
// Round 15, one attempt on section 0x114-0x2d4 (26 forms): a single __builtin_expect on any of the tests of the first
// loop, either way, with and without the trailing "continue". None settles the section: 3,480 to 3,712 bytes, and
// most of them change the frame.
// Round 17, four attempts (searches of 46 to 48 forms). Retail's file keeps both forms of erase() and std::copy() of
// the point list out of line (0x452a78, 0x452af0 and 0x453bc4). Explicit instances of them change which calls the
// fitted limit expands: 3,412 to 3,672 bytes near the limit, and more instructions differ than without them (771
// lines of the comparison against 565). The merge step as a late helper with an early return, and four other forms of
// the merge loop's limit, each with the limit fitted again, do not settle the first section either.
// Round 21, 4 attempts on the first loop (searches of 36 to 45 forms), none better. GCC turns the loop so that the
// block with the most frequent way out comes last. The way from "count > 2" has frequency 73 here, the way into the
// loop's body 103; retail needs the first to be larger, but below one half of the block's 252. A template helper with
// an explicit instance for the two ends, with an early return, raises it to 98, and then erase() is no longer
// expanded at this limit. Without effect: goto in place of if, continue or the loops, a difference compared with
// zero, and inline helpers for the ends or for one merge. Without the continue at the end of the body, the whole loop
// is laid out differently.
// Round 22, two attempts on the first loop (22 and 17 forms), judged by the frequencies in the dump of the block
// order; no form reached the range, so none was compared with retail. GCC also keeps the order if "count > 2" comes
// close to one half: blocks whose estimates differ by less than a tenth count as equal, and the rarer one is taken
// first. That leaves about 41 to 47 percent, or 104 to 119 of 252. A guard stored in a bool, in both polarities,
// gives 73 if the second condition is folded early, and 126 if it is folded late ("&& !changed"). A test of a pointer
// as the second condition gives 107, but the test stays in the code. Second conditions in the merge loop leave its
// body at 103. A late helper for both ends gives 98, also with the last index as a variable of its own.
// Round 24, four attempts (11, 50, 43 and 12 forms), none better. Loops over the three parts in members of the
// vector, or over the corners in the constructors of line3d and Line2, do scale all frequencies, but the two ways
// keep their ratio (24 and 33 of 81). They also change which calls the fitted limit expands: 530 exact instructions
// at best, with the copy constructor and a limit of 1650 to 1670. Only the assignment with limits of 1620 to 1689
// gives the branch at +0x40 retail's target, with at most 289 exact. Loops in operator== and operator*= change
// nothing else. A helper that returns a constant other than 0 and 1 gives the 98 of the other late helpers. A loop
// over the two ends, or one pass of a loop around them, gives 126.
// Round 30 (w13). The library parts of GPSAttachToPath.cpp (std::distance() and uninitialized_copy() in two layers,
// _Destroy() with two arguments, the distance in erase()) give the same code, still 346 words; the count as
// path.end() - path.begin() gives 3,612 bytes. Crossing test, two attempts: exchanged factors in the six products of
// crosses() (25 forms) and the ways to hold the two lines and their points (23 forms) are equal or worse. First loop,
// probes only: "last > 1" and "count >= 3" give the same code, one or two late helpers for the ends 3,328 and 3,376
// bytes at this limit. Sharp turn, probes only: an instance of vector3d(), the dot product written out or exchanged,
// and normalize() in the expression change nothing; Z first in dot() is worse.
// Round 32 (w13). The 346 words by kind, after aligning the two listings: 88 differ in registers only, 25 in branch
// targets, 4 in the constant pool or its offsets, 100 belong to blocks at another place, and 129 only follow from the
// shift of those.
// Sharp turn, two attempts (11 and 6 forms). The operations are those of retail. The product of the two Y has its
// operands exchanged because next.Y has a lower SSA number (632) than previous.Y (1123); in retail previous is lower
// in all three. A result that is assigned after its declaration ("Vector3 next; next = (...).normalize();", or both)
// gives the order of retail, but 350 words, so it is not used. No form changes the ranking of the registers: retail
// gives next s16 to s18, the constant 0.5 s19 and previous s20 to s22, here it is previous, next, 0.5. "index <
// count" at +0x788 is exchanged as well.
// First loop, calculated only: the call (29) with an early return (61) gives 39 percent, with a positive value (73)
// 52, with a constant result (67) 45. Only the last is in the range of 41 to 47, and that form was measured at 39
// before.
// Round 29 (w08). First the parts of GPSCreateGeometry.cpp, which matches: its library part, its explicit instances
// and its flag, each with ten limits. None is nearer: 630 exact instructions at best in place of 707 (counted without
// the addresses of branches), and without the fitted limit 1,112 to 1,165 instructions in place of 901.
// - The last index from getLastIndex(), as in GPSAttachToPath.cpp, in the test "count > 2": GCC folds it back to
//   count before it predicts, so the 29% stay.
// - The test at the start as an early return, with size() or count, and with 1 or 2 as the limit (14 forms): GCC
//   writes all of them as the same test, 63%.
// - Explicit instances of crosses(), dot(), operator==(), operator*=(), size(), getClosestPoint() and the
//   constructors of Line2 and line3d, each with six limits: none nearer, crosses() with 1620 gives 900 instructions
//   and 700 exact ones.
// - An idea that is not proven: GCC does not expand a call that it takes to be rare next to the function's start, so
//   a body with less weight could leave retail's calls without the fitted limit. An extra test in front, compiled
//   only to check this, lowers the weight of the body from 63% to 16%. With the plain flags it then leaves 13 calls,
//   retail's 14 without one erase(), but in 936 instructions, 489 of them exact. Two other tests gave 26 calls and a
//   third 12. No natural form with such a weight is known.
// Round 40 (w13), two attempts, still 346 words. The library copies of the object against retail: normalize()
// (0x3f47d8) calls reciprocal_squareroot() (0x389164) in retail. The code below has that function now. It gives the
// same words with limits of 1547 to 1571, and no other limit from 1480 to 1650 has the size of retail. Three forms of
// the product give the same code. Single flags (13 probes, among them no dominator, range or redundancy pass): 2,808
// to 3,752 bytes, none better.
// First loop: the last index, or the count less 2 or 3, as the variable in place of the count (calculated: 64 percent
// for "x > 0" with the 29 of the call give 42): 3,612 to 3,628 bytes at this limit, 250 lines or more in place of
// 168. "points.size() > 2" gives 3,628.
// Round 44 (w13), four attempts on the first loop, still 346 words. Judged first by the estimates in the dump of the
// profile pass.
// 1. 28 forms of the two tests. A difference below zero as the limit of the merge loop, "before(i, count - 1) < 0"
//    with an inline before() that returns left - right, lowers the body to 13 percent. That confirms the calculation
//    in the notes on the earlier form: the order of the blocks becomes that of retail, and 123 lines of the
//    comparison differ in place of 168. It has 3,616 bytes, because GCC keeps the subtraction ("rsb r2, r1, r8; cmp
//    r2, #0; blt" for retail's "cmp r1, r8; bgt"), so the code below does not use it. Without a helper, or with i -
//    count < -1, it is 3,636 bytes. Left are then that test, s19 and s22 exchanged, and the later sections.
// 2. The merge loop in a function of its own, four signatures with 12 limits each: 350 words at 1559, the same calls
//    stay, the estimate stays 29 because the exit leads to the next block. 3,512 bytes at 1545, 3,720 at 1575.
// 3. That function left by a return inside the loop (14 forms): 349 words. The early return makes the way out less
//    likely, so the body rises to 39 percent with no value returned; with a value it stays 29.
// 4. One hint on the limit (11 forms): an int compared with 1 folds before the profile pass (347 words) or keeps both
//    tests (13.7 percent, 3,632 bytes); a switch 3,592 bytes or 351 words; __builtin_expect() gives 0 percent and
//    3,608 bytes, 496 lines. Still needed: an estimate below 22 percent from a test that ends as a plain comparison.
// Round 45 (w13), four attempts, still 346 words.
// 1. A predicate with two returns in front of the merge body (18 forms: used, static, an explicit instance, by value
//    or reference). GCC expands the inline ones before the profile pass, and the body rises to 50 percent: 3,632 or
//    3,640 bytes. By calculation a late one does not help either: its test and the test of its result are two
//    branches, whose estimates are not combined, and the jump that is left keeps the 39 percent or more of the first.
// 2. An int predicate compared with 1 has 13.7 percent as long as the call stands. An external function keeps the
//    call (it may be replaced under -fPIC; 3,576 to 3,852 bytes), and GCC expands the inline ones too early, which
//    gives the 29 back (347 words).
// 3. Larger predicates (references, pointers, points.size()) are expanded early as well: 347 words or 3,668 bytes.
//    With -fno-early-inlining the function has 2,808 bytes at this limit; other limits were not tried.
// 4. With the first loop in retail's order (the before() form of round 44) the lines left are, apart from branch
//    targets, mostly the second loop: registers of its variables, and the place and order of its rare blocks. Eleven
//    forms of the sharp turn and the exchanged limits of the loop (34 combinations, 11 of them on the code below) are
//    equal or worse.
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

inline float reciprocal_squareroot(const float value)
{
    return 1.0f / sqrtf(value);
}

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
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator+(const vector3d &other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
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
    T dot(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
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
            *this *= reciprocal_squareroot(length);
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
        vector3d<T> direction(end.X - start.X, end.Y - start.Y, end.Z - start.Z);
        const T length = direction.getLength();
        if (length == 0)
            return end;
        direction = direction * (1 / length);
        const T distance = offset.dot(direction);
        if (distance < 0)
            return start;
        if (!(distance > length))
            return vector3d<T>(start.X + direction.X * distance, start.Y + direction.Y * distance,
                               start.Z + direction.Z * distance);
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

// The names are inferred. Parallel lines count as crossing.
template <typename T>
struct Line2 {
    Line2(const Vector3 &a, const Vector3 &b) : startX(a.X), startY(a.Y), endX(b.X), endY(b.Y) {}
    bool crosses(const Line2 &o) const
    {
        const T denominator = (o.endY - o.startY) * (endX - startX) - (o.endX - o.startX) * (endY - startY);
        if (denominator == 0)
            return true;
        const T a = ((o.endX - o.startX) * (startY - o.startY) - (o.endY - o.startY) * (startX - o.startX)) / denominator;
        if (a <= 1 && a >= 0) {
            const T b = ((endX - startX) * (startY - o.startY) - (endY - startY) * (startX - o.startX)) / denominator;
            if (b <= 1 && b >= 0)
                return true;
        }
        return false;
    }

    T startX, startY, endX, endY;
};

}

typedef lines::Line2<float> Line;

// Many files of the game use these members, so GCC does not inline them before the other optimizations. The instances
// have the same effect here.

// The name is inferred.
static bool isShortcut(const Vector3 &a, const Vector3 &b, const Vector3 &c, const Vector3 &d)
{
    const Line other(c, d);
    const Line line(a, b);
    return a.getDistanceFromSQ(c) < 1500.0f * 1500.0f || line.crosses(other);
}

namespace {

const float PI = 3.14159265359f;

}

template size_t PointList::_M_check_len(size_t count, const char *message) const;
template void ColorList::push_back(const glitch::video::SColor &value);
template float Vector3::getDistanceFromSQ(const Vector3 &) const;
template float Vector3::getLengthSQ() const;
template void IndexList::push_back(const unsigned short &value);
template void PointList::push_back(const Vector3 &value);
template float Vector3::getLength() const;
template Vector3 Vector3::operator+(const Vector3 &) const;
template Vector3 Vector3::operator-(const Vector3 &) const;
template Vector3 Vector3::operator*(float) const;
template Vector3 &Vector3::operator/=(float);
template Vector3 &Vector3::normalize();

void GPS::_filterPath(const Vector3 &position, PointList &path)
{
    int count = path.size();
    if (count > 1) {
        PointList points(path);
        count = points.size();
        bool changed;
        changed = true;
        while (changed) {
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
            }
        }

        changed = true;
        Vector3 next, previous;
        while (count > 2 && changed) {
            changed = false;
            for (int i = 1; i < count - 1 && count > 2; ++i) {
                const Vector3 after = points[i + 1];
                next = after - points[i];
                next.normalize();
                previous = points[i - 1] - points[i];
                previous.normalize();
                if (previous.dot(next) > 0.5f) {
                    points.erase(points.begin() + i);
                    --count;
                    changed = true;
                }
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
                if (isShortcut(p, q, points[j], points[j + 1])) {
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
