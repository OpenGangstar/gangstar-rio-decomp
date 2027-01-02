// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 0x4bff44: 2292 bytes, retail 2308. Since round 20 455, in round 18 453 of 577 instructions are equal
// and in order. The start, both zone loops but for two instructions, the vector assignment and the wanted level
// instance are equal. What made them equal, in the order of the finds:
// - Named results of the searches. GCC leaves SSA form by joining only names of the same variable, so a named result
//   gives the separate stepped pointers of the zone loops and the joined ones of the level loops.
// - The difference of the zone iterators expanded late (extern template), that of the levels early.
// - An assignment whose ranges are iterators (SpawnMgr.h), and getInstance expanded late. These correct the registers
//   of both zone loops.
// - Levels are a list of int: comparing enumerations adds a cast, which moves the load before the step.
// - A reference to visibleZones at the start, which keeps its address alive across the test.
// - No -fno-early-inlining, which earlier rounds needed.
// Open: Grab and Drop differ in the registers of one pair. Retail keeps the start of the metatypes in r9 with a copy in
// r0, and the compared element in ip; here the start is in ip and the element in r9. Both loops have two equal PHI
// nodes for the start; the allocator joins them here. The copy also moves the whole Drop loop behind the other blocks,
// which accounts for most of the count. Without effect there: continue, a bool, pointers, enumerations with a negative
// value, a late getMetatype. A bool helper for the search is worse.
// Round 19, 6 attempts, draft unchanged. Retail calls Grab and Drop, it does not expand them.
// - Cause of the register pair: of the two equal PHI nodes, loop header copying makes one (H) and PRE the other (P).
//   When GCC leaves SSA form, pairs of equal cost are joined in the order of their name numbers. Here H < P (300 and
//   848), so the first load joins H. Retail's moves fit P < H: the first load joins P (r9), and the reload joins H
//   (r0). SpawnMgrUpdate.cpp has the reverse: P < H there, and retail needs H < P. The numbers come from the list of
//   released names, so they depend on all that GCC expanded late before that point. No variant reached P < H here.
// - The list of metatypes is a vector in retail, which has a shared copy of its size() (0x5df97c). With the vector in
//   SpawnMgr.h (round 20) the last section is exact.
// - With it, testing zones.size() twice before clear() gives 460: the reload in the first loop becomes exact. The
//   double test itself is not plausible, but it shows that only the number of released names is missing there.
// Round 20, 6 attempts (about 250 compiles, 39 of them failed for a missing class), no variant with P < H.
// - The real <vector> and <algorithm> with only operator- of the zone iterators as an extern template and __copy_m
//   declared give the same 455 instructions. So the partial library of this file and of SpawnMgr.h is not the cause.
// - PRE asks for 195 names here, and about 166 come from the list of released names. P is then a new name. It would
//   need about 40 more released names before PRE to be a small one. This distance hardly changed in all forms.
// - The second zone loop as an inline member marked used gives 460, like the double test: its reload is exact then.
//   That member is invented, so it is not in the draft. Loops as members only shift all numbers together.
// - size() or the levels' operator- expanded late, and results without a name, are farther from retail.
// Round 26, two attempts (w16), no gain; the code is unchanged (457 of 577 by this count). The four missing instructions are the
// copies of the start of the metatypes, mov r0, r9 and moveq r0, r9 in Grab and mov r9, r0 behind it, and a branch beside them.
// - Each loop, pairs of loops, the searches and clear() expanded late: only the second zone loop changes something, 462 as with the
//   invented member of round 20. A late findUnrolled() is too short, a late operator- of the levels gives 2,312 bytes and 425.
// - The access to the metatypes: a reference to sGom, a named MetatypeInfo, an unsigned index, a helper for the levels, late size()
//   and operator[] of the vector, also with the second zone loop late (17 variants): none better.
// Round 27, four attempts (w16), code unchanged.
// - The levels read again through getMetatype() at every use, or only for the last end(): 460. The reload of the first loop is exact,
//   but two comparisons in the zone loops that were exact turn round. H rises from 316 to 520, P stays a new name (848 and 856).
// - The same in one loop only, without a helper, with the zones read again or with the zone loops late: 460 or less, P stays above 840.
//   H can rise to about 740 only, so P has to be a released name. PRE makes 39 to 52 new names before it in these forms.
// - A search helper that takes the vector by reference: 2,300 bytes, 424. The search without a named result: 408.
// Round 29, one attempt (w16) on the form of round 27 that reads the levels again; code unchanged, that form stays at 460.
// - Its two turned comparisons are both the end test of the first zone loop. The redundancy pass makes the name of the list's end.
//   It is a new name here (901, found is 278) and the released name 114 there (found is 380), so the order turns.
// - 18 forms of the end tests of the zone loops: both operand orders, a negated test, the start, the end or the list named. A named
//   end in front of the search gives 2,312 or 2,332 bytes and at most 426, all others the same 460.
// - As a test only, 10 to 80 more layers of small inline functions, in both forms: P moves by 2. What GCC expands early leaves
//   no released names, so only late expansion can supply the 40 that are missing.
// Round 31, one attempt (w16), code unchanged. The four instructions that are missing, all for the start of the metatypes in Grab:
// mov r0, r9 (+0x3f8), moveq r0, r9 (+0x4cc), and mov r9, r0 with a branch to +0x404 (+0x514, +0x518) at the end of the loop.
// - begin() and end() of the zones as extern template, in both forms: the same code. They are no larger than a call of them, so GCC
//   expands them early in any case and no name is made later.
// Round 32, two attempts (w16), code unchanged. The value in mov r9, r0 is not returned by Grab(): retail loads the start of the
// metatypes again behind the call (ldr r0, [r3, #16] at +0x4f0), tests the count with it, and only then copies it to r9.
// - size() late: of the metatypes 454 and 459, of the zones or of both 384 to 387, always 2,292 bytes.
// - As a test only, -fno-tree-copyrename gives 2,368 bytes and 259, -fno-tree-vrp 2,280 and 399. So the two names are not joined by
//   copyrename as in NativeGetString; the order of the PHI nodes (round 19) is still the cause.
// Round 34, one attempt (w07), code unchanged. No function is a ".clone." copy, and every library copy that this file emits equals
// retail's. The idea below is excluded: 15 settings of max-aliased-vops and avg-aliased-vops, and -fno-ipa-cp, give the
// same 455 instructions or 451.
// Round 35, one attempt (w07), 8 builds, code unchanged. r9 holds the start of the metatypes, which retail loads again only behind Grab(),
// so no function returns it. Helpers with a result: for the levels, for the metatype, for the spawn by reference, and "continue" after
// the search give the same 455; the search by levels or by index 423, the spawn or 0 as a result 425, and a helper for the step 423.
// Round 36, five attempts (w08; 31, 31, 35, 29 and 46 variants), code unchanged, 455 is still the best with 2,292
// bytes.
// - No effect at all (the same score): "continue" in each of the four loops and an early return for an unchanged
//   level, in all combinations; the indices, the results of the searches and the zone declared in front of the loops,
//   in all combinations.
// - clear() as the library's erase(begin(), end()), with a test of its own, or called behind !empty(): 2,280 to 2,300
//   bytes, 440 to 456. The 456 has 2,288 bytes and fewer instructions in shape (495 against 498).
// - Small helpers expanded late: a store of the level through a reference gives 2,308 bytes, but by chance, because
//   GCC calls it (379). Helpers for the spawn entry, for the notification and for the comparisons: 454 or less.
// - The helpers of the vector assignment in SpawnMgr.h expanded late, one to three at a time (on a scratch copy of
//   the header): none better. The copy of a range gives 2,220 bytes, the assignment of a range 2,300 and 397.
// Round 44, six attempts (w16; 16, 3, 4, 30, 6 and 15 variants), code unchanged, still 2,292 bytes, 457 of 577, 485 without registers.
// - The cause of round 19 is now shown by a test. As a test only, an invented block whose 20 statements stay until dce2 makes P a
//   released name (205, H 442): 565 of 577 are equal without registers and 516 with them. The Drop loop then stands in its place.
//   The rest is that block's own comparison and registers.
// - Why more inline layers do not help: the count of names peaks in loop header copying (808). Names released before the peak only
//   lower it. PRE lacked exactly 40 in each form measured. Only names that live in "ch" and die by dce2 help, such as the body of a
//   test that only dom1 can remove.
// - Existing tests moved to inline functions with two returns, alone and together: at most 462, 40 names are still missing.
// - The loop conditions tested twice (not plausible): 37 to 39 missing. The instance asked for twice, or tested: 34 to 44, at most 457.
// - if (visibleZones.size()) in front of the first zone loop: P is 145 and the function has 2,308 bytes, but the guard has 50 percent, so
//   the loop moves out of line (203, 421 without registers). Of 30 guards in front of the four loops the best has 459, with P new.
// - The zone loops as inline functions, with and without an early return for an empty list: 2,304 to 2,380 bytes, at most 325.
// - One guard for the metatypes around both level loops, also in the test of the level: 33 or 34 missing. In the test of the level, 498
//   are equal without registers, but only 454 with them.
// An idea for later (w05): above about 1,000 estimated virtual operands the alias pass partitions the memory
// variables, and each variable outside the partition adds a merge name per block. The 40 names missing here have
// that order of size. -fdump-tree-alias-all shows the partitions.
// Round 39 of w05, six attempts (limit reached), code changed: 2,308 bytes as in retail, 560 of 577 instructions in order (before 453 by
// the same count), 570 without registers (before 496). 14 words differ, besides the constants at the end.
// The names that were missing for PRE come from visibleZones.resize(0) in place of "if (size()) clear()". The game uses resize(0) elsewhere
// too (gCineMeshes). Its other branch inserts copies, which only dom1 can exclude, as round 44 had deduced.
// 1. vector::at() in the four loops (16 forms): at best the old code. 2. Each older fitted form taken out alone, on the old code (13): all
//    worse, or the same for the order of the comparison and the const of the level. Not yet tried on the new code.
// 3. LibraryContainers.h as it is (32): at most 299 in order, because it expands the copy in the assignment, which retail calls.
// 4. resize(0) with the growth in several forms (16): with _M_check_len() only declared 458, expanded 487.
// 5. The spelling of _M_check_len() (32): with size() GCC calls size() in the assignment, with the pointers 560; std::max() gives 558.
// 6. The body of the growth and the reference to visibleZones (32): the body makes no difference, without the reference 545.
// Left: a. +0x68 to +0x70 and +0x560 to +0x568, which of the two ends of zonesInRange stays in fp; b. the order of operands in the
// comparisons with wantedLevel in the Drop loop (+0x69c, +0x6a8, +0x6b4, +0x6c4, +0x704, +0x7ac) and in the assignment (+0x7c8, +0x7cc).
// Both follow the numbers of names, so the growth in retail probably has a little more or less source.
// The declarations of SpawnMgr.h stand here as a copy, because the shared header has no resize() for lists of pointers. The same member
// reached through a cast to another class gives 435 in order. If this function matches, the member belongs in SpawnMgr.h.
// Round 40 of w05, six attempts (limit reached), code changed: 2 words differ (+0x7c8 and +0x7cc), besides the constants at the end. 571 of 577.
// Retail has "cmp r3, r5; bcc" for size() >= length in the assignment, here the operands are exchanged.
// 1. Each older fitted form taken out alone on the code of round 39 (14 forms): late difference of the zone iterators, used on getInstance(),
//    the reference to visibleZones, named results and the list of int are all still needed (453 to 556 in order). The turned comparison with
//    levels.end() was not needed and is gone. The const of the level has no effect.
// 2. Late differences for only one of the two uses, for zones and levels (16): no form between the two codes.
// 3. Details of the growth, alone and in pairs (34): most have no effect. _M_erase_at_end() as in the library corrects the first loop, but
//    Grab then lacks names.
// 4. and 5. _M_check_len() (32 and 48 forms): max_size() costs nothing, size() in all four places 380 in order. With std::max() and size()
//    everywhere but in the first test 5 words differ, with size() only in the sum 2.
// 6. The level loops with other locals (48): the same code, or 482 to 553.
// What decides the last two words, from the dumps with -vops: the size is a PHI node that vrp1 makes at the end of the second zone loop, and
// it takes the name 547; the length is 544. The lower number stands first. vrp1 takes the names that copyprop2 released, the last one first:
// ... 269 280 281 283 294 545 546 [547] 548 549 550 651 297 305 ... So the source behind the assignment has to release three names
// fewer, or four or five more, or vrp1 has to take as many more or fewer before this node. Not tried: the return types of the callees.
//
// SpawnMgr::UpdateSpawnZones, apart from SpawnMgr.cpp because it needs the classes below.

