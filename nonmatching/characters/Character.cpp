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

// Difference: 22 of 119 words differ, first at +0xc4.
// Only the fallDown block differs in position; retail puts it at the end.
// Tried: helpers for both conditions and nested forms.
// Reason (bbro dump): the edge to the fallDown block has 1160, the one to setTurnTowardPoint 647, and the
// larger comes first. With "== 2 ||" (28 percent) the order is right, but then GCC puts the fallDown block
// in line. Attempts in round 8: 4 (exchanged branches, named flags in both senses).
// Round 9, 1 attempt: late helpers ("used") for the health test and for the whole condition, no change.
void Character::meleeFlinch(Character *source)
{
    if (!isInAVehicle() && !isFallenDown) {
        if (isCurrentPlayer() && ((stateFlags & STATE_IDLE) != 0 || hasAttacked(500))) {
            applyDamage(0, 14, 0, -1);
            return;
        }
        {
        if (!isCurrentPlayer())
            setTurnTowardPoint(source->GetPosition());
        if (!GameObjectManager::isCritter(this)) {
            if (source->faction == 6)
                AnimationManager::getInstance()->switchAnimations(*this, animations, AnimationManager::getInstance()->getAnimationSet(116));
            else
                AnimationManager::getInstance()->switchAnimations(*this, animations, AnimationManager::getInstance()->getAnimationSet(source->getWeapon()->animationSet));
        }
        flinchVariant = source->kickState;
        if (flinchVariant != 2 && fallHealth <= getHealth()) {
        setAction(71, flinchVariant + 120);
        isMeleeFlinching = true;
        } else {
        setAction(70, 122);
        fallDown();
        isMeleeFlinching = false;
        }
        }
    }
}

// Difference: 95 of 265 words differ, first at +0x18. All words are right apart from the place of one
// block: the test of the driver (retail +0x2f8) stands before the actor block here and after the turret
// block in retail. The bbro dump gives it the frequency 781 and the turret block 780; retail needs at
// most 780. Attempts in round 9: 6, so the limit is reached: isTurretDoor inside the turret loop (fixes
// that loop), nested occupant tests and a getter for the door count (fix the seat loop), eleven forms
// of the driver test, ten forms of the block before it.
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

// Difference: size 816, retail 812. With -fno-rerun-cse-after-loop the size is exact and 19 of 203 words
// differ: retail keeps the zero of the three null arguments and of "unknown_af5 = false" in one
// register (r8) across the call, here they are two. Without the flag, the second CSE pass reuses
// toTriangle as the null pointer of the last argument, which costs the other 4 bytes.
// Attempts in round 9: 6, so the limit is reached: a difference that copies its left side first, the
// zero vectors through a reference and y before x, a ternary for the object (each of these fixed a
// part), then forms of the path-finding test, of the result and of the two optional arguments.
// Names inferred.
inline Vector3 copiedDifference(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

inline void setZero(b2Vec2 &vector)
{
    vector.y = 0.0f;
    vector.x = 0.0f;
}

void Character::setDestination(const Vector3 &position, int radius, bool findPath, bool toTriangle, bool unknown)
{
    if (g_disablePathFinding)
        findPath = false;
    b2Fixture *fixture = 0;
    if (findPath
        && (toTriangle
            || (!TestRay(translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f)), copiedDifference(position, GetPosition()), false, false, true, true, 0, 0,
                    &fixture, 0)
                && fixture && fixture->body->type == 0))) {
        PhysicAttributes *attributes = physicAttributes;
        const bool driving = hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING);
        if (attributes->ComputeShortestPath(0, driving, 0, driving ? static_cast<LevelObject *>(getVehicle()) : this, 0,
                toTriangle ? 0 : &position, 0, toTriangle ? &destinationTriangle : 0, unknown, false, -1)) {
            unknown_af5 = false;
        } else {
            destinationSet = false;
            unknown_af5 = true;
        }
        destination = physicAttributes->pathDestination;
    } else {
        destination = position;
        physicAttributes->pathDestination = position;
        physicAttributes->unknown_85 = true;
        physicAttributes->unknown_58 = 1;
        if (!fixture) {
            physicAttributes->unknown_30.clear();
            physicAttributes->unknown_3c.clear();
            physicAttributes->unknown_54 = -1;
            physicAttributes->unknown_5c = 0;
            physicAttributes->unknown_60 = 0.0f;
            physicAttributes->unknown_64 = false;
            physicAttributes->unknown_65 = false;
            physicAttributes->unknown_66 = false;
            setZero(physicAttributes->unknown_68);
            setZero(physicAttributes->unknown_70);
            physicAttributes->unknown_84 = false;
        }
    }
    destinationRadius = radius;
    hasDestination(true);
}

