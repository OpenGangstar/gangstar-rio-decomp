// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// 0x4c494c: 1344 bytes, retail 1340; 323 of 335 instructions are equal in an aligned comparison. Rounds 28 to 41 below have
// the state; the next lines describe an older form.
// Round 8: 1332 bytes, retail 1340. The calls, the constants and the conditions equal retail.
// Retail leaves the loop over the points by falling out of the test of the distance, with the
// counter at the top of the loop, where GCC falls out of the counter; the order of the blocks that
// find the kind and the registers follow from that.
//
// Round 8, 6 attempts. The first scheduling pass (-fdump-rtl-sched1) moves the two increments of the inner
// loop from its last block up to its first one, because it schedules the whole loop as one region. In retail
// they stay in the last block, which stands in front of the loop. That fits a loop of more than 10 blocks
// (--param max-sched-region-blocks), where this source gives 8, or a last block that is rarely reached.
// Without effect: continue instead of a nested if, an int or an uncounted limit. Farther away: "continue"
// before "goto found" (it does fall out of the test of the distance, 1292 bytes), a flag in both loop
// conditions or with break (1328, 1300, 1324), the search as a helper that returns the point (1296, 1276).
// Round 11, 3 attempts: separate returns in isFree() (1316 bytes); the search as a member that is expanded late
// (1296 and 1300); one search of 12 with four forms of "continue" and three of isFree() (1292 to 1316).
// "continue" turns off the loop-exit prediction of its block, so the test of 5.0 gets 50% instead of 4.5% and
// falls out of the loop as in retail. The increments still move up. One possible reason: GCC moves them when the
// last block is likely enough (--param min-spec-prob, 40%), and here it has 75%. Even a certain exit would leave
// about 51%, because points that are not free reach it too.
// Round 13, 1 attempt: 48 forms of isFree() (one metatype, "used", a second helper), a named result, "continue" and
// the test of the zone: 1292 to 1304 bytes, none closer.
// Round 14, 6 attempts (about 200 forms). Most of the 36 missing bytes were in the type tests: retail keeps the first
// comparison of each search in front of its loop, where GCC had merged the one of Airplane with its loop again.
// - A test for null inside isKindOf() corrects the weights: 1304 to 1332 bytes, 269 to 296 of 335 instructions in
//   retail's order. The caller still tests the object first for the kind; without that test 1328 bytes, and farther.
// - Without effect: the kind as nested else, as a conditional expression or as a function; three forms of isFree(),
//   three of the test of the zone. Farther: isKindOf() that returns a pointer, or its search as a second function;
//   the search of the points as a function that is expanded late.
// - Not the cause: blocks that GCC takes for cold (--param hot-bb-frequency-fraction gives 1308 bytes at most).
// Round 17, 3 attempts (74 compiles, 12 of them failed), none closer.
// - Without effect: indices declared before their loops, the test of the zone as two nested ifs. isFree() written in
//   place gives 1328 bytes, three nested ifs 1380, and both are farther.
// - "extern template" keeps a helper from being expanded early. For the vector operators and size() it changes nothing;
//   for isKindOf() GCC then no longer expands it at all, whatever the growth limit (up to 400).
// Table now (retail's instructions, ours, same shape, exact): kind 56, 55, 55, 46; copy of the centre 21, 25, 16, 5;
// loop over the zones 33, 23, 23, 5; loop over the points 38, 38, 33, 25; result 31, 36, 27, 20; other kinds
// 63, 60, 57, 46; the rest 19, 19, 19, 15 and 74, 77, 66, 56. The first cause is still the loop over the points:
// retail keeps the counters' steps in its last block and its constants in registers that are set before the loops.
// Round 21, 2 attempts (41 compiles), none nearer. No effect: bools for the test of 5.0, for the nearest point and for
// isFree(), and two separate guards for the zone. Farther: one bool for the guard of the zone (1324 bytes), and breaks
// with a second test in the outer loop in place of goto (1332 to 1416). One of these has 1340 bytes, but by chance: it
// tests 5.0 only for a nearer point, and retail tests it for each free point.
// Round 26, 6 attempts (223 compiles). The cause in the loop over the points is found. isFree() tests 437 first and
// then the two others in a switch each, and the guard of the zone is one bool: the steps of the counters stay in the
// last block, the loop is left by falling out of the test of 5.0, and the constants 437, 423 and 425 stay in
// registers. 73 of the 74 instructions from 0x134 to 0x25c, which hold both loops, now have retail's shape.
// What is left: GCC lays out the tests for Boat, Airplane and Helicopter in front of the loops, retail behind the end
// of the function, and so the function has other registers for the table of addresses and for the type, and a frame
// of 92 bytes instead of 100. The whole function has only 277 of 335 instructions in retail's order for that reason;
// the old form had 292. With the guard as two ifs, the second one as a switch over a bool, and the same for the test
// of 5.0, the tests stay behind the end and 307 have retail's order, but the start of the zones is then in a register
// and the type on the stack.
// - No effect on the layout: the kind as a function, as bools, as nested else, and a result variable in isKindOf().
// Farther: isKindOf() with do-while or with one test at its end, and one test of the object around both branches. A
// switch over the result of isKindOf<Vehicle>() gives 266 instructions in order.
// - No effect on the loop over the zones: size() in the test and other orders of the declarations. Farther: int
// indices, which give 165 instructions in order with the bool guard.
// Round 27, 6 attempts (196 compiles, 16 of them failed): both parts together now, 313 of 335 instructions have
// retail's order. The first type test has no test of the object in front of it, the second one has. With a test in
// both places the frequency of the block before the first loop is just below half of the entry's, and GCC ends its
// first trace there; that was the wrong layout of round 26. The switch over the test for Airplane puts the blocks of
// kind 4 and 3 in retail's order.
// What is left: (1) the block kind = 0 stands behind the others; it has frequency 57, and retail's place needs more
// than 97. With the test for Vehicle negated it has 105, but then the switch for Airplane does not give retail's
// shape. (2) The register allocator leaves the type on the stack. Retail loads it into a register at the start, keeps
// it there in the loop and saves the address table around the loop instead. This also explains the frame of 92 bytes
// instead of 100. In the region outside the loops the type has the priority 44 and loses to the constant 425 (200)
// and to five others.
// - No effect: every other form of the loops' conditions, of the test of 5.0 and of the result of isFree(), the order
// of the operands in the guard, and a copy of the type or a reference to it. Farther: isFree() with an early return
// for no object, switches for 437 and 423 together, and the test for Character in front or after the other one.
// Round 28, 6 attempts (161 variants, 2 of them did not compile): the type is in a register now, the frame has 100
// bytes and the block kind = 0 stands directly behind the end, as in retail. 317 of 326 instructions have
// retail's order.
// - The register follows from the frequencies, not from the use of the type. In the loop over the zones the allocator
//   chooses between the type and the address table. The type wins if the zone loop runs more than about 6.2 times for
//   each entry; it had 5.0. If one call in the loop is expanded late, GCC takes the block with that call for unlikely
//   (29%), leaves the loop through the test of 5.0 less often and gets 6.7. The instance of getLengthSQ() below does
//   that. An instance of size() for the points of a zone does it too (7.4), both together give 9.5.
// - With these frequencies the negated test for Vehicle puts kind = 0 in its place, without a switch.
// What is left: retail has the block kind = 4 inside the loop for Helicopter and kind = 3 in front of kind = 2. GCC
// ends the trace for Helicopter in front of its loop only if the frequency there is just below 5% of the entry's, after
// rounding. Entry frequencies of 179, 218 and 323 do not give that, 278 did, but with the type on the stack.
// - Without effect on that: 43 forms of the kind, isFree() with the first two tests in one condition or with "used". A
//   flag in place of goto is farther (250 to 292 instructions in order).
// Round 29. Only the block kind = 3 is out of place now; the rest are registers, slots and the order of operands.
// - Block kind = 4, 5 attempts (148 variants). GCC ends the trace for Helicopter in front of its loop if the first
//   comparison has just 5% of the entry's frequency. That works for an entry frequency of 327 and not for 179 to 323.
//   327 comes from a guard that is an int and compared with 1, because GCC takes an equality with a constant other than
//   0 for unlikely (28%). The stand-in getLengthSQ() of round 28 is not needed any more. Without effect: other guards,
//   39 forms of the kind and 9 of isKindOf(). Farther: explicit instances of isKindOf(), which GCC does not expand
//   there.
// - Blocks kind = 0 and kind = 3, 6 attempts (193 variants). Retail needs kind = 0 above the 74 of the tests for Boat
//   and kind = 3 above the 49 of the block after the search. The switch over the test for Vehicle lowers the tests for
//   Boat from 114 to 74, and a test for Character without a second null test raises kind = 0 from 67 to 79. Then kind =
//   3 has 44, five too few. With the second null test it has 73, but kind = 0 is too low. Without effect or farther:
//   where kind = 1 is assigned, tests of the object in the other places, and isKindOf() as an int compared with 1.
// - Registers, 3 attempts (64 variants). Retail saves the address table first in front of the loops and has the
//   operands of the comparisons in the other order. Without effect: other explicit instances, count in front of the
//   loop, and swapped operands in the source. The search as an inline helper swaps two of the pairs, but is farther
//   (292).
// Round 30. All blocks stand in retail's order now, 325 of 326 instructions have retail's shape. Only registers, stack
// slots and two comparisons are left.
// - Block kind = 3, 4 attempts (158 variants). It had frequency 44 and needs more than the 49 of the block that tests
//   canBeAnywhere; kind = 0 needs more than the start of the tests for Boat (74). A second null test in front of the
//   test for Character gives kind = 3 its 77 and lowers kind = 0 to 67. The start of the tests for Boat has to be below
//   that: 66, if the type test has no early return in front of its loop (the null test then gives 70 percent and not
//   78). "if (object && isKindOf(...)) return true; return false;" does that; with "return object && isKindOf(...)" the
//   tests for Character become cold.
// - Farther: conditional expressions for the kind at any level, casts that return a pointer, one search with the type
//   as an argument for the whole object (it is expanded less often), a result variable, and all forms without the
//   switch.
// - Registers, 4 attempts (1, 35, 17 and 32 variants). The number of points from a helper and the type copied to an
//   int in front of the loops give the operands of three comparisons retail's order. In a helper that is expanded early
//   GCC folds the comparisons again and puts the older name first. Left is "count" and "i". Without effect: swapped
//   operands, an enum as the type of the member, and the place of "count".
// - What is left in the allocator: retail colours the address table last (fp) and "i" after 437, 423 and 425. Here the
//   table comes second (r5), because only it and the centre live across calls, and "i" has the sum 9470, more than 437
//   (8420). That would fit an outer loop with about half the frequency for the same inner loop. The guards give 327
//   (int compared with 1), 278 (bool) or 614 (written out) as the entry's frequency, none in between.
// Round 31, 6 attempts (243 variants) to replace one of the two hints by real code. None is as near as this form, so
// the code is unchanged.
// - For the switch: with a plain "if" the tests for Boat start at 102, and they have to be below kind = 0 (67 or 79).
//   A null test in front of the test for Vehicle ("object && isA<Vehicle>(object)") gives 71. Without the second null
//   test for Character kind = 0 is then high enough with 79, but kind = 3 has exactly the 49 of the block that tests
//   canBeAnywhere, and it needs more (160 words, 319 of 326 instructions in shape). With that null test kind = 3 has
//   78, but kind = 0 only 67 (165 words). So 5 points on kind = 0 or 1 on kind = 3 are missing. This is the best
//   lead.
// - Farther: all combinations of null tests in the tests for the three kinds of vehicle, one null test around
//   everything, the kind from a file-local function with returns, and the result for Vehicle in a bool that each test
//   uses again.
// - For the int compared with 1: "continue" or nested tests in both loops with three forms of isFree() still give 614
//   (written out) or 278 (bool) as the entry's frequency. A helper that returns the zone or null gives 252 (314
//   words).
// - The form of that round had two hints, the switch on a condition and the int compared with 1.
// Round 35. The int compared with 1 is gone; one hint is left, the switch. All registers of the loops are retail's.
// An aligned comparison has 299 equal instructions, before 268. By address more words differ than the 81 of round 31,
// because the block kind = 4 stands at the end and shifts what follows its place.
// - What replaced the hint: a bool guard, and a late expansion of getLengthSQ(), which lowers the entry's frequency
//   from 327 to 179. The type and the address table then get fp. A late isFree() puts "i" after 425. Both are
//   stand-ins. The early return in accepts() gives the length computation at +0x1a4 retail's registers.
// - Block kind = 4. In all measured builds it stays in the chain only if the entry has 278 or more, and not at 322 or
//   323. The edge from the last test for Helicopter to its loop has to be below the limit of the third round of the
//   block reordering (a twentieth of the entry), and below an entry of about 240 GCC does not cut that edge.
//   A late getPointCount() instead of the hint gives 323 (268 equal), just short of 327.
// - Farther for kind = 4: 25 forms of the three tests for vehicles, a null test in front of the one for Helicopter,
//   isFree() written out in the loop, and a flag with "break" instead of goto (entry 122).
// - Stack slots, 4 attempts. Their order follows the sums of the references: multiplier, position, rotation, kind,
//   first zone. The flag form with this accepts() has exactly retail's slots (272 equal), but it moves kind = 2. So
//   the slots want a low entry frequency and kind = 4 a high one; no form has both. Farther: both tests of accepts()
//   joined with "&", and the flag in the conditions of both loops.
// - Left besides: "count" before "i" in the comparison of the outer loop; no old build has that order either.
// Round 37, one attempt. The instruction too many is the jump back from the block kind = 4, which the block reordering puts
// at the end. --param max-jump-thread-duplication-stmts=2 as a diagnosis is farther (228 equal instructions, before 299).
// Round 38, one attempt. kind = 4 itself has frequency 4 and the block in front of it 9, with 179 for the entry. The edge from
// that block to the loop has 8, and it is cut only below a twentieth of the entry, which is also 8: it misses by one. Without
// the two stand-ins for late expansion the entry has 278 and the edge 12 against 13. As calculated, kind = 4 then stands in
// retail's place, but the type falls into memory and the frame is 8 bytes smaller (224 equal instructions), because fp goes to
// the type only if the loop's body runs about 6.2 times as often as the entry (6.4 here, 4.8 there).
// Calculated, not built: a smaller share for the guard reaches both limits, but then "i" comes before 425, and the stack slots
// of the multiplier and the position stay exchanged.
// Round 39 (w10), six attempts (127 builds): 1340 bytes, 107 words, before 1344 and 122. build/shared/tracesim.py repeats the
// traces of this function exactly.
// - Why kind = 4 stood at the end: GCC keeps the frequencies as whole numbers and rounds. With the loop test at 95.5 percent the
//   call for Helicopter and the block behind it get the same number below 12, so the limit of a round cannot part them for an
//   entry under 240. An early null test in isKindOf() (fitted) gives 11 and 7, and the block stands where retail has it.
// - Left: kind = 0 has 32 now and has to be above the 36 of the tests for Boat; "flags = 6" stands in front; slots; count and i.
// - Slots: retail has multiplier above position and kind above first zone. Both need the loops about 1.5 times as hot against the
//   entry as with goto (entry 179). A flag "found" that is set before "break", and tested behind the inner loop, gives an entry of
//   106 and all slots and all registers of the loops (309 equal instructions, 1324 bytes). Left there: kind = 4, count and i, and
//   the last test for Vehicle: its search has 7, and below 10 GCC takes it for cold and drops the first comparison in front of it.
//   The early null test in isKindOf() turns the registers there (1372 bytes). This form with a null test that fits is the lead.
// - Without effect: late expansion of operator-, size(), operator[] or accepts(), and "used" on isFree(), which is gone. A late
//   getPointCount() gives an entry of 218, and 323 without getLengthSQ(). With the flag it gives 183 and 211.
// - Without effect on the cold search: 16 forms of the returns and of "flags" at the end; 9 others are farther.
// - Farther: the flag in the conditions of the loops, a null test in front of the one for Helicopter, 7 other forms of isKindOf().
// - Callees: GetVisibleSpawnZones() returns nothing. quaternion::set() returns *this, but LevelObject.h declares it void.
//   The moves of its call have retail's order already; a declaration with the result was not tried.
// Round 40 (w10), six attempts (44 builds), on the form with the flag "found": 318 equal instructions, before 309, 1344 bytes.
// All slots, all registers of the loops and the last two searches are retail's now.
// - The last search was cold because GCC stores the frequency of the block that calls it as a whole number: 0.96 gives 1 and the
//   search 7. The test for Boat in front of it had 29 percent because the call of isA<Vehicle>() was visible behind it. With the
//   search for Vehicle written in place that test gets 50, the block 1.66, stored as 2, and the search 12. The same for Boat is
//   farther (313): isA<Boat>() is then expanded early, and kind = 0 and kind = 2 change their places.
// - Left: kind = 4 stands at the end (one jump more, and r2 and r3 exchanged in its search); "flags = 6" stands behind "flags = 0",
//   retail has it in front; count and i in one comparison. 11 forms of the last part do not turn the flags.
// - kind = 4: the limit of round 3 is 5 here. The call for Helicopter has 5, and the block behind it round(5 * 0.955) = 5, which is
//   not below the limit. Calculated: with a null test there that has between 75 and 82 percent the numbers are 6, 5 and 4, as
//   wanted. 85 and 69.8 both fail. 78.3 is a pointer test with an early return, but that estimate needs a function that is
//   expanded late. A late helper with the call in it (18 forms) is not expanded, because the call is cold, or is expanded early;
//   with a higher --param hot-bb-frequency-fraction it is expanded, but the numbers stay 5 and 5 (7 builds).
// - The early null test of round 39 in all searches loses here: it lowers the loops, so that the address table has the priority 87
//   in the allocator, below the first zone (102), and goes to memory (1388 bytes). Without it the table has 106 against 95.
// - quaternion::set() with *this as its result, in a scratch copy of the header: the same code.
//
// Round 41 (w10), six attempts (118 builds): 323 equal instructions, 1344 bytes. "flags" and the search for Helicopter are retail's now.
// - "flags = 6" stands in front of "flags = 0" when the last search for Vehicle has the early null test: its loop then falls from 12
//   to 10, and the block of "flags = 0" from 1 to 0. Six forms of the test for Boat in front of it do not matter or are farther.
// - One function hasType() for Boat, Airplane and Helicopter is expanded late without a mark: 13 instructions and three callers. The
//   call for Boat is hot and goes first; then the other two cost no growth. With 15 instructions (early null test of the type) the
//   growth is +1, and the cold calls stay calls (1280 bytes). This gives the registers of the search for Helicopter.
//   kind = 0 then needs more than the 24 of Boat: 25 without the outer null test in front of isA<Character>().
// - Left: kind = 4 at the end (one jump more), r1 or r2 for kind = 1, count and i in one comparison.
// - kind = 4: late, the call for Helicopter has 3, because a block with a call gets 29 percent. Expanded early with the null test
//   it has 6, and the first comparison 7.69 * 0.698 * 0.85 = 4.56, stored as 5; 4 is wanted. An entry of 104.5 instead of 106 would do.
// - The choice of the kind as one late function with returns (44 builds) is farther, 313 at most: Helicopter has 11 or more there.
//
// Round 42 (w10), six attempts (138 builds), code unchanged: 323 equal instructions stay the best.
// - kind = 1 in r1: reload hands out r1, r2, r3, ip in turn, in the order of the blocks before bb-reorder. Retail's registers mean the
//   order 3, 4, 0, 2, 1; this form has 3, 1, 0, 2, 4. Retail's five registers come out with
//   "else if (!Airplane) { if (!Helicopter) break; kind = 4; } else kind = 3;", but there kind = 3 has the weight 1 instead of 18 and
//   goes to the end, and kind = 4 stays there: 321. Its two words are right in that form.
//   The same form with other combinations of isA<>(), hasType() and the early null test (48 builds): 303 to 321.
// - 36 other arrangements of the choice (default first, case false, else kind = 1, conditional expressions): none has that order.
// - count and i: GCC writes the older SSA name first. "count" is replaced by the result of the expanded size(), which is younger than
//   the increment of i. An int count, other types of i and "!=" do not change it; end() - begin() is not expanded (245).
// - "if" instead of the switch on isA<Vehicle>(): the same estimates, but the joined blocks give Boat 33 instead of 24: 281.
// - No other function of the library uses two of Boat, Airplane and Helicopter. SpawnMgr::Count() tests Vehicle and Character only.
//
// SpawnMgr::GetValidPosition. The names of the members of SpawnPointInfo are inferred.

