// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character functions in which retail calls the vector operators out of line.
#define VECTOR_SUM_OUT_OF_LINE
#include "CharacterInternal.h"

void Character::useWeapon()
{
    if (Player::s_player->unknown_b70)
        return;
    if (!canAttack() && !isCurrentMainAnimation(119))
        return;
    Weapon *weapon = getWeapon();
    if (isCurrentPlayer() && !isInSnipingHUD() && weapon->hasSpecialHUD()) {
        unknown_9f4 = GetPosition() + CameraManager::getInstance()->camera->getDirection();
        unknown_a07 = true;
        if (unknown_554 && isCovered())
            vehicleFlags &= ~64;
    } else if (isInSnipingHUD() || !IsVisible() || (isInAVehicle() && vehicle->turretWeapon)) {
        shoot(weapon);
    } else if (unknown_554 && isCovered()) {
        if (weapon->clip > 0) {
            unknown_a07 = true;
            vehicleFlags &= ~64;
        }
    } else if (isInAVehicle()) {
        if ((isInTurret() && readyToShoot) || isCurrentMainAnimation(178) || isCurrentMainAnimation(205))
            unknown_a07 = true;
        else
            setAnimation(getAimAnimation(), 1.0f, 125, onAnimationEnd, false);
    } else if (readyToShoot) {
        unknown_a07 = true;
    }
    setAimingTimer();
}

// Name inferred: whether a shot was fired too recently to move along cover.
inline bool hasJustShot(const Character *character)
{
    return !(currentTime() >= character->lastShotTime + 300);
}

void Character::moveCovered(float direction, float speed)
{
    if (!isCovered() || unknown_aad || isCurrentMainAnimation(150))
        return;
    if (hasJustShot(this))
        return;
    if (isCurrentMainAnimation(144) && !isAnimationEnded(true))
        return;
    float scale = calculateScale(speed);
    int animation;
    if (isCurrentMainAnimation(1)) {
        unknown_555 = true;
        scale = 1.0f;
        animation = coverFacingLeft ? 82 : 84;
    } else {
        if (speed >= 0.8f) {
            Vector3 heading(0.0f, 0.0f, 0.0f);
            const float half = (direction - 3.14159265f) * 0.5f;
            const float sine = sinf(half);
            glitch::core::quaternion rotation(sine * 0.0f, sine * 0.0f, sine * 1.0f, cosf(half));
            heading = rotation * unknown_598;
            heading.Z = 0.0f;
            heading.normalize();
            const float alignment = heading.dotProduct(unknown_580);
            if (alignment > 0.93969262f) {
                if (isCurrentPlayer())
                    static_cast<Player *>(this)->unknown_20c();
                return;
            }
            if (alignment < -0.93969268f) {
                if (isCurrentPlayer())
                    static_cast<Player *>(this)->unknown_20c();
                return;
            }
        }
        if (speed > 0.0f) {
            if (isCurrentPlayer())
                updateCoverMovementDirection(direction);
            animation = coverFacingLeft ? 216 : 218;
        } else {
            unknown_557 = true;
            scale = 1.0f;
            animation = coverFacingLeft ? 82 : 84;
        }
    }
    setAnimation(animation, scale, 125, onAnimationEnd, false);
}

void Character::move(float direction, float speed)
{
    if (hasState(0x80000000ULL) || hasState(0x100000000ULL))
        return;
    if (unknown_554) {
        if (isCovered())
            moveCovered(direction, speed);
        return;
    }
    if (isHurdling || isClimbing || unknown_778) {
        if (speed == 0.0f) {
            stateFlags &= ~0x780001ULL;
            if (!aimingTimer)
                rotatesClockwise = true;
            stopSprinting();
        }
        return;
    }
    if (AnimationManager::isFullAnimation(mainAnimation.clip.id) && isCurrentMainAnimation(142)) {
        if (kickState != -1 && !unknown_6eb)
            return;
    }
    if (isCurrentMainAnimation(119) && !mainAnimation.clip.unknown_02)
        return;
    isMeleeFlinching = false;
    isMeleeing = false;
    if (isCurrentPlayer())
        Player::s_player->resetMeleeZoom();
    kicksLeft = 0;
    flinchVariant = -1;
    unknown_5fc = -1;
    if (speed == 0.0f) {
        stateFlags &= ~0x780001ULL;
        if (!aimingTimer)
            rotatesClockwise = true;
        stopSprinting();
    } else {
        if (!hasState(1ULL) && aimingTimer)
            rotatesClockwise = __builtin_fabsf(direction) < 1.57079637f;
        stateFlags |= 1ULL;
        if (!isLockedToTarget() || isInDeepWater() || getWeapon()->isMelee() || canRotate(direction, speed, 0.01f)) {
            const glitch::core::quaternion rotation = calculateRotation(direction, speed);
            getSceneNode()->setRotation(rotation);
        }
    }
    setMoveAnimation(speed, rotatesClockwise);
}