#ifndef RIO_WORLD_SPAWNMGR_H
#define RIO_WORLD_SPAWNMGR_H

// Partial layouts of the spawn system. Members without a name in the binary
// are named after their use.

#include "../../src/game/world/LevelObject.h"

class SpawnPoint;
class SpawnZone;
class Vehicle;

extern "C" void *memmove(void *destination, const void *source, size_t size);

inline void *operator new(size_t, void *place) throw() { return place; }

namespace __gnu_cxx {
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &position) : current(position) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(const difference_type &count) const { return __normal_iterator(current + count); }
    const Iterator &base() const { return current; }
    bool operator!=(const __normal_iterator &other) const { return current != other.current; }
    bool operator==(const __normal_iterator &other) const { return current == other.current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right);
}

namespace Metatype {
enum Enum { UNKNOWN_0 };
}

namespace std {
template <class T>
inline const T &max(const T &a, const T &b)
{
    if (a < b)
        return b;
    return a;
}
void __throw_length_error(const char *message) __attribute__((noreturn));
// The parts of libstdc++'s vector that are used here, in the shape of GCC 4.4:
// the storage base class and the empty destruction loops affect the code. The
// general template of LevelObject.h lacks them.
template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}
        void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
        void destroy(T *place) { place->~T(); }

        T *start;
        T *finish;
        T *endOfStorage;
    } impl;

    ~_Vector_base() { release(impl.start, impl.endOfStorage - impl.start); }
    void release(T *memory, size_t count)
    {
        if (memory)
            impl.deallocate(memory, count);
    }
    void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            impl.destroy(&*first);
    }
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    static T *copy(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            construct(result, *first);
        return result;
    }
    static T *allocate(size_t count)
    {
        return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
    }
    // The end of _M_insert_aux: moves the elements to new storage.
    void insertGrown(T *const &position, const T &value, size_t length, size_t before)
    {
        T *newStart = allocate(length);
        construct(newStart + before, value);
        T *newFinish = copy(impl.start, position, newStart);
        ++newFinish;
        newFinish = copy(position, impl.finish, newFinish);
        destroy(impl.start, impl.finish);
        release(impl.start, impl.endOfStorage - impl.start);
        impl.start = newStart;
        impl.finish = newFinish;
        impl.endOfStorage = newStart + length;
    }
};

