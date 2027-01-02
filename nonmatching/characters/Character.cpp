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

// Difference: 57 of 220 words, first at +0x48. Size and order of the blocks are right. Left: the registers of the
// group lookup (retail r3 for the groups and r1, ip for the two iterators; here r2, r3, r1), and with them the
// order of the compare at the merge (retail: end, begin). Attempts in round 9: 3. Round 11: 6, so the limit is
// reached: the driver test as two nested tests, the filter as nested blocks with one "continue", seven forms of
// isCop, late helpers for every condition. Next: what gives the two iterators their SSA numbers.
// Rounds 21 and 22 (22: 3 attempts, 140 forms): 181 instead of 159 of 216 instructions equal, all with the shape of
// retail. The result of the first two tests is a named flag, occupied, and the group test first takes the first member or -1.
// Left: two registers are exchanged (retail r2 for doorCount and r1 for begin) and the compare at the merge. Its operands
// are two PHI nodes of PRE, and GCC puts the smaller SSA version first; retail's end has the smaller one. Tried
// without gain: helpers for the flag, the driver, the kind of vehicle and the view test, one condition for both
// "continue", and 48 combinations of other spellings; separate tests of field_184 and isDead() change the block order.
// Round 23, three attempts (148 forms), no gain that is kept: isCop() and this helper mixed at the four calls, with begin or end read
// first, and 50 combinations of other spellings. Reading end first at the second call gives 185 equal instructions, but
// then begin is loaded before end, which retail does not do.
// Round 24, three attempts (144 forms), no gain in words; the function rests. With begin and end as a std::vector<int> the code is
// one instruction short. The compare at the merge is solved: if PRE finds enough released names, they come in falling order and
// end gets the smaller one. That needs inline functions for the group, for the test of an object, for the tagged vehicle,
// for the player's driver and for the metatype (versions 136 and 71 instead of 137 and 153; build/workers/w01/r24/c3_30.cpp).
// The registers r1 and r2 of doorCount and begin stay exchanged in all forms.
// Name inferred.
static LevelObject *getLastVehicle(const Character *character)
{
    return character->lastVehicle;
}