// Difference: 5 of 159 words, first at +0x138. Retail has one block that sets the
// factor to 0 for a harmless object or a vehicle; here it is copied and becomes a conditional load.
// The late helper for isCop moves the block of the current player out of line, as in retail.
// Attempts in round 8: 6, so the limit is reached.
// The marked type of the character is a police officer's; name inferred.
__attribute__((used)) inline bool isPolice(const Character *character)
{
    return GameObjectManager::isCop(character->metatype);
}

float Character::getThreatFactor(LevelObject *object)
{
    float factor = 1.0f;
    if (object->getHealth() <= 25)
        factor = 0.0f;
    if (object->isHuman()) {
        Character *character = static_cast<Character *>(object);
        if (character == target && !character->isDown() && !character->isKnockedOut())
            factor *= g_NPCCurrentTargetThreatFactor * 0.01f;
        if (character->isInAVehicle())
            factor *= 0.5f;
        if (character->isCurrentPlayer()) {
            factor += factor;
            if (isPolice(this))
                factor += factor;
        }
        if (this == character->target)
            factor *= 1.8f;
        if (character->isDown())
            factor *= 0.099999994f;
        if (character->isKnockedOut())
            factor *= 0.0f;
        if (character->faction == 1)
            factor *= 0.0f;
        else
            factor *= 1.5f;
        factor -= FactionsManager::getInstance()->getReputationLevel(faction, character->faction);
    } else if ((object->info->flags & 8) || object->isVehicle()) {
        factor = 0.0f;
    }
    return factor;
}

// Difference: 2 of 98 words, first at +0x160. Retail ends the test of the stamina with a branch to the
// common code and a separate return; here the return is conditional and the branch follows.
// Attempts in round 8: 6 forms in 8 compiled variants, so the limit is reached. The local copy of s_player gives retail's early load, the negated comparison
// its condition and the named bool the position of the stamina test.
void Character::SprintManagement::Update(bool &sprinting, Character *owner)
{
    // The switch is a hint: with "if", GCC guesses that the branch with the call is
    // rare and moves it out of line, which retail does not.
    switch (sprinting) {
    case false:
        break;
    default: {
        const float used = (float(currentTime()) - float(startTime)) / float(duration);
        const Character *player = Player::s_player;
        if (!(stamina - used <= 0.0f))
            return;
        if (owner == player && static_cast<Player *>(owner)->unknown_b40 > 0)
            return;
        exhausted = true;
        stamina = 0.0f;
        sprinting = false;
        if (!stopTime)
            stopTime = Application::getTime();
        return;
    }
    }
    const bool recovering = exhausted || stamina < 1.0f;
    if (recovering) {
        const float restored = (float(currentTime()) - float(stopTime)) / float((unsigned int)unknown_0c) + stamina;
        if (restored >= 1.0f) {
            stamina = 1.0f;
            if (exhausted)
                exhausted = false;
        }
    }
}

