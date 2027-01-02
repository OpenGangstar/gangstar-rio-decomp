// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=712
// Not matching: 2848 bytes as retail, but 519 instructions still differ (round 13; 2828 to 2840 before, which the paragraphs
// up to round 10 describe). The same 15 calls, but the two in the block of "length > 0" stand at the end. The first differences are in the register
// assignment and the stack frame at the start (300 bytes now, 268 in round 10, 284 before that, retail 308: retail does not share the slots of the temporary
// vectors); retail also places the tests of the top and bottom sides in the opposite order.
// Sections of retail (offset, instructions, those equal here), counted before round 13; none is exact:
//   +000 86/33  +164 89/19  +2c8 89/34  +42c 89/38  +590 89/43  +6f4 89/48  +858 89/45  +9bc 89/12
// Round 9: the test of a level direction returns early, which puts the ray loop before the loop over the vehicles as in
// retail (615 instructions differ, 755 before). The step in the loop is direction * remaining / length, from the order
// of retail's products. Still open: retail keeps the block of "length > 0" in line, while the compiler here gives it
// 29% (call heuristic) and moves it to the end. Eight spellings of that test and of the step did not change this;
// __builtin_expect does, but it also moves the vehicle loop to the front and turns operator- into a call.
// Other values of the large-unit-insns parameter (300 to 1200) were also run in this round; none was adopted.
// Without early inlining and without the two parameters the size is 2,844, but the hit code gets another shape.
// The two parameters were fitted: they made the compiler call some vector operators and inline the others as retail
// does. Round 10 replaced them by the explicit instances below, which give the same calls.
// Round 10: retail loads the address of the world once, before the loop, and multiplies direction / length by 2000 before
// the count. Retail calls operator/ in the last branch but inlines operator* and operator+ there, although all three
// have the same frequency, so its inliner ran into a size limit. The first branch, "length > 0", is in line in retail. The
// compiler keeps an ordered float comparison in a temporary (it may trap), so the prediction for "greater than zero"
// does not apply and only the 29% for a branch with a call is left. With __builtin_expect there and a unit limit of 705
// instructions the calls are those of retail except for one operator* that is inlined (2,832 bytes, frame 268).
// Round 13, 5 attempts. The two instructions that were missing: retail spills "start" to sp+32 and keeps hitNormal in r11, so
// each of the four blocks that write *hitPoint loads "start" again. With that load a block is too long for conditional
// execution and gets a branch (ldr and beq, four times); here "start" has a register and hitNormal is loaded each time.
// 1: the two ends of a segment declared before the loop: they get their own stack slots as in retail (16 bytes of the frame).
// 2: a unit limit of 700, between the last operator that retail expands and operator/ of the last branch: retail's calls, and
// 16 more bytes of the frame. 3: eight spellings of "length > 0": its block stays at the end. 4: __builtin_expect there
// with twelve limits: expands other operators. 5: -fno-trapping-math, for diagnosis only: the prediction for "greater than
// zero" then applies and gives 52% instead of 29% and a frame of 308 bytes, but it also makes the last branch cold, which
// retail expands. Retail calls both operators in this block and expands those of the last branch, so its estimate lies
// below that of the last branch, and yet at 33% or more, from where the block reordering keeps such a block in line.
// The unit limit is fitted.
// Round 15, 1 attempt, 30 forms, code unchanged. IRA gives "start" a memory cost of 13,490, nearly all from the block at the
// entry (frequency 1,739), and hitNormal 2,140, because the argument already lies on the stack; the four hit blocks count
// almost nothing (18 and less). So no use in them decides the spill. Retail reads start through r1 at the entry, after a
// block that loads r1 again from sp+32: that looks like a value in a call-clobbered register that is saved around calls, while
// the address of the GOT and the offset of gDebugTestRay have sl and fp. Tried: the order of "from" and "to", both ends of
// the line, seven forms of bottom and top, and start or line.start for the later uses: 513 to 520 instructions differ.
// Round 20, 3 attempts, 130 builds, code unchanged. Without registers and stack slots, 260 lines of the listing still differ, so the
// shape is open too: the block of "length > 0" stands at the end and the frame has 300 instead of 308 bytes. The step computed in a
// helper, returned, assigned or set by reference, with early returns in both directions, expanded early or late: the block stays
// at the end every time. The best form, a returned step that is then assigned, leaves 247 lines.
// Round 29, 6 attempts, 93 builds, code unchanged. The first difference, at +0x8, is a register: retail keeps the address of the GOT and the offset
// of gDebugTestRay in sl and fp and "start" in memory, here it is the other way round. The objects on the stack have the same sizes and order as
// in retail; the missing 8 bytes of the frame are two spill slots below the callback. So both follow from the register allocation.
// The block of "length > 0" still stands at the end: its test has only the call heuristic (29%), so 110 against 189 for the last branch.
// 1: the test as a predicate, as a bool, reversed: 29%. 2: an else branch, a conditional expression, early returns in a helper: 29% where measured
// (one of them). 3: getLength() in the block: 29%. "Vector3(direction) / length" gives 50%, because the constructor that is expanded there splits
// the block before the first call, but it leaves a copy that retail does not have, and with 189 both blocks are equally frequent, so the inliner
// expands operator/ here first. 4 and 5: these forms with limits from 400 to 900; 5 also with an object with an empty constructor, in scratch for
// diagnosis only, which does not split the block. 6: five forms of the last branch. None has retail's calls; the frame has 260 to 372 bytes.
// The estimate has to lie between 126 (33%) and 189 (50%).
// Round 30, 6 attempts, 138 builds: 2,852 bytes, but the frame has retail's 308 bytes and the GOT address is in sl as in retail. Without registers
// and stack slots 179 lines of the listing differ where 260 did, with them 422 where 596 did.
// The cause was not the block of "length > 0" but the test for a vertical direction: with Box2D's operator==() for the two halves the block
// behind it gets 50% of the entry instead of 22%, and the two missing spill slots appear. Two other spellings
// of the operator give the same code; a local bool does not.
// Still open: the block of "length > 0" stands at the end; it has 29% (193 of 665). Rounds 13 and 29 are wrong that 33% to 50% would put it in line:
// with 50%, and two operators that are never expanded (in scratch, for diagnosis only), it moves from the end to +0x6d0, no further. The
// reordering then ends its trace at the test and starts new ones for both sides, for a reason that is not known yet.
// The inliner sets a limit as well (calculated): above about 38% it takes operator* in this block before operator/ in the loop, and retail expands
// the one in the loop only. A higher estimate of the loop's last step would move that limit.
// The loop over the objects has other differences, among them the order of the tests behind isCharacter() and of the top and bottom sides.
// 1: copies of start, of the direction and of the step in eight places; a copy of start gives a frame of 308 too, but 24 bytes more. 2: a function for
// the step that returns bool: early expanded it changes nothing, marked "used" the block has 39%, but the operators are expanded first. 3: "continue",
// for diagnosis: no effect. 4 and 5: the block with operators that are never expanded, for diagnosis. 6: six forms of the test for a vertical direction.
// Round 31, 6 attempts, 91 builds: 2,848 bytes as retail; 148 lines differ without registers and stack slots where 179 did, 341 with them where 422 did.
// Two causes are solved. Retail adds span.y * -100 to "top" in one instruction, and GCC folds the minus into the constant only if the product stands in the
// same expression, so the distance does not use the local "high". And the second cast of the object has a local of its own in a nested test, as the
// first one: that removes the instruction too many and orders the blocks of this test nearly as in retail.
// The largest groups left: the block of "length > 0" (two places, about 45 lines), two of the four blocks that write the hit, which
// have changed places (about 45), and the call of getVehicle(), which retail has further back (about 15).
// Retail also tests the object for null after the test for kind 8; five spellings of the second cast did not give that.
// The block of "length > 0": from the listing of bb-reorder, both sides of the test start new traces, and the longer one seems to be connected at 50%. So it
// probably needs 33% to 40% or more than 50%. -fno-trapping-math, for diagnosis, puts it in line and gives retail's offsets for the first two calls in the loop,
// but it also sends the last branch to the end. So retail does not have that option, and only this test is estimated in another way.
// 1: six spellings of the heights. 2: ten of the tests of the object. 3: options for floating point, for diagnosis. 4: those and the present form with
// eighteen limits. 5: twelve forms of the tests in the block of the vehicle: none is better. 6: a predicate with two returns in seven places: for "length > 0" the
// block moves to +0x6c4 only; for the first test of direction.Z, with the negative case first, the code before +0x1b0 comes closer to
// retail (2,844 bytes, 147 lines, 642 words instead of 686). Not tried there: the two sides exchanged without a predicate.
// Round 32, 11 attempts, about 239 builds: 2,836 bytes against 2,848. Without registers and stack slots 88 lines differ where 148 did, 288 with them where
// 341 did, and 491 words where 686 did. The calls of operator/, operator* and operator+ up to +0x460 have retail's offsets.
// One cause explains two groups. GCC keeps the result of a && or || condition that contains a call, also an inlined one, in a temporary and estimates the
// test of that temporary anew. A condition without calls becomes direct jumps, and the probabilities are multiplied.
// The blocks that write the hit: as one && chain with the two calls of TestPoint(), the block behind it had 660 of 10,000 instead of about 1. As nested
// tests they stand in retail's order (108 lines). The block of "length > 0": its test had 330 in the reordering and the edge behind it 234, below
// the limit of 264 (20% of the entry), so the trace ended there. With the division of the vertical test in toMeters() the block is in line (82 lines).
// This replaces the operator==() of round 30 and corrects the window of round 31: the frequency of the test counts, not its probability.
// The step is copied before its length is taken, and the product with the count stands first in the last sum; both are visible in the order of the code.
// Still open: the call of getVehicle() stands at +0x6b0 and in retail at +0x9d0. It has 484 of 10,000 here and would need about 34 to 142, so the whole path of
// the vehicle is probably rarer in retail. Six attempts (nested tests, twelve forms of the vehicle of its own, ten of the two branches,
// eleven of the test of the object, operands of the heights) do not move it. Also open: the order of the additions and divisions in
// the loop (+0x29c to +0x338), and retail's second null test of the object at +0x594.
// The limit for large units was fitted again: 704, and 709 gives the same code.
// Round 33, 12 attempts, 150 builds: 2,840 bytes against 2,848. Without registers and stack slots 49 lines differ where 88 did, 210 with them where 288 did,
// and 459 words where 491 did.
// The call of getVehicle(): retail has one call behind one test of isCharacter() and no loop around it. With "if (!(isCharacter() && ...)) {...}" instead of
// "continue" the block moves from +0x6b0 to +0x80c (67 lines); retail has +0x9d0. The reordering places a block in a later round when its frequency is
// under 20% of the entry (187 of 936). The block has 321. One condition for the three tests of the kind with a positive body halves the whole path
// (174), and then the block stands at +0x9d8, but these forms change the order of the tests of the kind and the registers (110 lines). So
// retail's path has to be rarer by a factor of 0.58 or less before this call, by a test that is not found yet. The window of round 32 (34 to 142) belonged
// to an older form. Without effect or worse: inline functions for the test of the own vehicle or for the whole condition (88), and a
// bool or a pointer for the accepted object (59 to 102).
// The loop: the end of the ray is computed before the divisions, then both heights are set, then both points (52 lines).
// The last step is direction / length * rest, because retail multiplies by the inverse first (2 lines).
// The assignment of vehicle inside the condition gives retail's code at +0x560 to +0x590 (1 line). The second null test of the object at +0x594 is still
// missing: 22 forms, among them "p && !other", a cast to a derived class, a template, and a separate test of the object.
// Also open: retail has the block of the last IntersectSegmentWithHeightMap() behind the loop over the fixtures. Its shared "return false" has 333 and is
// over the same limit of 187. "if (!...) return false;" in the first of the two returns moves it (47 lines), but retail's first return has the form
// of && and 30 more words differ, so it is not used. Retail also handles X before Y and Z in four places where this draft takes X last; other
// constructors and sums of the vector do not change that.
// Round 34, 9 attempts, 91 builds: 2,848 bytes as retail. Without registers and stack slots 31 lines differ where 49 did, 92 with them where 210 did,
// and 177 of 712 words by tools.trial.
// The two late blocks share nothing but the entry: retail has no return before "if (objects)", and the loop over the objects rejoins before the test for
// a vertical direction. They have two causes.
// The last IntersectSegmentWithHeightMap(): solved. A block that starts with a visible call makes its branch 29%. As operator*() the product in the
// first return left that call visible; written by components it starts new blocks, so the call is hidden. The code behind the test then
// has 50% instead of 71%, and the shared "return false" stands where retail has it (32 lines).
// The second null test of the object at +0x594 was obtained with -fno-delete-null-pointer-checks. Round 35 removed that flag: it contradicts
// LevelObject::Release(), which matches only without it. Conversions of the pointer to integers are folded.
// bottom and top as conditional expressions have retail's registers and comparisons, but the three moves at +0xbc still differ; "from" is taken from start and not from the line.
// Still open: getVehicle() at +0x814 (retail +0x9d0). It has 34% of the entry and has to be under 20%. A loop over the objects that is tested at the end
// lowers it to 20.6%, as calculated, but that is not enough and changes the registers (84 lines). An iterator class and a loop with break change nothing.
// Also open: X is loaded or computed after Y and Z at +0xf8, +0x468, +0x6c8, +0x814 and +0x9ec, and the operands of four additions in the
// loop are exchanged. At least the additions follow from the numbers of the SSA names: by build/shared/nd.py the pair at +0x31c turns
// alone when five or twelve names fewer are taken before it. Sixteen neutral forms of the points did not give that.
// toMeters() in more places makes the inliner expand other calls (126 lines).
// Round 35, 14 attempts (null test 2, getVehicle() 6, order and registers 6), 113 builds (12 of them repeated after a fault in the script): 2,848 bytes without the flag. Without
// registers and stack slots 21 lines differ where 31 did, 48 with them where 92 did, and 144 words by tools.trial where 177 did.
// The null test at +0x594: solved from the source. Retail tests r5, the object itself, loaded by GetFirst() or from the member at +0x14 and already read at
// +0x540. With the description of the type in a base at +0x4c, the cast from that base back to the object carries its own null test, and after the
// offsets are folded it compares the object with 0. The class TypedObject is inferred from this test only. The limit for large units is now 712; 708 to
// 716 give the same code, 704 and 720 do not.
// X before Y and Z: solved in all five places. When GCC leaves SSA form it puts a value with one use into the store that uses it, if both are in one block. This moves X
// to its store, while Y and Z cannot pass that store. A copy of the finished vector starts a new block between the sums and the stores, so operator+,
// operator* and the vector "rest" are copied. These copies are fitted. An empty base class with a constructor has the same effect,
// but it moves the block of getVehicle() (2,844 bytes). "T v[3]" with members that index it changes nothing here.
// Still open: getVehicle() at +0x814 (retail +0x9d0). Its frequency is 456 and the limit is 266, 20% of the entry (1330). Three factors were measured. An inline
// function with an early return for the test of the collision node, in one condition with the vehicle of its own, gives 268 and moves the
// block to +0x878. With the test of "object == this" joined to the tests of the kind it has 228 or 170 and stands at +0x9e0, as in
// retail, but then the code is 2,852 bytes long, the block at +0x7ac is turned around, and in the second form "vehicle = 0" is set in another place
// (39 and 41 lines against 32). These combinations were measured before the copies of the vectors. (kinds & mask) == mask gives 216, but compares twice.
// Also open: the three moves at +0xbc, where six forms of bottom and top are equal or worse; the order of two stores at +0x30c; the operands of
// six sums and products; and the registers from +0x68 to +0xb4.
// Round 36, 12 attempts (getVehicle() 6, order and registers 6), 94 builds: 2,848 bytes. Without registers and stack slots 21 lines differ, 45 with them where 48
// did, and 141 words by tools.trial where 144 did.
// The fitted copies: two where three were. One helper, vector3d::make(), holds the copy for operator+, operator* and the first return; it gives
// X before Y and Z in all five places. Without it in operator* 25 lines differ, without it in operator+ 27. The other copy stands in operator+=: an operand that
// is still in memory when GCC leaves SSA form becomes the second one. Retail has the old position first, so its reads stand in an earlier
// block than the sums. This puts the three sums at +0x2bc to +0x2c8 right. The order in the source and a parameter by value change nothing.
// The same copy in operator*= also puts the products at +0x17c and +0x19c right, but it moves the block behind "length > 0" (2,864 bytes; none of fifteen
// other limits is better). "step *= fraction; direction = step;" gives these products too, but exchanges three pairs of stores (27 lines).
// getVehicle(): the surplus instruction of the form of round 35 at +0x9e0 is the jump back to +0x7b4. The test of the lower bound at +0x7b0 has 230 there, under the limit
// of 266, and is laid out of line. So retail has this block at 266 or more and getVehicle() under 266; only the share of the two
// branches or the path of the vehicle itself can differ, not the loop. With the getter alone both have 268. Tried for the
// share: a bool for "vehicles && vehicle" (71% instead of 60%, wrong direction); a null test of the object in front of getBody() (the branches change
// places, 140 lines); the getter with "used" (still expanded early); the test of the own vehicle as a function with "used" (stays a call at
// 712 and 720, and from 726 other calls are expanded too).
// Still open: getVehicle(), the three moves at +0xbc with the registers from +0x68 to +0xb4 (five forms with both heights in one structure are equal or
// worse), the stores at +0x30c, the products at +0x17c and +0x19c, and the sum at +0x31c.
// Round 37: 2,848 bytes, one of 712 words differs: the operands of the sum of position.X and step.X at +0x31c. 271 builds.
// This replaces the open points that rounds 35 and 36 name above.
// getVehicle(): solved in 4 attempts. Estimates of a test on a returned value are kept when GCC threads the jumps, and a comparison with a constant other than 0
// has 28%, where a bool has 50%. getCollisionType() returns a number for the kind of collision; compared with COLLISION_MESH it lowers the call
// to 150 (limit 266), while the block at +0x7b0 keeps 268. The function is inferred and its form is fitted. The same comparison for the own kind has no
// effect, because its jumps are threaded; the path of the vehicle in a function of its own is expanded early, and with "used" it
// changes the expansion of the whole function. A switch does not fit: retail tests two single bits and a byte.
// Solved in the group of order and registers, each by its cause:
// +0x68 to +0xc4: the heights ask for direction.Z > 0 (le/gt in retail, not ls/hi), and to.y is assigned before to.x.
// +0x17c, +0x19c: step takes the direction first, the product is written to direction and copied back. +0x6ec: operator/ copies the vector before it
// calculates the inverse, because the older SSA name becomes the first operand. operator* and operator/ need no fitted copy now.
// +0x30c: reset() stands at the top of the loop and sets the fraction before the two flags. +0x820: operator+ reads its own vector before the other.
// Still open, 6 attempts: at +0x31c the name that PRE gives to step.X has to be higher than the sum's name (412), while those for Y and Z stay lower.
// By build/shared/nd.py it comes from place 13 of the free names and would have to come from 34, 37 or 42. Named steps in the loop, eighteen
// neutral forms of the vectors, the length taken from direction, repeated reads of span, six forms of the addition and eleven of the
// conditions, alone and combined, leave it or change more.
// Tried again without them, one by one: the copies in operator+, operator+= and make(), the use of make() in the first return, and the
// assignment of to.y before to.x. Without any of these more words differ (3 to 146 in all). Without an explicit instance, or with the
// unit limit at 700, 704 or 708, the size changes; 712, 716 and 720 give the same code. The forms for the type tests were not tried again.
// Round 38, 6 attempts, 133 builds, still the one word at +0x31c. operator* is now written plainly, with the same code.
// 1 and 2: a second function in the file that uses +, +=, -, -=, *, / or getLength() of the vectors, in front of TestRay or behind it. None of the matched
// LevelObject functions uses + or *, so these were test functions. Each makes the unit larger; with the unit limit raised to match (718 to 727 for
// most) the code is the same again, the word included. 40 of the builds were void, because the limit did not reach the compiler.
// 3: five forms of operator*. 4: one read fewer of callback.fraction, *hitFixture or direction.Z. 5: the heights and the parts of position in locals, 14
// combinations. 6: five forms of operator/ and operator*. Measured with the length taken from direction (as in round 37), where the names of both X and Y
// come from places 76 and 77 of the free names. Those are the dead copies of bottom and top, lower than the sums. Names that are freed less often
// in front of them move both places along, and names that are added behind them move neither, so the distance to the next
// fitting pair (4 places on) stays. With two or more of the locals in the loop a second word differs.
// Round 39, 4 attempts, 116 builds, code unchanged, still the one word at +0x31c. The function rests.
// 1: 40 orders of the six statements for the heights and the ends of the segment. Three keep the one word: the order below, the start of the segment before both
// heights, and the start between them. All others differ in 3 to 44 words, and none turns the sum at +0x31c alone.
// 2: the end of the step as a vector. "Vector3 end(position); end += step;", a line3d whose end is moved, and a default vector with three assignments give the
// same code as below; a vector made from three sums differs in 35 words, and operator+ gives 2,872 bytes. 3: position advanced at the bottom of
// the loop (2,868 bytes) or held in a second variable (2,824). 4: the forms of 2 with the forms of operator* and the length, with six orders of the
// assignments and with eight neutral changes elsewhere, 55 builds. With "end += step" and operator* through operator*= the sum at +0x31c is right, as the
// name for step.X comes from place 79, but step.Y gets place 80 and the sum at +0x320 is then wrong. None has both.
// Partial layouts; members named unknown_ and most other member names are inferred.