// GameObjectManager::isCop() in another form, which is closer to retail in this function. Name inferred.
static inline bool isCopKind(int metatype)
{
    const GameObjectManager::Group &group = GameObjectManager::sGom.groups[metatype];
    const int value = group.begin == group.end ? -1 : *group.begin;
    return value >= 0;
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
                const bool occupied = (candidate->doorCount > 0 && candidate->doors[0].user)
                    || (candidate->taggedBy && isCopKind(candidate->taggedBy->metatype));
                if (occupied && (isCopKind(metatype) || unoccupied || candidate->getDriver() == Player::s_player))
                    continue;
                if (isCopKind(metatype) && !isCopKind(candidate->metatype))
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
// Round 14: 5 attempts, no gain. Causes, from -fdump-rtl-bbro-details: in both pairs retail takes the block that is
// found later first. The missing driver has the estimate 0 and the state test 23. It becomes 30, and the
// second pair is right, when the block after the driver test contains a call while GCC estimates it (a late helper
// for the kind of vehicle), but that helper then stays a call, because it runs less than once in ten calls. The
// first pair stays a tie of 134. Tried: 8 forms of the driver test and 4 of the state tests, 17 and 30 forms of
// the vehicle kind, 18 of the damage, 30 of the nesting of the speed tests.
// Round 15: 1 attempt, 19 forms: the guards stored in a bool (both polarities), each guard on its own, two separate
// tests in place of else for both damage values, and bools for the first direction, the driver and the water test.
// Six of them change nothing, the others make more words differ.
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

// Difference (getAttackableTarget): 38 of 583 words, first at +0x88. The size and the instructions are retail's.
// Left: the two blocks that scale a vector (+0x8b8 and +0x8e8) are exchanged, and with them some registers of
// the loop (s17, s18, s19, s23).
// Round 13: 3 attempts (36 forms of the tests in the loop, 27 and 24 forms of the normalisation). Cause
// of the former 20 bytes, from -fdump-rtl-bbro-details: the block with sqrtf in the loop had the frequency 331 and
// the call in it 166, and a block is split unless both lie on one side of 180.
// Round 14: 4 attempts. A copy of the vector that is returned from inside the block gives 176 and 88, and retail's
// size. 24 forms with a late square root or scaling, 24 forms of the helper's results, and 36 forms of its
// parameter and its use: the order of the two blocks stays.
// Round 15: 6 attempts, so the limit is reached. Found: a hint that the first vector has the length zero puts every
// block in retail's place (65 to 73 words, only registers differ). Copying the position by components gives retail's
// stack slots, and declaring the index before bestScore gives retail's r5 and r7. Without the hint both together
// cost other registers (72 words). The registers say what retail's estimates are: the block with sqrtf in the
// loop near 430, the one before the loop from 76 to 179. One late helper for both normalisations gives 395 and 175 if
// the loop body has 1,014, but then the second test of each minimum has 507 and must stay below 450. Forms of
// the minimum (by value, by reference, with the distance) did not lower it. Next: what does.
// Round 16: 3 attempts. The first vector needs no hint: with its scaling written out, the position copied by
// components and the early index, its estimate is 131 and its registers are retail's. Only the block in the loop is
// wrong. It needs a share between 0.424 and 0.45 of the 849 in front of it: the call half must reach 180, and at 0.5 the
// block moves into the main path (2328 bytes; then all registers are retail's). Written-out results of the test give
// 0.5, a plain test 0.29 (2352 bytes), a return behind a zero length in a late function 0.39, which is 331 and 166
// (2352 bytes, one tail copied too often). With 923 in place of 849 the last form would reach 180. 44 forms tried.
// Tried before: "attackable = false" instead of "continue" for the objects of flag 8 (it moves the update of the
// smallest distance), orders and forms of all conditions, both loops, the minimum updates, the vector
// normalisation, and the compiler options for block order.
// Only the slots that are used here are known.
// Round 17: 4 attempts, no better. "continue" for the candidate that is passed over is estimated at 50 percent and
// changes nothing. The block with the square root in the loop needs 360 to about 400 of 849. A function that only tests
// the length and returns written-out results gives 331 (2352 bytes) or 849 (2328 bytes), 18 forms. When the test of
// isTargetable() and isDestroyed() sets a flag in place of "continue", the loop body has 1014 in place of 849 and this
// block is right (395), but the three minimum blocks change their order: 340 words, and 74 with a late
// function for the comparison of the first minimum. 30 forms of the minima, none better.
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

// Name inferred. "used" stands for the other callers in retail's file: GCC expands this copy only after it has
// estimated the branches. The return inside the block lowers the estimate of that block to 0.21.
__attribute__((used)) inline Vector3 normalizeDirection(Vector3 vector)
{
    float length = vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
    if (length != 0.0f) {
        length = 1.0f / __builtin_sqrtf(length);
        vector.X *= length;
        vector.Y *= length;
        vector.Z *= length;
        return vector;
    }
    return vector;
}

LevelObject *Character::getAttackableTarget()
{
    Vector3 direction;
    Vector3 origin;
    if (isCurrentPlayer()) {
        direction = CameraManager::getInstance()->getCamera()->getTarget()
            - CameraManager::getInstance()->getCamera()->getPosition();
        const float length = direction.getLengthSQ();
        if (length != 0.0f) {
            const float scale = 1.0f / __builtin_sqrtf(length);
            direction.X *= scale;
            direction.Y *= scale;
            direction.Z *= scale;
        }
        origin = CameraManager::getInstance()->getCamera()->getPosition();
    } else {
        direction = GetFront();
        origin = GetPosition();
    }
    const Vector3 place = GetPosition();
    const Vector3 position(place.X, place.Y, place.Z);

    std::vector<MyTarget, GameAllocator<MyTarget> > targets;
    float cameraDistance = 0.0f;
    float distance = 0.0f;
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
            const Vector3 toObject = normalizeDirection(object->GetPosition() - origin);
            const float objectAngle = 1.0f - glitch::core::clamp(direction.dotProduct(toObject), -1.0f, 1.0f);
            if (angle == 0.0f || objectAngle < angle)
                angle = objectAngle;
            targets.push_back(MyTarget(object, objectDistance, objectCameraDistance, objectAngle));
        }
    }

    int i = 0;
    float bestScore = 0.0f;
    LevelObject *best = 0;
    for (; i < targets.expandedSize(); ++i) {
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
