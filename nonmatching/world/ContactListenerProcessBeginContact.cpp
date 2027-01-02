// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ProcessBeginContact: 3336 bytes, 36 of 834 words differ, first at +0x194. Two comparisons are left that the compiler removes (counted in the source):
// the null test in asProjectile() and the body type of the bouncing projectile. A text that matches, but needs six of them, is kept in
// build/workers/w14/PBC_match_six.cpp; rounds 30 to 32 below speak of it.
// Open: +0x194 has ip for r0 (1 word), and the block of the train test (+0x5e8) stands in front of the explosion (+0x5d4). In round 30 the fitted tests
// of that text were tried without, one by one: 182, 1 and 158 words for the helpers, 3332 bytes for the body type, 11 words for the achievement.
// Round 33 of w14, six attempts (115 builds), 87 to 36 words, all with plain code:
//   1. The body type is needed here too (10 forms without it, 3332 bytes): WakeUp() needs about 33 to stand between blocks of 38 and 29, and gets 54.
//   2. The train test written in the condition, not as a flag (31 forms of the train and the vehicle test): the human test in
//      it then starts an additional trace, which puts the impact sound and the destructible, and the last two blocks, into the order of retail. 50 words.
//   3. Cover and achievement tests (11 forms). objectFlags and isHuman() nested again: threshold in s12 and r2/r3 in the cover part are right.
//   4. The owner test with three returns, and otherObject && isVehicle() joined in the vehicle part (16 forms): the achievement block is at 0 by
//      plain code, and the object has 4355 against 4264 for the GOT. With the older owner test 41 words.
//   5. !isExplosive() with strikeObject() first (1 form): the two blocks have 338 each, and the order of the edges decides. 36 words.
//   6. Back to the flag for the train test (6 forms): its block gets 195 and is right, but the pairs of 2 are wrong again, 159 words. Nesting
//      in the sensor arm (29 forms) changes nothing, and in the two cover tests (11 forms) gives 167 words or more.
//   What is missing: the block of the train test has 782 and starts in round 3 (limit 500); it must come behind explode(), 338, and keep the additional
//   trace. With the flag, the replay says that one more start block of 30 to 261 in the trace of the sensor arm is enough.
//   Correction to round 32: the two arms do not differ by parity. With A for half of the frequency in front of them they differ if 0.85 * A
//   is less than 0.5 below an odd number.
// Round 32 of w14, six attempts (156 builds) on the text with two removed comparisons (asProjectile() and the body type, counted in the source).
// No match. The matching text with six is build/workers/w14/PBC_match_six.cpp. The best text with two is
// build/workers/w14/PBC_base_two.cpp: 87 words, first at +0x14.
//   1. Early returns in isVehicle(), isHuman() and asProjectile() (30 forms): 3332 or 3340 bytes, or the 172 words of round 31. In the sensor arm
//      they turn the edges, but the blocks behind it change too.
//   2. The solid arm's condition as one helper (32 forms): expanded before the estimates, so no change; with an early return 541 words.
//   3. Forms of the rotor test, the owner test and the projectile test (29 forms). With owner && (a || b) in one condition all late blocks are in the
//      order of retail, and 87 words are left: object and GOT are exchanged (r5, r4), and +0x194 has ip for r0.
//   4. Other joins of the owner test with the sensor test (26 forms): 87 words at best, two forms with the same estimates as 3.
//   5. The owner test as an inline helper (12 forms): the same totals as the written tests, 2157 or 2210, or 2510 with the sensor test joined.
//   6. The later tests of the object nested in one another (27 forms): the object's sum falls (4162 to 4178) and the achievement block is 1.
//   Why 3 works: the block that tests fixture->IsSensor() has frequency 2157 there. In the dumps the two arms differ by 1 behind an odd number (459 and
//   458, 486 and 485) and are equal behind an even one (2210: 470 and 470; 2282: 485 and 485; 2172: 462 and 462).
//   What is needed: the object's sum above the 4263 of the GOT (2157 gives 4208, 2210 gives 4267) together with an odd number, so probably an odd
//   number from about 2209 on. At 2282 and 2285 the achievement block is 1, which is too much. No form tried gives a number between 2210 and 2282.
//   The body type was not tested again on this text. By the replay nearly any additional start block that an early trace finds turns the late pairs as well.
// Round 31 of w14, six attempts (96 builds) to get from six removed comparisons to two. None matches, so the code is unchanged.
//   1. The outer test removed and the one in the helper kept, each alone on this text (10 builds): isVehicle(object) as the only test of the sensor
//      arm 183 words; isVehicle() and isHuman() of the other object behind IsSensor() alone 1 word (+0x194, ip for r0) or 73; the projectile
//      without the outer test 3340 bytes, as a plain test 3316; isVehicle(otherObject) alone at the achievement 11.
//   2. The rotor test as a flag with two tests, one joined owner test, and no outer test in the two arms (16 forms). Object r4, GOT r5,
//      segment r9 and destructible r8 are then right without isVehicle(object) inside a test of the object. 158 words at best with the
//      fitted achievement test, 48 with another sensor test; 166 with the plain achievement test.
//   3. The helpers at each of the 11 other tests of that text, one at a time: none changes the 166 words for the better.
//   4. Joined conditions in the cover and segment tests (9 forms): objectFlags and isHuman() in one condition put the achievement block at 0 without
//      its fitted test, 171 words, first at +0x560. Three removed comparisons are left: asProjectile(), the body type, isVehicle(otherObject).
//   5. asProjectile() without its null test (2 builds): 300 words on this text, 313 on that of attempt 4.
//   6. Forms of the two arms on the text of attempt 4 (48 forms). With otherObject->isVehicle() in the sensor arm only asProjectile() and the
//      body type are left, counted in the source and not in a dump: 172 words, +0x194 and the order from +0x560 on. That is the smallest set.
//   What is missing there is the tie of round 30: the human test of the solid arm and the sensor arm both have 470. In the replay of the heap the order
//      is right with the solid arm at 461 or 469, or with the sensor arm at 471 or 479. No form without a removed comparison was found for it.
// Round 30 of w14 (12 to 0 words):
//   - The scratch register at +0x194 is given in turn, in the order of the blocks at reload. Jump threading puts copies of join blocks at the end of
//      the function, and a copy merges with the block behind it. With isVehicle(otherObject) in front of the human test that test moves there,
//      behind a VFP reload, and gets r0 (3 attempts: the arm as the last section, as a helper, 12 forms of the test).
//   - The order of the impact sound and the destructible, and that of the last two blocks, both hang on one earlier tie: the human test of the solid arm and
//      the sensor arm both had 426. With the former at 362 both pairs are right, and the fitted test of the body in the threshold test
//      is not needed any more. The flag isHit and the achievement test are (4 attempts; the last one 24 forms).
// Round 29 of w14 (95 to 12 words; its guess of a test at AcquireDestructible() is replaced by round 30; the other rounds named here are those of w15 and earlier workers).
//   Solved, with the sums and the heap that are described below:
//   - Object in r4, GOT in r5: three separate returns in the owner test, and isVehicle(object), a helper that tests the pointer itself,
//      inside a test of the object in the sensor arm. That keeps the block behind it at 426, below 500 (attempts: 3, 20 forms).
//   - Segment in r9, destructible in r8: the destructible is set to 0 first and acquired in the threshold test (attempts: 3, 29 forms).
//   - Impact sound in front of the destructible, and the achievement block at 0: both follow when the path to AcquireDestructible() is
//      15% rarer, as a pointer test makes it (attempts: 5). Forms of the two arms (30), of the returns in the sensor arm (10) and of the test
//      for two humans (12) do not give it, or move the block at +0x98c.
// Round 33 (w15), six attempts for the order and four for the registers, code unchanged. The heap was replayed for each step; freq is the block frequency.
//   What retail must have, if its text is close to this one: the object needs 32 more (sum 4,232 against 4,263 for the GOT) without another
//      order. The replay allows this if the block that tests hasStruck (1,794) is 5 to 10% more frequent while the two blocks that test the
//      vehicle in the two sensor arms (486) stay below 500 and the third test of the metatype (503) stays at 500 or more. So all
//      blocks behind the projectile may rise by less than 2.9%.
//   Three separate returns in the owner test give hasStruck 1,944 and the object 4,306, and impact sound and destructible stay in order, but the two
//      blocks get 501 and 502, 0.3% too much. Then 188 words differ, 70 lines without register names. 51 forms of the owner and sensor tests give
//      1,794, 1,944 or values far away, nothing between. 11 forms of the rotor test on top of it: the same, or 485 with the impact sound behind the destructible.
//   The rotor flag of round 32 has the metatype test at 487, below 500. That is the reason for its other order. With the three returns
//      it has 503 again, but the destructible still stands in front.
//   Bouncing projectile, 8 forms: if and else in both orders, with returns or a flag, all give 28%. A switch gives 50% and the object 4,325, but
//      the WakeUp() block then has 65 and needs 32 to 40; without the fitted test of the body type the size is 3,332.
//   On the rotor flag with the bool for the destructible: 14 forms of both players' arms do not change the estimate of the second arm (32). 13 forms of the
//      test in front of the impact sound: a conversion to a vehicle gives 50% and puts the block in line, the others stay at 29%.
// Round 32 (w15). The allocator does not compare the costs (51,110 and so on, in round 31). For values that are live at the same time it
// takes the sum of the block frequencies over all references, each divided by ten and cut off, but at least 1. The larger sum is
// coloured first and gets the lower register; in a tie the order of the numbers decides.
//   Object in r4, GOT in r5, four attempts: the sums are 4,232 and 4,263 here, so the object needs 32 more. Every build that was
//      computed agrees with this rule. With the rotor test from before round 31 (a flag and two tests) the sums are 4,267 and 4,262: r4, r5 and the
//      three loads of the bouncing projectile are then as in retail, but the impact sound and the destructible change places (both
//      have 16, a tie). One return for all three sensor tests raises the cost of the object only to 51,200 and makes the same exchange. 7 forms of the head of the sensor arm and
//      12 of the test for two humans do not help.
//   Shape and body of the cover test, and threshold and mass: solved. The sum of the body is larger only if the cover test is rare
//      (below 20). Two nested tests for the flag and the human do that (17 forms); they also move the threshold behind the mass.
//      A conversion to a polygon pointer moved other blocks.
//   Segment in r9 and destructible in r8: the block of the destructible needs 20 to 28. It has 15 with AcquireDestructible() inside the
//      threshold test, 52 outside, and 30 if a bool keeps the result; that gives both registers, but the achievement block still gets 1
//      (8 * 6.7%) and needs 0. So a frequency that is 5 to 10% lower at this place would solve it. 7 forms.
//   Impact sound in front of the destructible, on the text with r4 and r5 right, two attempts (17 forms of the nesting of the test for two
//      humans): a nested test for the second human solves it, but the arm of the second player (32) then falls behind the lock.
//   r0 or ip at +0x194 is a scratch register that the reload pass picks in turn. It followed none of these changes.
// Round 31 (w15). The matching PersistContact() was the model. The estimates of all blocks behind the train section had to
// fall by the same factor, so setCollisionParams() without a second object (+0x98c) and the release of the lock both fit.
//   Order of the blocks. The second vehicle is tested with isVehicle() again, the rotor test has the form of PersistContact(), and
//      the train test is a flag that is joined with the test for a human. With these three +0x98c is in place (estimate about 43,
//      lock release 39), and so is the block of collisionWithVehicle below the sensor block. The normal keeps fp. AcquireDestructible()
//      inside the threshold test gives the achievement block 0, and "info is valid" is then in place as well.
//      Searches: 15 forms of the train test, 6 of the projectile test, 14 of collisionWithVehicle, 10 of the impact sound.
//   Bouncing projectile, 12 forms: a vector that is scaled in two steps gives retail's operands of both fnmacs.
//   Object in r4 and GOT in r5, six attempts (6 forms of the rotor test, 9 and then 11 of the owner test, 11 of the sensor test, 10 of the horn,
//      30 of the obstacle). GCC weighs the object with 51,110 here. It took r4 in builds with 51,370 and more, and not with 51,350.
//      Nested tests for a human (+430) and for the horn (+220) are kept for that reason. Three separate returns in the owner test give
//      the object r4, but lift the blocks behind the sensor test over 500; the rotor call is then placed too early.
//   Segment in r9 and destructible in r8, two attempts (13 forms): they are exchanged because the segment weighs 230 and the
//      destructible 170. With AcquireDestructible() outside the threshold test the destructible weighs 730 and the registers are right
//      (97 words), but the achievement block has 1 instead of 0 and stands before "info is valid". Nine forms of the
//      achievement test did not lower it.
//   Shape and body of the cover test (r2 and r3), 8 forms compiled, and threshold and mass (s12 and s13), 13 forms: no effect on the registers.
//   Impact sound: if the train test makes a character pointer, the ejected test is split into two blocks (3340 bytes); a nested test
//      of the vehicle repairs that. It is not needed in the text below.
//   The axis and the test of the body type, both fitted, and the null test in asProjectile() are still needed (tried again in round 29 of w14).
// Sections, with the percentage of retail's instructions that agreed without register numbers before round 23:
//   +0x000 objects of both fixtures, rotor test     96   +0x5b4 explosion, collisionWithTrainCar      100
//   +0x064 collisionWithVehicle                     97   +0x648 second setCollisionParams             100
//   +0x0fc rotor call                              100   +0x6cc bouncing projectile                    92
//   +0x140 sensor of a vehicle                      97   +0x798 cover test of an object               100
//   +0x2a4 projectile                              100   +0x85c onBumped                              100
//   +0x380 metatypes of the train cars              94   +0x98c segment of a cover                     95
//   +0x3cc first setCollisionParams                 95   +0xa4c impact sound                          100
//   +0x478 two humans, test                        100   +0xb88 destructible                           97
//   +0x4c0 segment, destructible threshold         100   +0xc98 blocks at the end                      71
// Round 23, six attempts. Before it GCC kept the address of setCollisionParams() in fp and read the normal from
// the stack. The allocator gives the register to the value with the higher cost per conflict, and the cost follows
// the estimates.
//   1. 48 forms of the vectors of the first setCollisionParams section: no effect.
//   2. 47 forms of its condition and arguments: no effect or worse.
//   3. 48 forms with another value set up first: the same code, but an axis that is constructed first and filled
//      in afterwards moves the reads of the normal into a block with a higher estimate (cost 1630 instead of
//      1010).
//   4. 48 forms of the second setCollisionParams section on top of that: a nested test that converts the second
//      object to a vehicle raises the cost further. The normal is then in fp, and the prologue has retail's frame.
//   5. 30 forms (9 did not compile) of the test of two players and of the order of the arms in the sensor section:
//      the arm for a character first gives retail's conditional store and retail's size.
//   6. 48 forms of the projectile section: no gain.
// Round 24. The attempts are counted for each difference; a search has at most 50 forms.
//   WakeUp() out of line, 3 attempts: helpers, forms of the velocity, and a second test behind the bounce. GCC lowers
//      the other edge of a branch whose block goes straight to the return, so the call had 39% instead of 29%.
//   Object in r4 and GOT in r5, 5 attempts: the heavier value is coloured first. With the rotor test kept in a flag
//      that is tested again, the rotor call has a higher estimate, and with nested tests of the owner the object
//      weighs 51,550 against 51,360 for the fixture.
//   Registers of the bounce, 2 attempts: the order of the factors has no effect. An early return for a static body
//      gives that test 39%, and the whole section is then as in retail. SetLinearVelocity() makes the same test
//      again and GCC removes it, so this return is a fitted form.
//   Destructible, 2 attempts: the velocity copied as a whole gives retail's loads and registers.
//   Second is<Player>() call, 7 attempts, one more than the limit; the text has nothing from the last five. With
//      isHuman() instead of the conversion for the first human the call and the constants are in place.
// Round 25. The heap of the block reordering was replayed from the dump, which gives the window of each block.
//   setCollisionParams() without a second object (+0x98c), 6 attempts: one "if (object)" around the section, one and then
//      21 nestings of the cover test, 48 orders and conversions in the cover test, 38 ways to split the condition of the
//      section, 48 places for the type and the vehicle of the second object. Its estimate is 62 here and must be 47 to 54
//      while the release of the lock stays at 41 to 48. The forms give 53 with 50, 53 with 54, 47 with 52, 40 with 55
//      or 31 with 59. None is better than this text.
//   "info is valid" (+0xce8), 1 attempt: 24 forms of the condition of collisionWithVehicle. Plain tests give the same code
//      as the conversions that stood there, so the plain tests are used now.
// Left: these two blocks. With AcquireDestructible() inside the threshold test and the first block in its window, the replay
//   gives retail's whole order if the block that tests the second object of collisionWithVehicle (470) is a little rarer than
//   the block of the sensor section (also 470). r8 and r9 of the destructible and the segment are then still exchanged.
// Seen in the last five: with AcquireDestructible() and its test inside the threshold test the achievement block falls
//   to 0 and "info is valid" is in place, but r8 and r9 of the destructible and the segment are exchanged (121 words).
//   isVehicle() for the second vehicle puts the first block in place, but the normal loses fp (1,610 against 1,770).
//   One "if (object)" around the vehicle section and the two humans gives that block 53, but the release of the lock 54.
// The notes below, up to round 17, describe the older text.
// Retail keeps the normal in a register and spills the vehicle flag of the first object, GCC here does the opposite.
// Retail also computes "info is valid" as a value (subs, movne) after the test of two humans, also when there is no object.
// Tried: joined and nested conditions for each section (joined conditions for the sensor and for collisionWithVehicle
// bring the most sections in line), both orders of the sensor sections, inline type tests, early returns at the segment
// test, a named flag for the contact information at three places, both orders of the tests of info and object, and
// -fno-early-inlining, which moves the calls of WakeUp and of the suspended sound out of line but breaks other sections.
// Round 8, one search of 30 forms: the sensor and the collisionWithVehicle sections as two branches of one test in both
// orders, the second object set by an if, and five places for the test of the contact information. None had retail's size.
// Round 9, five searches (172 forms) of named conditions. The numbers are differing instructions, with registers counted.
// - One joined condition for the first setCollisionParams, kept as "isHit", lowers them from 822 to 449.
// - "isObstacle" for the test of the sensor section lowers them to 412, but the size falls from 3332 to 3328. Kept here.
// - One vehicle flag for the sensor, collisionWithVehicle and setCollisionParams sections gives retail's size of 3336,
//   but 727 instructions differ.
// - A named test for two humans gives the closest order of the blocks (339 against 479 here when registers are ignored),
//   but 657 instructions differ. Names for the cover, segment and driver tests changed nothing.
// Round 12. The counts below are unmatched instructions of both sides together, with registers / without registers;
// round 11's text had 528 / 308, this text has 518 / 298. The size stays 3328, and 33 of 38 landmarks (calls and
// typical constants) stand in retail's order.
// - Sensor and collisionWithVehicle sections, 6 attempts (flags, nesting, if/else in both orders, operand orders, forms of
//   the train test; 24 to 48 forms each). Found: retail keeps the vehicle byte of the first object in a stack slot over
//   the train test, and GCC only does that (by partial redundancy elimination) when the sensor test and the object test
//   are both threaded before that pass. "if (!sensor) {...} else {...}" gives this, retail's size of 3336 and retail's
//   second test of "info is valid", but moves collisionWithVehicle out of line (743 / 545). With two separate tests, as
//   here, the blocks stand in retail's order, but the first dominator pass threads only the sensor test.
// - Destructible, 1 attempt: the velocity assigned by members, after the offset, gives retail's loads. Kept.
// - Bouncing projectile, 1 attempt: named steps with the vector as the first factor. Kept (4 instructions better).
// - Impact sound, 2 attempts: the StartingSound guard of the matching weapon files is kept, without effect on the order.
// - Threshold, 1 attempt: a switch over the segment type and three forms of the driver test, no gain.
// - Cover test, 1 attempt: 12 forms of the tests of info, object and segment, no gain.
// Round 13, two attempts, the text is unchanged.
//   1. 18 forms of the if/else on the sensor flag with named bools, predicates, kept predicates and a helper with early
//      returns: 3308 to 3340 bytes, at most 28 of 38 landmarks in order.
//   2. 30 forms of the rotor test in both versions, none better. In the if/else form collisionWithVehicle has a frequency of
//      369 and needs 500 to stand in line. Nested rotor tests give 554 and bring it in line (3332 bytes, 29 of 38), but the
//      blocks for the train and for the parameters then still stand before the projectile.
// Round 14, four attempts (46, 42, 32 and 36 forms of the sensor and train sections), the text is unchanged.
//   In the if/else form with the nested rotor test the train block has a frequency of 2,988. It is then placed in the same
//   round of the block reordering as the projectile (2,047) and before it. Behind it the block needs less than 2,000, which
//   is 20 percent of the entry frequency. The reaction to a train car as a static function that is called once, with the
//   sections from the sensor to the two humans inside one "if (object)", gives retail's size of 3336, 30 of 38 landmarks
//   and the parameters behind the projectile, but the train block has 2,540 and stays in front (1077 / 625).
// Round 17, one search of 32 forms, none better than 518 / 298: the rotor test as isRotor() or in place, four structures of
//   the sensor and collisionWithVehicle sections, the sections up to the cover test inside one "if (object)" or not, and the
//   train test as an inline predicate. Only "if (!sensor) {...} else {...}" has retail's size (737 / 535).
// Round 19, 19 searches of at most 50 forms that vary several sections at once. What brought the blocks in order:
//   - Segment: two separate tests of the type instead of "else if", and "if (info)" around the test of the segment.
//   - Impact sound: "if (!isSuspended())" in the inline function play().
//   - Objects: each object is read directly after its information, not both informations first.
//   - Sensor: if/else on the sensor flag, as round 12 found, and early returns for everything that is no obstacle.
//   - The kind of an object is tested by an inline conversion that returns a pointer or 0, for the vehicle and the character
//     of collisionWithVehicle, the projectile and the first of the two humans. GCC estimates the null test at 85% before the
//     two tests are threaded; this lowers the sections from the train on below the projectile. In the other places the
//     conversion moves blocks away from retail's order. The projectile needs the null test both in the conversion and in
//     front of it.
//   - The named conditions of round 9 are not needed any more; plain conditions give the same code.
//   Without effect or worse: hints at ten places, a switch over the segment type or the train cars, other orders of the tests
//   of owner and sensor, a name for "info is valid" at four places, other forms of the calculation in the bouncing and the
//   collision sections, and the rotor test in place. No form changed the registers named above.

