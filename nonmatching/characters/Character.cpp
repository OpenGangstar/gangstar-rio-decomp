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

// Difference: size 1256, retail 1284.
void Character::loadParticles()
{
    TimedScope scope("load particles", true);
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    s_fireParticlePoolId = gFirePoolId;
    s_bloodSplashParticlePoolId = manager->findOrCreatePool("./p_blood_00.bdae", 8, CLightFactory::getInstance());
    s_bloodPuddleParticlePoolId = manager->findOrCreatePool("./blood_puddle.bdae", 8, CLightFactory::getInstance());
    s_bigWaterSplashParticlePoolId = manager->findOrCreatePool("./p_water_01.bdae", 8, CLightFactory::getInstance());
    s_smallWaterSplashParticlePoolId = manager->findOrCreatePool("./p_water_00.bdae", 8, CLightFactory::getInstance());
    s_bloodExplosionParticlePoolId = manager->findOrCreatePool("./p_explosion_blood.bdae", 8, CLightFactory::getInstance());
    s_miniBloodExplosionParticlePoolId = manager->findOrCreatePool("./p_shotgun_blood.bdae", 8, CLightFactory::getInstance());
    s_voodooParticlePoolId = manager->findOrCreatePool("./p_voodoo.bdae", 8, CLightFactory::getInstance());
    s_shieldParticlePoolId = manager->findOrCreatePool("./p_sculls_01.bdae", 8, CLightFactory::getInstance());
    s_secondShieldParticlePoolId = manager->findOrCreatePool("./p_sculls_02.bdae", 8, CLightFactory::getInstance());
}