namespace glitch {
namespace core {

template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    // Name inferred. The copy is fitted; it starts a new block in front of the stores.
    static vector3d make(T x, T y, T z)
    {
        const vector3d result(x, y, z);
        return vector3d(result);
    }
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        // Fitted copy; the own vector is read before the other.
        const vector3d old(*this);
        return make(old.X + other.X, old.Y + other.Y, old.Z + other.Z);
    }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(const T value) const
    {
        return vector3d(X * value, Y * value, Z * value);
    }
    vector3d operator/(const T value) const
    {
        vector3d result(*this);
        const T inverse = T(1) / value;
        return result *= inverse;
    }
    vector3d &operator+=(const vector3d &other)
    {
        // Fitted copy; it puts the reads and the sums into separate blocks.
        const vector3d old(*this);
        X = old.X + other.X;
        Y = old.Y + other.Y;
        Z = old.Z + other.Z;
        return *this;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d &operator*=(const T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    T getLength() const { return __builtin_sqrtf(X * X + Y * Y + Z * Z); }

    T X;
    T Y;
    T Z;
};

template <class T>
class line3d {
public:
    line3d(const vector3d<T> &start, const vector3d<T> &end) : start(start), end(end) {}

    vector3d<T> start;
    vector3d<T> end;
};

}

namespace video {

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r;
            unsigned char g;
            unsigned char b;
            unsigned char a;
        };
        unsigned int color;
    };
};

}
}