// ContactListener::ProcessBeginContact: the reaction of the owner of the first fixture to a new contact.

#include "../../src/game/world/ContactListener.h"

extern "C" float fabsf(float value);

namespace vox {
enum EmitterExternState { EMITTER_STATE_0 };

class Handle {
public:
    Handle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public Handle {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    static bool isSuspended();
    vox::EmitterHandle playEx(const char *label, const Vector3 *position, bool loop, float gain, float fadeIn, bool unknown,
                              float pitch, void (*callback)(vox::EmitterHandle &, void *, vox::EmitterExternState));
    vox::EmitterHandle play(const char *label, const Vector3 &position)
    {
        if (!isSuspended()) {
            StartingSound starting(this);
            return playEx(label, &position, false, 1.0f, 0.0f, true, 1.0f, 0);
        }
        return vox::EmitterHandle();
    }

private:
    // Sets a flag of the manager while a sound starts.
    class StartingSound {
    public:
        explicit StartingSound(SoundManager *manager) : manager(manager) { manager->unknown_13c = true; }
        ~StartingSound() { manager->unknown_13c = false; }

    private:
        SoundManager *manager;
    };

    unsigned char unknown_00[316];
    bool unknown_13c;
};

class SegmentHandle {
    void *mesh;
    unsigned int segment;
};

class AutoLockSegment {
public:
    AutoLockSegment(SegmentHandle &handle);
    ~AutoLockSegment();

private:
    void *mesh;
};

// Part of a streamed mesh that takes part in collisions; the names of the types are inferred.
struct DestructibleSegment {
    enum Type { DESTRUCTIBLE = 2, COVER = 3 };