// Difference: 43 of 146 words differ, first at +0x3c.
// Two blocks out of line are exchanged: retail has the block of STATE_DRIVING first, then
// the one that uses the door. Tried: four forms of the door, of the teleport and of the state
// test, and about 50 flags.
// Attempts in round 8: 3 ("used" getInstance and two late helpers for the door's seat), no change. The block
// of the seat has the frequency 3102 and that of STATE_DRIVING 2800; retail needs the reverse order.
// Round 9, 3 more attempts, so the limit is reached: five forms of a helper for the seat (a helper with
// a seat variable, expanded late, gives the right place but other registers: 113 words), a late helper
// for stopDriving and a late getter for the door. Retail fits a frequency of about 2550 for the seat.
void Character::moveOutOfVehicle()
{
    initializeExitVehicle(true);
    const int door = vehicle ? vehicle->getDoorSeat(vehicleDoor) : -1;
    enterVehicleInstantly = false;
    reparentToWorld(true);
    show(false);
    if (vehicle && door != -1) {
        if (glitch::scene::ISceneNode *node = vehicle->getDoorDummy(door))
            teleport(node, true);
    }
    resetCollisions();
    if (vehicle && vehicleDoor != -1)
        vehicle->setDoorUser(vehicleDoor, 0);
    stateFlags &= ~STATE_IN_VEHICLE;
    if (hasState(STATE_DRIVING)) {
        stateFlags &= ~STATE_DRIVING;
        if (vehicle)
            vehicle->stopDriving();
    }
    assignedVehicleDoor = -1;
    if (vehicle)
        vehicle->closeAllDoors();
    resetAnimationToMonitor();
    setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    setAnimation(89, 1.0f, 125, onAnimationEnd, false);
    if (vehicle)
        vehicle->mobilize();
    setVehicle(0);
    aiSetVehicle(0);
    restoreWeapon();
    finalizeExitVehicle(true);
}

// Difference: size 316, retail 320.
// With -fno-early-inlining the size is equal and only the block that selects
// animation 149 differs in position; retail puts it at the end. Tried: a switch,
// joined conditions and helpers that return the animation.
// With -fno-early-inlining: 27 of 80 words differ, first at +0x4c.
// Attempts in round 8: 6, so the limit is reached. A helper for the inner tests that is expanded late
// ("used") gives their place out of line, and "used" on AnimationManager::getInstance the early return
// at the top, each as in retail. Together they fail: the call of the helper then has a frequency of 0.08
// and the inline dump says "call is unlikely and code size would grow". Not tried: the helper as a
// static function without "inline", which GCC expands as a function that is called once.
// Round 9, 1 attempt beyond the limit: the static function that is called once. Size 316, no better.
void Character::updateSubAnimation()
{
    if (AnimationManager::isFullAnimation(mainAnimation.clip.id))
        return;
    AnimationManager::getInstance();
    if (subAnimation.clip.fallback >= 0 && !subAnimation.clip.loop) {
        if (!isSubAnimationEnded() && ((stateFlags & STATE_IDLE) == 0 || !ScriptManager::getInstance()->isInCinematic()))
            return;
        if (subAnimation.clip.action == 150 || subAnimation.clip.action == 1 || subAnimation.clip.action == 144)
            return;
    }
    int action;
    if (mainAnimation.clip.action == 146)
        action = 149;
    else if (mainAnimation.clip.action == 7)
        action = 149;
    else if (mainAnimation.clip.action == 212)
        action = 219;
    else if (mainAnimation.clip.action == 9)
        action = 10;
    else
        action = 89;
    setAnimation(action, 1.0f, 125, onAnimationEnd, false);
}

// Difference: size equal (540), 75 of 135 words, first at +0xc. In retail the frame has 8 bytes less,
// the numbers of the segment and of the layer have their registers exchanged (r6, r5), and the return
// follows the last store. The helper for the two state tests and the static GetRandomDestination that
// returns a vector give the size. Attempts in round 8: 6, so the limit is reached.
// Name inferred.
static inline bool isDriver(const Character *character)
{
    return character->hasState(Character::STATE_IN_VEHICLE) && character->hasState(Character::STATE_DRIVING);
}

void Character::setRandomDestination()
{
    const TriangleUID &current = physicAttributes->ground->triangle;
    if (current.value != -1
        && (isDriver(this)
                ? gPhysicMgr.segments[current.segment].layers[current.layer].hasIntersections
                : gPhysicMgr.segments[current.segment].materials[1] != 254)) {
        const int segment = current.segment;
        const int layer = gPhysicMgr.segments[segment].materials[isDriver(this) ? 0 : 1];
        const int triangle = lrand48() % gPhysicMgr.segments[current.segment].layers[layer].getTriangleCount();
        destinationTriangle = TriangleUID(segment, layer, triangle);
        return;
    }
    PhysicAttributes::GetRandomDestination(isDriver(this) ? 0 : 1, destinationTriangle);
}

