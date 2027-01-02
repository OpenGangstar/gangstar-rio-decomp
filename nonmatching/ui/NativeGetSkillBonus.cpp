// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=506
// Unfinished: 1,368 bytes as in retail, but 63 of 342 words differ (see round 24 below; the older notes describe earlier states).
// NativeGetSkillBonus: 1372 bytes, retail 1368. The calls are the same as in retail, and so are all instructions apart from the
// registers, the order and one extra "mov" (124 lines of the listing differ, most of them only in registers).
// Tried: the constructor with copy() and isNullPointer(), an explicit instance of it, early inlining with seven limits,
// eleven forms of the loop and of push_back(), and eighteen optimisation switches. With the string id and the value in
// variables the size is 1368, but more instructions differ.
// Round 9: six forms (names through the skill, names before bonuses, a while loop, the text as a temporary and as a
// named string, the vector ends exchanged). Four change nothing (91 instructions differ); the two that read the names
// through the skill are worse (134). Retail keeps the address of the names in r11 and the skill in r6; here that
// address is spilled to the stack and the skill is in r9.
// Round 10 (two attempts, 70 forms): "used" on fourteen string and vector functions and "extern template" for seven string
// members, each with and without the limits, are all farther away: without the limits the constructors in the four cases are
// expanded too (1,604 to 1,648 bytes), with them other functions become calls. Exchanged loop tests change nothing.
// Round 12, 6 attempts, in scratch copies with the original <string> and <vector> headers and normal early inlining; the code
// was still the earlier form. 1: headers alone, 1,544 bytes. 2: explicit instances of the string constructor and of
// vector::_M_insert_aux, 1,028. 3: constructor, _S_construct and _S_create inline, as the strings of other Rio functions
// need them, 1,584. 4: explicit instance of _Rep::_M_clone, 1,392. 5: unit limit 860 instead of 900, 1,352: the inliner
// expands everything in the loop first (up to 836 instructions) and then the four destructors and constructors of the switch,
// so a limit between the two gives exactly retail's calls. 6: _M_copy with an offline copy, 1,352: also retail's order of
// the one-character copy. The stack frame, the calls and r9 for the global offset table are then the same as in retail.
// Still different: retail keeps the address of "names" in r11 and spills the bonus iterator to sp+4 (here the iterator
// has r11 and the names are read through the skill), and it loads the members of "call" in another order.
// Round 13, 6 attempts: 1, the library layers written here as own partial classes, with explicit instances of the
// constructor and of _Rep::_M_dispose, 1,356 bytes. 2, one search of 21 single "used" marks: only ~_Vector_base came closer
// (1,352). 3, no early inlining with seven limits, with and without that mark: farther away. 4, explicit instance of
// NumberList::end(): no change. 5, the loop in a helper that takes the names by reference: no change as a static function,
// and it stays a call otherwise. 6, attempt 2 with the limit set anew, the code below.
// Why "names" differs: the first forwprop pass, right after early inlining, folds the address skill + 20 into the reads of
// begin() and end(). Retail still computes that address in r11 before the loop, so there the address reached end() only after
// that pass. The other registers, and the order in which the members of "call" are loaded, probably follow from that.
// Round 14, 4 attempts, still 1,352 bytes and 82 instructions. 1: the allocator without its own copy constructor and
// destructor and eleven sets of explicit instances or "extern template" for the string and the vectors: "extern template"
// for both vectors replaces the "used" mark of round 13 with the same code. 2: the body of the loop or its test in a helper,
// inline, "used" or static: 82 to 95. 3: a late getter for the names. 4: const iterators, a pointer and other loops. None
// keeps the address of the names.
// Round 16, 3 attempts, 43 forms. 1: retail's address in r11 is explained by a conversion of a pointer to a base class that is
// not at the start of the object. GCC adds a null test to such a conversion, and the test keeps skill + 20 as a value of its
// own until the folding pass is over. So the string ids are a base class of Skill here, which is inferred from the code only.
// The bonus iterator is then spilled to sp+4 as in retail. 2: thirteen forms of the conversion and of the level: a reference
// made with static_cast, or a member instead of a base class, has no test and gives the old code. 3: 25 orders of the
// declarations and forms of the loop: no change.
// Open: GCC colours the address of the names (priority 1741) before the global offset table (1475), so they have r9 and r11
// instead of r11 and r9, and skill is split into r6 and r10 with a "mov". Retail also puts the block for a null place of the
// new string before the block for an empty text, so its frequency is higher there than the 784 here (the other has 1365).
// Round 17, 4 attempts, about 70 forms. 1: placement forms of push_back(): with _M_grab() of the string as a function of its
// own (it is one in retail at 0x4050a0; here an explicit instance) the block for a null place has the frequency 1674 and
// stands in retail's order. 2: the end test of the loop as a predicate with an early return: the offset table gets priority
// 1825, above the address of the names (1492), and both have retail's registers r9 and r11. Both are adopted: 118 lines of the
// listing differ instead of 124. 3: other layers expanded late, and 4: seventeen forms of the loop: no better.
// Open, and now the only cause found: in the loop GCC colours skill (cost 38220, priority 3185) after the three
// temporaries of the new string, so skill moves from r6 to r10, which is the extra "mov". Retail colours skill first.
// Round 18, 3 attempts, about 43 forms, in a merged file of the whole unit with the real string and vector headers,
// -finline-limit=300 -fno-unit-at-a-time and no fitted limit: 1,372 bytes, the calls of retail and the same single cause.
// 1: plain loops instead of isAtEnd() exchange r9 and r11 again. 2: other predicates, and 3: the text and the value in
// variables. Inside the loop GCC colours names (one read per test, frequency 1000) before skill (one read per pass, 910),
// so skill loses r6 to the temporaries. Without a separate allocation for the loop, skill would get r6 as in retail.
// Round 19, 1 attempt of nine forms, chosen after reading the allocator's dump: no gain. Outside the loop skill already gets r6
// and the three temporaries r7, r8 and r10, as in retail. In the allocation of the loop, skill (cost 38220, priority 3185) is
// set aside as a possible spill before them and so is coloured after them: r6, r7 and r8 are gone and it gets r10. The test at
// the head of an endless loop, a variable for the string id, a second pointer or a reference to the level, and the other
// order of the iterators give the same 124 lines; the level in a variable gives 1,380 bytes, increments at the end 1,376.
// Round 20, 2 attempts, 63 builds: an allocator without constructors of its own, as in FillIAPArray, leaves 90 lines different
// instead of 124, and the loop needs no predicate any more. skill still loses r6 in the loop, for the same reason. Late expansion
// of 19 helpers, 16 forms of the loop and its values: no better. Reading the string table in every pass gives 1,368 bytes, but
// retail reads it once, before the loop.
// Round 23, 2 attempts, 65 builds: a loop of constant length that GCC unrolls, and that would scale all block frequencies, was put at
// five places as a diagnosis in scratch copies. 1: in the loop over the skills the size falls to 1,356 or 1,360 bytes, and before
// it nothing improves. 2: the same with eight unit limits: 91 registers or more differ instead of 90. So this is not the cause.
// Round 24, 3 attempts, 35 builds: 1,368 bytes as in retail, and 68 lines of the listing differ instead of 90. 1: one build each of eleven
// kinds. The string keeps its text as a pointer to void, so GCC cannot exchange the pointers to begin and end, whose types differ.
// skill then keeps r6 in the loop, and the extra "mov" is gone. The type is inferred from the code only. The level as the second
// factor corrects three more lines. 2: 16 forms of the arguments, the index and the result: the values at the start and the members of
// "call" do not change. 3: a diagnosis in scratch copies: a function with up to 19 spilled values in front of this one changes nothing.
// Open: the temporaries at the start have r0 and r1 where retail has r1 and r2, and the new string and the empty one exchange r8 and sl.
// Round 25, 6 attempts, 76 builds and 10 for a diagnosis: still 63 words, but most of them have one cause each.
// The start and all temporaries: retail never uses r0 as a reload register, because the index of the first argument is in r0 and a
// register from r1 to r3 is free when the stack guard is read. Here the index is in r3. Its preference for r0 comes through a copy
// whose weight is the entry's frequency; the product is rounded down to zero below 1,280 of 10,000, and the entry has 1,258. In a copy
// with the body of "if (skill)" in a late expanded function the entry has 1,443 and the index is in r0 as in retail, but the four
// destructors are then expanded too (1,472 bytes). So the test of skill has less than about 88% in retail, where pointer test and
// early return give 89.9%; without the early return it would be 85%.
// r8 and sl: the new string's record (35,330) goes before its text (32,690). Retail needs the opposite order, so the
// blocks that create the record should be rarer, by an estimate at about 4,800 or less where they have 5,547.
// 1: eight forms of the text pointer and of _S_construct. 2: seven of the default case and the test of skill. 3: ten of the
// same test, of a function for the body and of the string's helpers, two of them with six limits. 4: the constructors of the vector.
// 5: six other functions for parts of the body. 6: the allocator's constructors and operator==, and limits for the late function.
// Round 26, 6 attempts, 69 builds: 30 words instead of 63, and every instruction before +0x12c is now equal.
// Two causes of round 25 are solved. isValid() with two returns and "skill = 0" in the default case take the early return away from the
// test of skill: the entry has 1,483 and the first index gets r0. isEmpty() with two returns gives the remaining temporaries.
// r8 and sl are understood: a creation block needs six uses of the record and three of the text, so the text goes first when these
// blocks have less than about 3,706. Here they have 5,547. Early return (61%) and a call in the first block after the test (29%)
// combine to 39%, or 3,544. With the null check and its throw in a function checkRange(first, last) marked "used", r8 and sl are as
// in retail in the whole loop, but the function has 1,352 bytes: four words less, and so more words differ. This form is not used yet.
// What is missing there: retail repeats "store the text, compare finish with the end of the storage" in the branch of the empty string.
// GCC copies it only if it reaches that branch (1,365) before the call of _M_insert_aux, which has 15% of 9,097 = 1,365 as well;
// without checkRange() it is 15% of 9,096 = 1,364 and the copy is made. So a single unit of rounding is missing. Retail also has the
// block for one character before the empty string, which needs more than 1,365: 1,341 with "if (count == 1)", 2,163 with a switch.
// 1: seven forms of the two tests. 2: eight layers between constructor and _S_construct. 3: ten forms of isEmpty(). 4: a function for
// the creation (1,408 bytes if expanded late). 5: seven places for a call in the first block. 6: 26 forms of checkRange() and _M_copy().
// Round 27, 6 attempts, 55 builds: 1,368 bytes and 8 words instead of 30 (without relocations). All registers and the copied tail are as in retail.
// The size check of allocate() and the check function of _S_construct gave it, see the comments there, with a switch in _M_copy().
// Three causes are left. Two are numbers of SSA versions. +0x12c: the address of the empty string gets a reused version (196) that is
// lower than the record's (241), so GCC exchanges the operands of the comparison in the vector's destructor. +0x200: the load of the
// names' start waits for the store that spills the bonuses' start. Retail sets the start of the names first, and GCC orders these two
// pointers of the loop by version as well. (Wrong, see round 28.) +0x51c: the call of __stack_chk_fail and the throw for the length both have the
// frequency 1, and retail has the throw first, so 2 for it or 0 for the call.
// Not tried: one of the two iterators as a plain pointer, which gets its version earlier. (Tried in round 28.)
// 1: five forms with checkRange(), among them "extern template" in place of "used" (the same code). 2: isNullPointer() as such a template is
// still expanded early. 3: the null test as a late function that returns bool: early again, or 1,304 bytes. 4: the size check, five forms.
// 5: six forms of the vector's destructor; the layers of libstdc++ give 1,276 bytes. 6: 28 forms of the loop's declarations and values: none
// changes these causes.
// Round 28, 6 attempts, 54 builds: 5 words, and +0x200 is solved. The iterator's operator++(int) leaves a label behind, which kept the reads of the name
// and of the bonus in two blocks, and GCC then sets up the pointer of the later block first. "++bonus" as a statement of its own joins them.
// +0x12c: the partial redundancy elimination takes freed names from a stack, and the address of the empty string gets the 27th one. That is
// 193, the value of "&&" in checkRange(), and it has to be above the record's 238. The next four (247, 980, 983 and 981) would do, so one to
// four more names have to be taken before it, or as many fewer freed after it.
// +0x51c: the throw for the length needs the frequency 2. It is 0.04% of its block, so that block needs about 3,750 where it has 3,547.
// The registers allow it: record and text now have 12 conflicts each (costs 23,400 and 26,630), so the limit is estimated at about 4,400 (not built)
// and not 3,706 as round 26 has it. The creation of the string thus needs 41.2% to 48.4% of the loop where it has 39%.
// 1: five forms with plain pointers; they give 1,372 bytes or leave +0x200. 2: six forms of the two iterators. 3: ten single changes in other places.
// 4: four forms of the null check in checkRange(). 5: three with fewer repeated values in the string's functions, and an early return for
// a skill that is not found. 6: 24 forms of the conversions, locals and declarations. Nearly all keep the distance. _M_rep() straight from
// the pointer to void takes nine names fewer: 228 against 231, where the name before (244) would do. Not tried: this with one more read less.
// Round 29, 6 attempts, 85 builds: still 5 words, code unchanged, but each remaining word is now explained and can be had alone.
// +0x12c is right with "if (isEmpty(first, last, allocator) || first == last)" as the test in _S_construct(): it takes the names that were missing.
// +0x51c is right when the block with the length check has 3,750 or more, as round 28 says, so the throw gets the frequency 2.
// r8 and sl: GCC sets the register aside first that has the lower cost for each conflict. The record has 12 conflicts and the text 13, and
// the costs grow by 6.6 and 2.4 with each unit of the block that allocates, so that block has to stay under about 3,812 (calculated; the
// 3,706 and 4,400 above are wrong). So both conditions leave 3,750 to 3,812, or 41.2% to 41.9% of the loop.
// Estimates found (the block of the check, of 9,100): 3,547 below; 2,639 with "if (!isEmpty(...))" around the creation; 4,550 with the same and no
// checkRange(); 4,089 with a second "if (first == last)" in it; 3,867 with "first != last" in a nested if; 4,988 and 5,551 with early returns.
// With 4,089 and the library's own null check in place of checkRange() only r8 and sl are exchanged and +0x12c differs.
// 1: six forms of _M_rep() and isValid(); _M_rep() from the pointer to void with one read less keeps the distance. 2: twelve forms of the
// empty test and of checkRange(). 3: 24 combinations of them. 4: fifteen places for the creation and the check. 5 and 6: fourteen forms each with
// a second test of the two pointers.
// Round 30, 6 attempts, 78 builds: this form has the retail bytes, but it stays a draft, because it needs three fitted tests in
// _S_construct() where two are allowed. checkRange() with its "used" mark and "extern template" for the vector of numbers are gone.
// The estimates are as round 29 calculated: 3,791 for the block of the check and 3,788 for the one that allocates, and the added tests
// also take the names that +0x12c needs. So the cause is confirmed, and what is missing is a natural source for the factor 0.833
// between "if (!isEmpty(...))" (4,550) and the creation (3,791).
// Factors of the single tests: "first == last" with a return 0.899, "first != last" around the creation 0.85 (but the empty strings
// then share one block that stands elsewhere), isEmpty() again 0.942, "last == first" inside "first == last" 0.985.
// 1: pairs of them; 0.899 with 0.942 gives 3,849, and r8 and sl are still exchanged; 0.85 with 0.985 gives 3,809 with the other block order.
// 2: "first != last" with a return of its own behind it, which is 0.899 again. 3: five forms of isEmpty(): they change names, not estimates.
// 4: all three tests, 1,352 bytes without the size check of allocate(). 5: the same with unit limits of 506 to 530: all match.
// 6: 24 forms with a local for the result and at most two fitted tests: none is between 3,750 and 3,812.
// Still needed: the size check, "used" on _M_copy(), its switch, the unit limit and the other explicit instances; each was left out once.
// Round 31, 1 attempt, 8 builds, code unchanged: the tests of the real library in place of the three fitted ones. _S_construct() of libstdc++ 4.4.3
// has two tests, the empty range with the comparison of the allocators and the hinted null check; _S_create() has the maximum, the growth,
// the page size and the maximum again; the allocator has its limit and _M_copy() the single character. All are in this file already. The member that sets
// the length has no test for the empty representation in this version; with one the function has 1,384 bytes. So the library has no test that is missing here.
// With its two tests in _S_construct() as they are, the blocks have 5,551 and 5,547, which is 1,735 too many, and 66 words differ. That does not
// change with "if (count == 1)", with the allocator's real limit, or with the library's constant for the final character (1,400 bytes).
// The unit limit is fitted: it lies between the last destructor and the first constructor that the inliner expands.
// Round 39, 4 attempts, 125 builds, code unchanged: it matches, but still needs three fitted tests. 1: each pair of the three tests, with and without
// -fno-ipa-cp, which changes nothing: 26 or 27 words differ. 2: tests of the length or the distance, alone and with one of the tests: 5 words at
// best, else 26 words or more, or another size. 3: joined and nested forms around the creation: 5 words at best. 4: the inner test in an inline function
// of its own, eight bodies in six places: 26 words at best. Frequencies of the block of the check, of 9,100: 4,089 with one plain test of the two pointers,
// 3,674 with two of them, 3,849 and 4,026 with one and a nested one, 3,791 with all three. So two plain tests are too many and one with a
// nested one too few; the gap between 3,674 and 3,849 was not reached with two tests.
// Round 37 (w03), 6 attempts, 46 builds and 4 for a diagnosis: the retail bytes with two fitted tests in place of three, without the switch in _M_copy() and without
// "used" on it. One of the two holds a second comparison, so it is three comparisons if each is counted; therefore it is still a draft.
// - The upper limit of 3,812 came from the switch. It gives memcpy() 39%, and each use of the text there raises the text's cost. With
//   memcpy() at 51% r8 and sl are right up to between 4,023 and 4,085 for the block that allocates (about 4,029 by calculation).
// - "if (count == 1)" in a late _M_copy() gives the single character 37.8% (28% for the comparison, 71% for the call, 39% for the early
//   return), or 1,455, and it has to pass the block with 1,674. Expanded early the early return is missing: 48.8%, or 1,875. GCC keeps the
//   order of the source when two branches are that close, so the test is written as "count != 1".
// - 40 structures with at most two of the tests: "last == first" inside "first == last" together with "first == last" or with "first != last"
//   match (4,023). One word is left (+0x12c) with isEmpty() inside "first == last" and a second test (3,846).
// - One test only: 4,085 with "first == last" or "first != last", which is about 56 too many, and +0x12c differs. "first == last && last == first"
//   in one condition: 5 words. "first != last" without a return of its own: 77 words. A test of the length is not removed (1,384 bytes).
// - Left out once each, and still needed: the size check of allocate(), the three explicit instances, "extern template", isValid(), the two
//   returns of isEmpty() and both limits. Every tested unit limit from 500 to 540 matches.
// Round 38 (w03), 4 attempts, 94 builds and a few for a diagnosis; the code below is unchanged and has three fitted comparisons, one too many.
// - Best candidate, one word left (+0x12c) with a single fitted comparison, in _S_construct():
//       if (isEmpty(first, last, allocator)) return the empty text;
//       if (first != last) { checkRange(first, last); create, copy, set the length; return the text; }
//       return the empty text;
//   checkRange() holds the null check with its throw and is "used", so GCC expands it late (a stand-in). The creation then begins with a call:
//   85% for the pointers and 29% for a call give 69.8%, and with 61% for the first test the block has 3,873. Everything else is as below.
// - +0x12c: the address of the empty string takes the free name 154, the record has 240. The next free names are 155, 196, 249 and 984, and
//   986 lies two above, so two more names have to be freed after 154. 33 forms of the check, the constructor, the allocators, the copy, the
//   release and of a second test do not change that. isEmpty() with a single return does, but then 34 words differ at the start.
// - A second comparison with a return gives 3,480, which is too rare for the throw. Joined with a first one it changes nothing.
// - "last - first == 0" becomes the comparison of the pointers (0.899). A local for the result gives 0.61 * 0.899 (4,984), or 4,479 with two
//   tests; 38 forms, none in the window. isEmpty() inside "first == last" is two comparisons as well.
// - The library's own limit in allocate() gives 1,352 bytes with the candidate too.
// Partial layouts; members without a name in the binary are named after their use.
#include <stddef.h>

