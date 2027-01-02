// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ContactListener::PersistContact: lets characters climb and hurdle, and starts climbing onto a boat or another vehicle
// that has a collision mesh.
//
// The tests of the vehicle and of the character are two nested conditions in retail. As one condition, GCC lets values stay
// on the stack differently. The order in which the locals of the choice are set decides the registers.

#include "ContactListener.h"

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

    if (!ScriptManager::getInstance()->isInCinematic() && infoA && infoA->object && infoB && infoB->object) {
        LevelObject *first = infoA->object;
        LevelObject *second = infoB->object;
        b2Fixture *firstFixture = contact->GetFixtureA();
        b2Fixture *secondFixture = contact->GetFixtureB();
        Character *character = 0;
        Vehicle *vehicle = 0;
        b2Fixture *fixture = 0;
        if (first->isHuman() && second->isVehicle()) {
            worldManifold.normal = -worldManifold.normal;
            vehicle = static_cast<Vehicle *>(second);
            character = static_cast<Character *>(first);
            fixture = secondFixture;
        } else if (second->isHuman() && first->isVehicle()) {
            vehicle = static_cast<Vehicle *>(first);
            character = static_cast<Character *>(second);
            fixture = firstFixture;
        }
        if (fixture && fixture->GetShape()->GetType() == b2Shape::e_circle && vehicle->collisionSource && !vehicle->getDriver()
            && !vehicle->isInWater()) {
            if (!character->isHurdling && !character->isClimbing && !character->isCovered() && !character->unknown_66a
                && character->climbState == 0 && character->hasState(Character::STATE_IDLE)) {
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
