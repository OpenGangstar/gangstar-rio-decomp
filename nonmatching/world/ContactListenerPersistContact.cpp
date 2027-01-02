// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING PersistContact: 2016 bytes, retail's size, but other registers, with retail's stack frame of 340 bytes. All calculations and calls agree.
// The counts are unmatched instructions of both sides, with registers / without them: 90 / 30 here, 113 / 15 for the text
// of round 17 (1996 bytes).
// Sections:
//   +0x000 rotor tests, checkForClimbingAndHurdle   exact
//   +0x280 choice of the character and the vehicle  retail keeps the second object in fp and the first fixture in ip, GCC
//                                                   here spills the second object and the first fixture
//   +0x344 counter of the player's contacts         retail has the second copy of infoA->object in r3, here it is spilled
//   +0x43c climbing onto the vehicle                the stack slots of the vector temporaries agree; a few scratch registers
//                                                   are exchanged
//   +0x140, +0x378 persistCollision calls           exact
// The block that loads the object for the counter after a cutscene is laid out late in retail. GCC expects a valid pointer
// (85%), which puts the block inline.
// Tried: 5 inline functions for the counter, 34 forms of the choice in place and 36 as an inline function (used here,
// because it gives retail's size), the climbing code as an inline function with nested conditions or early returns; before
// that 60 forms of the choice of the character and the vehicle, and with and without -fno-early-inlining.
// Round 8, two searches: 48 forms of the choice in place that exchange the two objects through a temporary, with four ways
// to read the fixtures and three ways to leave (best: the same instructions as retail in the choice, but 1980 to 2008
// bytes); 36 forms with four declarations of the pointers, three groupings of the vehicle test and three of the counter's
// test (best: this file's 211 words). When registers and stack offsets are ignored, 40 instructions differ.
// Round 9, six searches (142 forms). Best lead: the whole climbing code as an inline void function that takes the two
// objects by value and exchanges them in place, with an early return when no pair is found. It gives retail's 340 byte
// frame, the character in sl and the vehicle in r7 (29 instructions of another shape against 40 here), but 1996 bytes, and
// it places the vector temporaries in reverse, which says that retail has the climbing code in PersistContact itself.
// Written there with goto or a flag, the frame is 332 bytes again. The 8 bytes are a slot for the 64-bit flags of the first
// object. Retail also keeps two values of infoA->object, one that joins the failures of the choice and of the vehicle test
// (sl) and one for the counter (r3). No form gives both.
// A counter with isPlayer() or getPlayer() that is not expanded early, to lower the estimate of infoA, does not replace the
// hint.
// Retail's frame has 8 bytes more below the first spill slot; which value they were reserved for is not known.
// A seventh search (60 forms) named the tests of the player, of both objects and of the pair: no form was closer than 211
// differing words at retail's size.
// Round 15, four searches (170 forms). Lead: the choice in place, with "LevelObject *climber = first" and a null vehicle
// before the tests, the two fixtures read into locals first, and the character assigned only in the second branch. At 2016
// bytes this gives retail's registers for the character (sl) and the vehicle (r7) in the climbing code; 213 words differ,
// many of them only by the 8 bytes of the frame, and the shape count is 34 (20 here), so this file keeps the older form.
// What is left there: retail keeps the second object in fp and spills the type of the first object.
// Of the forms that read infoA->object or infoB->object again, only the vehicle's assignment after the change of the normal
// matters (2020 bytes, shape count 19). The hint at the counter stays better than three forms of that test.
// Round 17, six searches (36 to 48 forms each). The notes above describe the older text.
//   1. The choice and the vehicle test in one helper that returns the vehicle, the character or a bool: 2000 to 2020 bytes.
//   2. The whole climbing code as an inline function that is called by a second inline function. One level of inlining puts
//      the vector temporaries in reverse, the second level turns them round again: 113 / 15. This is the text below. The
//      exchange of the two objects in place and the hint are needed; nested tests change nothing. With the fixtures read
//      in the branches the count is 361 / 21 and the size 1980.
//   3. to 5. 136 forms, most with the climbing code in PersistContact itself and the choice in front of it, in place or as
//      a helper (references, values, typed locals): all of these have a frame of 332 bytes. Allowing for that, the closest have 86 (2008 bytes) and 87 (2012 bytes).
//   6. Eight forms of the counter on six of these texts: none changes the register of infoA->object.
// Round 18, four searches (194 forms). The text below solves the question of round 17: with the climbing code in
// PersistContact itself and only the choice in a helper that returns a bool and hands the fixture back by reference, GCC
// gives both retail's frame and retail's order of the vector temporaries.
//   1. 48 forms of the choice in place, half of them with -fno-unit-at-a-time: 176 or more, and the flag changes nothing.
//   2. 48 helpers for the choice. With a bool result and the test of both infos in front of the call the count is 151 / 125,
//      because the climbing code stays in line, but the registers of the choice agree there. A helper that returns the
//      fixture gives a frame of 332 bytes.
//   3. 48 forms of the counter and of the hints for that text: none moves the climbing code out of line.
//   4. 48 helpers that test both infos themselves: this text. The form of the second test and local names for the objects
//      change nothing.
// Round 19, six searches (227 forms). The two instructions too many were the spill of the fixture that is read first; with
// the second fixture read before the first one the size is retail's, 2016 bytes. What is left is one choice of the register
// allocator: retail keeps the second object in fp, GCC here spills it at [sp, #52] and moves the other slots.
//   1. 24 helpers with the vehicle test inside, 2. 48 places of the tests of both infos and three forms of the counter,
//   3. 18 pairs of nested helpers: none below 94 / 30.
//   4. 48 forms of the names, the order of the fixtures and the types of the results: this text. Typed results (Character
//      and Vehicle) give 26 instructions of another shape, but 1992 bytes and a frame of 332.
//   5. 50 places for the hint: only the one at the counter keeps retail's block order.
//   6. 39 orders of the declarations, assignments and tests: testing isVehicle() first gives 2012 bytes and 95 / 45.
// The next step is a text that has the registers of form 2 and the block order of form 4.
// Round 20, four searches (149 builds), none closer than this text. What they explain:
//   - The hint at the counter hides the null test of infoA from the value range pass. Without it GCC joins the paths with a
//     valid infoA as retail does and loads infoA->object ahead: "mov r3, sl" in the choice and the load of the second
//     object's attributes at +0x2cc appear, which this text lacks.
//   - Retail has three groups of exits. Null infos or objects go to +0x34c, a failed choice and the vehicle tests up to
//     isInWater() go to +0x344 / +0x348, and the tests of the character go to +0x428. So the tests of the infos stand outside,
//     and one inline function holds the choice and the vehicle tests.
//   1. Five forms of the helper with five of the counter: without the hint 2024 to 2032 bytes, and the counter is not late.
//   2. 36 helpers with the vehicle tests, without the hint. The best has 2016 bytes and retail's "ldr; mov" pair before the
//      counter, but GCC lays the path without a cutscene first, where retail lays the path with a cutscene first (444 / 132),
//      and the frame is 332.
//   3. 40 pairs of nested helpers that test the infos inside: 1980 to 1988 bytes.
//   4. 48 forms of the cutscene test, two of them with a hint there, and of the result types: the frame stays 332.
//   Open: what makes GCC lay the cutscene path first, and the 8 bytes of the frame.
// Round 22, one search (20 forms), none closer: the cutscene test inside the helper (as its own return or joined with the
// test of the infos), with the hint and three plain forms of the counter. Without the hint the sizes are 1988 to 2040 bytes
// and at least 302 instructions have no partner; with the hint and the test in the helper it is 2012 bytes and 527 / 179.

