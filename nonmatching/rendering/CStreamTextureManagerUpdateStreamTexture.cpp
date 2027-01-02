// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: see round 42 below for the present state. The older notes describe earlier forms. At first, retail kept the address of the GOT in r1
// and stored it later, and it put the block of ACTION_UNLOAD before the three searches after "atlas".
// The explicit instances matter: without them the inliner works earlier and the cold blocks have another order.
// 1,456 bytes, retail 1,452. Tried: constructor forms with and without isNullPointer(), all sets of the two explicit
// instances, "if" for the switch, other search loops, the four tests in the function itself, and other loop exits.
// Round 9: read again, no new form. The slots of the material action, the "tlas" text and the mutex address are also
// exchanged on the stack.
// Round 11, four attempts: "used" on the general find(), on both find() members, and a local copy of the text pointer in
// find() with and without "used". All stay at 1,456 bytes; retail's "cmp last, position" in the search loop remains open.
// Round 12, 6 attempts, in scratch copies with the original <string> header; the code below is unchanged. 0x4a1844 is no
// function of the source: GCC makes it itself as "find.clone.0", the copy of find(text, position) for position 0. That needs
// four times name.find("...") in isStreamed() and no explicit instance of find(). 1: header alone, 1,224 bytes.
// 2: constructor, _S_construct and _S_create inline, 1,456. 3: name.find() for all texts, 1,636. 4: unit limit 530, so that
// only the first search is expanded, 1,468. 5: without the explicit instance, 1,456: retail's calls, with the clone.
// 6: isStreamed() as a static function without "inline", the same.
// Still different: the operands of the compare in the search, the block of ACTION_UNLOAD, and in retail the offset of the
// empty string representation is spilled to the stack where it has a register here.
// Round 14, 6 attempts: now 1,448 bytes and 91 differing instructions (1,456 and 112 before). 1: nine forms of the search loop
// and five of the switch. A limit that is an int and cast to unsigned in the test gives retail's "cmp last, position"; it
// stands for an SSA order that the library's own loop must reach in another way. 2: the string layers of
// src/game/ui/MenuMgrTrackingSpots.cpp with three allocators and eight sets of explicit instances: only without the instance
// of the constructor, 1,448. 3: "used" on sixteen string members, no gain. 4: thirteen forms of the inner loop, also as a
// helper: farther away. 5: isStreamed() with early returns, farther away. 6: isStreamed() "used", so that GCC expands it
// late: the registers of most sections are then right. That mark is fitted.
// Still different: retail spills the GOT offset of the empty string and keeps a text of the assertion in r11, here the
// reverse; and among the cold blocks retail has ACTION_UNLOAD before the searches, and the exit before the empty string.
// Round 15, 4 attempts, 59 forms, code unchanged. 1: twelve unit limits, with findText() and with find() for all texts; a
// limit below 470 leaves more calls. 2: branch hints as a diagnosis: only "isStreamed() is likely" helps (51 instead of 57
// instructions that are no branches), because the block of ACTION_UNLOAD then stands before the searches as in retail. Its
// frequency is 154 here and the searches have 214, so retail estimates the streamed texture higher. 3: the conversions
// of intrusive_ptr to bool, to a member pointer and operator!, for both loops: no change. 4: seven loop forms: no
// change or farther away. In retail the exit of the function (39 here) also stands before the empty string (188).
// Round 16, 4 attempts, 101 forms, still 1,448 bytes and 91 instructions, but without the "used" mark on isStreamed(). 1: eight
// spellings of isStreamed(), each inline, "used" and static, helpers for each text, and the tests in the function itself.
// 2: findText() declared pure, which gives the same code as "used" on isStreamed(); adopted. 3: the block of a streamed
// texture in a member function, with and without an early return. 4: if/else for the switch: 1,452 bytes, but the load is
// then a cold block, unlike retail. In all of them that were looked at GCC gives the streamed texture 29%, because its
// block starts with a call; ACTION_UNLOAD gets half of 85% of that. For retail's order it needs about 40% to 44%.
// Round 17, 3 attempts, about 60 forms, still 1,448 bytes, but 47 differing instructions instead of 57. 1: the work on one texture
// in a member function that is expanded late, with a lock object and two early returns: the streamed texture gets 637 of 1250
// (51%), so ACTION_UNLOAD stands before the searches as in retail. Adopted. With one return, or expanded early, nothing changes.
// 2: twelve forms of the outer loop test: no change. 3: string constructor layers expanded late: the exit of the function rises
// from 39 to 124, but the code has 36 bytes more.
// Open: the exit has to stand between the searches (214) and the empty string (188). GCC divides its 9% for a loop exit by
// three exits, of which two are the throws. Retail also spills the offset of the empty string, which is in fp here.
// Round 23, 2 attempts, code unchanged. 1: the constructor, _S_construct, _S_create and the setting of the length expanded late, in all
// sets and with -fno-unit-at-a-time and -fno-toplevel-reorder: a late constructor or _S_construct gives the exit 124, but it
// still stands after the empty string (188), and the entry asserts rise from 4 to 13. GCC copies blocks of 10 or more: these
// are the 36 bytes more. So in retail the entry, and with it the exit, has less than about 93, and frequency alone does not put the
// exit before the empty string unless that block is colder too. 2: -fno-early-inlining with eight limits: 1,512 or 1,444 bytes.
// Round 21, 3 attempts, 89 builds, code unchanged. 1: char_traits::length() expanded late, alone and with other late string members and
// forms of the loops: the same code, because the constructor gets no other estimate here. 2: 37 forms of the null test, the smart
// pointers, the lock and the switch: the same code or farther away. 3: thirteen forms of the loop, also with helpers for the next
// texture and for the work on one: the same code or farther away.
// Round 21, second worker, 6 attempts, about 120 forms, code unchanged. Cause of the exchanged registers, shown by a diagnosis: when
// "allocator == Allocator()" in _S_construct is a real call (noinline), the block of the empty string has 84 instead of 188. Then
// the entry, the spilled offset of the empty string, the text in fp and nearly all stack slots are as in retail, and 42 instead
// of 75 lines of a comparison differ, most of them because of the call itself. So retail estimates the empty string at about half
// of ours, by a test that GCC removes after the estimate. Not found: the operator with "used", by value, as a static function, with
// explicit instances, with written constructors of the allocator, or with a loop; the code is the same or farther away.
// A replay of the heap puts the exit before the empty string when the exit has 117, or the empty string and the NULL error both
// less than 39. A loop that GCC unrolls completely inside the inner loop, with a late _S_construct, puts the exit before the
// NULL error, but still after the empty string (337 instructions as in retail, but more lines differ).
// 6: the release of the texture, reset() and operator-> expanded late, and "continue" in the inner loop: none is closer.
// Round 23, second worker, 6 attempts (about 200 forms). As a diagnosis only: when the operator== of the allocator is expanded late
// and tests the addresses of its arguments, which folds late, the block of the empty string has 84. The entry, the spilled offset
// and nearly all registers are then as in retail: 27 lines of a comparison differ instead of 75, and the size is 1,456 bytes.
// Such tests are not accepted, so the code below has the plain operator. A natural cause is still to be found.
// Left in that form: 1. The exit of the function must stand before the empty string and the NULL error, so it needs more than 84, or those
// two less than 39. At about 99 the assertions of the entry would be copied, so 85 to 98 is the window. It has 39 here, 59
// with a late _S_create and 124 with a late _S_construct. 2. The text "tlas" gets r11 inside the first search, where retail
// loads it from the stack each time: one instruction more here. 3. The slots of the mutex and of two assertion texts.
// Tried: completely unrolled loops, the condition of the inner loop as a predicate, null tests around the work on a name (the
// code is far away), fifteen forms of find(), other bodies for the operator, and isNullPointer() expanded late.
// Round 40 (w11), 10 searches, 114 builds: now 1,452 bytes, the size of retail, and 13 of 363 words differ. "const int last" from round 14 is gone.
// Empty string, 2 searches: the test moved into isEmpty() with two returns and asked behind "first == last" gives its block 28 instead of 188. Then the
// entry, the spilled offset and nearly all registers are right. isEmpty() alone changes nothing, and isEmpty() with "last == first" gives 94.
// Exit of the function, 2 searches: it has 39 and must be above the empty string and the NULL error. isEmpty() asked twice in the null test lowers that error
// from 80 to 23; asked once it has 47, and with "first != last" in front 40, one too many.
// Still different: one compare with exchanged operands (retail "cmp last, position"), and the stack slots of five values, 12 words.
// GCC orders the slots by the sum of the frequencies of their references, divided by 10. Here: "tlas" 130, mutex 114, two assertion texts 95 each, action 70,
// "night" 24. Retail's order is the assertion texts, mutex, action, "tlas", "night". So the mutex needs 71 to 94 and "tlas" 25 to 69.
// Slots, 6 searches: forms of updateTexture() (mutex 101 at best), 13 loops in find(), and a test of the length repeated in front of the loop. Repeated once it
// gives the mutex 93 and "tlas" 88, but exchanges r9 and r11 (22 words). Repeated twice, both sums are in range, but 1,456 bytes and other registers.
// Round 41 (w11), 3 attempts on the compare, 22 builds, code unchanged. Retail has the limit first, so the limit needs a lower SSA number than the counter. The
// induction variable pass gives the counter 168. The limit has 149 at first, but the pass that copies the loop's header (ch) gives it the new number 271.
// A limit that is kept in a local is not renumbered. 1: twelve forms of the loop: a size_t limit, in or in front of the loop, has the compare right, but 1,476 bytes;
// so do "position + count <= length" (1,476), "!=" in both directions (1,480) and an int index cast to size_t (1,472). Exchanged sides, "!(a < b)" and a copy of the index
// change nothing. 2: the int limit of round 14: the compare is right and "tlas" gets its slot, but it also gets r11 inside the loop, 1,456 bytes. There the register
// is better than memory by only 30 (1,270 against 1,240). 3: on top of that, nine forms of eq() and compare(): none changes this.
// So retail's search for "tlas" has to run about half as often (at most 66 instead of 127, divided by 10). By calculation this would also bring the
// mutex below the assertion texts. With the int limit, that would explain the compare, the register and the slots; no build has shown it yet.
// Round 42 (w11), 6 attempts, 68 builds: 7 of 363 words, and the compare is right. All seven are the stack slots of the mutex and of two assertion texts.
// Search for "atlas": half the frequency is needed. Its branches: "count == 0" 50 percent, "count <= length" 67, first character 28, loop exits 4.5 each. 1: with
// compare() expanded late, its call stands behind the first character, and 28 with 29 percent for a call gives 13.7. "tlas" falls from 127 to 62 as calculated.
// So the int limit has the compare, "tlas" and its slot right. But then "this" is too cheap and loses r9 (1,456 bytes). 2: fourteen forms of isStreamed(): four joined
// tests for "not found" with two returns raise the block of the lock again, 1,452 bytes and 7 words. Adopted. 3: thirteen forms of updateTexture(): the same, or the
// searches and ACTION_UNLOAD change places. 4: fifteen more forms of isStreamed(): the same, or "return" of the last search behind the other three: 9 words.
// Mutex: it has 113 (lock 62, two unlocks 45 and 3, and 3) and must be below the texts (95). 5: nine forms of the inner loop; the outer loop then
// runs at 0.72 of its present frequency without "if (parameter != 255)", and the slots are right, but 1,460 bytes. 6: that loop as a late function with an early return: 0.90.
// With the last search returned behind the other three, all slots are right, but r9 and r11 are exchanged (18 words); with the form below the mutex has 101, 7 words.
// Round 43 (w11), 4 attempts, 20 builds: no change, 7 words. The inner loop is the hottest part, so the outer loop runs at 0.72/p, where p is the percentage
// of the test "parameter != 255" in front of the inner loop. The mutex needs a sum of at most 94. "this" needs a cost of 2,205 (1,560 * 21 / 15) to keep r9.
// Both hold together only for p of about 86 to 92 percent. 1: a late function for the inner loop, seven forms that return 255 or the parameter: p is 80.1,
// 72 with 61 for the early return. GCC sees no constant there, and a constant would be predicted as likely, which is the wrong direction. Round 42 had the sign
// wrong. Retail also never reads 255 behind the loop. 2: a reset() in the path for 255, whose call gives 90.8 percent: all registers and slots looked right,
// but the second reset() is not removed (1,492 bytes). 3: the whole body of the outer loop as a function, so that the destructor of the name is the call:
// 1,448 to 1,484 bytes. 4: a hint on the test, one build: 0.727, the mutex is right, but r9 and r11 are exchanged (16 words). So it is not a missing hint.
// Calculated, not built: a constant returned behind the loop replaces the early return and gives 83.9 percent, a null pointer for 255 gives 96.3. Both miss.
// Round 44 (w11), 4 attempts, 26 builds: no change, 7 words. 1: the destructor of the name on the path for 255 ("continue", or a return from a function
// for the whole body; the destructor, _M_dispose() and _M_destroy() each expanded late): p is 86.3 and the mutex has 94, but with two copies of the destructor
// the address of the GOT stays in r8, and "this" goes to the stack (1,448 and 1,484 bytes). Retail keeps the GOT on the stack, so it had one copy only.
// 2: an empty function as a diagnosis, in scratch only: GCC finds out that it has no effect and does not count the call, so p stays 80.1.
// Then the other terms of the sum: 62 is the block of the lock, 45 the unlock. 3: reset() inside updateTexture(): the early return stays, 37 words.
// 4: the test of the name outside updateTexture(), and the inner loop as a late function: the search has 29 percent and not 39, the mutex has 91 as calculated,
// but the block of ACTION_UNLOAD falls behind the three searches, and "action" and "atlas" exchange their slots (30 words). So the unlock has to keep 39 percent.
// Then left open: with p of 80.1 the block of the lock must have 482 to 499, which is 43 to 44 percent of the loop.
// Round 45 (w11), 3 attempts, 61 builds: no change, 7 words. 1: the four tests as one condition in place, or a return for each hit: 25 and 99 percent, not the
// 44.4 that round 44 expected (1,456 bytes). When GCC estimates, the search for "atlas" is still a call, so its hit counts 72 percent and not 7, and the
// direct jumps add up to 99. 2: the last three searches in a function of their own, 42 forms: 3 to 7, 25, 39, 50, 86 and 93 percent. 39 exchanges r9 and r11.
// 3: the inner loop with two exits and not one, thirteen forms: outer loop 0.88, mutex 98 and not 101, but 20 to 60 bytes more, as the path for 255 is copied.
// Direct jumps with the search expanded early would give the unlock 44 percent too, so the sum would be 99 to 102, too much.
// The two texts have 94 from their assertions in the inner loop (10.1 percent of 9,100), and no form of that loop changes it.
// So p between 86 and 92 is still the only calculated way, and no source for it is known.
// Round 46 (w03), 6 attempts (limit reached), about 160 builds: no change, 7 words. Entry block 39, hottest block 9,100; the order of the slots depends
// on ratios, so this scale does not explain it. Sums (build/shared/colour.py): mutex 113, the two texts 95 each, "this" costs 2,780 and needs 2,205.
// 1: the string layers of src/game/ui/NativeGetSkillBonus.cpp, all together: 51 words. Then 32 mixtures: with "first == last" as the only repeated
//    comparison, the NULL error asked with one isEmpty() or with "first != last" gives 21 words, with or without a hint. That form keeps the limit of two.
// 2: the inner loop as a late function with an early return, findNext(): 7 words too, mutex 101, "this" 2,500. It does without the repeated
//    "if (parameter != 255)" in UpdateStreamTexture(), which GCC also removes and which is therefore one more fitted comparison of this draft.
// 3: findNext() with 32 forms of isStreamed() (every grouping of the four tests, four styles): none has fewer than 7 words. Three separate
//    "return true" and then "return" of the last search: mutex 88 and all slots right, but "this" 1,980, so r9 and r11 are exchanged (18 words).
//    Between the two lies the window: a mutex of 94 would leave "this" at about 2,220.
// 4: eight shapes of the inner loop, in place and as findNext() (21 forms): only loops that test the parameter first and then the texture keep 1,452 bytes.
// 5: the assertion in operator-> in five other spellings, and with four sets of explicit instances (46 forms): the texts stay at 95. By calculation they
//    would pass the mutex if the assertions had 12.0 to 12.7 percent and not 10.1 (10.8 to 11.4 with findNext()). No form gave another percentage.
// 6: findNext() with a constant result, which round 44 had only calculated (20 forms, also with one unlock for both paths): 7 words, mutex 100.
// For a match: the two fitted tests in _S_construct() hold three comparisons, and docs/WORKERS.md allows two, so one has to go.
// Round 47 (w06), 6 attempts (limit reached), 61 forms: no change, 7 words, but a form with real code has all slots right.
// The mutex has 113 = 3 + 62 (lock) + 45 + 3 (unlock). The 62 is an error of the jump threading: the lock's call is joined with the threaded
// copy of the test of isStreamed(), which has 625, while the block itself has 487. An inlined constructor in front of the lock ends the block
// there (its label stays), and the lock then has 487.
// 1: a base class of the lock object that keeps the reference: the label is there, but the call is no longer in the first block, so the estimate
//    is 61 and not 39 percent: mutex 155, 1,456 bytes. 2: "TextureVector::iterator found;" in front of the lock, assigned behind it, with the
//    library's default constructor: that block is empty and goes, the 39 percent stay. Mutex 99 (7 words), and 88 with findNext() of round 46:
//    all slots right, r9 and r11 exchanged (16 words).
// What is missing there: "this" costs 1,980 and must reach 1.4 times the cost of the assertion text in r11, 1,560 (2,184). That text counts
// 92 in the assertion and 64 in front of the inner loop. 64 is 900 * 72 percent, the first test of the loop's condition; at most 49 would do.
// 3 and 4: that test in a helper, with one and with two returns: still 64. 5: 39 forms of the inner loop in findNext(), also with the pointer read as
// an unsigned integer: 16 words at best. 6: the test twice, in 16 forms: folded at once, or 1,460 to 1,508 bytes.
// No pair of sums without findNext() works either: mutex 99 and "this" 2,220 there, and both fall together with the block of the lock.
// Fitted comparisons: still four, three with findNext(). None is a null test of a null-safe helper, so the new exception does not help.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
void operator delete(void *memory) throw();
inline void *operator new(size_t, void *place) throw() { return place; }
void throwLengthError(const char *message) __attribute__((noreturn));
void throwLogicError(const char *message) __attribute__((noreturn));
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);
// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace std {