extern "C" {
int sprintf(char *text, const char *format, ...);
size_t strlen(const char *text);
void *memcpy(void *destination, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
inline void *operator new(size_t, void *place) throw() { return place; }

// Unnamed in the retail symbol table: an atomic operation of the C++ library that
// returns the old value.
int exchangeAndAdd(volatile int *value, int amount);
void atomicAdd(volatile int *value, int amount);
// Also unnamed: report a string that would be too long and a null text.
void throwLengthError(const char *message) __attribute__((noreturn));
void throwLogicError(const char *message) __attribute__((noreturn));
void throwBadAlloc() __attribute__((noreturn));

template <class T> class GameAllocator {
public:
    size_t max_size() const { return static_cast<size_t>(-1) / 2 / sizeof(T); }
    T *allocate(size_t count)
    {
        // Follows libstdc++, but with half its limit, which is fitted. _S_create() has already limited the size, so GCC removes the
        // test, but only after it has estimated the frequencies. These then give the order of the cold blocks.
        if (__builtin_expect(count > max_size(), false))
            throwBadAlloc();
        return static_cast<T *>(CustomAlloc(count * sizeof(T)));
    }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace __gnu_cxx {

template <class Iterator, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <class Iterator, class Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

}

// The parts of the libstdc++ string and vector that are used here.
namespace std {

template <class T>
inline bool isNullPointer(T *pointer)
{
    return pointer == 0;
}

template <class C> struct char_traits {
    static void assign(C &to, const C &from) { to = from; }
    static size_t length(const C *text) { return __builtin_strlen(text); }
    static C *copy(C *to, const C *from, size_t count)
    {
        return static_cast<C *>(__builtin_memcpy(to, from, count));
    }
};

struct input_iterator_tag {};
struct forward_iterator_tag : input_iterator_tag {};
struct random_access_iterator_tag : forward_iterator_tag {};
struct false_type {};

template <class Iterator>
inline ptrdiff_t distanceOf(Iterator first, Iterator last, random_access_iterator_tag)
{
    return last - first;
}

template <class Iterator>
inline ptrdiff_t distance(Iterator first, Iterator last)
{
    return distanceOf(first, last, random_access_iterator_tag());
}

// The functions and the calls between them follow libstdc++ 4.4.3: fewer layers number the temporaries in another way
// and change the order of the instructions before the loop.
template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep_base {
        size_t length;
        size_t capacity;
        int references;
    };

    struct _Rep : _Rep_base {
        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - sizeof(_Rep_base)) / sizeof(C) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        void setSharable() { this->references = 0; }
        void setLengthAndSharable(size_t count)
        {
            this->setSharable();
            this->length = count;
            Traits::assign(this->characters()[count], C());
        }
        C *characters() throw() { return reinterpret_cast<C *>(this + 1); }

        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator)
        {
            if (capacity > MAX_SIZE)
                throwLengthError("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeader = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            const size_t adjusted = size + mallocHeader;
            if (adjusted > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjusted % pageSize;
                capacity += extra / sizeof(C);
                if (capacity > MAX_SIZE)
                    capacity = MAX_SIZE;
                size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            }
            void *place = GameAllocator<char>(allocator).allocate(size);
            _Rep *rep = new (place) _Rep;
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        bool _M_is_leaked() const { return this->references < 0; }
        C *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&this->references, 1);
            return characters();
        }
        C *_M_clone(const Allocator &allocator, size_t extra = 0);
        C *_M_grab(const Allocator &own, const Allocator &other)
        {
            return (!_M_is_leaked() && own == other) ? _M_refcopy() : _M_clone(own);
        }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->capacity + 1) * sizeof(C);
            GameAllocator<char>(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
    };

    // The library derives the pointer to the text from the allocator.
    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *data, const Allocator &allocator) : Allocator(allocator), data(data) {}
        void *data;
    };