void Character::rushTarget()
{
    setTurnTowardPoint(target->GetPosition());
    const float distance = (GetPosition() - target->GetPosition()).getLength();
    const float snap = getWeapon() ? (float)getWeapon()->getMeleeSnapDistance() : 125.0f;
    if (snap < distance || snap > distance) {
        const Vector3 direction = difference(GetPosition(), target->GetPosition()).normalize();
        b2Fixture *fixture = 0;
        if (TestRay(translated(target->GetPosition(), Vector3(0.0f, 0.0f, 50.0f)), scaled(direction, snap), false, false,
                true, true, 0, 0, &fixture, 0)) {
            SetPosition(target->GetPosition() + direction * snap);
        } else if (!fixture || fixture->body->type != 0) {
            SetPosition(target->GetPosition() + direction * snap);
        }
    }
    if (target->isHuman() && static_cast<Character *>(target)->unknown_625) {
        static_cast<Character *>(target)->unknown_625 = false;
        static_cast<Character *>(target)->resetMass();
    }
}

void Character::triggerExitVehicle(bool thrown, bool falling)
{
    if (!unknown_8f9)
        return;
    const int door = vehicleDoor;
    if (door != -1) {
        const int seat = vehicle->getDoorSeat(door);
        const int otherSeat = vehicle->getDoorCloseIndex(door);
        b2Fixture *obstacle = 0;
        b2Fixture *otherObstacle = 0;
        if (seat != -1 && !vehicle->isDoorBlocked(seat, this, &obstacle, 0)) {
            const int otherDoor = vehicle->getSeatDoor(otherSeat);
            // __builtin_expect: retail places the change of seats at the end of
            // the function; the plain condition places it here.
            if (otherDoor != -1 && __builtin_expect(vehicle->isDoorBlocked(otherSeat, this, &otherObstacle, 0), 0)) {
                vehicle->swapSeats(door, otherDoor, true);
            } else {
                LevelObject *object = 0;
                if (obstacle)
                    object = obstacle->body->cover->object;
                if (otherObstacle)
                    object = otherObstacle->body->cover->object;
                if (!object || !object->isHuman()) {
                    moveOutOfVehicle();
                    teleportToNearestTriangle(1);
                    return;
                }
            }
        }
    }
    aiSetVehicle(vehicle);
    if (!(vehicle->isInWater() && GameObjectManager::sGom.groups[vehicle->metatype].kind != 6)
        && (falling || vehicle->getSpeed() > 18.0f || (vehicle->isAirborne() && vehicle->getHeight() >= 400.0f))) {
        vehicleFlags |= 8;
    } else {
        vehicleFlags |= 4;
        if (thrown && vehicle->unknown_7d8 && !vehicle->isOnWater())
            stateFlags |= STATE_THROWN_OUT;
        unknown_620 = true;
    }
    stateFlags &= ~STATE_IN_VEHICLE;
    if (hasState(STATE_DRIVING))
        stateFlags &= ~STATE_DRIVING;
    teleportShapeToVehicle();
}

