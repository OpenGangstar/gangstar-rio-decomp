// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character functions that do not match yet. The comment above each function
// gives the difference that tools.trial reports.
#include "../../src/game/characters/CharacterInternal.h"

extern "C" char *strstr(const char *text, const char *part);

// Name inferred.
static inline bool isSame(const LevelObject *left, const LevelObject *right)
{
    return left == right;
}

// Difference: 95 of 265 words differ, first at +0x18. All words are right apart from the place of one
// block: the test of the driver (retail +0x2f8) stands before the actor block here and after the turret
// block in retail. The bbro dump gives it the frequency 781 and the turret block 780; retail needs at
// most 780. Attempts in round 9: 6, so the limit is reached: isTurretDoor inside the turret loop (fixes
// that loop), nested occupant tests and a getter for the door count (fix the seat loop), eleven forms
// of the driver test, ten forms of the block before it.
// Round 11: 4, all without effect: a driver test with two nested tests, forms of the two loops, of the first
// eviction and of late helpers for the occupant tests. The choice hangs on rounding (2691 * 0.29 = 780.4).
// Names inferred.
inline int findTurretDoor(const Vehicle *vehicle)
{
    for (int door = 0; door < vehicle->doorCount; ++door) {
        if (vehicle->isTurretDoor(door))
            return door;
    }
    return -1;
}

inline int getDoorCount(const Vehicle *vehicle)
{
    return vehicle->doorCount;
}

void Character::moveToVehicle(Vehicle *car, bool drive)
{
    if (!isCurrentPlayer() && isActor() && car) {
        bool freed = false;
        if (vehicleDoor != -1 && car->getSeatOccupant(vehicleDoor) && !car->getSeatOccupant(vehicleDoor)->isCurrentPlayer()
            && !car->getSeatOccupant(vehicleDoor)->isActor()) {
            const int seat = car->getFreeSeat(vehicleDoor);
            if (seat != -1)
                car->swapSeats(vehicleDoor, seat, false);
            else
                car->getSeatOccupant(vehicleDoor)->moveOutOfVehicle();
            freed = true;
        }
        if (!freed) {
            for (int door = 0; door < getDoorCount(car); ++door) {
                if (!car->getSeatOccupant(door))
                    break;
                if (!car->getSeatOccupant(door)->isCurrentPlayer()) {
                    if (!car->getSeatOccupant(door)->isActor()) {
                        const int seat = car->getFreeSeat(door);
                        if (seat != -1)
                            car->swapSeats(door, seat, false);
                        else
                            car->getSeatOccupant(door)->moveOutOfVehicle();
                        break;
                    }
                }
            }
        }
    }
    initializeEnterVehicle(true);
    if (!isInAVehicle()) {
        Stop();
        removeCollisions(false);
        AnimationManager::getInstance()->getDrivingAnimList(*this, *car);
    } else {
        vehicle->setDoorUser(vehicleDoor, 0);
    }
    if (drive && !isCurrentPlayer() && car->getDriver())
        drive = false;
    if (hasState(0x4000000ULL)) {
        vehicleDoor = findTurretDoor(car);
        stateFlags &= ~0x4000000ULL;
    } else if (drive) {
        vehicleDoor = 0;
    } else if (vehicleDoor == -1) {
        vehicleDoor = car->getFreeSeat(vehicleDoor);
    }
    enterVehicleInstantly = true;
    setVehicle(car);
    aiSetVehicle(car);
    setInSeat();
    if (spawner && (spawner->flags & 0x18) == 0x18)
        vehicle->showHighlight(highlight);
    vehicle->setDoorUser(vehicleDoor, this);
    stateFlags |= STATE_IN_VEHICLE;
    physicAttributes->SetPhysicInfo(*vehicle->physicAttributes, 0, 0);
    car->mobilize();
    finalizeEnterVehicle(true);
}

// Compiler dumps (sched2): both instructions have priority 64 and two dependents, so their order in
// the RTL decides, and the colour is a temporary that is computed before the arguments are placed.
// Retail must have formed the address first; no source form for that is known yet.
// Difference: 2 of 344 words. Retail forms the address of the cover segment one
// instruction before the colour for drawSegment; here they are exchanged. Tried:
// named and shared colours, a copy of the segment, inline helpers and references.
// Round 12: 1 attempt (44 forms of the colour, the segment, the height and helpers for the call), none better.
// The scheduler gives both instructions the same priority (63) and keeps their order of creation, so retail
// must create the address first. -fno-unit-at-a-time changes nothing.
// Round 10: 2 attempts. Late helpers for the segment, the colour, the single call and the whole drawing
// block (2 or 10 words); a helper that takes the colour by value exchanges more of its instructions (5).
// Measured by w08: in sched1 both instructions have priority 63, two dependents and the same position rule, so the
// colour wins by order. One step less in its chain, or one more dependent of the address, would exchange them. Two
// b2Vec2 in the callback with a cast to the segment put the address first, but expand splits it and gcse1 shares it
// with the QueryAABB call (36 words).
// Round 11: 1 attempt. The height repeated as an expression (13 words), one named point (8 bytes shorter), other fixture names.
// Round 38: 3 attempts, none better. An unfolded pointer to the segment gives retail's order if gcse1 does not share
// &callback with QueryAABB(), but the rest of the function needs gcse1. See CharacterPollForCover.md.
// Round 29: 4 attempts (kinds of member, carried colours, -fno-gcse), none better.
// The vertices are read through a cast, because naming the member gives another
// address form.
// Name inferred.
inline Vector3 offsetPoint(const Vector3 &point, const Vector3 &offset)
{
    Vector3 result(point);
    result.X += offset.X;
    result.Y += offset.Y;
    result.Z += offset.Z;
    return result;
}

