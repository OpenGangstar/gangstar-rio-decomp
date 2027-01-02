// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
typedef __SIZE_TYPE__ size_t;

void CustomFree(void *memory, int hint);

namespace std {
template <class T> struct char_traits;
template <class T> class allocator;
template <class T, class Traits, class Allocator> class basic_string {
public:
    int compare(const T *text) const;

private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) == 0;
}
}

template <class T> class GameAllocator {};

namespace std {
template <class T, class Allocator = GameAllocator<T> > class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        if (first)
            CustomFree(first, 0);
    }
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }
    const T &operator[](size_t index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace glitch {
class IDevice;

namespace os {
class Randomizer {
public:
    static int rand();
};
}

namespace core {
template <class T> struct vector3d {
    vector3d operator+(const vector3d &other) const;
    vector3d operator*(T factor) const;

    T X, Y, Z;
};
}

namespace debugger {
class CTweakable {
public:
    virtual ~CTweakable();
    virtual const char *GetInstanceName() const;

private:
    int unknown_04[20];
};
}
}

typedef glitch::core::vector3d<float> vector3df;

// The offline copies that these instances keep make GCC expand the calls late, which gives the block order of retail.
template <class Flag> inline bool isTrue(Flag value)
{
    return value;
}
template bool isTrue<bool>(bool);

struct TriangleUID {
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    // "used" is a stand-in for the callers in other files of the game: it makes GCC expand the operator late.
    __attribute__((used)) bool operator==(const TriangleUID &other) const
    {
        return room == other.room && mesh == other.mesh && triangle == other.triangle;
    }

    union {
        unsigned int value;
        struct {
            unsigned short unknown : 1;
            unsigned short triangle : 15;
            unsigned short mesh : 3;
            unsigned short room : 13;
        };
    };
};

class Behavior;

class BehaviorManager {
public:
    static const Behavior *SHUTDOWN;
};

class AIController {
public:
    void setBehavior(const Behavior *behavior);
};

// The names of the fields are inferred.
struct Metatype {
    unsigned char unknown_00[24];
    unsigned long long flags; // bit 1: the object has an AI controller
    bool needsDriver;
};

// The names of unused virtual functions are left out.
class LevelObject {
public:
#define SLOT(offset) virtual void unknownSlot##offset();
    SLOT(000) SLOT(004) SLOT(008) SLOT(00c) SLOT(010) SLOT(014) SLOT(018) SLOT(01c) SLOT(020) SLOT(024) SLOT(028)
    SLOT(02c) SLOT(030) SLOT(034) SLOT(038) SLOT(03c) SLOT(040) SLOT(044) SLOT(048) SLOT(04c) SLOT(050) SLOT(054)
    SLOT(058) SLOT(05c) SLOT(060) SLOT(064) SLOT(068)
    virtual vector3df GetPosition() const;
    SLOT(070) SLOT(074)
    virtual vector3df GetFront() const;
    SLOT(07c) SLOT(080) SLOT(084) SLOT(088) SLOT(08c) SLOT(090) SLOT(094) SLOT(098) SLOT(09c) SLOT(0a0) SLOT(0a4)
    SLOT(0a8) SLOT(0ac) SLOT(0b0) SLOT(0b4) SLOT(0b8) SLOT(0bc) SLOT(0c0) SLOT(0c4) SLOT(0c8) SLOT(0cc) SLOT(0d0)
    SLOT(0d4) SLOT(0d8) SLOT(0dc) SLOT(0e0) SLOT(0e4) SLOT(0e8) SLOT(0ec) SLOT(0f0) SLOT(0f4) SLOT(0f8)
    virtual void unknownSlot0fc();
    SLOT(100) SLOT(104) SLOT(108) SLOT(10c) SLOT(110) SLOT(114) SLOT(118) SLOT(11c) SLOT(120) SLOT(124) SLOT(128)
    SLOT(12c) SLOT(130) SLOT(134) SLOT(138) SLOT(13c) SLOT(140) SLOT(144) SLOT(148) SLOT(14c) SLOT(150) SLOT(154)
    SLOT(158) SLOT(15c) SLOT(160) SLOT(164) SLOT(168) SLOT(16c) SLOT(170) SLOT(174) SLOT(178)
    virtual AIController *getAIController();
#undef SLOT

    // The name is inferred.
    template <class Flag> void setDespawnable(Flag enabled)
    {
        if (enabled)
            flags |= 0x80;
        else
            flags &= ~0x80;
    }

    int unknown_04;
    unsigned int flags;
    unsigned char unknown_0c[64];
    const Metatype *metatype;
};

class Vehicle;
class NPC;

class Player : public LevelObject {
public:
    static Player *s_player;
};

class Character : public LevelObject {};

class GameObjectManager {
public:
    static GameObjectManager sGom;
    Character *spawnNPCInVehicle(Vehicle *vehicle, int metatype, NPC *npc);
};

class PhysicAttributes {
public:
    static TriangleUID GetTriangleFromPos(const vector3df &position, float &height);
};

struct SpawnPointInfo {
    unsigned char unknown_00[36];
    TriangleUID triangle;
    int unknown_28;
};

class SpawnPoint {
public:
    static LevelObject *spawn(int metatype);
};

class SpawnZone {
public:
    int ComputeLaneCount(TriangleUID triangle);
    vector3df GetMovingCarPos(const SpawnPointInfo &info, int lane);
    int Spawn(const SpawnPointInfo &info, const vector3df &position, int lane, int laneCount, bool cop);

    unsigned char unknown_00[136];
    int kind;
    int unknown_8c;
    unsigned char unknown_90[48];
    std::vector<SpawnPointInfo> points;
};

class SpawnMgr {
public:
    void GetVisibleSpawnZones(std::vector<SpawnZone *> &zones);
};

extern SpawnMgr gSpawnMgr;

// The names of the values follow the debug menu.
class SpawnDebugs : public glitch::debugger::CTweakable {
public:
    void activateSpawnType(int type);
    virtual void onSetValue(const std::string &name);

private:
    template <class Point> static void spawnCarAhead();

    glitch::IDevice *device;
    int other;
    int npc;
    int cop;
    int moto;
    int boat;
    int helicopter;
    int airplane;
    int car;
    int item;
    int gameObject;
    int activeType;
    bool shutdown;
    bool addOther;
    bool addNpc;
    bool addVehicle;
    bool addItem;
    bool addGameObject;
    bool canDespawnOther;
    bool canDespawnNpc;
    bool canDespawnVehicle;
    bool canDespawnItem;
    bool canDespawnGameObject;
    bool spawnNpcInVehicle;
    bool activeSpawn;
};

// Spawns a car on the spawn point 5 m ahead of the player. The name is inferred.
template <class Point> inline void SpawnDebugs::spawnCarAhead()
{
    float height = 0.0f;
    const vector3df position = Player::s_player->GetPosition();
    const vector3df front = Player::s_player->GetFront();
    const vector3df offset = front * 500.0f;
    const vector3df target = position + offset;
    const TriangleUID triangle = PhysicAttributes::GetTriangleFromPos(target, height);
    std::vector<SpawnZone *> zones;
    gSpawnMgr.GetVisibleSpawnZones(zones);
    bool spawned = false;
    for (size_t i = 0; i < zones.size(); ++i) {
        SpawnZone *zone = zones[i];
        const bool road = zone->kind == 1 && zone->unknown_8c == 1; // The name is inferred.
        if (road) {
            const size_t pointCount = zone->points.size();
            for (size_t j = 0; j < pointCount; ++j) {
                const SpawnPointInfo &info = zone->points[j];
                if (triangle == info.triangle) {
                    const int laneCount = zone->ComputeLaneCount(info.triangle);
                    const int lane = glitch::os::Randomizer::rand() % laneCount + 1;
                    zone->Spawn(info, zone->GetMovingCarPos(info, lane), lane, laneCount, false);
                    spawned = true;
                    break;
                }
            }
            if (spawned)
                break;
        }
    }
}


// NONMATCHING: 1,492 bytes as in retail, 1 word differs; see round 45 of w15 at the end for the present state.
// The first version had 1,492 bytes and 126 words differed, the first at +0x4, all of them registers and
// spill slots that follow from the loops of spawnCarAhead(). Retail keeps the global offset table in r6 there and spills
// the start of the zone list. Tried: forms of isSame(), other places for the loop variables and the count, int counters,
// a flag or a return instead of goto, a named start position, explicit instances of the vectors' members and of
// spawnCarAhead(). All attempts for this function are used up.
// Round 12: a scratch copy against the original libstdc++ 4.4.3 headers gives 1,492 bytes and 151 different words.
// Round 13, three attempts: 25 and 36 forms of the loop counters and counts (signed, unsigned and with casts in the
// comparison; 1,492 to 1,500 bytes) and 48 forms of the conditions in the loops (1,424 to 1,508 bytes). None is better.
// The difference at +0x4 is only the register of `name` (sl in retail, r9 here). Retail spills the list start, the count
// and half of the triangle; here the start and the count get registers and the global offset table is spilled.
// Round 15, four attempts: 48 forms of the two tests on the zone and of isSame() (helpers expanded early and late, local
// bools), 36 single changes (extern template on the vectors' members, loop headers, hints), 48 forms with isTrue() around
// the tests, and 40 with a late comparison helper and hints. None has fewer words. The cause is the estimated frequency of
// the outer loop (1299) against the inner one (1105): a hint that one of the two tests holds makes GCC spill the list start
// and the count as in retail (1,500 bytes, 74 lines), but then it also spills the global offset table. Retail's estimate
// for the two tests lies between 28 % each and that.
// Round 16, three attempts. The only loop that could be missing is the one that destroys the elements of the zone list,
// which leaves no code for pointers: with it 151 words differ, as with the original library headers, because its estimate
// stays at a tenth of the entry. 48 combinations of estimates for the two tests (28, 50 and 97 %) with and without it give
// 1,488 to 1,500 bytes. A diagnosis with empty loops of one to four levels, before the tests, behind them or in
// spawnCarAhead(), gives 1,420 to 1,508 bytes, so a hotter block elsewhere is not the cause.
// Later round (worker w15, round 25), six attempts; the code now has 1,492 bytes and 119 different words (126 before).
// Cause of the difference at +0x4: retail keeps the global offset table in r6 through both loops and spills the start of the
// list, the count, `object`, `this`, the constant of the division and the lower half of the triangle. Then the loop counter gets
// r9, where the zero of the last comparison already is, and `name` gets sl. Two estimates decide this. With && in isSame() each
// of its tests counts 50 % instead of 61 %, so the last half is used less and is spilled instead of the table. The tests of the
// zone must pass more often than 28 % each: the hint on unknown_8c is fitted and stands for a form that is not known.
// With both, the set of spilled values is that of retail. Still different: the counter is in fp and the zone in r9, so `name`
// stays in r9, and the end of the outer loop is placed inside it. Without isTrue() around the test of `kind` the block order is
// also that of retail, but the counter goes to r0 (1,496 bytes). Tried with these: 49 loop headers, 30 forms of the zone test
// without a hint, 32 pairs of hints, and 36 helpers with one hint. A late helper with && and a hint puts `name` in sl as in
// retail, with 1,476 bytes; that form was found last and is the place to continue.
// Round 23 of w12, six attempts; the code now has 1,492 bytes and 114 different words (119 before), with an early return for the
// room in isSame() and without isTrue() around the test of `kind`. The outer loop is laid out as in retail.
// The IRA dump shows what is left. In retail the lower half of the triangle is in memory in the outer loop and has a register (r7)
// in the inner one only, and the two temporaries of the first comparison share sl with the mask of the last one.
// - Without isTrue() and with && alone in isSame(): 1,496 bytes and the whole block order of retail. In the inner loop a register for
//   the lower half is worth -10, so it stays in memory by a hair. With the early return it is worth 170, but it is coloured last.
// - 36 forms of isSame() on that base, expanded early and late: two or three early returns spill the global offset table instead.
// - With isTrue() and the early return for the room: 1,484 bytes, but here the lower half has its register in the inner loop only and
//   the temporaries share sl, as in retail. Left are r5 and r7 exchanged, r9 and fp exchanged, and the end of the outer loop
//   inside it. The estimate for the test of `kind` must lie between the two forms; this is the place to continue.
// - Retail compares counter with count, and here the count comes first. A late helper for size() stays a call, because the block is
//   cold. Signed counts give the same code.
// Round 24 of w12, six attempts; the code is unchanged, because no form has fewer different words at the right size.
// The 1,484-byte form lacks a `mov` and a branch. The `mov r5, r3` at +0x370 is the register allocator's move of the middle byte at
// the border of the loop. The branch belongs to the end of the outer loop, which retail places before its body. Both follow from
// the estimates, so no statement is missing.
// - With `zones.size()` and `zone->points.size()` in the two loop headers both compare the counter with the count, as in retail, and
//   the `mov` is there. The size() in the inner header is what turns the comparison in the outer loop.
// - With these headers, && alone in isSame() and the code's test of the zone: 1,496 bytes and retail's order of instructions in both
//   loops. Left are one word, because the lower half is loaded inside the inner loop (+0x430) and not before it, and registers: the
//   temporaries of the first comparison have r7 in place of sl, and the counter of the outer loop has ip in place of r9. This is
//   the place to continue.
// - 36 forms with `continue`: it does not change the estimates. 48 pairs of zone tests and forms of isSame() with the new headers:
//   with isTrue() around a test of the zone the hint has no effect. 50 pairs of loop headers.
// - Single forms: `return` in place of `goto` gives 1,504 bytes; isSame() expanded early with the new headers 1,488.
// Round 25 of w12, six attempts, all single forms; none has the right size, so none was searched. The code is unchanged.
// The extra load in the 1,496-byte form is the lower half of `triangle`, which has a stack slot in both. Retail loads it once in front
// of the inner loop (+0x3d8), ours loads it at each use (+0x430). So it is not a second read in the source: a register in the inner
// loop is worth -190 to the allocator here and must be worth more than 0. It depends on how often the third comparison is reached,
// against how often the inner loop is entered.
// - a `switch` on `kind` in place of the hint: the inner loop is entered too rarely and the global offset table is spilled (1,508).
// - isTrue() around the test of `kind`, size() in the outer header only and the early return for the room: 1,484 bytes, but `name` has
//   sl, the lower half has a register in the inner loop only and the temporaries share sl, all as in retail.
// - the two tests of the zone in a late helper with an early return: 1,476.
// - the inner loop as a function of one zone that returns whether it spawned: 1,500 expanded early, 1,496 with named counts and the
//   early return for the room; kept as a late helper it stays a call (1,220).
// Round 47 of w13, six attempts; the code now has 1,496 bytes, and 23 instructions of retail and ours together have no partner when
// registers are left out (34 before); with registers 111 (126 before). The size was right before and is 4 bytes too large now, but the
// order of all blocks up to +0x500 is that of retail, `name` has sl from +0x4 on, and both loops agree instruction by instruction.
// The former code (1,492 bytes, 114 words) had one late helper isSame() with an early return for the room and an explicit instance,
// the counts `zoneCount` and `pointCount` in variables of their own, and everything else as now.
// What is left is one choice of the register allocator. Retail keeps the global offset table in r6 and loads the lower half of
// `triangle` into r7 before the inner loop (+0x3d8); here the lower half keeps r7 in both loops and the table is spilled, which adds a
// load after the loops (+0x458) and at their end (+0x500), moves the stack slots and reorders the loads in front of the loops.
// The estimates explain it. The end of the outer loop stands between two name tests of frequency 91 and 45 in retail, so 43 to 86 %
// of the 106 entries must leave the loops without a spawn. With isSame() as one value only 22 % do, because its test leaves the loop
// with 4.5 % in each pass. With a `continue` for each part, only a quarter of the passes reaches that test, and the end is in place.
// The inner loop then counts 5263 (1833 before). That is a little too much: the lower half must be worth less than the table.
// - 43 forms of the zone test as a member with one or two returns, expanded early or late, with size() in both loop headers: 144 words
//   at best, and the same code for nearly all of them.
// - 42 ways to leave the loops (flag in the headers, two breaks) on && in isSame(): none is better than `goto`.
// - 35 forms with isTrue() or a late member on the zone test, and 48 with isSame() expanded early: 1,484 to 1,508 bytes.
// - 48 forms with the bit-fields compared directly in the loop: GCC shifts instead of using eor and a mask (1,416 to 1,476 bytes), so
//   retail's source had helpers that return bool.
// - 48 forms with a helper for each part. With isTrue() around the test of unknown_8c in place of the hint the last instructions differ
//   in one place more, where the end of the outer loop is one name test too late. This is the place to continue: an estimate of the
//   inner loop between 1833 and 5263 without the hint.
// Round 48 of w13, six attempts; the code is unchanged. The allocator's choice was calculated from the IRA dump of the outer loop.
// - In the outer loop six of the thirteen values that live through both loops go to memory, the cheapest first (cost divided by conflicts,
//   shown as "pri"). Here these are the constant of the division (2), `object` (16), `this` (17), the global offset table (18), the start of
//   the list (38) and the count (40). Retail has the lower half of the triangle there in place of the table.
// - The table has no read in the loops. Its cost is 20 for each unit (frequency / 10) of the edges into and out of the outer loop: 400.
//   The start of the list costs 10 for each unit of the outer loop's first block less about 280 (1098: 810), so the table can only stay
//   if that block counts less than about 680, or if the edges out of the loop count more than they should.
// - The edges do count too much when the three comparisons come together in one value (late helper): 600 to 940. They do not with a
//   `continue` for each part: 400, so the present form can never keep the table.
// - The end of the outer loop stands before the block of frequency 45, so it must count 46 or more, and its first block 1,020 or more.
//   The lower half needs 10 * third comparison > 20 * (edges of the inner loop), and the middle byte must cost more than the start.
// - So the two tests of the zone together must pass in 9 to 13 % of the cases (with 28 % each 7.8 %, with the hint 28 %). A late
//   member with two returns for unknown_8c, in an if of its own behind the test of `kind`, gives 14 % without the hint: 1,496 bytes and
//   31 instructions without a partner (registers left out; 23 here). The table stays in a register and the end counts 45, one too few,
//   but the middle byte goes to memory (670 against 720). In one condition with && the same member counts 50 %, because GCC joins the
//   two results first.
// - That form with 13 bodies of isSame(): 1,488 to 1,520 bytes; three early returns raise the table to 940. With the counts in variables:
//   1,488 to 1,532. The room with `continue` in front of it: 1,504. The triangle in an if of its own behind it: 1,496 to 1,504.
// - 13 bodies of isSame() with the hint and both counts in variables: with one && the lower half misses its register in the inner loop by
//   10 (450 against 460) and everything else is spilled as in retail (1,496 bytes, 21 without a partner), but the end counts 28.
// - Without the hint the present form has 1,516 bytes, so the hint is still needed here.
// - The neighbour SpawnZoneTweaker.cpp, which matches, walks such a list with an int counter and size() in the loop header, without tests
//   of the zones (int counters were tried here in round 13). None was found that compares triangles. The matched users of TriangleUID
//   (PhysicAttributes.h, GPS.cpp) have an operator== with one &&, which speaks for one value and against the `continue` form.
// To continue: one value for the comparison, and a zone test that passes in 9 to 13 % of the cases with an inner loop a third hotter.
// Round 49 of w13, six attempts; the code is unchanged. The limit of 9 to 13 % in round 48 is not enough, and the 39 % of an early return
// cannot reach the loops.
// - A late helper that returns a bool gives the caller one joined value, and the caller's test of it counts 50 % whatever stands inside.
//   12 forms (early `return false` or `return true`, for either of the two zone tests, three bodies of isSame()) all pass in 14 %, and the
//   outer loop's end stays at 45 (1,488 to 1,508 bytes, 31 instructions without a partner at best). The early return only changes the
//   estimates inside the helper: 62 % instead of 72 % there.
// - Limits for one joined value of the triangle, as in the matched operator== with one &&. The inner loop runs 10.9 times for each entry.
//   The end of the outer loop (46 or more) asks for 13.8 % or less for the zone tests together. The middle byte, which must cost more
//   than the start of the list (0.61 * 10.9 * share > 1), asks for 15 % or more. No share gives both, so a better pair of zone tests alone
//   does not help: the loops themselves must be estimated in another way.
// - If the end of the outer loop counted 9 % (one exit) and not 4.5 % (two), 28 % for the zone tests would give nearly everything: the end
//   46, the start and the lower half in memory, the table and the middle byte in registers. Ending the outer loop through its own counter
//   (`i = zones.size(); break;`) gives the 9 %, but it keeps the second comparison of the counter and reads the list again: 1,540 bytes
//   with the hint, 1,464 without. A source form with one exit and no such rest is not known; this is the place to continue.
// - The search of one zone in a function of its own with early returns: GCC expands it before the estimates, so the two tests keep 28 %
//   each (1,504 bytes); with the late member for unknown_8c 1,508 bytes. The end of the outer loop then stands inside it.
// - int counters as in SpawnZoneTweaker.cpp, with size() in the header and one &&: 27 forms, 4 bytes more for each int counter, in each
//   form. So the counters are unsigned here.
// - The test of unknown_8c in the inner loop, for -O3 to move out of it: it is not moved (1,420 bytes).
// Round 52 of w11, three attempts for one counted exit of the outer loop, 99 builds; the code is unchanged. Two source forms give the one exit of
// 9 %, but neither gives retail's code. "No partner" counts lines without registers and stack offsets, 13 for the code below.
// - A found flag in the loop's condition, as one value: isTrue(!found && i < zones.size()). The flag leaves no code, the spawn stands behind the loop, and
//   all 48 combinations with four zone tests and four comparisons were built: 39 without a partner at best (1,496 bytes, zone tests in isTrue(), no hint).
//   The condition now has several blocks, so GCC does not turn the loop: retail's test for an empty list in front of it (+0x354) is missing, and the
//   end of the loop stands inside it. The global offset table costs 940 to 2340 and is spilled.
// - The count in a variable and "i = zoneCount; break;" in the inner loop: the loop is turned, the list is not read again, and the table costs
//   400 as round 48 asks. But the spawn stays inside the outer loop (jump back to its counter), because the following ++i makes zoneCount + 1, which GCC
//   cannot fold, and with zoneCount - 1 it does not thread the jump through the loop's test either. 46 without a partner at best (1,484 bytes; 50 forms).
// So the exit must leave the loop in the source, as "goto" does now, and the 9 % cannot come from the loop's own condition.
// Round 43 of w15, six attempts (1, 31, 12, 17, 15 and 17 builds); the code still has 1,496 bytes, but 9 instructions have no partner when registers
// and stack offsets are left out (13 before). The comparison is now an operator== with three early returns, which GCC expands early, in place
// of a `continue` for each part, and the bit-fields are unsigned short as in the matched classes (that type alone gives the same code).
// The global offset table now stays in r6 and the values in memory are those of retail. `name` moved from sl to r9, which is a step back:
// with registers 163 instructions have no partner, 111 before. The former code is build/workers/w15/r43/S.cpp.
// Still different, apart from registers:
// - The lower half of `triangle` is loaded at its use (+0x430) and not in front of the inner loop (+0x3d8).
// - `mov r0, sl` at +0x36c is one instruction too many: the counter of the outer loop has a register of its own.
// - The end of the outer loop stands one name test too late. It counts 28 and retail's place needs 45 to 91.
// Calculation: with both loop exits at 4.5 %, the zone tests at 28 % together and this comparison, the spilled values are right and the end is
// 25 % of the entry. So the entry of spawnCarAhead() (111) would have to count 183 or more, or the test of "Spawn Car" 82 % and not 71 %.
// - 30 other forms of the comparison. With two returns or nested tests the code is the same; one && gives 1,488 bytes; `!=` with `continue` 1,476 to
//   1,484; compared directly in the loop 1,416 to 1,464, also with unsigned short.
// - The point of one zone found by a function of its own (six results, expanded early and late): the end moves to retail's place, because it counts
//   88, but the start and the count stay in registers (1,468 to 1,512 bytes, 19 without a partner at best).
// - 17 zone tests without the hint: 1,492 to 1,520 bytes, 23 at best. isTrue() inside && makes the two tests 50 % together, not 14 %.
// - 15 forms of the choice between spawn(car) and spawnCarAhead(): isTrue() around activeSpawn was not needed and is gone. The entry never got more
//   than 111. A late helper with both calls is not expanded (900 bytes).
// - `continue` at the end of a loop's body (17 builds): at the end of the outer body it switches off the estimate of the inner loop, not of the
//   outer one (1,484 bytes, 92).
// Round 44 of w15, six attempts (1, 22, 30, 18, 15 and 13 builds); the code now has 1,492 bytes as in retail. All instructions are retail's when
// registers and stack offsets are left out, except for the place of one load. 93 words differ (trial). No hint is left.
// - The inner loop ends with `break` and a flag is tested behind it, in place of `goto`. The end of the outer loop then counts 75 and stands at
//   retail's place (it needs 45 to 91), without a change of the entry (111).
// - The two zone tests are held in a bool, so they pass in 50 % of the cases and not in 7.8 %. This replaces the hint. isTrue() around either test
//   and a late member with both tests give the same code; the two tests apart give 1,484 bytes.
// - operator== has one && as in the matched classes and is expanded late. The early returns of round 43 are gone.
// What is left: the lower half of `triangle` is loaded at its use (+0x42c) and not in front of the inner loop (+0x3d8). The registers should follow
// from that, because retail gives r7 to the lower half and puts the temporaries of the first comparison into sl. In the inner loop the register is
// worth 2160 (the third comparison) less 3080 (the edges of the loop), so -920. In the outer loop the lower half must stay cheaper (1940 now)
// than the global offset table. The third comparison has to be reached more often than in a quarter of the passes.
// This is the place to continue: the bodies of operator== below on this base. Measured on the older base, as the worth of the third comparison:
// one && 450; an early return for the room and a bool for the other two 550; two early returns 680.
// Attempts:
// 1. Diagnosis with a hint on activeSpawn: the end moves to its place, but so does spawn(car), and the load does not. So the entry is not the cause.
// 2. Eleven bodies of the late operator==, by reference and by value. By value is worse (1,504 to 1,524 bytes).
// 3. The work on one zone as a function of its own, static or inline (30 builds): GCC expands both early; 28 without a partner at best.
// 4. Eighteen bodies with one early return. `if (room differs) return false; bool same = false; if (mesh) same = triangle; return same;` is the
//    only one that leaves the lower half a gain in the inner loop (+90) and the table in its register.
// 5. Fifteen ways to leave the loops. 6. Thirteen zone tests on the best of them.
void SpawnDebugs::onSetValue(const std::string &name)
{
    bool addTab = false;
    bool canDespawn = true;
    LevelObject *object = 0;
    if (name == "Spawn NPC") {
        object = SpawnPoint::spawn(npc);
        addTab = addNpc;
        canDespawn = canDespawnNpc;
    }
    if (name == "Spawn cop") {
        object = SpawnPoint::spawn(cop);
        addTab = addNpc;
        canDespawn = canDespawnNpc;
    } else if (name == "Spawn Moto") {
        object = SpawnPoint::spawn(moto);
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Boat") {
        object = SpawnPoint::spawn(boat);
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Helicopter") {
        object = SpawnPoint::spawn(helicopter);
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Airplane") {
        object = SpawnPoint::spawn(airplane);
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Car") {
        if (!activeSpawn)
            object = SpawnPoint::spawn(car);
        else
            spawnCarAhead<SpawnPointInfo>();
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Item") {
        object = SpawnPoint::spawn(item);
        addTab = addItem;
        canDespawn = canDespawnItem;
    } else if (name == "Spawn GO") {
        object = SpawnPoint::spawn(gameObject);
        addTab = addGameObject;
        canDespawn = canDespawnGameObject;
    } else if (name == "Spawn Other") {
        object = SpawnPoint::spawn(other);
        addTab = addOther;
        canDespawn = canDespawnOther;
    } else if (name == "spawnType") {
        activateSpawnType(activeType);
    }
    if (object) {
        object->setDespawnable(canDespawn);
        if (isTrue(object->metatype->needsDriver) && isTrue(spawnNpcInVehicle)) {
            Character *driver
                = GameObjectManager::sGom.spawnNPCInVehicle(reinterpret_cast<Vehicle *>(object), -1, 0);
            driver->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
            driver->setDespawnable(canDespawn);
            if (isTrue(addTab))
                driver->unknownSlot0fc();
        }
        if (isTrue(addTab))
            object->unknownSlot0fc();
        if (isTrue(shutdown) && object->metatype->flags & 2)
            object->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
    }
}
// Round 45 of w15, six attempts (21, 10, 20, 1, 25 and 1 builds); one word of 373 differs (trial): `cmp r4, r1` at +0x3e4 where retail has
// `cmp r1, r4`, the test of the inner loop against the number of points. All other instructions and registers are those of retail.
// 1. Twenty-one bodies of the late operator== on the base of round 44. None is better than one &&.
// 2. Ten ways to leave the loops with an early return for the room. None is better (46 without a partner with goto, at least 17 with the others).
// 3. The comparison in two or three helpers, one for each part (20 builds). 5 without a partner at best.
// 4. The zone tests with a hint and an early return in operator== (diagnosis, one build): 17 without a partner. The other 26 forms were not built.
// 5. The number of points in a variable of its own in front of the inner loop. With one && in operator== this puts the lower half of `triangle`
//    in front of the inner loop as in retail: 93 words fall to 28. A reference to the vector gives the code of round 44. The place of the variable
//    (in front of the loop or in its header) and the form of the test (<, > or !=) make no difference.
// 6. The order of the three locals of onSetValue(): `addTab`, `canDespawn`, `object` gives retail's order of their first values and the registers
//    r8 and r7 for the two flags: 28 words fall to 1. Only this order was built.
// From the dumps of the base of round 44: nothing in the loops writes to `triangle`. Loop invariant motion on trees puts all three loads in front
// of the outer loop, and the load in the inner loop comes only from the register allocator, which leaves the value in memory.
// Next, not built: the operands of the last difference. GCC seems to put the value with the lower SSA version first, and the count is defined before
// the counter is first used. With the count read in the loop's condition the operands were those of retail, but not the loads. A count of another
// type than the counter (int against size_t) would be converted in the condition and so get a later version.