// Difference: 16 of 86 words with SINGLETONS_OUT_OF_LINE, first at +0x44. Retail puts the block of the
// invisible character directly before the shared playReloadSound; here it follows it. The
// __builtin_expect is a hint that makes that block too rare: a frequency between 490 and 990 is needed.
// Without the hint 51 words differ. Attempts in round 8: 5.
void Character::reloadWeaponImmediately()
{
    if (!getWeapon()->hasAmmo(weaponInfos))
        return;
    if (__builtin_expect(IsVisible(), true)) {
        if (!isCurrentMainAnimation(144)) {
            if (getWeapon() && getWeapon()->isGrenade()) {
                getWeapon()->reload(weaponInfos);
                getWeapon()->reloadProjectile(weaponInfos);
                setAimingTimer();
            } else if (AnimationManager::getInstance()->getAnimation(animations, 144) > 0) {
                unknown_555 = true;
                setAnimation(144, 1.0f, 0, onAnimationEnd, false);
                getWeapon()->playReloadSound(this);
            }
        }
    } else {
        getWeapon()->reload(weaponInfos);
        getWeapon()->playReloadSound(this);
    }
}

// Difference: 37 of 92 words differ, first at +0x50, block order only.
// The order of the three calls here gives the retail stack slots of the positions.
// Retail puts the door block last; here it comes before the block for other objects.
// The hint keeps the test of the scene node in line, as in retail.
// Reason (bbro dump): the door block starts a trace in round 3 with frequency 795; retail's must be
// below 500 to come after the driving block. Round 8, 5 attempts without a match: early returns
// (two forms), nested tests, no hint, a helper for the driving test.
// Round 9, 1 attempt, so the limit is reached: late and static helpers for the door part, each with and
// without the hint; 37 or 38 words with it, size 372 without it.
void Character::setDestinationFromAIDestination()
{
    LevelObject *object = aiDestination;
    if (!object)
        return;
    if (object->isVehicle() && __builtin_expect(object->getSceneNode() != 0, true)) {
        if (hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING)) {
            setDestination(object->GetPosition(), destinationRadius, true, false, false);
        } else {
            Vehicle *car = static_cast<Vehicle *>(object);
            setAssignedVehicleDoor(-2, car);
            if (hasAssignedVehicleDoor(car) && car->getDoorDummy(assignedVehicleDoor))
                setDestination(car->getDoorPosition(assignedVehicleDoor), destinationRadius, true, false, false);
        }
    } else {
        if (object->isHuman() && !object->getSceneNode())
            return;
        setDestination(object->GetPosition(), destinationRadius, true, false, false);
    }
}

// Difference: 146 of 200 words differ, first at +0x20.
void Character::moveTo(LevelObject *object)
{
    aiSetDestination(0);
    if (aiVehicle || getVehicle()) {
        if (vehicleFlags & 2) {
            if (aiVehicle)
                moveToVehicle(static_cast<Vehicle *>(aiVehicle), true);
            else if (getVehicle())
                moveToVehicle(getVehicle(), true);
        } else if (vehicleFlags & 4) {
            moveOutOfVehicle();
        }
    }
    if (isInAVehicle()) {
        moveOutOfVehicle();
    } else {
        if (unknown_554)
            leaveCover(true);
        if (!object->isVehicle() && (unknown_778 || climbKind || isHurdling || isClimbing)) {
            resetCollisions();
            setClimbing(false);
            if (attachNode)
                attachNode->setPosition(Vector3(0.0f, 0.0f, 0.0f));
            setAnimation(79, 1.0f, 125, onAnimationEnd, false);
            setAnimation(89, 1.0f, 125, onAnimationEnd, false);
unknown_520 = true;
            unknown_521 = true;
            unknown_65c = false;
            unknown_778 = 0;
            unknown_66a = false;
            unknown_660 = 0.0f;
            unknown_664 = 0.0f;unknown_640 = 0.0f;
            climbState.unknown_04 = 0.0f;
            climbState.height = 0.0f;
            unknown_64c = 0.0f;
            unknown_650 = 1;unknown_654 = true;
            unknown_658 = 5000.0f;climbKind = 0;isHurdling = false;
            unknown_6bc = 0.0f;
        }
    }
    reparentToWorld(true);
    physicAttributes->ResetPlaneGrounds();
    if (object->isVehicle()) {
        Vehicle *car = static_cast<Vehicle *>(object);
        bool waiting = false;
        if (!car->getDriver())
            waiting = !hasState(0x4000000ULL);
        moveToVehicle(car, waiting);
    } else {
        LevelObject::moveTo(object);
        setMoveAnimation(0.0f, true);
    }
}

