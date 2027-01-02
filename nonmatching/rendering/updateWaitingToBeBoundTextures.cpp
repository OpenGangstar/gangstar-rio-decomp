// FLAGS: -O2 -ftree-vectorize -fgcse-after-reload -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=656
#define GAME_VECTOR_FILL
// Not matching: 1,772 bytes, retail 1,824, with 40 calls like retail (up to round 33 the base was -O2, 1,764 bytes; rounds 9 and 10 had 1,788 bytes with
// another structure: 638 instructions differed in those, 346 lines now).
// Round 12, 6 attempts. The two limits are fitted, and they explain retail's mixture of calls and expansions: the inliner
// takes the calls by falling frequency and reaches 627 instructions just before the copy constructor of the value that
// _M_fill_insert() copies. That one, the three size() in _M_check_len(), __uninitialized_move_a() and the cold copy
// constructors then stay calls. 1: original <vector>, limit 626, 1,384 bytes, because the constructor is still expanded and
// GCC then drops the std::fill loop. 2: limit 620, 1,764. 3: isBound() expanded late ("used", also fitted), 1,772: retail's
// rotation of the loop. 4: -O2, 1,764: retail's loop test, which reads the list again; -O3 keeps its ends in registers.
// 5: the same with the partial layouts of LibraryContainers.h, the code below. 6: a late getter for unknown_36, no change.
// Still different: retail keeps the address of the temporary of resize() in r8 and uses it in the loop of the reallocation,
// which also counts up (as with -O3 here), so the other registers and the spills move; the test of unknown_36 is behind the
// loop; and the frame is 8 bytes larger.
// Round 13, 4 attempts, no better form found, so the code is unchanged. 1: each of the optimisations that -O3 adds, alone with
// -O2: none was seen to give the loop that counts up (wrong: -ftree-vectorize -fgcse-after-reload alone gives it, round 34). 2 and 3: twelve forms of the constructors of tuple3 and
// a base class for its first two members. Default arguments give retail's frame of 68 bytes (1,792 bytes, 351 lines), an
// assignment in the copy constructor 1,800 bytes (334 lines), but with other calls or temporaries; no form reads the
// temporary of resize() through a register. 4: five forms of isBound() with two forms of the condition: the test of
// unknown_36 always stays in line. Retail computes the address sp+48 before the outer loop and reads only the first two
// members of the temporary through it, the third directly from the stack; the reason is not known.
// Round 15, 1 attempt: eight sets of "extern template", each at -O2 and -O3 with three limits. Retail calls the copy
// constructor and the destructor of intrusive_ptr. Without the instance of the constructor the size falls to 1,300 bytes;
// leaving out that of the destructor or of __uninitialized_move_a() changes nothing at this limit; an instance of
// operator=(T *) or of the vector gives 1,288 and 940 bytes. So the list below is the right one.
// Round 18, 5 attempts, code unchanged. Retail also expands the copy constructor in the loop that releases the old storage
// (ldr r0, [r9, #80] at 47514c); here it is a call. 1: limits from 590 to 700: the code below is the same from 600 to 624,
// and from 628 on the constructor of the copied value is expanded and the function falls to about 1,370 bytes. 2 to 4: late
// instances of _Destroy(), __uninitialized_fill_n_a(), fill(), _M_check_len(), _M_erase_at_end(), with limits calculated again:
// _Destroy() changes nothing, the others lose code (1,260 to 1,692 bytes). 5: default arguments in tuple3 with such instances:
// 1,792 and 1,860 bytes, and 1,840 with _M_check_len() late; none reads the temporary of resize() through a register.
// Round 19, 2 attempts for that constructor, code unchanged; it stays a call in the release loop at every limit that keeps the
// size. 1: explicit instances of tuple3, swap() and operator=(), no change; intrusive_ptr_release() expanded late, 1,288 to
// 1,684 bytes. 2, in a scratch copy of the library header: six forms of the loop in std::_Destroy(). With the iterator copied
// in the head of the loop 1,772 bytes, a do loop 1,296 to 1,668 bytes, the others 1,756 or 1,764 bytes.
// Round 28, 6 attempts, 124 builds, code unchanged. getTextureFromStream(), probably from the same source file, matches with -O3, so these
// are at -O3 unless noted. Retail's loop that counts up speaks for -O3 too; its loop test, which reads the list again, is so far only seen at -O2.
// 1: both levels with three limits, and -O3 without single optimisations: 1,772 bytes (-O2: 1,764). 2: eight forms of tuple3 with five limits.
// Default arguments with the limit 650 give 1,852 bytes, retail's 40 calls and its frame of 68 bytes, but the size is multiplied by a constant
// from the stack, which retail does not do. 3: a lower max-partial-antic-length, no change. 4: -O3 without other single optimisations:
// without -ftree-pre 1,788 bytes and 41 calls. 5: the original <vector> with seven limits gives the same sizes as the partial layouts.
// 6: eleven forms of the loop with both forms of tuple3: 1,368 to 1,864 bytes, none with retail's order of the tests.
// Still open: the temporary read through r8, the constructor in the release loop, and the test of unknown_36 behind the loop.
// Later round (worker w15, round 25), 6 attempts, about 200 builds, code unchanged. Lines are compared without register names and
// stack offsets here; the code below has 74 retail lines without a partner. 1 and 2: default arguments in tuple3 with the limit 650 leave
// 66 (-O3, 1,832 bytes of code) and 62 (-O2, 1,840), with retail's calls and frame. Their fault is the loop test: PRE loads the two ends of
// the list on the path that deletes an element, so the other path keeps them in registers, while retail always reads them again.
// Lower limits for aliased operands (max-aliased-vops, avg-aliased-vops) do not prevent it: 2,156 to 2,196 bytes and 46 calls.
// 3 to 5: a base class for the first two members, with implicit and written copy functions and limits from 420 to 670: 1,184 to 1,972 bytes.
// Only the implicit copy at 600 to 620 keeps retail's 40 calls and frame (1,764 bytes, 76 lines), and it copies both members with ldm.
// 6: written copy constructors and assignments in tuple3, 48 combinations: no change, or 7 lines more where the body assigns.
// Round 32 (w15), no attempt: nothing of the container is missing. Retail has three comparisons with -1. Two are here as well: size() against
// max_size() in both growing paths (+0x2f4, +0x55c). The third (+0x5e8) ends the loop that fills the new storage in _M_fill_insert(). resize()
// asks there for (size() - 1) - size() elements, which GCC folds to -1, so the loop counts from 0 up to 0xffffffff; the code below
// counts from -1 down to 0 (the mvn at +0x54c). The streq at +0x584 belongs to the allocation of the same storage, where retail sets the
// stored begin to 0 when there is nothing to allocate.
// Round 33 (w15), two attempts, code unchanged. The container seems to be std::vector after all: with -O3 the code below fills the storage with a loop that counts
// up to -1, as retail does, and it has retail's 40 calls (1,772 bytes). In the whole library only two other functions count up to -1 with an
// add and a cmn, and in the matched one, RandomEncounterManager::load(), it is not a fill. None of the 69 _M_fill_insert() instances with a symbol does.
// So the open question at -O3 is only why retail reads the two ends of the list again in the loop test. Seven forms of isBound(),
// with volatile flags and early returns, do not change that.
// Round 34 (w15), ten attempts for two differences, the base is now -O3: eight matched functions that probably stand in the same
// source file need it. -O2 with -ftree-vectorize -fgcse-after-reload gives the loop that counts up and the reread list (1,768 bytes), but those do not match with it.
//   - Calls, five attempts. Only one differs: retail expands the copy constructor in the loop that releases the old storage
//     (+0x650), here it is a call. The inliner takes calls by growth divided by frequency. Here that constructor has 383, while the
//     constructor of the copied value (+0x30c) and the four size() have 302 and come first, so no limit can give retail's choice.
//     The share of the constructor in ~intrusive_ptr() must be 0.099 or more; here it is 0.078. A release function with a helper that
//     counts down and returns early gives 0.095 (priority 314), the best of about 20 forms; five forms of the test of the
//     destructor and five of the test for free room in _M_fill_insert() change nothing. Without -fipa-cp size() is expanded (39 calls);
//     retail calls a copy of size() without argument (0x4a19c0), so that pass is on.
//   - Reread ends of the list, five attempts. -ftree-pre keeps them in registers, because the path that deletes an element loads them.
//     No change: single optimisations switched off (without -ftree-pre 1,788 bytes and 41 calls), 44 forms of the loop and of the access
//     (reference, pointer, getter, index), limits for aliases, and an assertion in operator->.
//   - One attempt is left for each; the temporary read through r8, the frame and the test behind the loop were not tried again.
// Round 46 (w11), four attempts for the calls, three for the list, code unchanged.
//   - Calls. The window for the share is 0.099 to 0.125: above it the constructors in three other releases are expanded too. A predicate for the last
//     test ("if (texture->referenceCount != 1) return false; return true;") gives 0.153, and with the count tested as "!= 0" and the deletion in the
//     else branch 0.114. With that form and limits from 618 to 644 the calls are retail's in kind and number (1,784 bytes, 67 retail lines without a partner
//     and not 74). It is not adopted: the shared copy of ~intrusive_ptr() in retail (0x3f49ac) has the order of the blocks that the code below gives, and the
//     new form puts the deletion behind the return. So the release function below is right, its share is 0.078, and the cause is elsewhere: the
//     release loop (now 13.4 per call) must run 1.27 times as often against the constructor of the copied value and size() (1.32).
//     Deletion in a late function: 1,360 to 1,620 bytes. Default arguments in tuple3 with the new form: 1,864 bytes, also 67 lines.
//   - List. -O3 itself is the cause, not one of its passes: -O2 with all of them reads the list again, but eight files of the stream textures need -O3. Only
//     there PRE also takes values that are needed on some paths only. It finds both ends at the head of the loop on both ways in (block 3 of the dump), so
//     the path that deletes nothing keeps them. Only a store or a call on that path would end this, and nothing on it writes.
//     No change with the list as a static member, a member of an object, an array, a local reference or behind getInstance(); hidden 1,860 bytes, behind a
//     pointer 2,188. No change in the loop test either with the deletion or the step in a function that takes the index by reference (1,764 bytes).
// Round 47 (w11), on the base -O2 -ftree-vectorize -fgcse-after-reload (1,768 bytes, 71 retail lines without a partner, 74 at -O3), code unchanged: nothing was solved.
//   - What differs there: the constructor in the release loop; the test of unknown_36 behind the loop; CustomAlloc() behind the function; the
//     temporary read through r8 with the frame of 68 bytes (here 60). The other passes of -O3 change nothing.
//   - Release loop, four attempts. Its frequency is 0.91 / 0.09 = 10.1 times that of the path that allocates. No form of its exits gives 12.8: two exits give
//     10.9, a test at the end 11.1 before its guard. The other path has the same share, 50 percent, because both begin with a call. With size()
//     declared pure the allocating path gets 71 percent and comes first, which retail contradicts (1,780 bytes, 179 lines).
//     A count function that takes the base class (the compiler tests the pointer when it converts it) and a drop() that says whether it deleted give
//     0.109, and the constructor comes before that of the copied value (274 against 302). But the destructor then counts 34 instructions and not 30, so
//     the one in the fill loop of _M_fill_insert() falls behind (315), and retail expands that one too: 1,712 bytes, 82 lines, and from
//     limit 630 on about 1,390 bytes. At most 32 are possible. drop() alone has 32 but only 0.095; the base class alone 32 and 0.089.
//     31 forms of both and a late copy of the destructor give no better pair. The shared copy of the destructor is then the same as in retail (0x3f49ac).
//   - Test of unknown_36, two attempts. Retail needs less than about 45 percent for the way to it; eleven forms of isBound() give 50 or 61, as GCC makes
//     the way to the return the rarer one. Two getters are expanded early and stay at 50. -fno-early-inlining is worse: 208 lines or more.
//   - CustomAlloc(), one attempt: an explicit instance of _M_check_len() is called and not expanded (1,744 bytes, 97 lines). The block moves to
//     retail's place only where the calls of size() are not merged (71 lines, 1,832 bytes, but four calls and not one).
//   - The temporary in r8 and the frame were not tried.
// Round 51 (w11), two attempts for the release loop, 35 builds, code unchanged. Scratch copies of the library header only.
//   - Four forms of resize() (else, early return, both with the test reversed): written as now or with an early return the code is the same, reversed
//     120 retail lines have no partner instead of 74. resize() is expanded early, so its exits get no estimate for an early return. Expanded
//     late ("used") it stays a call (752 bytes). The body of resize() written out in the loop gives the same code as well.
//   - Calculated: the release loop and the calls of size() stand in the growing path, the constructor of the copied value in the other. A weight of 56
//     percent for the growing path would put the release loop before that constructor, but size() grows with it. So two causes are
//     needed: that weight, and a size() that costs the inliner more than here.
// Round 51 (w13), six attempts. The code changed: 1,804 bytes, 451 of 456 instructions, 89 lines without a partner on both sides together when registers
// and stack offsets are left out (the code before: 1,772 bytes, 201 counted in the same way). The notes above describe that older code.
//   - Solved: the first two members of tuple3 stand in a base class. A base at offset 0 is reached by a cast that GCC does not fold, so the temporary of
//     resize() is read through r8, its third member directly, and the frame is 68 bytes. With an implicit copy of the base GCC moves both members with
//     ldm (154 lines), with a written assignment 138, with a written copy constructor as well 225, because that is expanded early: the label at its end parts the call from the
//     first block of the path with enough room, which then gets 71 percent, and the constructor of the copied value is expanded. So the copy constructor
//     of tuple3 has to be expanded late; "used" does that here (fitted, a stand-in). The name tuple2 is inferred.
//   - The base is -O2 -ftree-vectorize -fgcse-after-reload, which reads the list again in the loop test. At -O3 1,812 bytes and 99 lines. The neighbours need -O3, so this is open.
//   - Still open: the copy constructor in the release loop (+0x67c, three instructions more in retail), the test of unknown_36 behind the loop (+0x528), the order
//     of the release blocks (+0x4fc), and the allocation (+0x574 and +0x6ec), where retail has CustomAlloc() behind the function and the limit in line.
//   - The inliner now stops at priority 302 again: the four size() in the growing path and the constructor of the copied value, and the one in the release at 383.
//   - Attempt 1: nine forms of _M_check_len() with default arguments in tuple3, 170 lines at best. 2: limits 630 to 696 for these, 174 at best.
//     3: 13 layouts of tuple3 with base classes. 4: limits 480 to 710 for the written copy constructor, 203 at best. 5: nine ways to write the copy
//     constructor, which gave the code below. 6: 15 forms of the head of the growing path and of size() in scratch copies of the header, none better.
//     A copy of the allocator there gives no label and no change; size() through iterators gives 1,768 bytes and 118 lines.
// Round 52 (w13), six attempts. The code changed: -O3 is the level now, 1,816 bytes, 454 of 456 instructions, 72 lines without a partner, counted as in round 51
// (the code of round 51 at -O3: 99).
//   - Level: every matched function of CStreamTexture.cpp is at -O3, and getTextureFromStream() there uses the same list and mutex. What -O3 does here and retail
//     does not is not a pass of its own but the second half of -ftree-pre, which also takes values that are needed on some paths only. It makes a phi for the end
//     of the list at the head of the loop (the dump of pre: "prephitmp = PHI" for _M_finish), and then the path that deletes nothing keeps both ends. Each other
//     pass of -O3 switched off alone changes nothing or is worse. max-partial-antic-length has no effect here. The cause in the source is not known.
//   - Solved: the test of unknown_36 behind the loop, and the order of the release blocks. Bit 3 is compared with a mask that is a parameter,
//     "(flags & mask) == mask". GCC predicts an equality with a constant that is not 0 at 28 percent, and only RTL folds it to the same tst. isBound() still has to
//     be expanded late; expanded early 103 lines. The name hasFlags() is inferred.
//   - Attempt 1: a getter for bit 1, 24 forms, none expanded late, no change or 129 lines. 2: 24 forms of the comparison with a mask, the code below.
//   - Attempt 3: 12 forms of _M_check_len() in scratch copies of the header. Eight change the comparison with the limit or lose the calls (60 to 67 lines, but
//     1,792 to 1,824 bytes with other instructions; or 244 lines); subs, mvncs, strcs stand in retail as in the code below. So the library's form is right.
//   - Attempt 4, limits with _M_check_len() expanded late ("used"). From 724 to 748: 1,792 bytes, 60 lines. Then the end of the function and CustomAlloc()
//     stand where retail has them: the throw is no longer an exit of the loop in the profile, so the loop ends at 9 percent and not at 4.5, the growing path is rarer than
//     the end of the function, and the overflow is at 33 percent. But all size() in it are expanded, and retail calls one. GCC moves the only copy of a function
//     without scaling its frequencies, so these size() count 1.00 and not 0.63. Retail probably had a second caller of _M_check_len() in the file.
//   - Attempt 5: twelve sets of members of the vector kept with "used" at the limit 700, for a second caller: 153 lines at best.
//   - Attempt 6: tuple2 on a tuple1, nine layouts: the same code where the copy functions of tuple2 or of both are written, otherwise 121 to 171 lines. So nothing speaks for a tuple1.
//   - Callees read: both atomic functions return the new count, as declared. The ends of the others decide nothing (close() is empty, Lock(), Unlock() and
//     removeFromTextureManager() end in a jump).
//   - Calculated for the release loop: its constructor needs a share of 0.099 to 0.125 of ~intrusive_ptr(). The test for the count 1 has 28 (constant), 61 (early return)
//     and 29 percent (call), together 19.9. 28 alone would give 0.110.
// Round 53 (w13), six attempts, code unchanged.
//   - Users of the list: the whole library refers to it in three places only, this function, getTextureFromStream() (reserve(32), one call of the copy of size()) and
//     a static initializer at 0x49e640 that also registers many other classes, so the original was compiled as one large unit. Nobody
//     else grows the list, so _M_check_len() has no second caller for this vector, against the guess of round 52.
//   - Attempts 1 and 2: reserve(32) added as a second user, 12 builds, and its limits, 38 builds. From 663 to 684 the code is the same as below (72 lines), else 158 or more.
//     It makes the first size() in the growing path dearer, 377 and not 302, close to the 383 of the constructor in the release loop: this is the second cause that round 47 to 51 missed.
//     The copy constructor of tuple3 still needs "used": without it 256 lines or more.
//   - Attempt 3: 12 forms of the copy constructors of tuple2 and tuple3 at the limit 800, and six more on the dumps only. No form keeps the order
//     and gets 383: the constructor of the copied value has 151 (6 instructions) or 302 (8). With 10 instructions it would have about 454, and the limit
//     could then stand between it and the release loop. The only form with 10 tests "this", which is not allowed.
//   - Attempt 4: 12 forms of the loop's test and step (while, break, continue, unsigned index, empty()), 72 lines at best. Nothing stops PRE, and no call stands on the path
//     that deletes nothing. An iterator or erase() does not fit, because retail computes the address from the index anew.
//   - Attempt 5: explicit instances of size() and _M_check_len(), limits 632 to 856, 122 lines at best; _M_check_len() then stays a call.
//   - Attempt 6: six ways to keep the two, with the limit calculated from the dump. An instance of size() costs 529 and stays a call, but it ends the copy of size() without
//     argument that retail calls. Its calls are then not merged: 1,888 bytes, 72 lines. So size() must not be an instance here.
//   - Calculated: with a weight between 56 and 66 percent for the growing path, and a size() that costs 7, all calls would be retail's. 71 percent is too much: the
//     release in the fill loop then has 471 and comes after size() (371). No cause for such a weight was found.
// Round 49 (w07), six attempts (146 builds) after a probe of six builds with other flags. The code changed: 1,820 bytes, 450 of 451 instructions in front of the
// pool, 15 lines without a partner (a comparison without registers and stack offsets, as in round 51; the code before: 60).
//   - Level: -O2 -ftree-vectorize -fgcse-after-reload again. It reads the list again in the loop test, -O3 does not (27 lines). The neighbours need -O3, so this is open.
//   - Solved: the constructor in the release loop, and all 40 calls are retail's. isLast() gives the last test 39 percent instead of 19.9; the count is tested
//     with "!= 0" and the deletion stands in the else branch (w11's form of round 46, now on the code of round 52). Limit 636 to 652. Still against it: the
//     shared copy of ~intrusive_ptr() at 0x3f49ac has the deletion in front of the return.
//   - Solved: the end of the function, the throw, the order of the overflow and CustomAlloc(). The growing path has to be rarer than one call of the function:
//     0.0625 x 22.2 runs of the loop = 1.32 calls before, 0.78 with the hint of getState().
//   - Open: the test of unknown_36 (+0x528) now stands behind the loop test, and three registers (+0x20c, +0x348, +0x58c).
//   - Cause, calculated with tracesim.py and seen in one build: if the loop had one exit in the profile and not two, it would run 11.1 times, and the order
//     of all blocks is retail's without a hint. The second exit is the throw of _M_check_len(). A scratch header that declares __throw_length_error() without
//     noreturn gives that order, but 1,892 bytes, because the code behind the throw stays. What hides the throw from the profile in the original is not known.
//   - _M_check_len() expanded late does not explain it: its size() then count 1.00, cost at most 600, and are expanded before ~intrusive_ptr() (617).
//   - Attempt 1: w11's form, two levels, eight limits. 2: _M_check_len() late, by an instance and by "used", 85 lines at best. 3: the same with isLast() and the
//     deletion first, 60. 4: without "used" in tuple3, 173. 5: up to five more callers of size(), for diagnosis only, 108. 6: forms of the condition, 48 builds:
//     without calls in it the deletion weighs 36 percent and the growing path is right as well, but the null test then falls from 30.2 to 15 percent and the
//     loop is rotated at another place (20 lines); hints on bit 3 (43 lines) and on the loop test (the loop is then compiled for size) are worse.
// The library moves the elements with this function; without rvalue references it only copies.
// Round 50 (w07), seven searches (58 builds, the last three groups on the form below) after one probe. Now 1,824 bytes, 451 of 451 instructions in
// order, 40 of 40 calls, 15 words different. Still open: r8 and sl are exchanged (14 words), and +0x3d0 is "cmp r5, r0", here "cmp r0, r5".
// What helped: -fgcse-after-reload (a part of -O3; named in the note of round 49, but missing in its flags) turns the three reloads at +0x20c, +0x348 and +0x58c into retail's copies. The null test that
// reads the pointer as an integer together with the order of isBound() and a second test of bit 3 puts the block of +0x528 in its place.
// Fitted forms, without evidence in retail's instructions: the integer read, the second test of bit 3 in getState() (isBound() tests it too and
// the compiler merges the two), the enum result, "used" and the limit 656 (648 to 672 give the same code). They only steer GCC's estimates.
// Diagnosis, not used: with the removal as a function of its own that is expanded late (kept late by a dead second call) the block at +0x528
// stands right without the second test, at 1,812 bytes. No honest source form that delays it was found.
// No change in the 15 words: a reference to the list, a variable for the last index, and inlineSize() for the element; inlineSize() in resize()
// corrects +0x3d0 but turns three other comparisons round (17 words). The removal as a helper in this form: 26 words.
#define __uninitialized_copy_a __uninitialized_move_a
#include "../../src/game/core/LibraryContainers.h"