template <class T>
inline bool isNullPointer(T *pointer)
{
    return pointer == 0;
}

template <class C> struct char_traits {
    static void assign(C &to, const C &from) { to = from; }
    static bool eq(const C &left, const C &right) { return left == right; }
    // Stand-in: "used" makes GCC expand it late, so that it is still a call when the frequencies are estimated.
    __attribute__((used)) static int compare(const C *left, const C *right, size_t count) { return __builtin_memcmp(left, right, count); }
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
        C *data;
    };

public:
    static const size_t npos = static_cast<size_t>(-1);

    basic_string(const C *text, const Allocator &allocator = Allocator())
        : plus(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator), allocator)
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    size_t size() const { return _M_rep()->length; }
    size_t find(const C *text, size_t position, size_t count) const
    {
        const size_t length = size();
        const C *const data = _M_data();
        if (count == 0)
            return position <= length ? position : npos;
        if (count <= length)
            // Fitted: the int limit keeps its low SSA number, which decides the operands of the compare.
            for (const int last = length - count; position <= static_cast<size_t>(last); ++position)
                if (Traits::eq(data[position], text[0])
                    && Traits::compare(data + position + 1, text + 1, count - 1) == 0)
                    return position;
        return npos;
    }
    size_t find(const C *text, size_t position = 0) const { return find(text, position, Traits::length(text)); }
    Allocator get_allocator() const { return plus; }