// Explicit instances delay the expansion of these operators.
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator/(const float) const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator*(const float) const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator+(const glitch::core::vector3d<float> &) const;

typedef glitch::core::vector3d<float> Vector3;

class b2Fixture;

namespace GS3DStuff {
void draw3DLineBuffered(const Vector3 &start, const Vector3 &end, glitch::video::SColor color);
void drawShape(b2Fixture *fixture, glitch::video::SColor color);
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

struct b2Transform {
    b2Vec2 position;
    float rotation[4];
};

class b2Shape {
public:
    virtual ~b2Shape();
    virtual b2Shape *Clone(void *allocator) const;
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;
};

class b2Body {
public:
    b2Vec2 GetZSpanFromPoint(b2Shape *shape, const b2Vec2 &point) const;
    const b2Transform &GetTransform() const { return transform; }
    b2Fixture *GetFixtureList() const { return fixtures; }

private:
    unsigned char unknown_00[12];
    b2Transform transform;
    unsigned char unknown_24[84];
    b2Fixture *fixtures;
};

// The game adds the height span to the bounds of Box2D.
struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float bottom;
    float top;
};

class b2Fixture {
public:
    const b2AABB &GetAABB() const { return bounds; }
    b2Fixture *GetNext() const { return next; }
    b2Body *GetBody() const { return body; }
    b2Shape *GetShape() const { return shape; }
    bool IsSensor() const { return sensor; }
    bool TestPoint(const b2Vec2 &point) const { return shape->TestPoint(body->GetTransform(), point); }

private:
    b2AABB bounds;
    unsigned char unknown_18[4];
    b2Fixture *next;
    b2Body *body;
    b2Shape *shape;
    unsigned char unknown_28[18];
    bool sensor;
};