namespace glitch {
class IReferenceCountedBase {
public:
    mutable int volatile referenceCount;
};

// Not named in retail.
int atomicAdd(int volatile *value, int amount);
int atomicSubtract(int volatile *value, int amount); // The count that is left.

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object)
{
    atomicAdd(&object->referenceCount, 1);
}

namespace video {
class ITexture;
void intrusive_ptr_release(const ITexture *texture);
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *object) : px(object)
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
    intrusive_ptr &operator=(T *other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    T *get() const { return px; }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }

private:
    T *px;
};
extern template intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(const intrusive_ptr &);
extern template intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace glitch {
namespace video {
// Partial layout.
class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    // Name inferred; see round 52 for the comparison.
    bool hasFlags(unsigned int mask) const { return (unknown_38 & mask) == mask; }
    __attribute__((used)) bool isBound() const { return !(unknown_36 & 2) && hasFlags(8); }
    // Name inferred. Fitted form: the flag that it returns weighs 39 percent where "referenceCount == 1" weighs 19.9 (round 49).
    bool isLast() const
    {
        if (referenceCount != 1)
            return false;
        return true;
    }
    void removeFromTextureManager() const;

    unsigned char unknown_08[0x2e];
    unsigned short unknown_36; // Flags; the meaning of bit 1 is unknown.
    unsigned char unknown_38;  // Flags; bit 3 seems to mark a bound texture.
    unsigned char unknown_39[0x17];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (atomicSubtract(&texture->referenceCount, 1) != 0) {
        if (texture->isLast()) {
            boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
            texture->removeFromTextureManager();
        }
    } else {
        delete texture;
    }
}
}
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