private:
    C *_M_data() const { return plus.data; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }

    // The other string functions of the retail unit call this one too, so GCC expands it late: that gives the order of
    // the two branches.
    __attribute__((used)) static void _M_copy(C *to, const C *from, size_t count)
    {
        if (count == 1)
            Traits::assign(*to, *from);
        else
            Traits::copy(to, from, count);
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
        // Fitted: "first == last" repeats a part of isEmpty(). GCC removes it, but it lowers the estimate for this block.
        if (first == last && isEmpty(first, last, allocator))
            return _S_empty_rep().characters();
        // Fitted: the second isEmpty() repeats the first one. GCC removes it, but it lowers the estimate for the error.
        if (__builtin_expect(isNullPointer(first) && !isEmpty(first, last, allocator) && !isEmpty(first, last, allocator), 0))
            throwLogicError("basic_string::_S_construct NULL not valid");
        const size_t length = static_cast<size_t>(distance(first, last));
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        _S_copy_chars(rep->characters(), first, last);
        rep->setLengthAndSharable(length);
        return rep->characters();
    }

    _Alloc_hider plus;
};

}

namespace __gnu_cxx {
template <typename Pointer, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(**(Pointer *)0) &operator*() const { return *current; }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <typename P, typename C>
inline bool operator!=(const __normal_iterator<P, C> &left, const __normal_iterator<P, C> &right)
{
    return left.base() != right.base();
}
}