#include "../../src/game/world/SpawnMgr.h"

// Names one triangle of the height map. All bits set means no triangle.
class TriangleUID {
public:
    TriangleUID() : value(-1) {}
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    bool isValid() const { return value != -1; }

    int value;
};

// Gives access to the metatype of any object.
class SpawnedObject : public LevelObject {
public:
    static int getMetatype(const LevelObject *object) { return static_cast<const SpawnedObject *>(object)->metatype; }
};

// One place where a zone can spawn an object.
struct SpawnPointInfo {
    bool unknown_00;
    Vector3 position;
    glitch::core::quaternion rotation;
    LevelObject *object;
    TriangleUID triangle;
    int unknown_28;

    // Stand-in: the attribute delays the inline expansion until the branch estimates are made.
    bool isFree() const
    {
        if (object) {
            if (SpawnedObject::getMetatype(object) == 437)
                return false;
            if (SpawnedObject::getMetatype(object) == 423)
                return false;
            switch (SpawnedObject::getMetatype(object)) {
            case 425:
                return false;
            }
        }
        return true;
    }
};

class Character {
public:
    static const glf::Rtti sRtti;
};

class Vehicle {
public:
    static const glf::Rtti sRtti;
};

class Boat {
public:
    static const glf::Rtti sRtti;
};