// Difference: 72 of 119 words, first at +0x50. Retail places the change of the turn side out of line, and
// the second comparison of aimYaw after its first half. The __builtin_expect is a hint. A static function
// without "inline" is expanded, but with "used" the call stays (252 bytes). Also tried: the hint on the first
// comparison only (92 words), no hint (468 bytes) and an early return. Attempts in round 8: 6.
// Turns the character in place toward the other side; name inferred.
static void changeTurnSide(Character *character)
{
    character->unknown_550 = true;
    character->animationPlayerBlend = 1;
    character->rotatesClockwise = !character->rotatesClockwise;
    if (character->rotatesClockwise) {
        if (character->hasState(0x200000ULL))
            { character->stateFlags &= ~0x200000ULL; character->stateFlags |= 0x80000ULL; }
        else
            { character->stateFlags &= ~0x400000ULL; character->stateFlags |= 0x100000ULL; }
    } else {
        if (character->hasState(0x80000ULL))
            { character->stateFlags &= ~0x80000ULL; character->stateFlags |= 0x200000ULL; }
        else
            { character->stateFlags &= ~0x100000ULL; character->stateFlags |= 0x400000ULL; }
    }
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
    if (__builtin_expect(aimYaw < -1.57079637f || aimYaw > 1.57079637f, true)) {
        unknown_9b6 = true;
        if ((stateFlags & STATE_IDLE) != 0) {
            changeTurnSide(this);
        }
        if (!hasTurnTowardPoint)
            rotate(3.1415927f, !isInTurret());
    } else {
        unknown_9b6 = false;
    }
    applyAim();
}


// Difference: 30 words here, 16 of 117 in a file of its own (first at +0x60): only the cold block that
// selects animation 5 differs in position. Retail puts it before the creation of the animation manager.
// Reason (bbro dump): both start a trace in round 4, by the frequency of the edge that leads to them:
// 344 for the manager, 166 for the animation. Attempts in round 8: 6 ("used" on getInstance, a helper
// for the first, the last or both state tests, the last two branches exchanged, one return at the end).
// The helper for STATE_IDLE leaves 11 words, because it moves the block of animation 3 as well.
int Character::getAimAnimation() const
{
    if (isInAVehicle()) {
        if (isInTurret())
            return 4;
        if (hasState(STATE_IN_VEHICLE) && vehicleDoor == 0)
            return 178;
        return 205;
    }
    int animation;
    if (!hasState(STATE_IDLE))
        animation = 4;
    else if (hasState(0x400000ULL))
        animation = 2;
    else if (hasState(0x200000ULL))
        animation = 3;
    else if (hasState(0x80000ULL))
        animation = 6;
    else if (!hasState(0x100000ULL))
        return 1;
    else
        animation = 5;
    if (AnimationManager::getInstance()->getAnimation(animations, animation) >= 0)
        return animation;
    return 1;
}

