// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::canSeeTarget, open: 1664 of 1664 bytes, 19 words differ. The notes are in CharacterCanSeeTarget.md.
// isPassenger(), isNpc(), isDriver() and isOut() are inferred helpers. One fitted test: isDriver() repeats isHuman(), and the compiler
// removes the second test.
#define SINGLETONS_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"

// "used" stands for the callers of the other functions in the retail file.
__attribute__((used)) inline FactionsManager *FactionsManager::getInstance()
{
    if (!s_factionsManager) {
        s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54, 1) FactionsManager;
        s_factionsManager->init();
    }
    return s_factionsManager;
}

// Names inferred. "used" stands for other callers in the retail file.
__attribute__((used)) inline bool isPerson(const LevelObject *o)
{
    if (!o->isHuman())
        return false;
    return true;
}

// Name inferred. "used" is a stand-in for other callers in the retail file.
__attribute__((used)) inline bool isPassenger(const Character *c)
{
    if (!c->isCurrentPlayer() && c->vehicle && c->hasState(Character::STATE_IN_VEHICLE))
        return true;
    return false;
}

// Name inferred.
static inline float getViewRange(const Character *c)
{
    return c->isInAVehicle() ? 2000.0f : 1000.0f;
}

// Stand-in for operator+ of vector3d: retail stores each component before it computes the next one. The constructor of three
// values in the operator of Character.h computes y and z first. difference() in CharacterInternal.h has this form already.
// Fitted: only X is computed in the constructor, here and in subtractVector(). The default constructor would clear all three components,
// which the compiler removes again, and that changes the compare of the distance in the loop.
static inline Vector3 addVector(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left.X + right.X, 0.0f, 0.0f);
    result.Y = left.Y + right.Y;
    result.Z = left.Z + right.Z;
    return result;
}

// Stand-in for operator- of vector3d, with the same body.
static inline Vector3 subtractVector(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left.X - right.X, 0.0f, 0.0f);
    result.Y = left.Y - right.Y;
    result.Z = left.Z - right.Z;
    return result;
}

// Name inferred. "used" is a stand-in for other callers in the retail file.
__attribute__((used)) inline bool isDriver(LevelObject *object)
{
    if (!object->isHuman())
        return false;
    return static_cast<Character *>(object)->getVehicle() != 0;
}

// Name inferred. "used" is a stand-in for other callers in the retail file.
__attribute__((used)) inline bool isOut(const LevelObject *object)
{
    if (object->isHuman() && static_cast<const Character *>(object)->unknown_6df)
        return true;
    return false;
}

// Name inferred. "used" is a stand-in for other callers in the retail file.
__attribute__((used)) inline bool isNpc(const Character *c)
{
    if (!c->isCurrentPlayer())
        return true;
    return false;
}

bool Character::canSeeTarget(LevelObject *object)
{
    bool visible = false;
    if (!object)
        return visible;
    {
        if (isOut(object))
            return visible;

        if (isNpc(this)) {
            if (FactionsManager::getInstance()->isActive(faction)) {
                for (LevelObject *other = manager->GetFirst(0); other; other = other->next) {
                    if (other != this && isPerson(other)) {
                        Character *character = static_cast<Character *>(other);
                        if (FactionsManager::getInstance()->isFriendly(character->faction, faction)) {
                            LevelObject *seen = character->target;
                            if (object == seen && character->unknown_6de) {
                                const float distance = other->GetPosition().getDistanceFromSQ(GetPosition());
                                if (getViewRange(this) * getViewRange(this) >= distance) {
                                    setTargetLastKnowPosition(seen->GetPosition());
                                    break;
                                }
                            }
                        }
                    }
                }
            }
        }

        Vector3 eye;
        if (!isPassenger(this))
            eye = headNode->getAbsolutePosition();
        else
            eye = getVehicle()->GetPosition();
        if (unknown_554)
            eye.Z += 50.0f;

        Vector3 position;
        LevelObject *aimed = object; // a variable of its own: with "object" itself GCC would not use it for the last known position
        const bool human = object->isHuman();
        const bool driver = isDriver(object);
        Character *const person = static_cast<Character *>(object);
        if (!human) {
            position = object->GetPosition();
            position.Z += 50.0f;
        } else if (driver) {
            LevelObject *const vehicle = person->getVehicle();
            position = vehicle->GetPosition();
            aimed = vehicle;
            position.Z += 50.0f;
        } else {
            position = person->headNode->getAbsolutePosition();
            position.Z += 50.0f;
        }

        b2Fixture *hit = 0;
        if (isCurrentPlayer() || !isInAVehicle())
            TestRay(eye, subtractVector(position, eye), false, false, false, true, 0, 0, &hit, 0);
        else
            getVehicle()->TestRay(eye, subtractVector(position, eye), false, false, false, true, 0, 0, &hit, 0);

        const bool covered = hit && hit->body->cover && hit->body->cover->object != aimed;
        if (covered)
            visible = false;
        else {
            visible = true;
            if (Player::s_player == aimed && static_cast<Player *>(aimed)->unknown_b6e)
                static_cast<Player *>(aimed)->unknown_b6f = true;
        }

        if (unknown_734) {
            using glitch::video::SColor;
            GS3DStuff::drawLine(eye, position, 0.0f, visible ? SColor(255, 255, 255, 255) : SColor(255, 0, 0, 255));
            GS3DStuff::drawCircle(addVector(getTargetLastKnowPosition(), Vector3(0.0f, 0.0f, 50.0f)), 50.0f, 360,
                hasTargetLastKnowPosition() ? SColor(255, 255, 255, 255) : SColor(255, 0, 0, 255));
        }
    }
    return visible;
}
