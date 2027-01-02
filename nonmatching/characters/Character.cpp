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

// Difference: 58 of 119 words, first at +0x68, without a hint. All registers are right. Left: retail places the
// second comparison of aimYaw out of line, behind the block that changes the turn side (that moves the branches),
// and it stores unknown_550 before animationPlayerBlend.
// Attempts in rounds 8 and 10: 7. Round 11: 6, so the limit is reached. The late predicate together with an
// early return for the other case fixed the registers and made the hint unnecessary. rotatesClockwise must be
// tested first and the two state changes written as if/else if/else. Next: a hint or a form that makes the first
// comparison of isAimingBehind likely, and the order of the three assignments (it had no effect on older forms).
// Name inferred. "used" makes GCC expand it only after it has estimated the branches.
__attribute__((used)) inline bool isAimingBehind(const Character *character)
{
    return character->aimYaw < -1.57079637f || character->aimYaw > 1.57079637f;
}

void Character::updateAim()
{
    if (isCovered() || isCurrentMainAnimation(163)) {
        unknown_9b6 = false;
        return;
    }
    if (!aimingTimer)
        return;
    computeAim();
    if (!isAimingBehind(this)) {
        unknown_9b6 = false;
        applyAim();
        return;
    }
    unknown_9b6 = true;
    if ((stateFlags & STATE_IDLE) != 0) {
        unknown_550 = true;
        animationPlayerBlend = 1;
        rotatesClockwise = !rotatesClockwise;
        if (rotatesClockwise) {
            if (hasState(0x200000ULL)) {
                stateFlags &= ~0x200000ULL;
                stateFlags |= 0x80000ULL;
            } else {
                stateFlags &= ~0x400000ULL;
                stateFlags |= 0x100000ULL;
            }
        } else if (hasState(0x80000ULL)) {
            stateFlags &= ~0x80000ULL;
            stateFlags |= 0x200000ULL;
        } else {
            stateFlags &= ~0x100000ULL;
            stateFlags |= 0x400000ULL;
        }
    }
    if (!hasTurnTowardPoint)
        rotate(3.1415927f, !isInTurret());
    applyAim();
}


// Difference: 57 of 220 words, first at +0x48. Size and order of the blocks are right. Left: the registers of the
// group lookup (retail r3 for the groups and r1, ip for the two iterators; here r2, r3, r1), and with them the
// order of the compare at the merge (retail: end, begin). Attempts in round 9: 3. Round 11: 6, so the limit is
// reached: the driver test as two nested tests, the filter as nested blocks with one "continue", seven forms of
// isCop, late helpers for every condition. Next: what gives the two iterators their SSA numbers.
// Name inferred.
static LevelObject *getLastVehicle(const Character *character)
{
    return character->lastVehicle;
}

Vehicle *Character::getClosestVehicleFrom(bool unoccupied) const
{
    const Vector3 position = GetPosition();
    Vehicle *closest = 0;
    float closestDistance;
    for (LevelObject *object = manager->GetFirst(0); object; object = object->next) {
        if (object->isVehicle() && !object->isDead()) {
            Vehicle *candidate = static_cast<Vehicle *>(object);
            if (!candidate->field_184 || candidate->isDead())
                continue;
            if (!(candidate->isActor() && candidate != getLastVehicle(this)) && candidate->info->type != 7
                && candidate->info->type != 6) {
                if (((candidate->doorCount > 0 && candidate->doors[0].user)
                        || (candidate->taggedBy && GameObjectManager::isCop(candidate->taggedBy->metatype)))
                    && (GameObjectManager::isCop(metatype) || unoccupied || candidate->getDriver() == Player::s_player))
                    continue;
                if (GameObjectManager::isCop(metatype) && !GameObjectManager::isCop(candidate->metatype))
                    continue;
                const float distance = candidate->GetPosition().getDistanceFromSQ(position);
                if (!closest || distance < closestDistance) {
                    closest = candidate;
                    closestDistance = distance;
                }
            }
        }
    }
    if (!closest)
        return closest;
    Vector3 start = GetPosition();
    Vector3 end = closest->GetPosition();
    start.Z += 50.0f;
    end.Z += 50.0f;
    b2Fixture *fixture = 0;
    const_cast<Character *>(this)->TestRay(start, difference(end, start), false, false, false, true, 0, 0, &fixture, 0);
    if (fixture && fixture->body->cover->object == closest)
        return closest;
    return 0;
}