// Round 25, three searches (82 builds), none closer. They explain the size of the frame: it follows the scale of the block
// frequencies. GCC keeps the constructor loop of b2WorldManifold::points while it estimates them, so the function is entered
// with 3333 instead of 10000. Without that loop the frame is 324 bytes, with slightly longer loops 332, and with this text
// 340 as in retail. The loop is therefore very probably in retail too.
//   1. 32 builds: loops over the coordinates in the copy constructor, assignment and default constructor of vector3d and in
//      line3d, with and without the hint. Assignment and default constructor change nothing, the others give 1964 or 1984 bytes.
//   2. 14 builds: without the loop of the points, with the order of the fixtures exchanged, and six longer loops (test only).
//   3. 36 builds: four forms of the choice in place with nine scales. Their frame is 332 or 324 bytes at every scale, so the
//      choice is in a helper in retail, or the climbing code has another form.

// Round 26, two attempts (84 builds), none closer. The two sibling projects have no function with b2WorldManifold.
//   1. 48 builds: this text and two forms of the choice in place, each with four ways to reverse the normal (operator-,
//      scaling, Set(), a local copy) and four ways to use it (a b2Vec2 by value, by reference, copied). The frame stays 332
//      with the choice in place and 340 with the helper, so no temporary b2Vec2 explains the 8 bytes.
//   2. 36 builds: all orders of the three results of the helper, the normal as a parameter, results set to null first, the
//      normal reversed last. All give exactly this code.