class Airplane {
public:
    static const glf::Rtti sRtti;
};

class Helicopter {
public:
    static const glf::Rtti sRtti;
};

// The search through the parents, inferred from the frequencies of the blocks, see round 30.
static inline bool isKindOf(const glf::Rtti *type, const glf::Rtti *wanted)
{
    for (; type; type = type->parent)
        if (type == wanted)
            return true;
    return false;
}

template <class T> inline bool isA(const LevelObject *object)
{
    if (object && isKindOf(object->GetRtti(), &T::sRtti))
        return true;
    return false;
}

// Fitted: the null test in front of the loop is one that the compiler merges with the loop's own.
static inline bool isKindOfChecked(const glf::Rtti *type, const glf::Rtti *wanted)
{
    if (!type)
        return false;
    return isKindOf(type, wanted);
}

// Inferred: one search for the three kinds of vehicles. With three callers GCC expands it late.
static inline bool hasType(const LevelObject *object, const glf::Rtti *wanted)
{
    if (!object)
        return false;
    for (const glf::Rtti *type = object->GetRtti(); type; type = type->parent)
        if (type == wanted)
            return true;
    return false;
}

// Stand-in: the explicit instance delays the inline expansion of getLengthSQ() in the same way.
template float glitch::core::vector3d<float>::getLengthSQ() const;