class b2RayCastCallback {
public:
    virtual ~b2RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const void *input, int child) = 0; // The input is not needed here.
};

class b2World {
public:
    void RayCast(b2RayCastCallback *callback, const b2Vec2 &from, const b2Vec2 &to, float startHeight,
                 float endHeight) const;
};

class LevelObject;

class RayCastCallback : public b2RayCastCallback {
public:
    RayCastCallback();
    virtual ~RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const void *input, int child);
    // Name inferred; retail has no copy of its own.
    void reset(LevelObject *object, bool vehicles, bool kind)
    {
        ignored = object;
        fixture = 0;
        fraction = 1.0f;
        unknown_14 = vehicles;
        unknown_15 = kind;
    }

    LevelObject *ignored;
    b2Fixture *fixture;
    b2Vec2 normal;
    bool unknown_14;
    bool unknown_15;
    float startHeight;
    float endHeight;
    float fraction;
    int child;
};

class PhysicAttributes {
public:
    bool IntersectSegmentWithHeightMap(const Vector3 &start, const Vector3 &direction, Vector3 *hitPoint,
                                       Vector3 *hitNormal, bool unknown);

    static b2World *s_world;
};

class CollisionMesh {
public:
    bool intersectLine(const glitch::core::line3d<float> &line, float &fraction, Vector3 &point, Vector3 *normal) const;
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int kind) const;
};