// Round 27, three attempts (about 100 builds), none closer. Decompiled in Ghidra; the sibling projects have no such function.
// The largest group of differences is registers and spills: of 90 instructions without a partner, 28 remain without
// registers and stack offsets. Retail keeps objectA in sl, the second object in fp and the counter's object in r3.
//   1. 46 builds: the helper reads infoA->object and infoB->object again in place of its locals, one or two places at a time
//      and in groups: the same code as this text, or 345 words and more.
//   2. 30 single compiler flags: 15 change nothing, the others are worse (-fno-tree-copyrename is next with 103).
//   3. 24 builds: the cutscene test, the choice and the climbing code in an outer inline function, with one or two levels,
//      returns or nested tests, with and without the hint. The frame is always 332 bytes. With the hint 345 / 31 at best
//      (1996 bytes), without it 575 / 459 at best.
// With the hint GCC gives the counter's block the frequency 0 and does not load infoA->object ahead of it. Retail's
// "ldr sl, [r6]; mov r3, sl" looks like such a load, so the hint probably hides the real form, but without it the counter
// is not laid out late.

// Round 28, six attempts (about 75 builds), code unchanged, all without the hint at the counter. Lead: the test of the cutscene
// as an early return at the top of findClimbers(). GCC then lays the path with a cutscene first and the counter's block
// late, as retail does ("beq +0x278; cmp r6, #0; bne", with retail's first address), and copies or reloads infoA->object in front of
// the counter, all without a hint. With the vehicle tests up to isInWater() in the same helper (1,996 bytes, frame 324, 547 / 179) most
// blocks are in retail's order, but one large piece is displaced: GCC puts the counter and the second half of persistCollision behind the
// climbing code, where retail has them in front of it (+0x344 to +0x460).
// Cause: the counter's block (frequency 411) and the block that reloads infoA->object (205) start traces of their own in round 3 of
// the block order. Both need less than 166 (a twentieth of the 3,333 of the entry); blockheap.py confirms that this is enough
// to start the choice's trace before theirs. The hint had given the counter 0.
//   1. 10 forms of the counter as a function: the test of infoA in front of the counter stays at 70 percent or more.
//   2. 12 forms of the cutscene test: only those inside findClimbers() or joined with it change the layout; the lead is one.
//   3. 6 helpers with the vehicle tests: all give the code described above.
//   4. 14 forms of the counter with that helper: 337 at the least, with a comparison that is expanded late.
//   5. 12 forms of isRotor(): expanded late they give 238, but break the exact section of the rotors.
//   6. 30 builds with asCharacter() and asVehicle(), as in ProcessBeginContact, in the choice: 1,988 to 2,020 bytes, at best 438 / 170.
// The frame is 324 or 332 bytes in all forms with the cutscene test in the helper.

// ContactListener::PersistContact: lets characters climb and hurdle, and starts climbing onto a boat or another vehicle
// that has a collision mesh.

#include "../../src/game/world/ContactListener.h"

extern float g_collisionUpperDistance;
extern float g_collisionFrontDistance;
// Counts the contacts of the player; without a symbol in retail, the name is inferred.
extern int playerContactCount __attribute__((visibility("hidden")));

inline bool findClimbers(b2Contact *contact, b2WorldManifold &worldManifold, Box2DUserInfo *infoA, Box2DUserInfo *infoB,
                         LevelObject *&first, LevelObject *&second, b2Fixture *&fixture)
{
    if (infoA && infoA->object && infoB && infoB->object) {
        LevelObject *objectA = infoA->object;
        LevelObject *objectB = infoB->object;
        b2Fixture *fixtureB = contact->GetFixtureB();
        b2Fixture *fixtureA = contact->GetFixtureA();
        if (objectA->isHuman() && objectB->isVehicle()) {
            worldManifold.normal = -worldManifold.normal;
            first = objectA;
            second = objectB;
            fixture = fixtureB;
            return true;
        }
        if (objectB->isHuman() && objectA->isVehicle()) {
            first = objectB;
            second = objectA;
            fixture = fixtureA;
            return true;
        }
    }
    return false;
}