template <class From, class To>
To copy_backward(From first, From last, To result);

template <>
class vector<Metatype::Enum, GameAllocator<Metatype::Enum> >
    : protected _Vector_base<Metatype::Enum, GameAllocator<Metatype::Enum> > {
public:
    typedef __gnu_cxx::__normal_iterator<Metatype::Enum *, vector> iterator;

    ~vector() { destroy(impl.start, impl.finish); }
    size_t size() const { return impl.finish - impl.start; }
    bool empty() const { return impl.start == impl.finish; }
    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
    Metatype::Enum &operator[](size_t index) { return impl.start[index]; }
    const Metatype::Enum &operator[](size_t index) const { return impl.start[index]; }
    void clear()
    {
        destroy(impl.start, impl.finish);
        impl.finish = impl.start;
    }
    void push_back(const Metatype::Enum &value)
    {
        if (impl.finish != impl.endOfStorage) {
            construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(impl.finish, value);
        }
    }
    // The same with iterators, whose difference is a function of its own in retail.
    void append(const Metatype::Enum &value)
    {
        if (impl.finish != impl.endOfStorage) {
            construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

    void resize(size_t count, Metatype::Enum value = Metatype::Enum())
    {
        if (count < size()) {
            destroy(impl.start + count, impl.finish);
            impl.finish = impl.start + count;
        } else {
            _M_fill_insert(end(), count - size(), value);
        }
    }

private:
    static void fillNew(Metatype::Enum *place, size_t count, const Metatype::Enum &value)
    {
        for (; count > 0; --count, ++place)
            construct(place, value);
    }
    static void fill(Metatype::Enum *first, Metatype::Enum *last, const Metatype::Enum &value)
    {
        const Metatype::Enum copied = value;
        for (; first != last; ++first)
            *first = copied;
    }
    void _M_fill_insert(iterator position, size_t count, const Metatype::Enum &value)
    {
        if (count == 0)
            return;
        if (size_t(impl.endOfStorage - impl.finish) >= count) {
            const Metatype::Enum copied = value;
            const size_t after = end() - position;
            Metatype::Enum *const oldFinish = impl.finish;
            if (after > count) {
                copy(impl.finish - count, impl.finish, impl.finish);
                impl.finish += count;
                copy_backward(position.base(), oldFinish - count, oldFinish);
                fill(position.base(), position.base() + count, copied);
            } else {
                fillNew(impl.finish, count - after, copied);
                impl.finish += count - after;
                copy(position.base(), oldFinish, impl.finish);
                impl.finish += after;
                fill(position.base(), oldFinish, copied);
            }
        } else {
            const size_t length = _M_check_len(count, "vector::_M_fill_insert");
            const size_t before = position - begin();
            Metatype::Enum *const newStart = allocate(length);
            fillNew(newStart + before, count, value);
            Metatype::Enum *newFinish = copy(impl.start, position.base(), newStart);
            newFinish += count;
            newFinish = copy(position.base(), impl.finish, newFinish);
            destroy(impl.start, impl.finish);
            release(impl.start, impl.endOfStorage - impl.start);
            impl.start = newStart;
            impl.finish = newFinish;
            impl.endOfStorage = newStart + length;
        }
    }
    void _M_insert_aux(iterator position, const Metatype::Enum &value)
    {
        if (impl.finish != impl.endOfStorage) {
            construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            const Metatype::Enum copied = value;
            memmove(position.base() + 1, position.base(),
                    (impl.finish - 2 - position.base()) * sizeof(Metatype::Enum));
            *position = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        insertGrown(position.base(), value, length, before);
    }
    size_t _M_check_len(size_t count, const char *message) const;
    void _M_insert_aux(Metatype::Enum *position, const Metatype::Enum &value)
    {
        if (impl.finish != impl.endOfStorage) {
            construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            const Metatype::Enum copied = value;
            memmove(position + 1, position, (impl.finish - 2 - position) * sizeof(Metatype::Enum));
            *position = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - impl.start;
        insertGrown(position, value, length, before);
    }
};

struct random_access_iterator_tag {};

template <bool IsMove, bool IsSimple, class Category>
struct __copy_move {
    template <class T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

// Functions that are only declared stay out of line in retail.
template <class T>
class vector<T *, GameAllocator<T *> > : protected _Vector_base<T *, GameAllocator<T *> > {
    typedef _Vector_base<T *, GameAllocator<T *> > Base;
    using Base::impl;
    using Base::release;
    using Base::destroy;

public:
    typedef __gnu_cxx::__normal_iterator<T **, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<T *const *, vector> const_iterator;

    ~vector() { destroy(impl.start, impl.finish); }
    vector &operator=(const vector &other)
    {
        if (&other != this) {
            const size_t length = other.size();
            if (length > capacity()) {
                T **const copied = allocateAndCopy(length, other.begin(), other.end());
                destroy(impl.start, impl.finish);
                release(impl.start, impl.endOfStorage - impl.start);
                impl.start = copied;
                impl.endOfStorage = impl.start + length;
            } else if (size() >= length) {
                destroyRange(assignRange(other.begin(), other.end(), begin()), end());
            } else {
                assign(other.impl.start, other.impl.start + size(), impl.start);
                copyNew(other.impl.start + size(), other.impl.finish, impl.finish);
            }
            impl.finish = impl.start + length;
        }
        return *this;
    }
    size_t size() const { return impl.finish - impl.start; }
    size_t capacity() const { return impl.endOfStorage - impl.start; }
    bool empty() const { return begin() == end(); }
    const_iterator begin() const { return const_iterator(impl.start); }
    const_iterator end() const { return const_iterator(impl.finish); }
    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
    T *&operator[](size_t index) { return impl.start[index]; }
    T *const &operator[](size_t index) const { return impl.start[index]; }
    T *&back() { return impl.finish[-1]; }
    void pop_back()
    {
        --impl.finish;
        impl.destroy(impl.finish);
    }
    void clear()
    {
        destroy(impl.start, impl.finish);
        impl.finish = impl.start;
    }
    iterator erase(iterator position)
    {
        if (position.base() + 1 != impl.finish)
            memmove(position.base(), position.base() + 1, (impl.finish - (position.base() + 1)) * sizeof(T *));
        --impl.finish;
        impl.destroy(impl.finish);
        return position;
    }
    // Not in SpawnMgr.h: the library's resize(). resize(0) gives the test of the size in front of "finish = start". Only dom1 finds that the
    // growth behind it cannot happen; until then it holds names, which are free for PRE. That gives the registers of Grab.
    typedef T *Element;
    void resize(size_t count, Element value = Element())
    {
        if (count < size()) {
            destroy(impl.start + count, impl.finish);
            impl.finish = impl.start + count;
        } else {
            _M_fill_insert(end(), count - size(), value);
        }
    }

    static void fillNew(Element *place, size_t count, Element const &value)
    {
        for (; count > 0; --count, ++place)
            Base::construct(place, value);
    }
    static void fill(Element *first, Element *last, Element const &value)
    {
        Element const copied = value;
        for (; first != last; ++first)
            *first = copied;
    }
    void _M_fill_insert(iterator position, size_t count, Element const &value)
    {
        if (count != 0) {
            if (size_t(impl.endOfStorage - impl.finish) >= count) {
                Element copied = value;
                const size_t after = end() - position;
                Element *oldFinish(impl.finish);
                if (after > count) {
                    Base::copy(impl.finish - count, impl.finish, impl.finish);
                    impl.finish += count;
                    copy_backward(position.base(), oldFinish - count, oldFinish);
                    fill(position.base(), position.base() + count, copied);
                } else {
                    fillNew(impl.finish, count - after, copied);
                    impl.finish += count - after;
                    Base::copy(position.base(), oldFinish, impl.finish);
                    impl.finish += after;
                    fill(position.base(), oldFinish, copied);
                }
            } else {
                const size_t length = _M_check_len(count, "vector::_M_fill_insert");
                const size_t before = position - begin();
                Element *newStart(this->allocate(length));
                Element *newFinish(newStart);
                fillNew(newStart + before, count, value);
                newFinish = 0;
                newFinish = Base::copy(impl.start, position.base(), newStart);
                newFinish += count;
                newFinish = Base::copy(position.base(), impl.finish, newFinish);
                destroy(impl.start, impl.finish);
                release(impl.start, impl.endOfStorage - impl.start);
                impl.start = newStart;
                impl.finish = newFinish;
                impl.endOfStorage = newStart + length;
            }
        }
    }
    void push_back(T *const &value);
    // push_back and _M_insert_aux where retail inlined both.
    void append(T *const &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    // The ranges are passed as iterators, as in the library; the assignment in UpdateSpawnZones depends on it.
    template <class From>
    static T **copyNew(From first, From last, T **result)
    {
        T **current = result;
        for (; first != last; ++first, ++current)
            Base::construct(&*current, *first);
        return current;
    }
    static void destroyRange(iterator first, iterator last)
    {
        for (; first != last; ++first)
            ;
    }
    static iterator assignRange(const_iterator first, const_iterator last, iterator result)
    {
        return iterator(assign(first.base(), last.base(), result.base()));
    }
    T **allocateAndCopy(size_t length, const_iterator first, const_iterator last)
    {
        T **const result = this->allocate(length);
        copyNew(first, last, result);
        return result;
    }

    static T **assign(T *const *first, T *const *last, T **result)
    {
        return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
    }
    // Fitted: the library has size() and max_size() throughout. Three of the four sizes are computed here, which sets the number of names
    // that are free later. With size() in the first test the code of Grab is another.
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (size_t(-1) / sizeof(T *) - size_t(impl.finish - impl.start) < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size_t(impl.finish - impl.start), count);
        return (length < size_t(impl.finish - impl.start) || length > size_t(-1) / sizeof(T *)) ? size_t(-1) / sizeof(T *) : length;
    }
    // The first branch is dead where append inlines this function, but it
    // affects how the compiler treats the rest.
    void _M_insert_aux(iterator position, T *const &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            T *const copied = value;
            memmove(position.base() + 1, position.base(), (impl.finish - 2 - position.base()) * sizeof(T *));
            *position = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        this->insertGrown(position.base(), value, length, before);
    }
};

template <class Iterator, class T>
inline Iterator __find(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    for (int trips = (last.base() - first.base()) >> 2; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last.base() - first.base()) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <class Iterator, class T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    return __find(first, last, value, random_access_iterator_tag());
}

}

namespace SpawnType {
enum Enum { CIVILIAN = 0, CAR = 1, UNKNOWN_2 = 2, UNKNOWN_5 = 5 };
}

typedef glitch::core::vector3d<float> Vector3;

inline Vector3 operator+(const Vector3 &left, const Vector3 &right)
{
    return Vector3(left.X + right.X, left.Y + right.Y, left.Z + right.Z);
}

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    int unknown_14;
    unsigned long long typeFlags;
    bool isVehicle;
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > variants;
    signed char unknown_30[2];
    unsigned char unknown_32;
    unsigned char unknown_33[5];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    LevelObject *GetFirst(int list) const;
    LevelObject *SpawnGameObject(int metatype);
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject *object, int actions);
    void Remove(LevelObject *object);
    void disable(LevelObject *object, bool unknown);
    void despawn(LevelObject *object);
    void printAlias() const;
    int getMetatypeCount() const { return metatypes.size(); }
    const MetatypeInfo &getMetatype(int metatype) const { return metatypes[metatype]; }
    int GetMetatypeFromName(const char *name);
    // Whether the metatype belongs to a wanted level; inferred from the search in UpdateSpawnZones.
    bool hasLevel(int metatype, const int &level)
    {
        std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &levels = metatypes[metatype].variants;
        return std::find(levels.begin(), levels.end(), level) != levels.end();
    }
    static bool isAirplane(int metatype);
    int getType(int metatype) const { return metatypes[metatype].type; }
    bool isVehicle(Metatype::Enum metatype) const { return metatypes[metatype].isVehicle; }
    bool isVehicle(int metatype) const { return metatypes[metatype].isVehicle; }

private:
    unsigned char unknown_00[16];
    std::vector<MetatypeInfo, GameAllocator<MetatypeInfo> > metatypes;
};

class Player : public LevelObject {
public:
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
    virtual LevelObject *getVehicle() const;

    static Player *s_player;
};

// The seats of a vehicle; the offsets are those of class Vehicle.
class VehicleSeats {
public:
    LevelObject *getDriver() const { return count > 0 ? const_cast<LevelObject *>(seats[0]) : 0; }

    unsigned char unknown_00[2000];
    int count;
    unsigned char unknown_7d4[8];
    const LevelObject **seats;
};

struct SpawnConstants {
    unsigned int color; // An SColor.
    bool followsSpeed; // Moves the circles ahead of a fast vehicle; name inferred.
    int unknown_08;
    int innerOffset; // Distance of the centres from the camera; names inferred.
    int unknown_10;
    int outerOffset;
    float innerRadiusSQ; // The radii before SpawnMgr::PostLoadAll takes their roots.
    float outerRadiusSQ;
};

// One circle around the player in which objects of one kind appear.
struct SpawnInfo {
    int unknown_00;
    int unknown_04;
    const SpawnConstants *constants;
    float innerRadius;
    float outerRadius;
    float innerRadiusSQ;
    float outerRadiusSQ;
    Vector3 innerCenter;
    Vector3 outerCenter;
};

extern SpawnInfo gSpawnInfos[];
extern SpawnConstants gSpawnCst[];

inline const SpawnInfo *getSpawnInfo(unsigned int type)
{
    switch (type) {
    default:
        return &gSpawnInfos[0];
    case 1:
        return &gSpawnInfos[1];
    case 2:
        return &gSpawnInfos[2];
    case 3:
        return &gSpawnInfos[3];
    case 4:
        return &gSpawnInfos[4];
    case 5:
        return &gSpawnInfos[5];
    }
}

// Retired objects of one metatype that can be used again.
struct MetatypeSpawns {
    int metatype;
    int unknown_04;
    std::vector<LevelObject *, GameAllocator<LevelObject *> > pool;
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > metatypes;
    const SpawnConstants *constants;
    int type;
    bool isParked; // Name inferred from the text that is searched for.
    int unknown_2c;
    bool hasVariants;
    int vehicleCount;
};

struct SpawnStats;

class SpawnMgr {
public:
    SpawnMgr();
    ~SpawnMgr();

    static SpawnMgr *Get();

    void Add(SpawnPoint *point);
    void Add(SpawnZone *zone);
    void Remove(LevelObject *object);
    void GetVisibleSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result);
    void GetAllSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result);
    bool IsForceRespawn();
    void SetChasedVehicle(Vehicle *vehicle);
    Vehicle *GetChasedVehicle();
    const Vector3 &GetInnerSpawnCenterCiv();
    const Vector3 &GetOuterSpawnCenterCiv();
    const Vector3 &GetInnerSpawnCenterCar();
    const Vector3 &GetOuterSpawnCenterCar();
    void IgnoreIgnoreSpawnRadius(float seconds);
    void EnableSpawns(bool enable);
    void Pause(bool pause);
    void Reserve(int cars, int people, int others);
    bool CanSpawnRandomEncounters() const;
    void UpdateGarbageCollector(int elapsed);
    void UpdateSpawnCenters(int elapsed);
    void CreateAllSpawnInstances();
    void ClearAllSpawnInstances();
    LevelObject *GetClosestSafehouseSpawnCar(const Vector3 &position);
    LevelObject *GetClosestSafehouseSpawnBoat(const Vector3 &position);
    LevelObject *GetClosestSafehouseSpawnAir(const Vector3 &position);
    LevelObject *GetClosestFreeSpawnPoint(const Vector3 &position, int type, int variant, bool removesActors) const;
    LevelObject *GetClosestSpawnPoint(const Vector3 &position, int type, int variant);
    void debugSpawnPoint(int type, int variant) const;
    void spawnAlliedZombiesFor(Character *owner);
    void spawnSingleAlliedZombieFor(Character *owner, const Vector3 &position, int unknown);
    void DbgDrawCircles();
    bool GetValidPosition(Vector3 &position, glitch::core::quaternion &rotation, const Vector3 &center,
                          SpawnType::Enum type, const LevelObject *object, bool unknown, bool canBeAnywhere);
    void Count(SpawnStats &stats);
    void PostLoadAll();
    void UpdateSpawnZones(int elapsed);
    void Update(int elapsed);
    void CheckDelayed();

    const std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > &GetCopMetatypeArray(SpawnType::Enum type,
                                                                                            int level) const;

    LevelObject *takeFromPool(int metatype)
    {
        if (spawns[metatype].pool.empty())
            return 0;
        LevelObject *object = spawns[metatype].pool.back();
        spawns[metatype].pool.pop_back();
        return object;
    }
    bool canCreate(int metatype) const
    {
        return !GameObjectManager::sGom.isVehicle(metatype) || spawns[metatype].vehicleCount == 0;
    }
    void countVehicle(int metatype) { ++spawns[metatype].vehicleCount; }

    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > copCars[6];
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > cops[6];
    Vehicle *chasedVehicle;
    int unknown_94;
    int forceRespawnTimer; // Milliseconds.
    bool isSpawning;
    bool isPaused;
    MetatypeSpawns spawns[1024];
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zones;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > points;
    std::vector<LevelObject *, GameAllocator<LevelObject *> > unknown_e0b8;
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zonesInRange; // As of the last update.
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > visibleZones;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseCars;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseBoats;
    std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > safehouseAircraft;
    bool drawsCircles;
    int wantedLevel; // The level whose metatypes are loaded.
    int unknown_e108;
    int unknown_e10c;
    int reservedCars;
    int reservedPeople;
    int reservedOthers;
    int unknown_e11c;
    bool canSpawnRandomEncounters;
    bool unknown_e121;
};