bool SpawnMgr::GetValidPosition(Vector3 &position, glitch::core::quaternion &rotation, const Vector3 &center,
                                SpawnType::Enum type, const LevelObject *object, bool, bool canBeAnywhere)
{
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > visible;
    // Inferred; a local structure because the members of SpawnZone are private to others than SpawnMgr.
    struct ZoneAccess {
        static size_t getPointCount(const SpawnZone *zone) { return zone->lastInfo - zone->firstInfo; }

        static bool accepts(const SpawnZone *zone, int type, int kind)
        {
            if (type != zone->spawnType)
                return false;
            return kind == zone->unknown_8c;
        }
    };

    GetVisibleSpawnZones(visible);

    int kind = 1;
    // Fitted: a switch on a condition counts as a branch hint.
    switch (isA<Vehicle>(object)) {
    case true:
        if (hasType(object, &Boat::sRtti)) {
            kind = 2;
        } else if (hasType(object, &Airplane::sRtti)) {
            kind = 3;
        } else if (hasType(object, &Helicopter::sRtti)) {
            kind = 4;
        }
        break;
    default:
        if (isA<Character>(object)) {
            kind = 0;
        }
    }

    const float x = center.X, y = center.Y, z = center.Z;
    position.X = x;
    position.Y = y;
    position.Z = z;
    rotation.set(0.0f, 0.0f, 0.0f);

    const int wantedType = type;
    const SpawnPointInfo *best = 0;
    float bestDistance = 40000000.0f;
    bool found = false;
    for (size_t i = 0, count = visible.size(); i < count; ++i) {
        SpawnZone *const zone = visible[i];
        if (ZoneAccess::accepts(zone, wantedType, kind)) {
            const size_t infoCount = ZoneAccess::getPointCount(zone);
            for (size_t j = 0; j < infoCount; ++j) {
                const SpawnPointInfo &info = zone->firstInfo[j];
                if (info.isFree()) {
                    const float distance = (info.position - center).getLengthSQ();
                    if (distance < bestDistance) {
                        bestDistance = distance;
                        best = &info;
                    }
                    if (distance < 5.0f) {
                        found = true;
                        break;
                    }
                }
            }
        }
        if (found)
            break;
    }
    if (best) {
        position = best->position;
        rotation = best->rotation;
        return true;
    }
    if (!canBeAnywhere)
        return false;

    float height;
    const TriangleUID triangle = PhysicAttributes::GetTriangleFromPos(center, height);
    if (!triangle.isValid())
        return false;
    TriangleUID destination;
    unsigned short flags = 1;
    if (isA<Boat>(object))
        flags = 6;
    else if (object && isKindOfChecked(object->GetRtti(), &Vehicle::sRtti))
        flags = 0;
    position = PhysicAttributes::GetRandomDestination(flags, destination, center, 500.0f, 1500.0f, true);
    return true;
}