namespace std {
template <typename Iterator, typename Predicate>
Iterator find_if(Iterator first, Iterator last, Predicate predicate);

struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;
};

template <typename T>
struct _List_node : _List_node_base {
    T data;
};

template <typename T>
struct _List_iterator {
    explicit _List_iterator(_List_node_base *node) : node(node) {}
    T &operator*() const { return static_cast<_List_node<T> *>(node)->data; }
    _List_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const _List_iterator &other) const { return node != other.node; }

    _List_node_base *node;
};

template <typename T>
class list {
public:
    typedef _List_iterator<T> iterator;

    iterator begin() { return iterator(header.next); }
    iterator end() { return iterator(&header); }

private:
    _List_node_base header;
};

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[0x30];
};
}

namespace glitch {
class IReferenceCountedBase {
public:
    int references;
};

// Unnamed in retail: change a counter and return its new value.
int raiseReferences(const IReferenceCountedBase *object, int amount);
int lowerReferences(const IReferenceCountedBase *object, int amount);

namespace video {
class ITexture;
class CMaterial;
void intrusive_ptr_add_ref(const ITexture *texture);
void intrusive_ptr_add_ref(const CMaterial *material);
void intrusive_ptr_release(const ITexture *texture);
void intrusive_ptr_release(const CMaterial *material);
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;
template size_t std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::find(const char *, size_t) const;

// GCC finds out itself that find() changes nothing; for this declaration the attribute says so.
// std::string::find() for a complete text and position 0. Unnamed in retail (0x4a1844); the name is inferred.
size_t findText(const String &string, const char *text) __attribute__((pure));

namespace boost {
template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    void reset()
    {
        T *const previous = px;
        px = 0;
        if (previous)
            intrusive_ptr_release(previous);
    }

private:
    T *px;
};

// Retail calls this one.
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();

template <bool Condition, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class T>
struct enable_if_c<false, T> {
};
template <class Condition, class T = void>
struct enable_if : enable_if_c<Condition::value, T> {
};
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

template <class T>
class ISharedMemoryBlockHeader {
};

namespace video {
class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    void removeFromTextureManager() const;