// Difference: 34 of 376 words, all block order. Retail puts the block of the first
// direction test after the damage of a slow hit on an ordinary character, and the
// block of a missing driver before the second half of the ejected state test; both
// pairs are exchanged here. Tried: every split of the first conditions, nested
// tests, both orders of each damage and driver test, and both orders of the tail.
// Round 11: 4, no gain: late helpers for the first conditions, the directions, the damage and the driver
// test, and local variables for the attacker. The first pair has equal estimates (134 each).
class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordDeath(Character &character);
    void recordNumPplBurntStat();
    void recordRanOverPed();

private:
    unsigned char unknown_00[4]; // Uncertain size.
};

void Character::collisionWithVehicle(Vehicle *other, Vector3 velocity)
{
    if (!unknown_775 || hasState(STATE_EJECTED) || collidingVehicle || unknown_88c || hasState(STATE_ENTERING_VEHICLE)
        || hasState(STATE_EXITING_VEHICLE) || unknown_778)
        return;
    if (!(other->getSpeed() > 18.0f))
        return;
    const float speed = velocity.getLength() / 1000.0f * 3600.0f;
    if (speed > 18.0f) {
        int damage = 0;
        bool hard = false;
        if (speed < 50.0f) {
            if (isPlayer())
                damage = (int)(getMaxHealth() / 3.0f * 0.29999998f);
            else
                damage = (int)(getMaxHealth() * 0.29999998f);
            hard = false;
        } else if (speed >= 50.0f) {
            if (isPlayer())
                damage = (int)(getMaxHealth() / 3.0f);
            else
                damage = (int)(float)getMaxHealth();
            hard = true;
        }
        if (!isInDeepWater()) {
            int start = 31;
            int down = 33;
            int fly = 32;
            float best = 0.0f;
            float alignment = GetFront().dotProduct(-velocity);
            if (alignment > best) {
                start = hard ? 25 : 26;
                down = hard ? 29 : 30;
                fly = hard ? 27 : 28;
                unknown_890 = hard ? 4 : 3;
                best = alignment;
            }
            alignment = GetRight().dotProduct(-velocity);
            if (best < alignment) {
                start = 34;
                down = 36;
                fly = 35;
                unknown_890 = hard ? 8 : 7;
                best = alignment;
            }
            alignment = GetFront().dotProduct(velocity);
            if (best < alignment) {
                start = 31;
                down = 33;
                fly = 32;
                unknown_890 = hard ? 2 : 1;
                best = alignment;
            }
            alignment = GetRight().dotProduct(velocity);
            if (best < alignment) {
                start = 37;
                down = 39;
                fly = 38;
                unknown_890 = hard ? 6 : 5;
            }
            setAction(70, start);
            setAction(65, down);
            setAction(67, fly);
            pendingAnimation.clip.speed = hard ? 1.5f : 1.0f;
            fallDown();
            aimingTimer = 0;
            unknown_6ea = false;
        }
        collidingVehicle = other;
        if (other->getDriver()) {
            if (GameObjectManager::sGom.groups[other->metatype].kind == 5 || other->metatype == 5)
                ((Character *)other->getDriver())->shout(8);
            else
                ((Character *)other->getDriver())->shout(7);
        }
        applyDamage(damage, 10, other->getDriver(), -1);
        if (!isCurrentPlayer()) {
            stopShooting();
            if (health <= 0 && other->doorCount > 0 && other->doors[0].user == Player::s_player)
                AchievementManager::getInstance()->recordRanOverPed();
        } else {
            if (!isInDeepWater())
                Player::s_player->stopShooting();
        }
        playSFX(19);
    }
}

