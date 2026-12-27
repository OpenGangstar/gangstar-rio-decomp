// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING PersistContact: 2012 of 2016 bytes. All calculations and calls agree.
// Sections:
//   rotor tests, checkForClimbingAndHurdle        exact, except for the frame size (332 bytes here, 340 in retail)
//   choice of the character and the vehicle       different registers: retail keeps the first object and the character in one
//   climbing onto the vehicle                     same shape; the stack slots move by 8 bytes
//   counter of the player's contacts              different place: retail has it behind the climbing code
//   persistCollision calls                        same shape
// The place of the counter depends on the probability of its test of infoA. GCC expects a valid pointer (85%); retail has a
// value below 68%, which moves the block. __builtin_expect(infoA != 0, 0) gives retail's block order and leaves 263 words, so
// the real test must be written in another form. It is not used here because it does not give a match.
// Tried: the climbing code as an inline function, early returns, 18 forms of the counter test, inline functions for it, with
// and without -fno-early-inlining, named bool results, exchanging the two objects instead of assigning them (used here,
// because it brings more registers in line with retail), 60 forms of the choice of the character and the vehicle, and nested conditions.

// ContactListener::PersistContact: lets characters climb and hurdle, and starts climbing onto a boat or another vehicle
// that has a collision mesh.

#include "../../src/game/world/ContactListener.h"

extern float g_collisionUpperDistance;
extern float g_collisionFrontDistance;
// Counts the contacts of the player; without a symbol in retail, the name is inferred.
extern int playerContactCount __attribute__((visibility("hidden")));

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
            LevelObject *second = infoB->object;
            LevelObject *first = infoA->object;
            b2Fixture *firstFixture = contact->GetFixtureA();
            b2Fixture *secondFixture = contact->GetFixtureB();
            b2Fixture *vehicleFixture = 0;
            if (first->isHuman() && second->isVehicle()) {
                worldManifold.normal = -worldManifold.normal;
                vehicleFixture = secondFixture;
            } else if (second->isHuman() && first->isVehicle()) {
                LevelObject *swap = first;
                first = second;
                second = swap;
                vehicleFixture = firstFixture;
            }
            Character *character = static_cast<Character *>(first);
            Vehicle *vehicle = static_cast<Vehicle *>(second);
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
    if (infoA && Player::s_player == infoA->object)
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