    unsigned char unknown_08[0x34 - 0x08];
    unsigned short id; // In the texture manager.
    unsigned char unknown_36[0x50 - 0x36];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 }; // Name of the value inferred.

class CTextureManager {
public:
    const char *getTextureFileName(unsigned short id) const;
};

class IVideoDriver {
public:
    CTextureManager *getTextureManager() const { return textureManager; }

private:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short start, bool unknown) const;
};

namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T &value) const;
};
}

class CMaterial : public IReferenceCountedBase,
                  public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short start, bool unknown) const
    {
        return renderer->getParameterID(type, start, unknown);
    }

    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { raiseReferences(texture, 1); }
inline void intrusive_ptr_add_ref(const CMaterial *material) { raiseReferences(material, 1); }

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (lowerReferences(texture, 1) == 0) {
        delete texture;
    } else if (texture->references == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
    }
}

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0) {
        // Unlike a delete expression, this has no null test. The branch order in retail shows that.
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}
}
}

typedef boost::intrusive_ptr<glitch::video::CMaterial> MaterialPointer;
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;

glitch::video::IVideoDriver *GetVideoDriver();

class CStreamTexture;

// Finds the streamed texture of a low resolution texture.
struct correspondTo {
    explicit correspondTo(const glitch::video::ITexture *texture) : texture(texture) {}