extern SpawnMgr gSpawnMgr;
extern std::vector<LevelObject *, GameAllocator<LevelObject *> > gToDelete;

namespace Structs {
struct SpawnPoint;
}
struct SpawnPointInfo;

class SpawnPoint : public LevelObject {
public:
    SpawnPoint(bool unknown);
    SpawnPoint(bool unknown1, bool unknown2);
    virtual __attribute__((used)) const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual __attribute__((used)) ~SpawnPoint() {}
    virtual void Release();
    virtual __attribute__((used)) Vector3 GetPosition() const { return position; }
    virtual __attribute__((used)) const glitch::core::quaternion &GetRotation() const { return rotation; }
    virtual __attribute__((used)) Vector3 GetFront() const { return rotation * Vector3(0.0f, -1.0f, 0.0f); }
    virtual __attribute__((used)) void SetPosition(const Vector3 &value) { position = value; }
    virtual void SetRotation(const Vector3 &degrees);
    virtual __attribute__((used)) void SetRotation(const glitch::core::quaternion &value) { rotation = value; }
    virtual void notifyInRange();
    virtual void notifyOutOfRange();

    static SpawnPoint *New(bool unknown);
    static SpawnPoint *NewAndLoad(const Structs::SpawnPoint &data, bool unknown);
    static SpawnPoint *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *spawn(int metatype);
    static void markSpawned(LevelObject *object) { view(object)->flags |= FLAG_SPAWNED; }
    LevelObject *spawnAtPlace(int metatype);
    int GetCopMetatype(const SpawnPointInfo &info, int level);
    LevelObject *SpawnCop(const SpawnPointInfo &info, int level);
    static LevelObject *getSpawnObject(Metatype::Enum metatype);
    static void releaseSpawnObject(LevelObject *object);
    void Load(const Structs::SpawnPoint &data);
    void setSpawnType(int type, int unknown);
    const SpawnConstants *getCst() const;
    int getGameObjectType() const;
    bool hasCloseNeighbors(const LevelObject *object) const;
    bool hasCloseNeighbors(const Vector3 &position, SpawnType::Enum type, const LevelObject *object) const;
    LevelObject *getCloseNeighbors(const Vector3 &position, SpawnType::Enum type, const LevelObject *object) const;
    const Vector3 &GetOuterSpawnCenter() const;
    float GetOuterRadiusSQSpawn() const;