// Compiler dumps (sched2): both instructions have priority 64 and two dependents, so their order in
// the RTL decides, and the colour is a temporary that is computed before the arguments are placed.
// Retail must have formed the address first; no source form for that is known yet.
// Difference: 2 of 344 words. Retail forms the address of the cover segment one
// instruction before the colour for drawSegment; here they are exchanged. Tried:
// named and shared colours, a copy of the segment, inline helpers and references.
// Round 10: 2 attempts. Late helpers for the segment, the colour, the single call and the whole drawing
// block (2 or 10 words); a helper that takes the colour by value exchanges more of its instructions (5).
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

// Difference (getAttackableTarget): 2352 bytes against 2332. Only the block that
// scales the vector towards each object differs: here it is copied after the call
// of sqrtf, retail jumps back into it. A few register pairs also differ. Using
// "attackable = false" instead of "continue" for the objects of flag 8 gives the
// retail size and that block, but moves the update of the smallest distance out of
// place. Tried: orders and forms of all conditions, both loops, the minimum
// updates, the vector normalisation, and the compiler options for block order.
// Only the slots that are used here are known.
class GameObject : public LevelObject {
public:
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual float isDestroyed() const;
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual bool isTargetable();
};

// Member names inferred.
struct MyTarget {
    MyTarget(LevelObject *object, float distance, float cameraDistance, float angle)
        : object(object), distance(distance), cameraDistance(cameraDistance), angle(angle) {}

    LevelObject *object;
    float distance;
    float cameraDistance;
    float angle;
};

LevelObject *Character::getAttackableTarget()
{
    Vector3 direction;
    Vector3 origin;
    if (isCurrentPlayer()) {
        direction = CameraManager::getInstance()->getCamera()->getTarget()
            - CameraManager::getInstance()->getCamera()->getPosition();
        normalizeVector(direction);
        origin = CameraManager::getInstance()->getCamera()->getPosition();
    } else {
        direction = GetFront();
        origin = GetPosition();
    }
    Vector3 position;
    position = GetPosition();

    std::vector<MyTarget, GameAllocator<MyTarget> > targets;
    float distance = 0.0f;
    float cameraDistance = 0.0f;
    float angle = 0.0f;
    LevelObject *object = manager->GetFirst(0);
    LevelObject *current = target;
    if (current && (current->isHuman() || (current->info->flags & 8) || current->isVehicle())) {
        cameraDistance = (origin - current->GetPosition()).getLengthSQ();
        distance = (position - current->GetPosition()).getLengthSQ();
        angle = 1.0f - glitch::core::clamp(direction.dotProduct(difference(current->GetPosition(), origin).normalize()), -1.0f, 1.0f);
        targets.push_back(MyTarget(current, distance, cameraDistance, angle));
    }
    if (!isPlayer() && Player::s_player != current && canDetect(Player::s_player)) {
        distance = (origin - Player::s_player->GetPosition()).getLengthSQ();
        angle = 1.0f - glitch::core::clamp(direction.dotProduct(difference(Player::s_player->GetPosition(), origin).normalize()), -1.0f, 1.0f);
        targets.push_back(MyTarget(Player::s_player, distance, cameraDistance, angle));
    }
    for (; object; object = object->next) {
        if (object == current || this == static_cast<Character *>(object))
            continue;
        bool attackable = true;
        if (object->isHuman()) {
            attackable = static_cast<Character *>(object)->isTargetable();
        } else if (isCurrentPlayer() && (object->info->flags & 8)) {
            GameObject *gameObject = static_cast<GameObject *>(object);
            if (!gameObject->isTargetable() || gameObject->isDestroyed() != 0.0f)
                continue;
        } else {
            if (!isCurrentPlayer() || !object->isVehicle())
                continue;
            if (isCurrentPlayer() && unknown_554 && coverFixture && coverFixture->body->cover->object == object)
                continue;
            if (!(object->objectFlags & 4) || object->isDead())
                continue;
        }
        if (attackable && canDetect(object)) {
            const float objectDistance = (position - object->GetPosition()).getLengthSQ();
            if (distance == 0.0f || objectDistance < distance)
                distance = objectDistance;
            const float objectCameraDistance = (origin - object->GetPosition()).getLengthSQ();
            if (cameraDistance == 0.0f || objectCameraDistance < cameraDistance)
                cameraDistance = objectCameraDistance;
            Vector3 toObject;
            toObject = object->GetPosition() - origin;
            normalizeVector(toObject);
            const float objectAngle = 1.0f - glitch::core::clamp(direction.dotProduct(toObject), -1.0f, 1.0f);
            if (angle == 0.0f || objectAngle < angle)
                angle = objectAngle;
            targets.push_back(MyTarget(object, objectDistance, objectCameraDistance, objectAngle));
        }
    }

    float bestScore = 0.0f;
    LevelObject *best = 0;
    for (int i = 0; i < targets.expandedSize(); ++i) {
        const float distanceFactor = targets[i].distance > 0.0f ? distance / targets[i].distance : 0.0f;
        const float cameraFactor = targets[i].cameraDistance > 0.0f ? cameraDistance / targets[i].cameraDistance : 0.0f;
        const float angleFactor = targets[i].angle != 0.0f ? angle / targets[i].angle : 0.0f;
        const float threat = getThreatFactor(targets[i].object);
        float score = distanceFactor * unknown_744 + cameraFactor * unknown_748 + angleFactor * unknown_74c
            + threat * unknown_750;
        if (isCurrentPlayer() && targets[i].object->isHuman() && !isInAVehicle() && getWeapon()->isMelee()
            && canMelee(targets[i].object))
            score += score;
        if (!best || score > bestScore) {
            bestScore = score;
            best = targets[i].object;
        }
    }
    return best;
}