// Difference: 139 words without relocations differ, first at +0x18; .LC0: contents differ from retail at 0xd369ec.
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
            for (int door = 0; door < car->doorCount; ++door) {
                if (!car->getSeatOccupant(door))
                    break;
                if (!car->getSeatOccupant(door)->isCurrentPlayer() && !car->getSeatOccupant(door)->isActor()) {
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
    initializeEnterVehicle(true);
    if (isInAVehicle()) {
        vehicle->setDoorUser(vehicleDoor, 0);
    } else {
        Stop();
        removeCollisions(false);
        AnimationManager::getInstance()->getDrivingAnimList(*this, *car);
    }
    if (drive && !isCurrentPlayer() && car->getDriver())
        drive = false;
    if (hasState(0x4000000ULL)) {
        vehicleDoor = car->getTurretDoor();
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

// Difference: size 580, retail 584. Retail places the comparison with metatype 408 and the call
// of triggerShieldParticles out of line; here they follow the call of isJetpack at +0x7c.
// Tried: helpers with a reference, nested tests, a named flag and -fno-early-inlining.
// Attempts in round 8: 6, so the limit is reached: "used" helpers for the condition, for the whole test
// and with early returns, isShieldVehicle, a helper on the character and nested tests.
void Character::endExitVehicle()
{
    if (!vehicle)
        return;
    reparentToWorld(true);
    resetCollisions();
    if (shield > 0
        && !(GameObjectManager::sGom.groups[vehicle->metatype].kind == 5 || vehicle->metatype == 5
            || GameObjectManager::isJetpack(vehicle->metatype) || vehicle->metatype == 408))
        triggerShieldParticles();
    vehicleFlags &= ~4;
    vehicle->setDoorUser(vehicleDoor, 0);
    if (!vehicle->unknown_7d8 || vehicle->isOnWater())
        stateFlags &= ~STATE_THROWN_OUT;
    if (!hasState(STATE_THROWN_OUT)) {
        aiSetVehicle(0);
        assignedVehicleDoor = -1;
        restoreWeapon();
        if (vehicle->isOnWater()) {
            setAnimation(161, 1.0f, 125, onAnimationEnd, false);
        } else {
            setAnimation(79, 1.0f, 125, onAnimationEnd, false);
            setAnimation(89, 1.0f, 125, onAnimationEnd, false);
        }
    }
    vehicle->mobilize();
    if (spawner) {
        vehicle->showHighlight(-1);
        setHighlightVisible(true);
    }
    vehicle->unknown_350 = false;
    setVehicle(0);
}

// Difference: size 832, retail 812.
void Character::setDestination(const Vector3 &position, int radius, bool findPath, bool toTriangle, bool unknown)
{
    if (g_disablePathFinding)
        findPath = false;
    b2Fixture *fixture = 0;
    if (findPath
        && (toTriangle
            || (!TestRay(translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f)), difference(position, GetPosition()), false, false, true, true, 0, 0,
                    &fixture, 0)
                && fixture && fixture->body->type == 0))) {
        PhysicAttributes *attributes = physicAttributes;
        LevelObject *object = this;
        bool driving = false;
        if (hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING)) {
            object = getVehicle();
            driving = true;
        }
        if (attributes->ComputeShortestPath(0, driving, 0, object, 0, toTriangle ? 0 : &position, 0,
                toTriangle ? &destinationTriangle : 0, unknown, false, -1)) {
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
            physicAttributes->unknown_68.y = 0.0f;
            physicAttributes->unknown_68.x = 0.0f;
            physicAttributes->unknown_70.y = 0.0f;
            physicAttributes->unknown_70.x = 0.0f;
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

// Difference: size 840, retail 824.
void Character::notifyDespawned(LevelObject *object)
{
    if (attacker == object)
        attacker = 0;
    if (lastVehicle == object)
        lastVehicle = 0;
    if (unknown_964 == object)
        unknown_964 = 0;
    if (unknown_6f0 == object)
        unknown_6f0 = 0;
    if (unknown_6f4 == object)
        unknown_6f4 = 0;
    if (unknown_834 == object)
        unknown_834 = 0;
    if (followTarget == object)
        setFollowTarget(0);
    if (aiDestination == object)
        aiSetDestination(0);
    if (isSame(object, collidingVehicle))
        collidingVehicle = 0;
    if (isSame(object, unknown_88c))
        unknown_88c = 0;
    if (isSame(object, target))
        target = 0;
    if (object == getVehicle()) {
        if (getVehicle()) {
            if (vehicleFlags & 2) {
                moveToVehicle(getVehicle(), true);
            } else if (vehicleFlags & 4) {
                moveOutOfVehicle();
                if (!isActor())
                    hide(true);
            }
        }
        if (isInAVehicle()) {
            moveOutOfVehicle();
            if (!isActor())
                hide(true);
        }
        setVehicle(0);
    }
    if (unknown_76c == object) {
        unknown_aaf = false;
        unknown_76c = 0;
    }
    if (unknown_770 == object)
        unknown_770 = 0;
    if (taggedVehicle == object)
        setTaggedVehicle(0);
    if (aiVehicle == object) {
        if (object) {
            if (vehicleFlags & 2)
                moveToVehicle(static_cast<Vehicle *>(object), true);
            else if (vehicleFlags & 4)
                moveOutOfVehicle();
        }
        aiSetVehicle(0);
    }
    if (coverFixture && coverFixture->body == object->getBody())
        coverFixture = 0;
    if (combatToken == object)
        resetCombatToken();
    if (!tokenHolders.empty()) {
        Character **holder = tokenHolders.begin();
        Character **end = tokenHolders.end();
        while (end != holder) {
            if (isSame(object, *holder)) {
                tokenHolders.erase(holder);
                return;
            }
            ++holder;
        }
    }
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

// Difference: size 528, retail 532.
// With -fno-early-inlining: 104 words without relocations differ, first at +0x14; .LC0: contents differ from retail at 0xd369ac.
void Character::closeVehicleDoor(Vehicle *car)
{
    int door;
    if (enterVehicleInstantly) {
        door = car->getDoorSeat(vehicleDoor);
        if (car->isDoorClosed(door))
            door = car->getDoorCloseIndex(vehicleDoor);
        const int animation = car->getCloseDoorFromInsideAnimation(door);
        playDoorAnimation(animation, 0.0f);
    } else {
        door = assignedVehicleDoor;
        AnimationManager::getInstance()->getDrivingAnimList(*this, *car);
        const int animation = car->getCloseDoorFromOutsideAnimation(door);
        playDoorAnimation(animation, 125.0f);
        setNextAnimation(79, 1.0f, 125, onAnimationEnd);
        stateFlags &= ~STATE_THROWN_OUT;
        aiSetVehicle(0);
    }
    if (door != -1) {
        car->closeDoor(door);
        assignedVehicleDoor = -1;
    }
}

// Difference: 43 of 146 words differ, first at +0x3c.
// Two blocks out of line are exchanged: retail has the block of STATE_DRIVING first, then
// the one that uses the door. Tried: four forms of the door, of the teleport and of the state
// test, and about 50 flags.
// Attempts in round 8: 3 ("used" getInstance and two late helpers for the door's seat), no change. The block
// of the seat has the frequency 3102 and that of STATE_DRIVING 2800; retail needs the reverse order.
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

// Difference: size 1200, retail 1220.
void Character::startEjectVehicle(Vehicle *car)
{
    setVehicle(car);
    if (shield > 0 && isShieldVehicle(car)) {
        shieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
        secondShieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    }
    int door;
    const int current = vehicleDoor;
    if (car->isTurretDoor(current)) {
        door = 1;
    } else {
        setAssignedVehicleDoor(hasAssignedVehicleDoor(car) ? assignedVehicleDoor : car->getDoorSeat(current), car);
        door = assignedVehicleDoor;
    }
    stateFlags |= 0x200000000ULL;
    stateFlags &= ~0x500000000ULL;
    glitch::scene::ISceneNode *dummy = car->getDoorDummy(door);
    if (dummy)
        reparentNodeAndInheritOrientation(dummy);
    reparentToWorld(true);
    if (car->metatype != 286)
        resetCollisions();
    glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
    transform[14] = car->GetPosition().Z;
    if (GameObjectManager::isBoat(car->metatype))
        transform[14] += 50.0f;
    sceneNode->setAbsoluteTransformation(transform);
    physicAttributes->SetPhysicInfo(*car->physicAttributes, 0, 0);
    const int animation = car->getEjectAnimation(door);
    if (isAnimationValid(animation) && !car->isOnWater()) {
        setAnimationSet(181, animation, 1.0f, 125.0f);
        setAnimationToMonitor(181, false);
    } else {
        SetPosition(vehicle->getDoorPosition(door));
        resetAnimationToMonitor();
    }
    vehicle->setDoorUser(vehicleDoor, 0);
    enterVehicleInstantly = false;
    assignedVehicleDoor = -1;
    if ((!(GameObjectManager::sGom.groups[vehicle->metatype].kind == 5 || vehicle->metatype == 5) || vehicle->metatype == 5)
        && !((GameObjectManager::isAirplane(vehicle->metatype) || GameObjectManager::sGom.groups[vehicle->metatype].kind == 7)
            && vehicle->isAirborne())
        && vehicle->metatype != 36)
        fallDown();
    if (spawner) {
        vehicle->showHighlight(-1);
        setHighlightVisible(true);
    }
    vehicle->unknown_350 = false;
    setVehicle(0);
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

// Difference: size 976, retail 980.
// Alone in a file only the order of the two sceneNode assertions and three
// registers differ. Tried: helpers for each condition, and the preamble of every
// other Character file.
void Character::startThrownOutVehicle(Vehicle *car)
{
    setVehicle(car);
    const int door = assignedVehicleDoor;
    if (shield > 0 && isShieldVehicle(car)) {
        shieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
        secondShieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    }
    stateFlags |= 0x200000000ULL;
    stateFlags &= ~0x100000000ULL;
    reparentToWorld(true);
    glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
    transform[14] = car->GetPosition().Z;
    if (GameObjectManager::isBoat(car->metatype)) transform[14] += 50.0f;
    sceneNode->setAbsoluteTransformation(transform);
    physicAttributes->SetPhysicInfo(*car->physicAttributes, 0, 0);
    int animation;
    if (hasState(0x2000000ULL)) animation = car->getPushedOutAnimation(vehicleDoor);
    else animation = car->getThrownOutAnimation(door);
    if (isAnimationValid(animation) && !car->isOnWater()) {
        setAnimationSet(181, animation, 1.0f, 125.0f);
        setAnimationToMonitor(181, false);
    } else {
        SetPosition(vehicle->getDoorPosition(door));
        resetAnimationToMonitor();
    }
    vehicle->setDoorUser(vehicleDoor, 0);
    enterVehicleInstantly = false;
    assignedVehicleDoor = -1;
    if (vehicle->metatype != 36)
        fallDown();
    if (target)
        setAttacked(target, true);
    if (spawner) {
        vehicle->showHighlight(-1);
        setHighlightVisible(true);
    }
    assignedVehicleDoor = -1;
    vehicle->unknown_350 = false;
    setVehicle(0);
}

// Difference: size 1380, retail 1236.
bool Character::onMeleeHitAnimationEnd(Character *character, AnimationManager::Clip)
{
    if (character->isCurrentPlayer() && g_throwGrenadeStarted) {
        character->setWeapon(character->getWeapon()->getWeaponType());
        character->Character::leaveCombat();
        g_throwGrenadeStarted = false;
    }
    bool result;
    if (character->kicksLeft == 0) { if (Application::s_application->device->timer->getTime() - character->attackTimer < 300) return true; }
    character->resetAnimationToMonitor();
Weapon *weapon = character->getWeapon(); if (weapon && weapon->metatype == 80) { weapon->stopChainsawSmokeParticles(); weapon->stopChainsawBloodParticles(); }    Character *victim = static_cast<Character *>(character->target);
    if (victim) { if (!(victim->info->flags & 2)) {
            victim->applyDamage(0, 14, 0, -1);
        } else if (victim->isFallenDown || victim->unknown_77d || victim->getHealth() <= 0) {
            character->isMeleeing = false;
            AnimationManager::getInstance()->switchAnimation(character->animations, 119, character->animations, 129 + character->kickState);
            if (AnimationManager::getInstance()->getAnimation(character->animations, 119) > 0) {
                result = character->setAnimation(119, 1.0f, 1, onMeleeHitReturnAnimationEnd, false);
                character->setAnimationToMonitor(119, false);
            } else {
                result = character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
                character->kickState = -1;
            }
            if (character->isCurrentPlayer())
                Player::s_player->resetMeleeZoom();
            return result;
        }
    }
    if (character->kicksLeft > 0 && character->isMeleeing) {
        result = false; if (++character->kickState > 2) {
            character->isMeleeing = false;
            if (character->isCurrentPlayer())
                Player::s_player->resetMeleeZoom();
            character->kickState = -1;
            result = character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
        }
        --character->kicksLeft;
        character->attackTimer = Application::s_application->device->timer->getTime();
} else if (character->kickState >= 0) {
        character->isMeleeing = false;
        AnimationManager::getInstance()->switchAnimation(character->animations, 119, character->animations, 129 + character->kickState);
        if (AnimationManager::getInstance()->getAnimation(character->animations, 119) > 0) {
            result = character->setAnimation(119, 1.0f, 1, onMeleeHitReturnAnimationEnd, false);
            character->setAnimationToMonitor(119, false);
        } else {
            result = false; character->kickState = -1;
        }
} else {
        character->isMeleeing = false;
        result = character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
    }
    if (character->isCurrentPlayer())
        character->unknown_8e0 = g_canFlinch;
    return result;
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

// Difference (finalizeDeath): with -fno-tree-dominator-opts 940 bytes against 948;
// the only difference is that retail repeats the load after the release of the
// temporary material (two instructions) and moves the deletion out of line. The
// helper matters: with strstr() tested in the function GCC takes the branch as
// too unlikely to inline the releases.
inline bool contains(const char *text, const char *part)
{
    if (strstr(text, part))
        return true;
    return false;
}

void Character::finalizeDeath()
{
    stateFlags &= ~0x1000ULL;
    stateFlags |= 0x2000ULL;
    if (b_isBloodOn)
        triggerBloodPuddle();
    glitch::video::MaterialPointer material = sceneNode.get()->getMaterial(0);
    glitch::video::CMaterial *current = material.get();
    if (current) {
        if (!contains(current->getName(), "char_")) {
            material = sceneNode.get()->getMaterial(1).get();
            current = material.get();
        }
        if (current && !isCurrentPlayer()) {
            const unsigned char technique = material->renderer->getTechniqueID("L1_----_Al_----_----_----_Dm");
            if (technique != 255)
                material->technique = technique;
        }
    }
    if (GameObjectManager::isCop(metatype) && !info->isVehicle) {
        objectFlags &= ~32;
        MiniMap *map = CHudManager::getInstance()->miniMap;
        if (map)
            map->deregisterForMapTracking(this);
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