struct MetatypeInfo {
    unsigned char unknown_00[24];
    unsigned long long kinds; // Bits for the classes of the object; meaning inferred.
    bool unknown_20;
};

extern bool gDebugTestRay;

class Vehicle;

// Base with the description of the type; the cast back to the object is inferred.
class TypedObject {
public:
    bool isCharacter() const { return (metatypeInfo->kinds & 2) != 0; }
    bool isVehicle() const { return metatypeInfo->unknown_20; }
    bool isKind8() const { return (metatypeInfo->kinds & 8) != 0; }
    LevelObject *asKind8();
    bool castToVehicle(LevelObject *&vehicle);

protected:
    MetatypeInfo *metatypeInfo;
};

class LevelObjectBase {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual b2Body *getBody() const;
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual Vehicle *getVehicle() const; // Declared by Character.

    LevelObject *GetNext() const { return next; }

protected:
    void *unknown_04;
    int flags;
    GameObjectManager *manager;
    int unknown_10;
    LevelObject *next;
    unsigned char unknown_18[20];
    PhysicAttributes *physics;
    unsigned char unknown_30[28];
};

class LevelObject : public LevelObjectBase, public TypedObject {
public:
    bool TestRay(const Vector3 &start, Vector3 direction, bool vehicles, bool unknown, bool kind, bool objects,
                 Vector3 *hitPoint, Vector3 *hitNormal, b2Fixture **hitFixture, int *hitChild);
    // Inferred. The test of the collision node is real, but the enum is a disguised branch hint: compared with a constant other than 0, the
    // result gives the call of getVehicle() its low estimate. It is the one branch hint of this function.
    enum CollisionType { COLLISION_NONE, COLLISION_MESH };
    CollisionType getCollisionType() const
    {
        return collisionNode ? COLLISION_MESH : COLLISION_NONE;
    }