// Difference (canSeeTarget): block order. Compiled with -fno-early-inlining, which
// puts the vehicle tests out of line as in retail; testing the arguments with one
// condition around the whole body then places the first "return false" correctly.
// Open: the order of the blocks for the target's position, the white and red
// colours of the line (retail builds them in two separate blocks), and
// getInstance(), which retail calls once and expands once. Tried: nested, negated
// and helper forms of the vehicle test, five forms of the visibility test, twelve
// forms of the line colour, five of the circle position.
bool Character::canSeeTarget(LevelObject *object)
{
    bool visible = false;
    if (!object || (object->isHuman() && static_cast<Character *>(object)->unknown_6df))
        return visible;

    if (!isCurrentPlayer() && FactionsManager::getInstance()->isActive(faction)) {
        for (LevelObject *other = manager->GetFirst(0); other; other = other->next) {
            if (other == this || !other->isHuman())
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

    Vector3 eye;
    if (!isCurrentPlayer() && isInAVehicle())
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
    if (!isCurrentPlayer() && isInAVehicle())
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

// Difference (slowToStop): with VECTOR_SUM_OUT_OF_LINE defined and
// -fno-tree-dominator-opts the size and all but 8
// instructions agree once registers are ignored; without it GCC threads the test
// "found == end" out of the search loop (1968 bytes against 1976). Retail keeps
// the search result in r3, here it takes r6 and shifts the other registers.
// Tried: the search written in the function, as a helper on links and on an
// iterator class, the order of the three comparisons, and eight option sets.
extern bool gDebugIntersectionQueue;

namespace GS3DStuff {
extern float s_dt;
void drawBox(Vector3 center, const glitch::video::SColor &color);
}

inline void *operator new(size_t, void *memory) throw() { return memory; }

namespace std {
// Linked list of the retail GCC C++ library; only the members used here.
struct _List_node_base {
    void hook(_List_node_base *position);
    void unhook();

    _List_node_base *next;
    _List_node_base *previous;
};
}

// Names inferred: the drivers that wait at one intersection.
struct IntersectionQueue : public std::_List_node_base {
    struct Node : public std::_List_node_base {
        Character *driver;
    };

    void push_back(Character *driver)
    {
        Node *node = static_cast<Node *>(operator new(sizeof(Node)));
        new (&node->driver) Character *(driver);
        node->hook(this);
    }

    void erase(std::_List_node_base *node)
    {
        node->unhook();
        operator delete(node);
    }

    unsigned char unknown_08[16];
};

struct IntersectionLayer {
    unsigned char unknown_00[12];
    unsigned short *intersections;
    unsigned short *intersectionsEnd;
    unsigned char unknown_14[8];
};

struct IntersectionMgr {
    size_t getQueueCount() const { return queuesEnd - queues; }

    IntersectionQueue *queues;
    IntersectionQueue *queuesEnd;
};

// Names inferred.
struct DriverIterator {
    explicit DriverIterator(std::_List_node_base *node) : node(node) {}
    Character *&operator*() const { return static_cast<IntersectionQueue::Node *>(node)->driver; }
    DriverIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const DriverIterator &other) const { return node == other.node; }
    bool operator!=(const DriverIterator &other) const { return node != other.node; }

    std::_List_node_base *node;
};

inline DriverIterator findDriver(DriverIterator first, DriverIterator last, Character *const &driver)
{
    while (first != last && !(*first == driver))
        ++first;
    return first;
}

void Character::slowToStop(bool approaching)
{
    PhysicAttributes::Ground *ground = physicAttributes->ground;
    const Vector3 position = vehicle->GetPosition();
    const Vector3 front = vehicle->GetFront();
    const float vehicleLength = getVehicle()->unknown_328;
    const Vector3 delta = ground->unknown_60 - translated(position, scaled(scaled(front, vehicleLength), 0.5f));
    const float distance = delta.getLength() / 100.0f;
    const float speed = vehicle->forwardSpeed;

    if (physicAttributes->unknown_91) {
        if ((speed > 0.5f || distance > 0.5f) && delta.dotProduct(vehicle->GetFront()) > 0.0f) {
            if (speed >= distance)
                vehicle->brake(glitch::core::clamp((speed - distance) * 30.0f / (unsigned int)GS3DStuff::s_dt, 0.0f, 1.0f));
            else
                vehicle->accelerate(glitch::core::clamp((distance - speed) * 30.0f / (unsigned int)GS3DStuff::s_dt, 0.0f, 1.0f));
        } else if (speed > 0.1f) {
            vehicle->brake(1.0f);
        } else {
            physicAttributes->unknown_91 = false;
            setProperty(76, 0);
            hasDestination(false);
        }
    } else if (approaching) {
        if (speed > 40.0f) {
            if (distance < 250000.0f)
                vehicle->brake(0.5f);
            else if (distance < 2000000.0f)
                vehicle->brake(((distance - 360000.0f) / -1640000.0f + 1.0f) * 0.5f);
        } else {
            setProperty(76, 0);
        }
    } else if ((speed > 0.5f || distance > 0.5f) && delta.dotProduct(vehicle->GetFront()) > 0.0f) {
        if (speed >= distance)
            vehicle->brake(glitch::core::clamp((speed - distance) * 30.0f / (unsigned int)GS3DStuff::s_dt, 0.0f, 1.0f));
        else
            vehicle->accelerate(glitch::core::clamp((distance - speed) * 30.0f / (unsigned int)GS3DStuff::s_dt, 0.0f, 1.0f));
        if (gDebugIntersectionQueue)
            glf::Console::Println("%s speed: %f length: %f\n", getIdString().c_str(), speed, distance);
    } else if (ground->unknown_6c.value != -1) {
        const TriangleUID &triangle = ground->unknown_6c;
        IntersectionMgr &manager = reinterpret_cast<IntersectionMgr &>(gPhysicMgr);
        IntersectionLayer &layer = reinterpret_cast<IntersectionLayer *>(gPhysicMgr.segments[triangle.segment].layers)[triangle.layer];
        const int edge = triangle.triangle;
        if (layer.intersections == layer.intersectionsEnd)
            return;
        const unsigned int index = layer.intersections[edge];
        if (index >= manager.getQueueCount())
            return;
        IntersectionQueue &queue = manager.queues[index];
        DriverIterator found = findDriver(DriverIterator(queue.next), DriverIterator(&queue), this);
        if (queue.next != &queue && DriverIterator(queue.next) == found) {
            if (gDebugIntersectionQueue) {
                glf::Console::Println("%s can pass intersection %i\n", getIdString().c_str(), layer.intersections[triangle.triangle]);
                GS3DStuff::drawBox(vehicle->GetPosition() + Vector3(0.0f, 0.0f, 300.0f), glitch::video::SColor(0, 255, 0, 255));
            }
            setProperty(76, 0);
            return;
        }
        if (found == DriverIterator(&queue)) {
            if (gDebugIntersectionQueue)
                glf::Console::Println("%s is added in wait queue for intersection %i\n", getIdString().c_str(), layer.intersections[triangle.triangle]);
            queue.push_back(this);
            physicAttributes->intersectionQueue = &queue;
            physicAttributes->intersection = layer.intersections[triangle.triangle];
            physicAttributes->isQueued = true;
            vehicle->brake(1.0f);
            return;
        }
        if (gDebugIntersectionQueue) {
            glf::Console::Println("%s is waiting at intersection %i\n", getIdString().c_str(), layer.intersections[triangle.triangle]);
            GS3DStuff::drawBox(vehicle->GetPosition() + Vector3(0.0f, 0.0f, 300.0f), glitch::video::SColor(255, 0, 0, 255));
        }
        vehicle->brake(1.0f);
    }
}

// Difference (equipWeapon): with --param large-unit-insns=0 --param
// inline-unit-growth=0 the size is equal and only the order of two of the blocks
// that hold the second half of a 64-bit state test differs: retail puts the block of
// state 0x80000 last. Tried: helpers for each subset of the four states, nested
// tests, and the preamble of every other Character file.
// Round 11: 3. 140 forms of the four tests (helpers early and late, local bools, nested tests) keep the order.
// The block of 0x80000 would need the lowest estimate of the four, below 6 percent.
// Names inferred.
inline bool isChangingVehicleState(const Character *character)
{
    if (character->hasState(0x80000000ULL) || character->hasState(0x100000000ULL) || character->hasState(0x200000000ULL))
        return true;
    return false;
}

inline bool isInFirstMoveState(const Character *character)
{
    if (character->hasState(0x80000ULL))
        return true;
    return false;
}

void Character::equipWeapon(Weapon *weapon, bool animate, bool lower)
{
    if (GameObjectManager::isCritter(this) || !weapon || weapon->isVehicleMounted())
        return;
    const bool swapped = hasState(STATE_IN_VEHICLE) && vehicleDoor == 0 && !(GameObjectManager::sGom.groups[vehicle->metatype].kind == 5 || vehicle->metatype == 5) && !GameObjectManager::isBoat(vehicle->metatype) && !GameObjectManager::isJetpack(vehicle->metatype);
    glitch::scene::ISceneNode *second = 0;
    glitch::scene::ISceneNode *main = 0;
    if (weapon->getWeaponType() != 1) { main = weapon->model ? weapon->model : weapon->sceneNode.get();
    if (weapon->isDouble()) second = weapon->secondModel ? weapon->secondModel : weapon->unknown_160;
    }
    if (swapped) {
        attachWeaponToHand(otherHandNode, main);
        attachWeaponToHand(handNode, second);
    } else {
        attachWeaponToHand(otherHandNode, second);
        attachWeaponToHand(handNode, main);
    }
    AnimationManager::getInstance()->getCombatAnimList(*this, *weapon);
    unknown_a54 = true;
    weapon->unknown_a8 = 0.0f;
    if (lower)
        aimingTimer = 0;
    if (!animate || isDead() || unknown_778 || isFallenDown || unknown_77d || unknown_77e || (unknown_8fa && busted) || unknown_af2)
        return;
    if (isCovered()) {
        if (aimingTimer) {
            const int animation = getAimAnimation();
            if (AnimationManager::getInstance()->getAnimation(animations, animation) > 0)
                setAnimationSet(1, animation, 1.0f, 125.0f);
        } else {
            moveCovered(0.0f, 0.0f);
        }
        return;
    }
    if (!unknown_554 && !(vehicle && hasState(STATE_IN_VEHICLE) && !isInTurret())) { if (isChangingVehicleState(this)) return;     updateSubAnimation();
    if (!isInFirstMoveState(this) && !hasState(0x200000ULL) && !hasState(0x100000ULL) && !hasState(0x400000ULL))
        setMoveAnimation(0.0f, rotatesClockwise);
    if (aimingTimer)
        lowerWeapon(true);
 }
}