    static const glf::Rtti sRtti;

private:
    friend class SpawnMgr;

    // Gives access to the protected members of any object.
    static SpawnPoint *view(LevelObject *object) { return static_cast<SpawnPoint *>(object); }
    static const SpawnPoint *view(const LevelObject *object) { return static_cast<const SpawnPoint *>(object); }
    static LevelObject *getNext(const LevelObject *object)
    {
        return reinterpret_cast<LevelObject *>(view(object)->unknown_14);
    }
    static const LevelObject *getDriver(const LevelObject *object);

    Vector3 position;
    glitch::core::quaternion rotation;
    int spawnType;
    int unknown_8c;
    const SpawnInfo *info;
    const SpawnConstants *constants;
};

// Partial layout.
class SpawnZone : public SpawnPoint {
public:
    unsigned char unknown_98[40];
    // The vector of the points of the zone.
    SpawnPointInfo *firstInfo;
    SpawnPointInfo *lastInfo;
    SpawnPointInfo *infoCapacity;
    unsigned int dayLimit; // The zone rests while more objects than this exist; names inferred.
    unsigned int nightLimit;
    unsigned char unknown_d4[16];
    bool unknown_e4;

    void PostLoad();
    void UpdateVisiblePoints();
    bool Spawn(SpawnType::Enum type, bool isCop);
    void debug();
};