    short type;
    unsigned char unknown_02[14];
    SegmentHandle handle;
};

class DestructibleInfo {
public:
    bool Hit();
    void Deinit();

    b2Fixture *staticShape;
    b2Fixture *shape;
    b2Vec2 velocity;
    Vector3 push;
    DestructibleSegment *segment;
    unsigned char unknown_20[0x168 - 0x20];
    int count;
};

DestructibleInfo *AcquireDestructible();

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordDestroyedDestructible(const DestructibleInfo &info);
};

class Projectile : public LevelObject {
public:
    bool isExplosive() const;
    void explode(bool, bool);
    void strikeObject(LevelObject *object);

    unsigned char unknown_054[0x74 - 0x54];
    Character *owner;
    unsigned char unknown_078[0x84 - 0x78];
    int speed;
    unsigned char unknown_088[0xa0 - 0x88];
    bool hasStruck;
};

enum ObjectKind { KIND_PROJECTILE = 20 }; // Name inferred.
enum Metatype {                           // Names inferred.
    METATYPE_TRAIN_CAR_1 = 77,
    METATYPE_TRAIN_CAR_2 = 214,
    METATYPE_TRAIN_CAR_3 = 236,
    METATYPE_BOUNCING_PROJECTILE = 267,
    METATYPE_TRAIN_CAR_4 = 344,
    METATYPE_TRAIN_CAR_5 = 505
};

// The object as a projectile, or 0 if it is of a different kind. The name is inferred. GCC treats a test of a pointer
// as more likely true than a test of a flag, and only that gives retail's order of the blocks.
// Fitted: in ProcessBeginContact() the pointer is known already, so the compiler removes the null test.
static inline Projectile *asProjectile(LevelObject *object)
{
    return object && object->type->type == KIND_PROJECTILE ? static_cast<Projectile *>(object) : 0;
}

// The name is inferred.
static inline bool isVehicle(const LevelObject *object)
{
    return object && object->isVehicle();
}

bool ContactListener::ProcessBeginContact(b2Fixture *fixture, b2Fixture *other, b2Vec2 &point, b2Vec2 &normal, b2Vec2 &velocity)
{
    Box2DUserInfo *info = fixture->GetBody()->GetUserData();
    LevelObject *object = info ? info->object : 0;
    Box2DUserInfo *otherInfo = other->GetBody()->GetUserData();
    LevelObject *otherObject = otherInfo ? otherInfo->object : 0;

    const bool isRotorHit = isRotor(fixture, object);
    if (isRotorHit && !other->IsSensor()) {
        static_cast<Helicopter *>(object)->handleRotorCollision(otherObject, point, other->GetShape());
        return true;
    }
    if (isRotorHit)
        return true;

    if (object) {
        Projectile *projectile = asProjectile(object);
        if (projectile) {
            Character *owner = projectile->owner;
            if (otherObject) {
                if (owner) {
                    if (otherObject == owner)
                        return true;
                    if (otherObject == owner->getVehicle())
                        return true;
                }
                if (other->IsSensor())
                    return true;
            }
            if (!projectile->hasStruck) {
                if (projectile->metatype == METATYPE_BOUNCING_PROJECTILE) {
                    const b2Vec2 before = projectile->getBody()->GetLinearVelocity();
                    const float restitution = projectile->getBody()->GetFixtureList()->GetRestitution();
                    const float speed = powf(before.x * before.x + before.y * before.y, 0.5f);
                    const float projectileSpeed = projectile->speed;
                    b2Vec2 along(normal.x, normal.y);
                    along.x *= projectileSpeed;
                    along.y *= projectileSpeed;
                    const float ratio = speed / projectileSpeed;
                    const b2Vec2 after(before.x - along.x * ratio, before.y - along.y * ratio);
                    b2Body *const body = projectile->getBody();
                    // Fitted: SetLinearVelocity() makes this test itself (round 24).
                    if (body->type == 0)
                        return true;
                    body->SetLinearVelocity(b2Vec2(after.x * restitution, after.y * restitution));
                } else {
                    if (!projectile->isExplosive())
                        projectile->strikeObject(otherObject);
                    else
                        projectile->explode(true, true);
                    if (otherObject && otherObject->isVehicle() && otherObject->isDead()) {
                        Vehicle *vehicle = static_cast<Vehicle *>(otherObject);
                        if (!vehicle->unknown_56d)
                            vehicle->unknown_5ec = 6000;
                    }
                }
                return true;
            }
        }
    }

    if (!fixture->IsSensor()) {
        if (object && object->isVehicle() && otherObject && otherObject->isHuman()) {
            static_cast<Character *>(otherObject)->collisionWithVehicle(static_cast<Vehicle *>(object),
                                                                        Vector3(velocity.x, velocity.y, 0.0f));
            return true;
        }
    } else if (isVehicle(object)) {
        if (other->IsSensor() || !otherObject)
            return true;
        if (!otherObject->isVehicle()) {
            if (!otherObject->isHuman())
                return true;
        }
        Vehicle *vehicle = static_cast<Vehicle *>(object);
        ++vehicle->sensorContacts;
        if (!otherObject->isVehicle()) {
            vehicle->obstacle = otherObject;
        } else {
            Vehicle *otherVehicle = static_cast<Vehicle *>(otherObject);
            if (otherVehicle->obstacle && vehicle == otherVehicle->obstacle)
                vehicle->obstacle = 0;
            else
                vehicle->obstacle = otherVehicle;
            if (otherVehicle->obstacle && otherVehicle->obstacle->isVehicle()) {
                Character *driver = static_cast<Vehicle *>(otherVehicle->obstacle)->getDriver();
                if (driver && driver->physics->unknown_90)
                    vehicle->obstacle = 0;
            }
        }
        if (!vehicle->unknown_110) {
            if (vehicle->getDriver()) {
                if (!vehicle->isDead()) {
                    if (otherObject == Player::s_player || otherObject == Player::s_player->getVehicle())
                        vehicle->playHorn();
                }
            }
        }
        return true;
    }

    if (object
        && (object->getMetatype() == METATYPE_TRAIN_CAR_5 || object->getMetatype() == METATYPE_TRAIN_CAR_2
            || object->getMetatype() == METATYPE_TRAIN_CAR_4 || object->getMetatype() == METATYPE_TRAIN_CAR_3
            || object->getMetatype() == METATYPE_TRAIN_CAR_1)
        && otherObject && otherObject->isHuman()) {
        static_cast<Character *>(otherObject)->collisionWithTrainCar(reinterpret_cast<TrainCar *>(object),
                                                                     Vector3(velocity.x, velocity.y, 0.0f));
        return true;
    }

    if (object && object->isVehicle() && !other->IsSensor()
        && (!otherObject || otherObject->type->type != KIND_PROJECTILE)) {
        // Fitted: filled in after its construction, which raises the estimate of the reads of the normal (round 23).
        Vector3 axis(0.0f, 0.0f, 0.0f);
        axis.X = normal.x;
        axis.Y = normal.y;
        b2Vec2 impact = b2Dot(normal, velocity) * normal;
        static_cast<Vehicle *>(object)->setCollisionParams(
            Vector3(impact.x, impact.y, 0.0f), axis, otherObject ? otherObject->type->type : -1,
            (otherObject && otherObject->isVehicle()) ? static_cast<Vehicle *>(otherObject) : 0);
        if (otherObject && otherObject->isVehicle()) {
            Vehicle *const otherVehicle = static_cast<Vehicle *>(otherObject);
            if (!fixture->IsSensor()) {
                b2Vec2 opposite = -normal;
                b2Vec2 otherImpact = b2Dot(normal, velocity) * opposite;
                otherVehicle->setCollisionParams(
                    Vector3(otherImpact.x, otherImpact.y, 0.0f), Vector3(opposite.x, opposite.y, 0.0f),
                    object->type->type,
                    object->isVehicle() ? static_cast<Vehicle *>(object) : 0);
            }
            return true;
        }
    }

    if (object && object->isHuman() && otherObject && otherObject->isHuman()
        && (!object->is<Player>() || !otherObject->is<Player>())) {
        Character *character = static_cast<Character *>(object);
        Character *otherCharacter = static_cast<Character *>(otherObject);
        if (character->isCurrentPlayer()) {
            b2Vec2 speed = character->getBody()->GetLinearVelocity();
            if (speed.LengthSquared() >= otherCharacter->getBody()->GetLinearVelocity().LengthSquared())
                otherCharacter->onBumped(character, Vector3(velocity.x, velocity.y, 0.0f));
        } else if (otherCharacter->isCurrentPlayer()) {
            b2Vec2 speed = otherCharacter->getBody()->GetLinearVelocity();
            if (speed.LengthSquared() >= character->getBody()->GetLinearVelocity().LengthSquared())
                character->onBumped(otherCharacter, Vector3(velocity.x, velocity.y, 0.0f));
        }
        return true;
    }

    if (info && object && !object->isVehicle()) {
        if (object->objectFlags & 0x2000) {
            if (otherObject->isHuman()) {
                Character *character = static_cast<Character *>(otherObject);
                if (character->isInCover && character->coverFixture != fixture && fixture->GetShape()->GetType() == b2Shape::e_polygon) {
                    const b2Vec2 side = b2Mul(fixture->GetBody()->GetTransform().R,
                                              static_cast<b2PolygonShape *>(fixture->GetShape())->firstNormal);
                    if (fabsf(b2Dot(side, normal)) > 0.707f) {
                        character->isTouchingCover = true;
                        return true;
                    }
                }
            }
        }
    }

    if (info) {
        if (info->segment && !other->IsSensor()) {
            AutoLockSegment lock(info->segment->handle);
            DestructibleSegment *segment = info->segment;
            if (segment->type == DestructibleSegment::COVER) {
                if (otherObject && otherObject->isHuman()) {
                    Character *character = static_cast<Character *>(otherObject);
                    if (character->isInCover && character->coverFixture != fixture
                        && fixture->GetShape()->GetType() == b2Shape::e_polygon) {
                        if (fabsf(b2Dot(normal, static_cast<b2PolygonShape *>(fixture->GetShape())->firstNormal)) > 0.707f) {
                            character->isTouchingCover = true;
                            return true;
                        }
                    }
                }
            }
            if (segment->type == DestructibleSegment::DESTRUCTIBLE) {
                float threshold = 30.864195f;
                if (otherObject && otherObject->isVehicle()) {
                    Character *driver = static_cast<Vehicle *>(otherObject)->getDriver();
                    if (driver && driver != Player::s_player)
                        threshold = 0.0f;
                }
                const b2Body *otherBody = other->GetBody();
                const float energy = otherBody->GetMass() / 1000.0f * otherBody->GetLinearVelocity().LengthSquared();
                DestructibleInfo *destructible = 0;
                bool isHit = false;
                if (energy > threshold) {
                    destructible = AcquireDestructible();
                    isHit = destructible != 0;
                }
                if (isHit) {
                    destructible->staticShape = fixture;
                    destructible->shape = other;
                    b2Vec2 offset = fixture->GetBody()->GetPosition() - other->GetBody()->GetPosition();
                    const b2Vec2 speed = other->GetBody()->GetLinearVelocity();
                    destructible->velocity = speed;
                    destructible->push = Vector3(offset.x * 100.0f, offset.y * 100.0f, 50.0f).normalize()
                        * destructible->velocity.Length();
                    destructible->segment = segment;
                    destructible->count = 2000;
                    if (otherObject && otherObject->isVehicle()) {
                        Vehicle *playerVehicle = Player::s_player->getVehicle();
                        if (playerVehicle) {
                            if (otherObject == playerVehicle)
                                AchievementManager::getInstance()->recordDestroyedDestructible(*destructible);
                        }
                    }
                    if (!destructible->Hit())
                        destructible->Deinit();
                }
                if (otherObject->isVehicle() && otherObject->getSpeed() > 15.0f) {
                    Vehicle *vehicle = static_cast<Vehicle *>(otherObject);
                    const char *sound = vehicle->getImpactSound(vehicle->getSpeed(), 2, 0);
                    if (sound && !Player::s_player->hasState(Character::STATE_EJECTED) && vehicle == Player::s_player->getVehicle())
                        SoundManager::getInstance()->play(sound, vehicle->GetPosition());
                }
                return true;
            }
        }
    }
    return false;
}