public:
    static const size_t npos = static_cast<size_t>(-1);

    basic_string(const C *text, const Allocator &allocator = Allocator())
        : plus(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator), allocator)
    {
    }
    basic_string(const basic_string &other)
        : plus(other._M_rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator()), other.get_allocator())
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    const C *c_str() const { return _M_data(); }
    Allocator get_allocator() const { return plus; }

private:
    C *_M_data() const { return static_cast<C *>(plus.data); }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }

    // The inferred order of the two cases: with "count == 1" first GCC puts the single character in line, where retail has memcpy().
    static void _M_copy(C *to, const C *from, size_t count)
    {
        if (count != 1)
            Traits::copy(to, from, count);
        else
            Traits::assign(*to, *from);
    }
    static void _S_copy_chars(C *to, const C *first, const C *last) { _M_copy(to, first, last - first); }

    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator)
    {
        return _S_construct_aux(first, last, allocator, false_type());
    }
    template <class Iterator>
    static C *_S_construct_aux(Iterator first, Iterator last, const Allocator &allocator, false_type)
    {
        return _S_construct(first, last, allocator, random_access_iterator_tag());
    }
    template <class Iterator>
    static bool isEmpty(Iterator first, Iterator last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return true;
        return false;
    }
    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator, forward_iterator_tag)
    {
        if (!isEmpty(first, last, allocator)) {
            // Fitted: these tests repeat the one above. GCC removes them, but each lowers its estimate for the creation. Counted one by
            // one they are three comparisons, "first == last", "last == first" and "first != last".
            if (first == last)
                if (last == first)
                    return _S_empty_rep().characters();
            if (first != last) {
                if (__builtin_expect(isNullPointer(first) && first != last, 0))
                    throwLogicError("basic_string::_S_construct NULL not valid");
                const size_t length = static_cast<size_t>(distance(first, last));
                _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
                _S_copy_chars(rep->characters(), first, last);
                rep->setLengthAndSharable(length);
                return rep->characters();
            }
            return _S_empty_rep().characters();
        }
        return _S_empty_rep().characters();
    }

    _Alloc_hider plus;
};