class TriangleUID;

class PhysicAttributes {
public:
    void Init(const Vector3 &position, float height);
    static TriangleUID GetTriangleFromPos(const Vector3 &position, float &height);
    static Vector3 GetRandomDestination(unsigned short flags, TriangleUID &triangle, const Vector3 &position,
                                        float minimum, float maximum, bool unknown);
};

// The empty string that all strings share, under its mangled name because the
// member is private in LevelObject.h.
extern "C" size_t _ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep20_S_empty_rep_storageE[];

// The string header with the operations that LevelObject.h leaves out.
struct StringRep {
    size_t length;
    size_t capacity;
    int references;

    static StringRep &empty()
    {
        return *reinterpret_cast<StringRep *>(_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep20_S_empty_rep_storageE);
    }
    static StringRep *of(char *text) { return reinterpret_cast<StringRep *>(text) - 1; }
    char *text() { return reinterpret_cast<char *>(this + 1); }
    void unleak()
    {
        if (references < 0)
            references = 0;
    }
};

// Exchanges the name with an empty string and releases the old text.
inline void clearName(GameString &name)
{
    char *&text = reinterpret_cast<char *&>(name);
    char *other = StringRep::empty().text();
    StringRep::of(other)->unleak();
    StringRep::of(text)->unleak();
    char *const old = text;
    text = other;
    StringRep *const rep = StringRep::of(old);
    if (__builtin_expect(rep != &StringRep::empty(), false) && __gnu_cxx::__exchange_and_add(&rep->references, -1) <= 0)
        CustomFree(rep, 0);
}