void Character::pollForCover()
{
    if (!body)
        return;
    const b2Vec2 position = body->transform.position;
    isCovered();
    b2AABB area;
    area.lowerBound.x = position.x - 3.5f;
    area.lowerBound.y = position.y - 3.5f;
    area.upperBound.x = position.x + 3.5f;
    area.upperBound.y = position.y + 3.5f;
    area.lowerZ = GetPosition().Z / 100.0f - 3.5f;
    area.upperZ = GetPosition().Z / 100.0f + 3.5f;
    if (debugCover)
        GS3DStuff::drawAABB(area, glitch::video::SColor(255, 20, 147, 255));
    AABBQueryCallback callback(QUERY_COVER);
    callback.source = this;
    PhysicAttributes::s_world->QueryAABB(&callback, area);
    if (callback.coverFixture) {
        coverEnd = callback.coverSegment.p2;
        const Vector3 normal(callback.coverNormal.x, callback.coverNormal.y, 0.0f);
        coverNormal = normal;
        coverDestination = offsetPoint(callback.coverPoint, normal * 30.0f);
        switch (callback.coverFixture->shape->type) {
 case b2Shape::CIRCLE: {
            if (unknown_554) {
                if (coverEdge != -2) {
                    coverMovingLeft = true;
                    unknown_559 = false;
                    unknown_564 = 0.7f;
                    unknown_58c.X = normal.X;
                    unknown_58c.Y = normal.Y;
                }
                if (coverCameraState > 1 && unknown_58c.dotProduct(normal) <= unknown_564) {
                    coverCameraState = 0;
                    unknown_58c.X = normal.X;
                    unknown_58c.Y = normal.Y;
                    unknown_564 = 0.0f;
                    unknown_559 = !unknown_559;
                }
            }
        break; }
 case b2Shape::POLYGON: {
            if (callback.coverFixture != coverFixture || callback.coverEdge != coverEdge || unknown_5b0) {
                const b2PolygonShape *shape = reinterpret_cast<const b2PolygonShape *>(callback.coverFixture->shape);
const b2Vec2 *vertices = reinterpret_cast<const b2Vec2 *>(reinterpret_cast<const char *>(shape) + 20);
                const b2Vec2 start = vertices[callback.coverEdge];
 b2Vec2 half = vertices[(callback.coverEdge + 1) % shape->vertexCount] - start;
                half.x *= 0.5f;
                half.y *= 0.5f;
                coverEnd.x = half.x + start.x - half.y;
                coverEnd.y = half.x + (half.y + start.y);
                coverEnd = callback.coverFixture->body->getWorldPoint(coverEnd);
                if (unknown_554 && (coverEdge != -2 || unknown_559) && callback.coverFixture->body == coverFixture->body) {
                    coverMovingLeft = false;
                    unknown_559 = false;
                    coverCameraState = 0;
                }
            }
        }
}
        coverFixture = callback.coverFixture;
        coverEdge = callback.coverEdge;
        unknown_555 = true;
        if (debugCover) {
            float height = 0.0f;
            switch (callback.coverFixture->shape->type) {
 case b2Shape::CIRCLE:
                height = (callback.coverFixture->body->z + callback.coverFixture->shape->zMax) * 100.0f;
            break;
 case b2Shape::POLYGON:
                height = (callback.coverFixture->body->z + reinterpret_cast<const b2PolygonShape *>(callback.coverFixture->shape)->zMax) * 100.0f;
break;
}
            height += 1.0f;
            GS3DStuff::drawShape(callback.coverFixture, glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::drawSegment(callback.coverSegment, height, glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::drawPoint(Vector3(callback.coverPoint.X, callback.coverPoint.Y, 0.0f), height, 5.0f, glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::drawLine(Vector3(callback.coverPoint.X, callback.coverPoint.Y, 0.0f),
                offsetPoint(Vector3(callback.coverPoint.X, callback.coverPoint.Y, 0.0f), coverNormal * 100.0f), height, glitch::video::SColor(255, 0, 0, 255));
        }
        if (unknown_5b0)
            unknown_5b0 = false;
    } else {
        if (unknown_554 && coverFixture && !coverFixture->isSensor)
            coverFixture->body->cover->user = 0;
        unknown_554 = false;
        unknown_557 = true;
        coverCameraState = 4;
        coverMovingLeft = false;
        coverEdge = -1;
        unknown_559 = false;
        unknown_564 = 0.0f;
        coverFixture = 0;
        unknown_5b0 = false;
    }
}

// Difference (canSeeTarget): 1688 of 1664 bytes, no special flags. Retail calls the first
// getInstance() and expands the second; here both are expanded (about 48 bytes).
// Also open: retail builds the white and the red colour of the line in two separate
// blocks, and the registers that follow from both. Round 11: 6 (limit). The two nested
// tests before getInstance() and the two predicates, which are expanded late because
// of "used" (it stands for callers elsewhere in the retail file), put the blocks of
// the vehicle tests behind the function as in retail and replace
// -fno-early-inlining. Retail really tests the vehicle state twice for the distance.
// Round 13: 2 attempts (the colour of the line in 6 forms, the search for other characters as a nested test, one
// condition or a helper, getInstance() expanded late). The plain isInAVehicle() for the distance saves 28 bytes.
// GCC keeps a late getInstance() as a call only where it runs less than once in ten calls; here it is about 0.18.
// Round 15: 3 attempts. With getInstance() expanded late (marked as used in a scratch copy of the header) and the
// rest of the function nested in "if (object)", the first getInstance() is a call and the second is expanded, as in
// retail. The function then has 1,540 bytes, because the two calls of isRiding() also fall below one in ten and
// stay calls; retail expands them. With isInAVehicle() there it has 1,612 bytes, and with the player test inside a
// late helper 1,596 to 1,644, but the vehicle tests then leave their cold blocks. Next: a form that makes the two
// vehicle tests run more often than getInstance().
// Names of the helpers inferred.
__attribute__((used)) inline bool isPerson(const LevelObject *o)
{
    if (!o->isHuman())
        return false;
    return true;
}

__attribute__((used)) inline bool isRiding(const Character *c)
{
    if (c->vehicle) {
        if (c->hasState(Character::STATE_IN_VEHICLE))
            return true;
    }
    return false;
}

bool Character::canSeeTarget(LevelObject *object)
{
    bool visible = false;
    if (!object || (isPerson(object) && static_cast<Character *>(object)->unknown_6df))
        return visible;

    if (!isCurrentPlayer()) {
        if (FactionsManager::getInstance()->isActive(faction)) {
            for (LevelObject *other = manager->GetFirst(0); other; other = other->next) {
                if (other == this || !isPerson(other))
                    continue;
                Character *character = static_cast<Character *>(other);
                if (!FactionsManager::getInstance()->isFriendly(character->faction, faction))
                    continue;
                LevelObject *seen = character->target;
                if (object != seen || !character->unknown_6de)
                    continue;
                const float distance = other->GetPosition().getDistanceFromSQ(GetPosition());
                if (distance <= (isInAVehicle() ? 4000000.0f : isInAVehicle() ? 2000000.0f : 1000000.0f)) {
                    setTargetLastKnowPosition(seen->GetPosition());
                    break;
                }
            }
        }
    }

    Vector3 eye;
    if (!isCurrentPlayer() && isRiding(this))
        eye = getVehicle()->GetPosition();
    else
        eye = headNode->getAbsolutePosition();
    if (unknown_554)
        eye.Z += 50.0f;

    Vector3 position;
    if (object->isHuman()) {
        Character *character = static_cast<Character *>(object);
        if (character->getVehicle()) {
            object = character->getVehicle();
            position = object->GetPosition();
            position.Z += 50.0f;
        } else {
            position = character->headNode->getAbsolutePosition();
            position.Z += 50.0f;
        }
    } else {
        position = object->GetPosition();
        position.Z += 50.0f;
    }

    b2Fixture *hit = 0;
    if (!isCurrentPlayer() && isRiding(this))
        getVehicle()->TestRay(eye, position - eye, false, false, false, true, 0, 0, &hit, 0);
    else
        TestRay(eye, position - eye, false, false, false, true, 0, 0, &hit, 0);

    if (hit && hit->body->cover && hit->body->cover->object != object)
        visible = false;
    else {
        visible = true;
        if (Player::s_player == object && static_cast<Player *>(object)->unknown_b6e)
            static_cast<Player *>(object)->unknown_b6f = true;
    }

    if (unknown_734) {
        using glitch::video::SColor;
        GS3DStuff::drawLine(eye, position, 0.0f, visible ? SColor(255, 255, 255, 255) : SColor(255, 0, 0, 255));
        GS3DStuff::drawCircle(getTargetLastKnowPosition() + Vector3(0.0f, 0.0f, 50.0f), 50.0f, 360,
            hasTargetLastKnowPosition() ? SColor(255, 255, 255, 255) : SColor(255, 0, 0, 255));
    }
    return visible;
}