    const glitch::video::ITexture *texture;
};

class CStreamTextureManager {
public:
    enum Action { ACTION_LOAD, ACTION_UNLOAD }; // Names inferred.

    void updateTexture(const String &name, const TexturePointer &texture, const MaterialPointer &material,
        unsigned char parameter, int action);
    void UpdateStreamTexture(const MaterialPointer &material, int action);
    void AddHighResTexturesToLoad(CStreamTexture &texture, const MaterialPointer &material, unsigned char parameter);
    void AddHighResTexturesToUnload(CStreamTexture &texture, const MaterialPointer &material, unsigned char parameter);

private:
    typedef std::list<CStreamTexture *> TextureList;
    typedef std::list<MaterialPointer> MaterialList;
    typedef std::vector<CStreamTexture *, GameAllocator<CStreamTexture *> > TextureVector;

    bool loading;
    unsigned char lightmap;
    float lightmapAlpha; // Name inferred.
    int unknown_08;
    glf::Mutex highResMutex;
    TextureList texturesToLoad;
    TextureList texturesToUnload;
    TextureList texturesToReload;
    glf::Mutex updatedMutex;
    TextureList updatedTextures;
    MaterialList materials;
    glf::Mutex texturesMutex;
    TextureVector textures;
};

// Only these kinds of textures are streamed. Name inferred.
inline bool isStreamed(const String &name)
{
    if (name.find("atlas") == String::npos && findText(name, "night") == String::npos
            && findText(name, "lightmap") == String::npos && findText(name, "reflection") == String::npos)
        return false;
    return true;
}