class CStreamTexture;

class MemoryMappedFileRead {
public:
    void close();
};

// The first two members; the base class is inferred from the code that copies them.
template <class A, class B>
struct tuple2 {
    tuple2() : first(), second() {}
    tuple2(const tuple2 &o) : first(o.first), second(o.second) {}
    tuple2 &operator=(const tuple2 &o)
    {
        first = o.first;
        second = o.second;
        return *this;
    }
    A first;
    B second;
};

template <class A, class B, class C>
struct tuple3 : tuple2<A, B> {
    tuple3() : third() {}
    // Stand-in: "used" keeps GCC from expanding this constructor early.
    __attribute__((used)) tuple3(const tuple3 &o) : tuple2<A, B>(o), third(o.third) {}
    C third;
};

typedef tuple3<CStreamTexture *, MemoryMappedFileRead *, boost::intrusive_ptr<glitch::video::ITexture> > WaitingTexture;
typedef std::vector<WaitingTexture, GameAllocator<WaitingTexture> > WaitingTextureList;

extern template WaitingTexture *std::__uninitialized_move_a<WaitingTexture *, WaitingTexture, GameAllocator<WaitingTexture> >(
    WaitingTexture *, WaitingTexture *, WaitingTexture *, GameAllocator<WaitingTexture> &);