template <class T, class Allocator> struct _Vector_base {
    _Vector_base() : start(0), finish(0), end_of_storage(0) {}
    ~_Vector_base()
    {
        if (start)
            Allocator().deallocate(start, 0);
    }

    T *start;
    T *finish;
    T *end_of_storage;
};

template <class T, class Allocator> class vector : private _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::start;
    using Base::finish;
    using Base::end_of_storage;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    ~vector() { destroy(start, finish); }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    void push_back(const T &value)
    {
        if (finish != end_of_storage) {
            ::new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    static void destroy(T *item, T *last)
    {
        for (; item != last; ++item)
            item->~T();
    }
    void _M_insert_aux(iterator position, const T &value);
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
// The constructor has other callers in the retail unit, so its own copy stays and GCC expands it late.
template GameString::basic_string(const char *, const GameAllocator<char> &);
template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);
template char *GameString::_Rep::_M_grab(const GameAllocator<char> &, const GameAllocator<char> &);
// The same for this function, which retail calls in the cases of the switch.

namespace gameswf {

class ASArray;

class ASValue {
public:
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    double toNumber() const;
    ASArray *toArray() const { return type == 5 ? array : 0; }

private:
    signed char type;
    unsigned char flags;
    ASArray *array;
    unsigned char unknown_08[4];
};

class ASArray {
public:
    void push(const ASValue &value);
};

struct Environment {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->values[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    Environment *environment;
    int argumentCount;
    int firstArgument;
};

}

void EraseArray(gameswf::ASArray *array);

struct SkillBonuses {
    int unknown_00;
    int level;
    std::vector<int, GameAllocator<int> > bonuses; // The bonus of one level, in percent.
};

class Skill : public SkillBonuses, public std::vector<int, GameAllocator<int> > {
};

class Skills {
public:
    Skill *GetSkill(const GameString &name) const;

private:
    int unknown_00; // The full size is unknown.
};

class PlayerBase {
public:
    unsigned char unknown_000[1660];
    int level; // Uncertain; tracking events report it plus one.
    unsigned char unknown_680[1168];
};

class Player : public PlayerBase, public Skills {
public:
    static Player *s_player;
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

// File-local in retail.
void TrackEvent(glot::TrackingManager *manager, int event, int level);

typedef std::vector<GameString, GameAllocator<GameString> > StringList;
typedef std::vector<int, GameAllocator<int> > NumberList;
extern template class std::vector<GameString, GameAllocator<GameString> >;

inline bool isValid(const Skill *skill)
{
    if (skill)
        return true;
    return false;
}

void NativeGetSkillBonus(const gameswf::FunctionCall &call)
{
    const int index = static_cast<int>(call.arg(0).toNumber());
    gameswf::ASArray *result = call.arg(1).toArray();
    TrackEvent(glot::TrackingManager::GetInstance(), 9162, Player::s_player->level + 1);
    Skill *skill;
    switch (index) {
    case 0:
        skill = static_cast<const Skills *>(Player::s_player)->GetSkill("health");
        break;
    case 1:
        skill = static_cast<const Skills *>(Player::s_player)->GetSkill("strength");
        break;
    case 2:
        skill = static_cast<const Skills *>(Player::s_player)->GetSkill("driving");
        break;
    case 3:
        skill = static_cast<const Skills *>(Player::s_player)->GetSkill("shooting");
        break;
    default:
        skill = 0;
        break;
    }
    if (isValid(skill)) {
        StringList lines;
        StringManager *strings = Application::s_application->strings;
        NumberList::iterator bonus = skill->bonuses.begin();
        NumberList *const names = skill;
        NumberList::iterator name = names->begin();
        while (name != names->end()) {
            char text[128];
            sprintf(text, "%s: %i%%", strings->getString(*name++), *bonus * skill->level);
            ++bonus;
            lines.push_back(text);
        }
        EraseArray(result);
        for (StringList::iterator line = lines.begin(); line != lines.end(); ++line)
            result->push((*line).c_str());
    }
}
