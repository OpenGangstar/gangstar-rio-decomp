// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING PersistContact: 2016 of 2016 bytes, 211 of 504 words differ, first at +0xc. All calculations, calls and
// blocks agree.
// Sections:
//   +0x000 rotor tests, checkForClimbingAndHurdle   exact, except for the frame size (332 bytes here, 340 in retail)
//   +0x280 choice of the character and the vehicle  same shape, other registers: retail keeps the character in sl and the
//                                                   vehicle in r7, and spills the type of the first object and the second
//                                                   fixture; here the character is in r7 and the second object is spilled
//   +0x43c climbing onto the vehicle                same shape, r7 and sl exchanged, stack slots 8 bytes lower; the dot
//                                                   product is scheduled differently
//   +0x34c counter of the player's contacts         same shape, r2 and r3 exchanged
//   +0x140, +0x378 persistCollision calls           same shape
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

// ContactListener::PersistContact: lets characters climb and hurdle, and starts climbing onto a boat or another vehicle
// that has a collision mesh.

#include "../../src/game/world/ContactListener.h"

extern float g_collisionUpperDistance;
extern float g_collisionFrontDistance;
// Counts the contacts of the player; without a symbol in retail, the name is inferred.
extern int playerContactCount __attribute__((visibility("hidden")));

inline b2Fixture *getClimbPair(b2Contact *contact, b2WorldManifold &worldManifold, LevelObject *first, LevelObject *second,
                               Character *&character, Vehicle *&vehicle)
{
    b2Fixture *fixtureA = contact->GetFixtureA();
    b2Fixture *fixtureB = contact->GetFixtureB();
    if (first->isHuman() && second->isVehicle()) {
        character = static_cast<Character *>(first);
        vehicle = static_cast<Vehicle *>(second);
        worldManifold.normal = -worldManifold.normal;
        return fixtureB;
    }
    if (second->isHuman() && first->isVehicle()) {
        character = static_cast<Character *>(second);
        vehicle = static_cast<Vehicle *>(first);
        return fixtureA;
    }
    return 0;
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
        if (infoA && infoA->object && infoB && infoB->object) {
            LevelObject *first = infoA->object;
            LevelObject *second = infoB->object;
            Character *character = 0;
            Vehicle *vehicle = 0;
            b2Fixture *vehicleFixture = getClimbPair(contact, worldManifold, first, second, character, vehicle);
            if (vehicleFixture && vehicleFixture->GetShape()->GetType() == b2Shape::e_circle && vehicle->collision
                && !vehicle->getDriver() && !vehicle->isInWater()) if (!character->isHurdling && !character->isClimbing
                && !character->isCovered() && !character->unknown_66a && character->climbState == 0
                && character->hasState(Character::STATE_IDLE)) {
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