void Character::debug()
{
    if (unknown_730) {
        const Vector3 right = GetRight();
        const Vector3 front = GetFront();
        const glitch::core::CMatrix4<float> &transformation = sceneNode->getAbsoluteTransformation();
        const Vector3 up(transformation.M[8], transformation.M[9], transformation.M[10]);
        Vector3 position = LevelObject::GetPosition();
        position.Z += 100.0f;
        {
            Vector3 end;
            end = Vector3(position.X + right.X * 300.0f, position.Y + right.Y * 300.0f, position.Z);
            GS3DStuff::draw3DLineBuffered(position, end, glitch::video::SColor(255, 0, 0, 255));
            end = Vector3(position.X + front.X * 300.0f, position.Y + front.Y * 300.0f, position.Z);
            GS3DStuff::draw3DLineBuffered(position, end, glitch::video::SColor(0, 255, 0, 255));
            end = Vector3(position.X + up.X * 300.0f, position.Y + up.Y * 300.0f, position.Z + up.Z * 300.0f);
            GS3DStuff::draw3DLineBuffered(position, end, glitch::video::SColor(0, 0, 255, 255));
        }
        if (aiDestination) {
            const Vector3 start = translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f));
            const Vector3 end = translated(aiDestination->GetPosition(), Vector3(0.0f, 0.0f, 50.0f));
            GS3DStuff::draw3DLineBuffered(start, end, glitch::video::SColor(255, 255, 255, 255));
        }
        if (followTarget) {
            const Vector3 start = translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f));
            const Vector3 end = translated(followTarget->GetPosition(), Vector3(0.0f, 0.0f, 50.0f));
            GS3DStuff::draw3DLineBuffered(start, end, glitch::video::SColor(255, 255, 255, 255));
        }
        GS3DStuff::drawCircle(translated(destination, Vector3(0.0f, 0.0f, 50.0f)), 50.0f, 360, glitch::video::SColor(255, 255, 255, 255));
        if (aimingTimer) {
            {
                const Vector3 start = GetPosition() + Vector3(0.0f, 0.0f, 50.0f);
                const Vector3 end = GetPosition() + unknown_98c * 1000.0f + Vector3(0.0f, 0.0f, 50.0f);
                GS3DStuff::draw3DLineBuffered(start, end, glitch::video::SColor(255, 255, 255, 255));
            }
            {
                const Vector3 start = GetPosition() + Vector3(0.0f, 0.0f, 50.0f);
                const Vector3 end = GetPosition() + unknown_998 * 1000.0f + Vector3(0.0f, 0.0f, 50.0f);
                GS3DStuff::draw3DLineBuffered(start, end, glitch::video::SColor(255, 255, 255, 255));
            }
        }
    }
    if (unknown_73a)
        debugWeaponDraw();
    if (unknown_73c)
        debugSweetSpot();
    if (unknown_73d)
        debugFollowPath();
    if (unknown_73f)
        debugGuard();
    if (unknown_740)
        debugPathFinding();
}

// Name inferred.
static inline Vector3 interpolated(const Vector3 &start, const Vector3 &end, float amount)
{
    Vector3 delta(end);
    delta.X -= start.X;
    delta.Y -= start.Y;
    delta.Z -= start.Z;
    delta *= amount;
    return translated(start, delta);
}

// Name inferred. Retail compares the index first, which this getter reproduces.
static inline int getPathLength(const PhysicAttributes *attributes)
{
    return attributes->unknown_58;
}