    unsigned char unknown_50[76];
    void *collisionNode;
    CollisionMesh mesh;
};

inline LevelObject *TypedObject::asKind8()
{
    return isKind8() ? static_cast<LevelObject *>(this) : 0;
}

inline bool TypedObject::castToVehicle(LevelObject *&vehicle)
{
    if (!isVehicle())
        return false;
    vehicle = static_cast<LevelObject *>(this);
    return true;
}

// Box2D works in meters, the game in centimeters. Name inferred; the inlined call keeps the estimates of the vertical test.
inline float toMeters(float value)
{
    return value / 100.0f;
}

// Tests a ray against vehicles and fixtures of the listed objects, the physics world and the ground.
bool LevelObject::TestRay(const Vector3 &start, Vector3 direction, bool vehicles, bool unknown, bool kind,
                          bool objects, Vector3 *hitPoint, Vector3 *hitNormal, b2Fixture **hitFixture, int *hitChild)
{
    if (gDebugTestRay)
        GS3DStuff::draw3DLineBuffered(start, start + direction, glitch::video::SColor(255, 0, 0, 255));

    glitch::core::line3d<float> line(start, start + direction);
    const b2Vec2 from(start.X / 100.0f, start.Y / 100.0f);
    b2Vec2 to;
    to.y = line.end.Y / 100.0f;
    to.x = line.end.X / 100.0f;
    const float bottom = direction.Z > 0.0f ? start.Z : line.end.Z;
    const float top = direction.Z > 0.0f ? line.end.Z : start.Z;
    float fraction = 1.0f;
    if (objects) {
        for (LevelObject *object = manager->GetFirst(0); object; object = object->GetNext()) {
            LevelObject *vehicle = 0;
            if (!object->isCharacter() && !object->castToVehicle(vehicle)) {
                LevelObject *other = object->asKind8();
                if (!other)
                    continue;
            }
            if (object == this)
                continue;
            if (vehicles && vehicle) {
                if (vehicle->getCollisionType() == COLLISION_MESH && !(isCharacter() && vehicle == reinterpret_cast<LevelObject *>(getVehicle()))) {
                    Vector3 point;
                    Vector3 normal;
                    float distance = 1.0f;
                    if (vehicle->mesh.intersectLine(line, distance, point, &normal) && distance < fraction) {
                        fraction = distance;
                        if (hitPoint)
                            *hitPoint = point;
                        if (hitNormal)
                            *hitNormal = normal;
                        if (hitFixture)
                            *hitFixture = vehicle->getBody()->GetFixtureList();
                    }
                }
            } else if (object->getBody()) {
                for (b2Fixture *fixture = object->getBody()->GetFixtureList(); fixture; fixture = fixture->GetNext()) {
                    if (fixture->IsSensor())
                        continue;
                    const b2AABB &bounds = fixture->GetAABB();
                    if (bounds.lowerBound.x < from.x && bounds.upperBound.x > from.x && bounds.lowerBound.y < from.y
                        && bounds.upperBound.y > from.y && bottom > bounds.bottom * 100.0f && top < bounds.top * 100.0f
                        && bounds.lowerBound.x < to.x && bounds.upperBound.x > to.x && bounds.lowerBound.y < to.y
                        && bounds.upperBound.y > to.y) {
                        if (fixture->TestPoint(from)) {
                            if (fixture->TestPoint(to)) {
                                const b2Vec2 span = fixture->GetBody()->GetZSpanFromPoint(fixture->GetShape(), from);
                                const float low = span.x * 100.0f;
                                const float high = span.y * 100.0f;
                                if (top > low && bottom < high) {
                                    if (direction.Z > 0.0f) {
                                        if (bottom < low) {
                                            const float distance = (low - bottom) / direction.Z;
                                            if (distance < fraction) {
                                                fraction = distance;
                                                if (hitPoint)
                                                    *hitPoint = Vector3(start.X, start.Y, low);
                                                if (hitNormal)
                                                    *hitNormal = Vector3(0.0f, 0.0f, -1.0f);
                                                if (hitFixture)
                                                    *hitFixture = fixture;
                                            }
                                        } else if (fraction > 0.0f) {
                                            fraction = 0.0f;
                                            if (hitPoint)
                                                *hitPoint = Vector3(start.X, start.Y, bottom);
                                            if (hitNormal)
                                                *hitNormal = Vector3(0.0f, 0.0f, 1.0f);
                                            if (hitFixture)
                                                *hitFixture = fixture;
                                        }
                                    } else if (top > high) {
                                        const float distance = (top - span.y * 100.0f) / direction.Z;
                                        if (distance < fraction) {
                                            fraction = distance;
                                            if (hitPoint)
                                                *hitPoint = Vector3(start.X, start.Y, high);
                                            if (hitNormal)
                                                *hitNormal = Vector3(0.0f, 0.0f, 1.0f);
                                            if (hitFixture)
                                                *hitFixture = fixture;
                                        }
                                    } else if (fraction > 0.0f) {
                                        fraction = 0.0f;
                                        if (hitPoint)
                                            *hitPoint = Vector3(start.X, start.Y, top);
                                        if (hitNormal)
                                            *hitNormal = Vector3(0.0f, 0.0f, 1.0f);
                                        if (hitFixture)
                                            *hitFixture = fixture;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    if ((toMeters(direction.X) == 0.0f && toMeters(direction.Y) == 0.0f) || !objects)
        return physics->IntersectSegmentWithHeightMap(start, Vector3::make(direction.X * fraction, direction.Y * fraction, direction.Z * fraction), hitPoint, hitNormal, true)
               && fraction == 1.0f;
    Vector3 step(direction);
    direction = Vector3(step.X * fraction, step.Y * fraction, step.Z * fraction);
    step = direction;
    const float length = step.getLength();
    if (length > 0.0f)
        step = direction / length * 2000.0f;
    Vector3 position(start);
    position -= step;
    float travelled = 0.0f;
    int count = 0;
    RayCastCallback callback;
    callback.reset(this, vehicles, kind);
    b2World *const world = PhysicAttributes::s_world;
    b2Vec2 segmentStart;
    b2Vec2 segmentEnd;
    while (travelled < length - 1.0f) {
        travelled += 2000.0f;
        ++count;
        position += step;
        if (travelled >= length - 1.0f)
            step = direction / length * (length - (travelled - 2000.0f));
        callback.reset(this, vehicles, kind);
        callback.startHeight = position.Z / 100.0f;
        callback.endHeight = (position.Z + step.Z) / 100.0f;
        segmentStart.x = position.X / 100.0f;
        segmentStart.y = position.Y / 100.0f;
        segmentEnd.x = (position.X + step.X) / 100.0f;
        segmentEnd.y = (position.Y + step.Y) / 100.0f;
        world->RayCast(&callback, segmentStart, segmentEnd, callback.startHeight,
                                           callback.endHeight);
        if (callback.fraction < 1.0f && callback.fraction >= 0.0f) {
            if (hitPoint)
                *hitPoint = position + step * callback.fraction;
            if (hitNormal)
                *hitNormal = Vector3(callback.normal.x, callback.normal.y, 0.0f);
            if (hitFixture)
                *hitFixture = callback.fixture;
            if (hitChild)
                *hitChild = callback.child;
            break;
        }
    }
    if (gDebugTestRay && hitFixture && *hitFixture)
        GS3DStuff::drawShape(*hitFixture, glitch::video::SColor(255, 0, 0, 255));
    if (callback.fraction < 1.0f)
        return physics->IntersectSegmentWithHeightMap(
                   start, direction / length * 2000.0f * float(count - 1) + step * callback.fraction, hitPoint,
                   hitNormal, unknown)
               && callback.fraction == 1.0f;
    return physics->IntersectSegmentWithHeightMap(start, direction, hitPoint, hitNormal, unknown)
           && fraction == 1.0f;
}