extern WaitingTextureList gTexturesToCheckIfBinded;
extern glf::Mutex gTexturesToCheckMutex __attribute__((visibility("hidden"))); // Not named in retail; at 0x101f99c.

// Name inferred. The one branch hint of this function: compared with an enum, GCC takes the deletion for 28 percent and not 50, which puts
// the growing path behind the end of the function. What stands for it in the original is not known (round 49).
enum TextureState { TEXTURE_WAITING, TEXTURE_DONE };

inline TextureState getState(const glitch::video::ITexture *texture, unsigned int address)
{
    // Fitted: isBound() tests bit 3 again, and the compiler merges the two tests.
    return !address || (texture->hasFlags(8) && texture->isBound()) ? TEXTURE_DONE : TEXTURE_WAITING;
}

// Closes the source files of the textures that have been bound, and forgets those textures.
void updateWaitingToBeBoundTextures()
{
    gTexturesToCheckMutex.Lock();
    for (int i = 0; i < gTexturesToCheckIfBinded.size(); ++i) {
        WaitingTexture &waiting = gTexturesToCheckIfBinded[i];
        const glitch::video::ITexture *texture = waiting.third.get();
        if (getState(texture, *reinterpret_cast<const unsigned int *>(&waiting.third)) == TEXTURE_DONE) {
            if (waiting.second)
                waiting.second->close();
            waiting.third = 0;
            gTexturesToCheckIfBinded[i] = gTexturesToCheckIfBinded[gTexturesToCheckIfBinded.size() - 1];
            gTexturesToCheckIfBinded.resize(gTexturesToCheckIfBinded.size() - 1);
            --i;
        }
    }
    gTexturesToCheckMutex.Unlock();
}