// Draws the found path: optionally the triangles that it crosses, its segments, both destinations
// and the current position on it.
void Character::debugPathFinding()
{
    if (!physicAttributes)
        return;
    if (physicAttributes->unknown_30.expandedSize()) {
        int i = physicAttributes->unknown_5c;
        Vector3 last = GetPosition();
        for (; i < getPathLength(physicAttributes); ++i) {
            if (unknown_73e) {
                Vector3 first;
                Vector3 second;
                Vector3 third;
                const TriangleUID &uid = reinterpret_cast<TriangleUID &>(physicAttributes->unknown_30[i]);
                const HeightmapSegment &segment = gPhysicMgr.segments[uid.segment];
                const unsigned short *vertices = segment.layers[uid.layer].triangles[uid.triangle].vertices;
                first = segment.vertices[vertices[0]].getPosition();
                second = segment.vertices[vertices[1]].getPosition();
                third = segment.vertices[vertices[2]].getPosition();
                first += Vector3(0.0f, 0.0f, 50.0f);
                second += Vector3(0.0f, 0.0f, 50.0f);
                third += Vector3(0.0f, 0.0f, 50.0f);
                GS3DStuff::draw3DLineBuffered(first, second, glitch::video::SColor(0, 0, 255, 255));
                GS3DStuff::draw3DLineBuffered(second, third, glitch::video::SColor(0, 0, 255, 255));
                GS3DStuff::draw3DLineBuffered(third, first, glitch::video::SColor(0, 0, 255, 255));
            }
            Vector3 point;
            point = physicAttributes->GetPathPos(i, GetPosition(), true);
            GS3DStuff::draw3DLineBuffered(translated(last, Vector3(0.0f, 0.0f, 50.0f)), translated(point, Vector3(0.0f, 0.0f, 50.0f)),
                glitch::video::SColor(255, 255, 0, 255));
            last = point;
        }
        GS3DStuff::draw3DLineBuffered(translated(last, Vector3(0.0f, 0.0f, 50.0f)),
            translated(physicAttributes->pathDestination, Vector3(0.0f, 0.0f, 50.0f)), glitch::video::SColor(255, 255, 0, 255));
    }
    GS3DStuff::draw3DLineBuffered(translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f)),
        translated(destination, Vector3(0.0f, 0.0f, 50.0f)), glitch::video::SColor(0, 0, 255, 255));
    GS3DStuff::draw3DLineBuffered(translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f)),
        translated(driveDestination, Vector3(0.0f, 0.0f, 50.0f)), glitch::video::SColor(128, 0, 128, 255));
    GS3DStuff::drawPoint(driveDestination, 0.0f, 10.0f, glitch::video::SColor(0, 0, 255, 255));

    Vector3 start;
    Vector3 end;
    if (physicAttributes->unknown_58 > 0) {
        if (physicAttributes->unknown_5c == 0)
            start = translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f));
        else
            start = translated(physicAttributes->GetPathPos(physicAttributes->unknown_5c - 1, GetPosition(), true), Vector3(0.0f, 0.0f, 50.0f));
        end = translated(physicAttributes->GetPathPos(physicAttributes->unknown_5c, GetPosition(), true), Vector3(0.0f, 0.0f, 50.0f));
    } else if (path && path->getWaypointCount() > 0) {
        if (physicAttributes->unknown_5c == 0)
            start = GetPosition() + Vector3(0.0f, 0.0f, 50.0f);
        else
            path->getWaypoint(physicAttributes->unknown_5c - 1, start);
        path->getWaypoint(physicAttributes->unknown_5c, end);
        start += Vector3(0.0f, 0.0f, 50.0f);
        end += Vector3(0.0f, 0.0f, 50.0f);
    }
    GS3DStuff::drawPoint(interpolated(start, end, physicAttributes->unknown_60), 0.0f, 10.0f, glitch::video::SColor(255, 255, 0, 255));
}

// The first slots are not known; only those that getAttackableTarget() uses are named.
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

// Turns a vector into a direction of length one. Name inferred.
// Two stand-ins, both fitted. "used" stands for the other callers in retail's file: GCC expands this copy only after it has estimated the
// branches. The result has no user here and its type is not known. It is the one branch hint of getAttackableTarget(): a constant
// other than 0 and 1 counts as an unlikely return, so the block with the square root gets 45 percent, which retail's
// block order needs (without a result it gets 39 and the function 2,352 bytes).
__attribute__((used)) inline int normalizeDirection(Vector3 &vector)
{
    float length = vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
    if (length != 0.0f) {
        length = 1.0f / __builtin_sqrtf(length);
        vector.X *= length;
        vector.Y *= length;
        vector.Z *= length;
        return 3;
    }
    return 0;
}

// The function stands in this file because GCC orders the operands of one product in the loop (+0x450) as in retail only if another
// function here uses difference() as well; rushTarget() does. The position is copied by components and the index is declared in front of
// the best score, which gives retail's stack slots and registers.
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
            Vector3 toObject = difference(object->GetPosition(), origin);
            normalizeDirection(toObject);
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