// Holds a lock until the end of the scope.
class MutexLock {
public:
    explicit MutexLock(glf::Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
    ~MutexLock() { mutex.Unlock(); }

private:
    glf::Mutex &mutex;
};

// Requests or releases the detailed form of one texture. Fitted: "used" makes GCC expand it late. Name inferred.
__attribute__((used)) inline void CStreamTextureManager::updateTexture(const String &name, const TexturePointer &texture,
    const MaterialPointer &material, unsigned char parameter, int action)
{
    if (!isStreamed(name))
        return;
    MutexLock lock(texturesMutex);
    TextureVector::iterator found =
        std::find_if(textures.begin(), textures.end(), correspondTo(texture.get()));
    if (!(found != textures.end()))
        return;
    switch (action) {
    case ACTION_LOAD:
        AddHighResTexturesToLoad(**found, material, parameter);
        break;
    case ACTION_UNLOAD:
        AddHighResTexturesToUnload(**found, material, parameter);
        break;
    }
}

// Requests or releases the detailed form of every texture of the material that is streamed.
void CStreamTextureManager::UpdateStreamTexture(const MaterialPointer &material, int action)
{
    TexturePointer texture;
    unsigned char parameter = material->getParameterID(glitch::video::ESPT_TEXTURE, 0, true);
    material->getParameter(parameter, 0, texture);
    while (texture.get()) {
        const unsigned short id = texture->id;
        const String name(GetVideoDriver()->getTextureManager()->getTextureFileName(id));
        updateTexture(name, texture, material, parameter, action);
        texture.reset();
        if (parameter != 255) while (parameter != 255 && !texture.get()) {
            parameter = material->getParameterID(glitch::video::ESPT_TEXTURE, parameter + 1, true);
            if (parameter == 255)
                texture.reset();
            else
                material->getParameter(parameter, 0, texture);
        }
    }
}
