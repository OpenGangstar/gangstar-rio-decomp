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
//
// SpawnMgr::UpdateSpawnZones, apart from SpawnMgr.cpp because it needs the classes below.

#include "../../src/game/world/SpawnMgr.h"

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
    if (zones.size())
        zones.clear();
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
            if (levels.end() != found)
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Grab(0);
        }
        for (int i = 0; i < static_cast<size_t>(GameObjectManager::sGom.getMetatypeCount()); ++i) {
            Levels &levels = reinterpret_cast<Levels &>(const_cast<MetatypeInfo &>(
                GameObjectManager::sGom.getMetatype(i)).variants);
            Levels::iterator found = findObject(levels.begin(), levels.end(), wantedLevel);
            if (levels.end() != found)
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Drop();
        }
        wantedLevel = level;
    }
}