void ContactListener::PersistContact(b2Contact *contact)
{
    b2WorldManifold worldManifold;
    contact->GetWorldManifold(&worldManifold);
    b2Fixture *fixtureA = contact->GetFixtureA();
    b2Fixture *fixtureB = contact->GetFixtureB();
    Box2DUserInfo *infoA = fixtureA->GetBody()->GetUserData();
    Box2DUserInfo *infoB = fixtureB->GetBody()->GetUserData();
    LevelObject *objectA = infoA ? infoA->object : 0;
    LevelObject *objectB = infoB ? infoB->object : 0;

    if (isRotor(fixtureA, objectA)) {
        if (!fixtureB->IsSensor())
            static_cast<Helicopter *>(objectA)->handleRotorCollision(objectB, worldManifold.points[0], fixtureB->GetShape());
        return;
    }
    if (isRotor(fixtureB, objectB)) {
        if (!fixtureA->IsSensor())
            static_cast<Helicopter *>(objectB)->handleRotorCollision(objectA, worldManifold.points[0], fixtureA->GetShape());
        return;
    }

    checkForClimbingAndHurdle(contact, worldManifold.normal, fixtureB, infoA, infoB, objectA, objectB);
    checkForClimbingAndHurdle(contact, worldManifold.normal, contact->GetFixtureA(), infoB, infoA, objectB, objectA);

    if (!ScriptManager::getInstance()->isInCinematic()) {
        LevelObject *first;
        LevelObject *second;
        b2Fixture *fixture;
        if (findClimbers(contact, worldManifold, infoA, infoB, first, second, fixture)) {
            Character *character = static_cast<Character *>(first);
            Vehicle *vehicle = static_cast<Vehicle *>(second);
            if (fixture && fixture->GetShape()->GetType() == b2Shape::e_circle && vehicle->collision && !vehicle->getDriver()
                && !vehicle->isInWater() && !character->isHurdling && !character->isClimbing && !character->isCovered()
                && !character->unknown_66a && character->climbState == 0 && character->hasState(Character::STATE_IDLE)) {
                Vector3 front = character->GetFront();
                front.normalize();
                Vector3 normal(worldManifold.normal.x, worldManifold.normal.y, 0.0f);
                normal.normalize();
                if (front.dotProduct(normal) <= -0.866f) {
                    Vector3 start = character->GetPosition() + Vector3(0.0f, 0.0f, g_collisionUpperDistance)
                        - character->GetFront() * 30.0f;
                    Vector3 end = start + character->GetFront() * g_collisionFrontDistance;
                    float distance = 0.0f;
                    Vector3 hit(0.0f, 0.0f, 0.0f);
                    bool upper = vehicle->collisionMesh.intersectLine(glitch::core::line3d<float>(start, end), distance, hit, 0);
                    start = end + Vector3(0.0f, 0.0f, -g_collisionUpperDistance);
                    bool lower = vehicle->collisionMesh.intersectLine(glitch::core::line3d<float>(end, start), distance, hit, 0);
                    if (character->canClimb(1e8f) && !upper && lower) {
                        character->climb(g_collisionUpperDistance,
                                         Vector3(worldManifold.normal.x, worldManifold.normal.y, 0.0f));
                        character->climbedObject = vehicle;
                        character->unknown_aaf = true;
                    }
                }
            }
        }
    }
    // Hint: the only known way to get retail's block order for this test.
    if (__builtin_expect(infoA != 0, 0) && Player::s_player == infoA->object)
        ++playerContactCount;

    if (!contact->GetFixtureA()->IsSensor() && objectA && objectA->isVehicle()) {
        if (!contact->GetFixtureB()->IsSensor() && objectB) {
            if (objectB->isVehicle())
                static_cast<Vehicle *>(objectA)->persistCollision(1, static_cast<Vehicle *>(objectB));
            else if (objectB->isHuman())
                static_cast<Vehicle *>(objectA)->persistCollision(2, 0);
        }
    }
    if (!contact->GetFixtureB()->IsSensor() && objectB && objectB->isVehicle()) {
        if (!contact->GetFixtureA()->IsSensor() && objectA) {
            if (objectA->isVehicle())
                static_cast<Vehicle *>(objectB)->persistCollision(1, static_cast<Vehicle *>(objectA));
            else if (objectA->isHuman())
                static_cast<Vehicle *>(objectB)->persistCollision(2, 0);
        }
    }
}