#endif

// The wanted levels of a metatype, a vector of int in retail.
class LevelList : protected std::_Vector_base<int, GameAllocator<int> > {
public:
    typedef __gnu_cxx::__normal_iterator<int *, LevelList> iterator;

    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
};

class WantedLevelManager {
public:
    WantedLevelManager();

    // used stands for the other callers of getInstance() in the retail unit, among them SpawnMgr::Update. With more
    // than one caller GCC expands it late.
    static __attribute__((used)) WantedLevelManager *getInstance()
    {
        if (!s_instance)
            s_instance = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return s_instance;
    }
    int getLevel() const { return level; }

private:
    static WantedLevelManager *s_instance;

    unsigned char unknown_00[4];
    int level;
    unsigned char unknown_08[120];
};

class SpawnMetatype {
public:
    void Grab(SpawnZone *zone);
    void Drop();
};

template <class Iterator> inline int distanceOf(const Iterator &last, const Iterator &first)
{
    return last.base() - first.base();
}

template <class Iterator, class T>
Iterator findUnrolled(Iterator first, Iterator last, const T &value, std::random_access_iterator_tag)
{
    int trips = distanceOf(last, first) >> 2;
    for (; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (distanceOf(last, first)) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <class Iterator, class T> inline Iterator findObject(Iterator first, Iterator last, const T &value)
{
    return findUnrolled(first, last, value, std::random_access_iterator_tag());
}

typedef std::vector<SpawnZone *, GameAllocator<SpawnZone *> > Zones;
typedef LevelList Levels;
// Keeps the difference of the zone iterators out of the early inliner; GCC still expands it later.
extern template int distanceOf(const Zones::iterator &, const Zones::iterator &);


void SpawnMgr::UpdateSpawnZones(int)
{
    Zones &zones = visibleZones;
    zones.resize(0);
    GetVisibleSpawnZones(zones);
    for (size_t i = 0; i < visibleZones.size(); ++i) {
        SpawnZone *const zone = visibleZones[i];
        Zones::iterator found = findObject(zonesInRange.begin(), zonesInRange.end(), zone);
        if (found == zonesInRange.end())
            zone->notifyInRange();
    }
    for (size_t i = 0; i < zonesInRange.size(); ++i) {
        SpawnZone *const zone = zonesInRange[i];
        Zones::iterator found = findObject(visibleZones.begin(), visibleZones.end(), zone);
        if (found == visibleZones.end())
            zone->notifyOutOfRange();
    }
    zonesInRange = visibleZones;

    const int level = WantedLevelManager::getInstance()->getLevel();
    if (wantedLevel != level) {
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i) {
            Levels &levels = reinterpret_cast<Levels &>(const_cast<MetatypeInfo &>(
                GameObjectManager::sGom.getMetatype(i)).variants);
            Levels::iterator found = findObject(levels.begin(), levels.end(), level);
            if (found != levels.end())
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Grab(0);
        }
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i) {
            Levels &levels = reinterpret_cast<Levels &>(const_cast<MetatypeInfo &>(
                GameObjectManager::sGom.getMetatype(i)).variants);
            Levels::iterator found = findObject(levels.begin(), levels.end(), wantedLevel);
            if (found != levels.end())
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Drop();
        }
        wantedLevel = level;
    }
}