// Difference: size 888, retail 880.
// By trial the size is 908. Retail has "lsl, sub, add" in every copy of the group lookup; here the rare
// copies are "mla", because GCC takes them as cold, and one copy more exists. Attempts in round 9: 3
// (isCop through LevelObject, early and late; six forms of the whole filter, sizes 868 to 888; twelve
// forms of the two conditions with isCop, sizes 884 to 908).
Vehicle *Character::getClosestVehicleFrom(bool unoccupied) const
{
    const Vector3 position = GetPosition();
    Vehicle *closest = 0;
    float closestDistance;
    for (LevelObject *object = manager->GetFirst(0);
        object;
        object = object->next) {
        if (!object->isVehicle() || object->isDead())
            continue;
        Vehicle *candidate = static_cast<Vehicle *>(object);
        if (!candidate->field_184 || candidate->isDead())
            continue;
        if (candidate->isActor() && lastVehicle != candidate)
            continue;
if (candidate->info->type == 7) continue;
        if (candidate->info->type == 6) continue;
if ((candidate->getDriver() || (candidate->taggedBy && GameObjectManager::isCop(candidate->taggedBy->metatype))) && (GameObjectManager::isCop(metatype) || unoccupied || candidate->getDriver() == Player::s_player)) continue;
        if (GameObjectManager::isCop(metatype) && !GameObjectManager::isCop(candidate->metatype))
            continue;
        const float distance = candidate->GetPosition().getDistanceFromSQ(position);
        if (!closest || distance < closestDistance) {
            closest = candidate;
            closestDistance = distance;
        }
    }
    if (!closest) return closest;
        Vector3 start = GetPosition();
        Vector3 end = closest->GetPosition();
        start.Z += 50.0f;
        end.Z += 50.0f;
        b2Fixture *fixture = 0;
    const_cast<Character *>(this)->TestRay(start, difference(end, start), false, false, false, true, 0, 0, &fixture, 0);
        if (fixture && fixture->body->cover->object == closest) return closest;
        return 0;
}

// Difference: 34 of 376 words, all block order. Retail puts the block of the first
// direction test after the damage of a slow hit on an ordinary character, and the
// block of a missing driver before the second half of the ejected state test; both
// pairs are exchanged here. Tried: every split of the first conditions, nested
// tests, both orders of each damage and driver test, and both orders of the tail.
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

// Difference (Stop): size equal; two blocks out of line are exchanged (the reload
// of the state without a vehicle must come before the test of
// STATE_EXITING_VEHICLE). The helper with two return statements is needed; the
// test written in the function gives four bytes more. Tried: nine forms of the
// helper, five flags and the preamble of every other Character file.
// Reason (bbro dump): the cold blocks are placed by the frequency of the edges that lead to them.
// The reload has 750 (15 percent of 5000), the test of STATE_EXITING_VEHICLE 900; retail needs the
// latter below 750. Round 8, no match: "used" on the helper, helpers nested once and twice.
// Name inferred.
inline bool isBusyWithVehicle(const Character *character)
{
    if (character->isInAVehicle() || character->hasState(Character::STATE_ENTERING_VEHICLE) || character->hasState(Character::STATE_EXITING_VEHICLE) || character->hasState(Character::STATE_THROWN_OUT))
        return true;
    return false;
}

void Character::Stop()
{
    LevelObject::Stop();
    stateFlags >>= 8;
    stateFlags <<= 8;
    stateFlags &= ~STATE_IDLE;
    if (!isDead() && !isBusyWithVehicle(this) && !isCurrentMainAnimation(109)) {
        stopSprinting();
        move(0.0f, 0.0f);
        return;
    }
    if (getVehicle())
        getVehicle()->Stop();
}

// Difference (goToIdle): size equal; GCC threads the test of STATE_ENTERING_VEHICLE
// in retail and the test of STATE_THROWN_OUT here. Tried: ten forms of the helpers
// and -fno-early-inlining, -fno-tree-vrp and -fno-tree-dominator-opts. Round 8, no match: "used"
// on each helper, helpers nested once and twice.
// Names inferred.
inline bool hasStateOf(const Character *character, unsigned long long state)
{
    return (character->stateFlags & state) == state;
}

inline bool isInVehicleOf(const Character *character)
{
    if (character->vehicle && hasStateOf(character, Character::STATE_IN_VEHICLE))
        return true;
    return false;
}

inline bool isUsingVehicle(const Character *character)
{
    if (isInVehicleOf(character) || hasStateOf(character, Character::STATE_ENTERING_VEHICLE) || hasStateOf(character, Character::STATE_EXITING_VEHICLE) || hasStateOf(character, Character::STATE_THROWN_OUT))
        return true;
    return false;
}

void Character::goToIdle()
{
    if (!isUsingVehicle(this) && !isCurrentMainAnimation(79))
        setAnimation(79, 1.0f, 125, onAnimationEnd, false);
}
