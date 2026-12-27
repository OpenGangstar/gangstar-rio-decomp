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

// Difference: size 472, retail 476.
void Character::drawWeapon()
{
    int animation;
    if ((isCurrentAnimation(144, isCovered()) && !isAnimationEnded(isCovered()))
        || (isCurrentMainAnimation(119) && !mainAnimation.clip.unknown_02)) {
        animation = -1;
    } else if (isInAVehicle() || enterVehicleInstantly) {
        if (WeaponManager::getInstance()->isWeaponUsable(*this, getWeapon()))
            animation = getAimAnimation();
        else
            animation = -1;
    } else if (hasState(STATE_ENTERING_VEHICLE) || hasState(STATE_EXITING_VEHICLE)) {
        animation = -1;
    } else if (canMelee(0) && (!isCurrentPlayer() || !g_throwGrenadeStarted)) {
        animation = 142;
    } else {
        animation = getAimAnimation();
    }
    if (isAnimationValid(animation))
        setAnimation(animation, 1.0f, 125, onAnimationEnd, false);
}

// Difference: 14 of 282 words differ, first at +0x2b8.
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
    if (!unknown_554 && !(vehicle && hasState(STATE_IN_VEHICLE) && !isInTurret())) { if (hasState(0x80000000ULL) || hasState(0x100000000ULL) || hasState(0x200000000ULL)) return;     updateSubAnimation();
    if (!hasState(0x80000ULL) && !hasState(0x200000ULL) && !hasState(0x100000ULL) && !hasState(0x400000ULL))
        setMoveAnimation(0.0f, rotatesClockwise);
    if (aimingTimer)
        lowerWeapon(true);
 }
}

// Difference: size 460, retail 464.
void Character::meleeAttack()
{
    if (kickState == 2)
        return;
    if (isCovered() || (isCurrentPlayer() && Application::s_application->controls->isLocked())) {
        meleeReset();
        return;
    }
    const unsigned int now = currentTime();
    const int elapsed = now - attackTimer;
    if (!isCurrentPlayer()) {
        const int roll = lrand48() % 100;
        int chance;
        if (GameObjectManager::isCop(metatype))
            chance = kickState > 0 ? 16 : 4;
        else
            chance = kickState > 0 ? 8 : 2;
        if (!(roll < chance && elapsed <= 300) && elapsed < 1000)
            return;
    }
    if (kickState == 0 || kickState == 1) {
        if (target && !target->isHuman())
            isMeleeing = false;
        else
            isMeleeing = elapsed <= 300;
    }
    attackTimer = now;
    if (kicksLeft <= 0)
        ++kicksLeft;
    onCombat();
}

// Difference: 22 of 119 words differ, first at +0xc4.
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

// Difference: 57 of 117 words differ, first at +0x34.
void Character::parkVehicle(const Vector3 &near, bool)
{
    Vehicle *car = Player::s_player->lastUsedVehicle;
    if (!(car->driveFlags & 0x10000)) {
    if (car->IsVisible()) {
    if (!car->isActor() || (car->objectFlags & 0x800)) {
        Vector3 position;
        glitch::core::quaternion rotation;
        SpawnMgr::Get()->Update(1);
        if (!gSpawnMgr.GetValidPosition(position, rotation, near, SpawnType::UNKNOWN_2, car, (car->driveFlags & 0x10000) != 0, GameObjectManager::sGom.groups[car->metatype].kind == 4)) {
            Player::s_player->setLastUsedVehicle(0);
            GameObjectManager::sGom.disable(car, false);
            return;
        }
            position.Z = car->physicAttributes->GetHeight(position, boxHeight(getBoundingBox()), 0, 0.0f);
            car->SetRotation(rotation);
            car->SetPosition(position);
            car->objectFlags &= ~0x20000;
            car->resetCollisions();
    }}}
}

// Difference: size 348, retail 344.
void Character::roundCorner(const Vector3 &corner)
{
    if (cornerOffset == Vector3(0.0f, 0.0f, 0.0f)) {
        cornerOffset = corner;
        return;
    }
    cornerOffset += corner;
    const Vector3 position = GetPosition();
    Vector3 destination = cornerOffset;
    destination *= 500.0f;
    destination += position;
    setDestination(destination, 100, true, false, false);
}

// Difference: 350 of 616 words differ, first at +0x144.
void Character::setProperty(int property, int value)
{
    switch (property) {
    case 0:
        unknown_8c4 = value;
        break;
    case 1:
        unknown_8c8 = value;
        break;
    case 2:
        setAimingTimer();
        break;
    case 4:
        unknown_6d0 = 2;
        break;
    case 7:
        isFleeing = value != 0;
        break;
    case 42:
        isMeleeFlinching = value != 0;
        break;
    case 43:
        knockedOut = value != 0;
        break;
    case 44:
        isFallenDown = value != 0;
        break;
    case 45:
        unknown_77d = value != 0;
        if (!unknown_77d)
            unknown_77e = false;
        break;
    case 46:
        if (!unknown_77e && value) {
            unknown_908 = 0;
            unknown_90c = 0;
        }
        unknown_77e = value != 0;
        break;
    case 47:
        unknown_77f = value != 0;
        break;
    case 54:
        if (aimingTimer == 0)
            rotatesClockwise = true;
        setState(STATE_IDLE, value != 0);
        break;
    case 57:
        unknown_625 = value != 0;
        if (!unknown_625)
            resetMass();
        break;
    case 60:
        unknown_6ea = value != 0;
        unknown_6eb = false;
        break;
    case 63:
        if (vehicle)
            vehicle->setProperty(63, value);
        break;
    case 72:
        unknown_66c = value != 0;
        break;
    case 163:
        if (aiVehicle)
            aiVehicle->setProperty(163, value);
        break;
    case 79:
        setState(0x800000000ULL, value != 0);
        break;
    case 76:
        physicAttributes->ground->unknown_5c = value != 0;
        break;
    case 86:
        if (value)
            setDrivingManeuver(eChaseDrivingAction(8));
        else if (getDrivingManeuver() == 8)
            clearDrivingManeuver();
        break;
    case 84:
        if (value)
            setDrivingManeuver(glitch::os::Randomizer::rand() & 1 ? eChaseDrivingAction(5) : eChaseDrivingAction(6));
        else if (getDrivingManeuver() == 5 || getDrivingManeuver() == 6)
            clearDrivingManeuver();
        break;
    case 85:
        if (value)
            setDrivingManeuver(glitch::os::Randomizer::rand() & 1 ? eChaseDrivingAction(1) : eChaseDrivingAction(2));
        else if (getDrivingManeuver() == 1 || getDrivingManeuver() == 2)
            clearDrivingManeuver();
        break;
    case 83:
        setDriveRecklessly(value != 0);
        break;
    case 87:
        if (value)
            setDrivingManeuver(eChaseDrivingAction(4));
        else if (getDrivingManeuver() == 4)
            clearDrivingManeuver();
        break;
    case 88:
        if (value)
            setDrivingManeuver(eChaseDrivingAction(7));
        else if (getDrivingManeuver() == 7)
            clearDrivingManeuver();
        break;
    case 89:
        if (value)
            setDrivingManeuver(eChaseDrivingAction(9));
        else if (getDrivingManeuver() == 9)
            clearDrivingManeuver();
        break;
    case 92:
        if (!value)
            target = 0;
        break;
    case 96:
        unknown_6b0 = value != 0;
        break;
    case 101:
        if (value)
            unknown_890 = 7;
        else
            unknown_890 = 0;
        break;
    case 103:
        unknown_8dc = value != 0;
        break;
    case 104:
        unknown_8dd = value != 0;
        break;
    case 124:
        unknown_af1 = value != 0;
        break;
    case 107:
        unknown_8f4 = value != 0;
        if (unknown_8f4 && Player::s_player->target)
            target = Player::s_player->target;
        break;
    case 120:
        unknown_901 = value != 0;
        break;
    case 130:
        setHasTargetLastKnowPosition(value != 0);
        break;
    case 138:
        if (value) {
            vehicleFlags |= 2;
        } else {
            vehicleFlags &= ~2;
            stateFlags &= ~STATE_THROWN_OUT;
            assignedVehicleDoor = -1;
        }
        break;
    case 139:
        if (value)
            triggerExitVehicle(hasState(STATE_THROWN_OUT), false);
        else
            vehicleFlags &= ~4;
        break;
    case 140:
        if (value)
            vehicleFlags |= 0x100;
        else
            vehicleFlags &= ~0x100;
        break;
    case 141:
        if (value)
            vehicleFlags |= 8;
        else
            vehicleFlags &= ~8;
        stateFlags &= ~STATE_IN_VEHICLE;
        break;
    case 142:
        setState(STATE_THROWN_OUT, value != 0);
        break;
    case 145:
        if (value)
            vehicleFlags |= 0x200;
        else
            vehicleFlags &= ~0x200;
        break;
    case 146:
        if (value) {
            if (unknown_8f4) {
                vehicleFlags |= 0x10;
                unknown_66b = true;
            }
        } else {
            vehicleFlags &= ~0x10;
            setAttacked(0, false);
        }
        break;
    case 147:
        if (value)
            vehicleFlags |= 0x20;
        else
            vehicleFlags &= ~0x20;
        break;
    case 148:
        unknown_6b4 = value ? 1 : 0;
        coverFacingLeft = true;
        break;
    case 149:
        unknown_6b4 = value ? 2 : 0;
        coverFacingLeft = false;
        break;
    case 150:
        if (value)
            vehicleFlags |= 0x80;
        else
            vehicleFlags &= ~0x80;
        break;
    case 152:
        if (value)
            vehicleFlags |= 0x40;
        else
            vehicleFlags &= ~0x40;
        break;
    case 153:
        setState(0x100000ULL, value != 0);
        break;
    case 155:
        setState(STATE_DRIVING, value != 0);
        break;
    case 157:
        setState(0x400000ULL, value != 0);
        break;
    case 158:
        setState(0x200000ULL, value != 0);
        break;
    case 159:
        setState(STATE_FOLLOWING, value != 0);
        break;
    case 160:
        setState(STATE_20000000, value != 0);
        break;
    case 95:
        unknown_620 = value != 0;
        break;
    }
}

// Difference: 40 of 177 words differ, first at +0x8.
void Character::reloadWeapon()
{
    IsVisible();
    if (isCurrentMainAnimation(144) || isCurrentSubAnimation(150) || isCurrentSubAnimation(169) || isInDeepWater())
        return;
    if (isInAVehicle() && getWeapon()) {
        const unsigned int timer = reloadingTimer;
        if (timer == 0) {
            setReloadingTimer();
        } else if (Application::getTime() + getWeapon()->reloadDelay < timer) {
            reloadingTimer = 0;
            getWeapon()->reload(weaponInfos);
            return;
        }
    }
    if (isCovered() && !isBehindCover() && !mainAnimation.clip.unknown_02 && !(getWeapon()->hasSpecialHUD() && isCurrentPlayer()))
        return;
    if (!isCovered() && !subAnimation.clip.unknown_02)
        return;
    if (isInSnipingHUD()) {
        unknown_a08 = true;
        unknown_9f4 = GetPosition() + CameraManager::getInstance()->camera->getDirection();
        Application::s_application->controls->exitSniping(true, false);
    } else if (AnimationManager::getInstance()->getAnimation(animations, 144) > 0) {
        unknown_555 = true;
        setAnimation(144, reloadSpeed, 0, onAnimationEnd, false);
        getWeapon()->playReloadSound(this);
    }
}

// Difference: size 832, retail 948.
// With -fno-early-inlining: size 924, retail 948.
void Character::finalizeDeath()
{
    stateFlags &= ~0x1000ULL;
    stateFlags |= 0x2000ULL;
    if (b_isBloodOn)
        triggerBloodPuddle();
    glitch::video::MaterialPointer material = sceneNode.get()->getMaterial(0);
    if (material.get()) {
        if (!strstr(material.get()->getName(), "char_"))
            material = sceneNode.get()->getMaterial(1).get();
        if (material.get() && !isCurrentPlayer()) {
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

// Difference: 16 of 77 words differ, first at +0x2c.
void Character::freeParticles()
{
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    manager->drop(s_bloodSplashParticlePoolId, 0);
    manager->drop(s_bloodPuddleParticlePoolId, 0);
    manager->drop(s_fireParticlePoolId, 0);
    manager->drop(s_bigWaterSplashParticlePoolId, 0);
    manager->drop(s_smallWaterSplashParticlePoolId, 0);
    manager->drop(s_bloodExplosionParticlePoolId, 0);
    manager->drop(s_miniBloodExplosionParticlePoolId, 0);
    manager->drop(s_voodooParticlePoolId, 0);
    manager->drop(-1, 0);
    manager->drop(s_shieldParticlePoolId, 0);
    manager->drop(s_secondShieldParticlePoolId, 0);
}

// Difference: 5 of 107 words differ, first at +0xc8.
int Character::getCoverPoint(b2Fixture *fixture, float &fraction, b2Vec2 &normal, b2Segment &segment, bool hasEnd, bool extend)
{
    int result = -1;
    if (fixture) {
        switch (fixture->shape->type) {
        case b2CircleShape::CIRCLE: {
            if (!hasEnd)
                segment.p2 = fixture->body->getWorldPoint(fixture->shape->center);
            if (extend) {
                b2Vec2 direction = segment.p2 - segment.p1;
                direction.x *= 2.0f;
                direction.y *= 2.0f;
                segment.p1 = direction + segment.p1;
            }
            b2RayCastInput input;
            input.p1 = segment.p1;
            input.p2 = segment.p2;
            input.maxFraction = 1.0f;
            b2RayCastOutput output;
            if (fixture->shape->RayCast(&output, input, fixture->body->transform)) {
                fraction = output.fraction;
                normal = output.normal;
                result = -2;
            }
            break;
        }
        case b2CircleShape::POLYGON:
            if (!hasEnd)
                segment.p2 = fixture->body->transform.position;
            if (extend) {
                b2Vec2 direction = segment.p2 - segment.p1;
                direction.x *= 2.0f;
                direction.y *= 2.0f;
                segment.p1 = direction + segment.p1;
            }
            result = GS3DStuff::TestSegment(*reinterpret_cast<const b2PolygonShape *>(fixture->shape), fixture->body->transform, &fraction, &normal, segment, 1.0f);
            break;
        }
    }
    return result;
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

// Difference: 13 of 115 words differ, first at +0xec.
// With -fno-early-inlining: 83 of 115 words differ, first at +0x2c.
float Character::updateCatchUp(float amount)
{
    Vector3 next;
    if (!path || !path->getWaypoint(waypoint, next))
        return -1.0f;
    const Vector3 position = GetPosition();
    Vector3 direction(next.X - position.X, next.Y - position.Y, next.Z - position.Z);
    const Vector3 target = catchUpTarget->GetPosition();
    const Vector3 offset(target.X - position.X, target.Y - position.Y, target.Z - position.Z);
    normalizeVector(direction);
    const float along = offset.dotProduct(direction);
    const Vector3 point = position + direction * along + direction * float(unknown_6a4);
    const float distance = (position - point).dotProduct(direction) / float(unknown_6a0);
    const float factor = -glitch::core::clamp(distance, -1.0f, 1.0f);
    return amount + factor * catchUpFactor * amount;
}

// Difference: size 588, retail 580.
void Character::cutoffManeuver()
{
    if (target->isHuman() || target->isVehicle()) {
        LevelObject *car = target->isHuman() ? static_cast<Character *>(target)->getVehicle() : target;
        if (car && unknown_76c == car) {
            setDrivingManeuver(CHASE_7);
            return;
        }
    }
    Vector3 position;
    if ((GetPosition() - target->GetPosition()).getLengthSQ() > 4000000.0f)
        setDestination(position = target->GetPosition(), 100, true, false, false);
    else {
    position = target->GetPosition() + target->GetFront() * 600.0f;
    if ((GetPosition() - position).getLengthSQ() <= 250000.0f) {
        clearDrivingManeuver();
        return;
    }
    setDestination(position, 100, true, false, false);
    }
}

// Difference: size 576, retail 584.
void Character::endExitVehicle()
{
    if (!vehicle)
        return;
    reparentToWorld(true);
    resetCollisions();
    if (shield > 0 && !isShieldVehicle(vehicle))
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

// Difference: size 1432, retail 1220.
void Character::notifyAttacked(LevelObject *attacker)
{
if (!attacker) return;
    if (!(attacker->info->flags & 2)) return;
    if (FactionsManager::getInstance()->isFriendly(faction, static_cast<Character *>(attacker)->faction)) return;
    if (!target) target = attacker;
    if (unknown_736) attacker->getIdString();
    if (GameObjectManager::isCritter(this)) return;
    Character *other = static_cast<Character *>(manager->GetFirst(0));
    while (other) { if (other != this && (other->info->flags & 2)) {if (unknown_736) {
 glf::Console::Println("\t[%s] [m_isAttacked: %s][isFactionActive: %s][isFriendly: %s][radius: %s {%i < %i}]",
  other->getIdString().c_str(), other->isAttacked ? "true" : "false", FactionsManager::getInstance()->isActive(other->faction) ? "true" : "false", FactionsManager::getInstance()->isFriendly(other->faction, faction) ? "true" : "false",
  other->GetPosition().getDistanceFromSQ(GetPosition()) <= 1000000.0f ? "true" : "false",
  other->GetPosition().getDistanceFromSQ(GetPosition()), 1000000);
    }
if (!other->isAttacked && !other->isFleeing && FactionsManager::getInstance()->isActive(other->faction) && FactionsManager::getInstance()->isFriendly(other->faction, faction)) {
 float radius = 1000000.0f;
    if (other->vehicle && other->hasState(STATE_IN_VEHICLE)) radius = 4000000.0f;
 if ((other->GetPosition() - GetPosition()).getLengthSQ() <= radius) {
  if (unknown_736) glf::Console::Println(" >NOTIFIED<");
  if (other->isAggressive()) { other->setAttacked(attacker, true);
   if (static_cast<Character *>(attacker)->isTargetable() && other->canDetect(attacker)) other->target = attacker;
  } else other->isFleeing = true;
 } }
if (unknown_736) glf::Console::Println("\n");
} other = static_cast<Character *>(other->next);
    }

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

// Difference: size 400, retail 404.
bool Character::canDetectTarget(Character *other)
{
    const float distance = (other->GetPosition() - GetPosition()).getLengthSQ();
    if (!(guard.nearDetectionRadius * guard.nearDetectionRadius >= distance)) {
        if (!(guard.currentRadius * guard.currentRadius >= distance))
            return false;
        if (!unknown_6de) {
    const Vector3 target = other->GetPosition();
    const Vector3 position = GetPosition();
    Vector3 offset;
    offset.X = target.X - position.X;
    offset.Y = target.Y - position.Y;
    offset.Z = target.Z - position.Z;
    const Vector3 direction = offset.normalize();
            return direction.dotProduct(GetFront()) >= cosf(guard.viewAngle * 0.0174532924f);
        }
    }
    return true;
}

// Difference: size 632, retail 624.
void Character::debugFollowPath()
{
    if (!path)
        return;
    Vector3 position;
    Vector3 last;
    Vector3 next;
    for (int i = 0; i < path->getWaypointCount(); ++i) {
        const glitch::video::SColor color = i == waypoint ? glitch::video::SColor(255, 0, 0, 255) : glitch::video::SColor(255, 255, 255, 255);
        path->getWaypoint(i, position);
        position.Z += 200.0f;
        GS3DStuff::drawCircle(position, 100.0f, 360, color);
        if (i == 0) {
            GS3DStuff::drawCircle(position, 10.0f, 360, color);
            if (!reversePath) {
                if (path->getWaypointCount() < 2)
                    break;
                path->getWaypoint(1, next);
                next.Z += 200.0f;
                GS3DStuff::drawLine(position, next, 0.0f, color);
            }
        }
    }
    if (loopPath && !unknown_91d) {
        path->getWaypoint(0, last);
        path->getWaypoint(path->getWaypointCount() - 1, next);
        GS3DStuff::drawLine(last, next, 200.0f, glitch::video::SColor(255, 255, 255, 255));
    }
}

// Difference: size 640, retail 636.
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
            if (GameObjectManager::isCop(metatype))
                factor += factor;
        }
        if (this == character->target)
            factor *= 1.8f;
        if (character->isDown())
            factor *= 0.099999994f;
        if (character->isKnockedOut())
            factor *= 0.0f;
        factor *= character->faction == 1 ? 0.0f : 1.5f;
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

// Difference: 2 of 220 words differ, first at +0x320.
void Character::updateSceneNode()
{
    if ((vehicle && hasState(STATE_IN_VEHICLE)) || enterVehicleInstantly || !body) { } else {  LevelObject::SetPosition(Vector3(body->transform.position.x * 100.0f, body->transform.position.y * 100.0f, GetPosition().Z));
     }
    sceneNode->setRotation(GetRotation());
    Vector3 position;
    if (mainAnimation.clip.priority == 8) position = attachNode->getAbsolutePosition();
    else position = sceneNode->getAbsolutePosition();
    position.Z = unknown_87c + 6.0f;
    if (shadowNode) {
        shadowNode->setPosition(position);
        glitch::core::quaternion rotation;
        Vector3 euler;
        GetRotation().toEuler(euler);
        const float angle = euler.Z;
        rotation.rotationFromTo(Vector3(0.0f, 0.0f, 1.0f), physicAttributes->ground->normal);
        const glitch::core::quaternion turn(angle, Vector3(0.0f, 0.0f, 1.0f));
    shadowNode->setRotation(rotation * turn);
    }
    PhysicAttributes::Ground *ground = physicAttributes->ground;
    if (ground->unknown_34) {
        glitch::core::quaternion rotation;
        rotation.rotationFromTo(Vector3(0.0f, 0.0f, 1.0f), ground->normal);
        if (shadowNode)
            shadowNode->setRotation(rotation);
    }
}

// Difference: 82 of 98 words differ, first at +0x20.
void Character::SprintManagement::Update(bool &sprinting, Character *owner)
{
    if (!sprinting) {
        const bool recovering = exhausted || stamina < 1.0f;
        if (!recovering)
            return;
        const float restored = (float(currentTime()) - float(stopTime)) / float((unsigned int)unknown_0c) + stamina;
        if (restored >= 1.0f) {
            stamina = 1.0f;
            if (exhausted)
                exhausted = false;
        }
    } else {
        const float used = (float(currentTime()) - float(startTime)) / float(duration);
        const float left = stamina - used;
        if (left > 0.0f)
            return;
        if (owner == Player::s_player && static_cast<Player *>(owner)->unknown_b40 > 0)
            return;
            exhausted = true;
            stamina = 0.0f;
            sprinting = false;
            if (!stopTime)
                stopTime = Application::getTime();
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
// With -fno-early-inlining: 113 of 146 words differ, first at +0x1c.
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

// Difference: size 480, retail 484.
void Character::updateVisibility()
{
    if (!hasState(STATE_HIDDEN)) {
        glitch::scene::ISceneNode *node = sceneNode.operator->();
        if (!node->isTrulyVisible())
            node->setVisible(true);
        if (shadowNode) {
            if (!isInWater() && !isInAVehicle() && !isDead()) {
                if (!shadowNode->isTrulyVisible())
                    shadowNode->setVisible(true);
            } else {
                shadowNode->setVisible(false);
            }
        }
    } else {
        if (sceneNode->isTrulyVisible())
            sceneNode->setVisible(false);
        if (shadowNode && shadowNode->isTrulyVisible())
            shadowNode->setVisible(false);
    }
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

// Difference: size 208, retail 492.
void Character::animationPlayerAdd(int animation)
{
    if (AnimationManager::getInstance()->getAnimation(animations, animation) >= 0) {
        playerAnimations.push_back(animation);
        glf::Console::Println("Added ");
        glf::Console::Println("\n");
    } else {
        glf::Console::Println("Not added because this action has no animation: ");
        glf::Console::Println("\n");
    }
}

// Difference: size 316, retail 320.
// With -fno-early-inlining: 27 of 80 words differ, first at +0x4c.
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

// Difference: size 200, retail 196.
void Character::endPushOutOfVehicle(Vehicle *, int)
{
    if (!vehicle)
        return;
    int door = vehicle->getDoorCloseIndex(vehicleDoor);
    vehicle->setDoorUser(vehicleDoor, 0);
    vehicleDoor = 0;
    vehicle->setDoorUser(0, this);
    if (vehicle->getDoorNode(vehicleDoor))
        reparentNodeAndInheritOrientation(vehicle->getDoorNode(vehicleDoor));
    vehicle->closeDoor(door);
}

// Difference: size 580, retail 540.
void Character::setRandomDestination()
{
    const TriangleUID &current = physicAttributes->ground->triangle;
    if (current.value != -1) {
        const HeightmapSegment &segment = gPhysicMgr.segments[current.segment];
        if (hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING)) {
            if (!segment.layers[current.layer].hasIntersections) {
                physicAttributes->GetRandomDestination(0, destinationTriangle);
                return;
            }
        } else if (segment.materials[1] == 254) {
            physicAttributes->GetRandomDestination(hasState(STATE_IN_VEHICLE) ? !hasState(STATE_DRIVING) : 1, destinationTriangle);
            return;
        }
        const int layer = segment.materials[hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING) ? 0 : 1];
        const int triangle = lrand48() % gPhysicMgr.segments[current.segment].layers[layer].getTriangleCount();
        destinationTriangle = TriangleUID(current.segment, layer, triangle);
        return;
    }
    physicAttributes->GetRandomDestination(hasState(STATE_IN_VEHICLE) ? !hasState(STATE_DRIVING) : 1, destinationTriangle);
}

// Difference: 4 of 82 words differ, first at +0x64.
void Character::steerTowardDeepWater()
{
    Vehicle *boat = vehicle;
    PhysicAttributes *attributes;
    if (getDrivingManeuver() != CHASE_7)
        boat->accelerate(hasState(STATE_BOATING) ? 1.0f : 0.5f);
    attributes = physicAttributes;
    const float left = attributes->GetHeight(boat->getWheel(0)->getPosition(), boxHeight(getBoundingBox()), 0, 0.0f);
    attributes = physicAttributes;
    const float right = attributes->GetHeight(boat->getWheel(1)->getPosition(), boxHeight(getBoundingBox()), 0, 0.0f);
    boat->turn(!(left < right), right / 250.0f + 1.0f);
}

// Difference: size 976, retail 980.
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

// Difference: 37 of 86 words differ, first at +0x44.
void Character::reloadWeaponImmediately()
{
    if (!getWeapon()->hasAmmo(weaponInfos))
        return;
    if (IsVisible()) {
        if (isCurrentMainAnimation(144))
            return;
        bool holdsGrenade = false;
        if (getWeapon())
            holdsGrenade = getWeapon()->isGrenade();
        if (holdsGrenade) {
            getWeapon()->reload(weaponInfos);
            getWeapon()->reloadProjectile(weaponInfos);
            setAimingTimer();
            return;
        }
        if (AnimationManager::getInstance()->getAnimation(animations, 144) <= 0)
            return;
        unknown_555 = true;
        setAnimation(144, 1.0f, 0, onAnimationEnd, false);
    } else {
        getWeapon()->reload(weaponInfos);
    }
    getWeapon()->playReloadSound(this);
}

// Difference: 166 of 234 words differ, first at +0x18.
void Character::onMonitoredAnimationInterupt(Character *character)
{
    character->resetAnimationToMonitor();
    switch (character->mainAnimation.clip.action) {
    case 67:
        character->resetMass();
        character->resetCollisions();
        character->getBody()->fixtures->shape->SetZMax(1.85f);
        character->getBody()->height = 1.85f;
        character->collidingVehicle = 0;
        character->unknown_88c = 0;
        break;
    case 70:
        if (character->collidingVehicle || character->unknown_88c) {
            if (character->isPlaying(31) || character->isPlaying(25) || character->isPlaying(26) || character->isPlaying(34)
                || character->isPlaying(37)) {
                character->getBody()->fixtures->shape->SetZMax(0.1f);
                character->getBody()->height = 0.1f;
            }
        }
        character->stopShooting();
        character->setMass(0.01f);
        break;
    case 71:
        if (character->isPlaying(220)) {
            character->collidingVehicle = 0;
            character->unknown_88c = 0;
            character->isMeleeFlinching = false;
        }
        character->applyDamage(0, 14, 0, -1);
        break;
    case 119:
        if (character->getWeapon())
            character->getWeapon()->cleanupWeapon();
        break;
    case 150:
        if (character->unknown_554) {
            if (character->isCurrentPlayer()) {
                if (character->isPlaying(170)) {
                    g_throwGrenadeEnded = true;
                    Player::s_player->setWeapon(character->getWeapon()->getWeaponType());
                    Player::s_player->Character::leaveCombat();
                }
            } else if (character->getWeapon()) {
                if (character->getWeapon()->getWeaponType() == 28 || character->getWeapon()->getWeaponType() == 29
                    || character->getWeapon()->getWeaponType() == 30) {
                    character->getWeapon()->reload(character->weaponInfos);
                    character->getWeapon()->reloadProjectile(character->weaponInfos);
                }
            }
        }
        break;
    case 211:
        if (character->isPlaying(175) || character->isPlaying(176))
            character->restoreWeapon();
        break;
    }
}

// Difference: 51 of 92 words differ, first at +0x40.
void Character::setDestinationFromAIDestination()
{
    LevelObject *object = aiDestination;
    if (!object)
        return;
    if (!object->isVehicle() || !object->getSceneNode()) {
        if (object->isHuman() && !object->getSceneNode())
            return;
        setDestination(object->GetPosition(), destinationRadius, true, false, false);
    } else if (hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING)) {
        setDestination(object->GetPosition(), destinationRadius, true, false, false);
    } else {
        Vehicle *car = static_cast<Vehicle *>(object);
        setAssignedVehicleDoor(-2, car);
        if (hasAssignedVehicleDoor(car) && car->getDoorDummy(assignedVehicleDoor))
            setDestination(car->getDoorPosition(assignedVehicleDoor), destinationRadius, true, false, false);
    }
}

// Difference: size 192, retail 196.
void Character::reparentNodeAndInheritOrientation(glitch::scene::ISceneNode *parent)
{
    glitch::scene::ISceneNode *node = getSceneNode();
    if (!node || !parent)
        return;
    {
    parent->addChild(node);
    glitch::core::CMatrix4<float> matrix(glitch::core::CMatrix4<float>::EM4CONST_ZERO);
    matrix.M[15] = matrix.M[10] = 1.0f;
    matrix.M[5] = matrix.M[0] = -1.0f;
    node->setRelativeTransformation(matrix);
    node->updateAbsolutePosition(false);
    }
}

// Difference: size 364, retail 360.
void Character::Stop()
{
    LevelObject::Stop();
    stateFlags >>= 8;
    stateFlags <<= 8;
    stateFlags &= ~STATE_IDLE;
    if (!isDead() && !isInAVehicle() && !hasState(STATE_ENTERING_VEHICLE) && !hasState(STATE_EXITING_VEHICLE)
        && !hasState(STATE_THROWN_OUT) && !isCurrentMainAnimation(109)) {
        stopSprinting();
        move(0.0f, 0.0f);
        return;
    }
    if (getVehicle())
        getVehicle()->Stop();
}

// Difference: size 1132, retail 564.
// With -DSINGLETONS_OUT_OF_LINE: size 560, retail 564.
void Character::lean(float turn, float pitch)
{
    if (isPlayer()) {
        static float previousTurn;
        static float previousPitch;
        smooth(turn, previousTurn, 2.5f);
        previousTurn = turn;
        smooth(pitch, previousPitch, 2.0f);
        previousPitch = pitch;
    }
    if (!vehicle || isCurrentMainAnimation(178) || isCurrentMainAnimation(205)
        || isCurrentMainAnimation(204) || target)
        return;
    int first;
    int second;
    int third;
    int fourth;
    int fifth;
    if (GameObjectManager::sGom.groups[vehicle->metatype].kind == 5 || vehicle->metatype == 5 || GameObjectManager::sGom.groups[vehicle->metatype].kind == 6) {
        first = AnimationManager::getInstance()->getAnimationID(animations, 194);
        second = AnimationManager::getInstance()->getAnimationID(animations, 209);
        third = AnimationManager::getInstance()->getAnimationID(animations, 210);
        fourth = AnimationManager::getInstance()->getAnimationID(animations, 192);
        fifth = AnimationManager::getInstance()->getAnimationID(animations, 193);
        if (vehicle->metatype == 5)
            pitch = 0.0f;
    } else {
        first = AnimationManager::getInstance()->getAnimationID(animations, 177);
        second = AnimationManager::getInstance()->getAnimationID(animations, 209);
        third = AnimationManager::getInstance()->getAnimationID(animations, 210);
        fourth = 0;
        fifth = 0;
        pitch = 0.0f;
    }
    if (first == -1 || second == -1 || third == -1 || fourth == -1 || fifth == -1)
        return;
    animatorTree->setBlend2Weights(first, second, third, fourth, fifth, turn, pitch);
}

// Difference: size 580, retail 600.
void Character::shoot(Weapon *weapon)
{
    bool mounted = false;
    if (isInAVehicle()) {
        Weapon *turret = vehicle->turretWeapon;
        if (turret) {
            weapon = turret;
            mounted = true;
        }
    }
    if (!weapon)
        return;
    if (weapon->getWeaponType() == 1)
        return;
    if (!isCurrentPlayer() && target)
        targetDistance = (GetPosition() - target->GetPosition()).getLength();
    bool fired;
    if (isCurrentPlayer()) {
        fired = weapon->shoot(this);
    } else {
        weapon->startGrenadeTimer();
        fired = weapon->shoot(this);
    }
    if (fired && !weapon->isGrenade() && !mounted) {
        const int shot = getShootAnimation();
        if (shot >= 0 && AnimationManager::getInstance()->getAnimation(animations, shot) > 0)
            setAnimationSet(150, shot, 1.0f, 0.0f);
        const int aim = getAimAnimation();
        if (aim >= 0 && AnimationManager::getInstance()->getAnimation(animations, aim) > 0)
            setNextAnimation(aim, 1.0f, 0, onAnimationEnd);
    }
    attackTimer = currentTime();
    if (!getProperty(13))
        lastShotTime = attackTimer;
    onCombat();
    unknown_a07 = false;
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

// Difference: size 316, retail 296.
void Character::goToIdle()
{
    if (!isInAVehicle() && !hasState(STATE_ENTERING_VEHICLE) && !hasState(STATE_EXITING_VEHICLE)
        && !hasState(STATE_THROWN_OUT) && !isCurrentMainAnimation(79))
        setAnimation(79, 1.0f, 125, onAnimationEnd, false);
}

// Difference: 9 of 189 words differ, first at +0x60.
void Character::onBumped(Character *other, Vector3 direction)
{
    if (!GS3DStuff::isInGame() || other->isCurrentMainAnimation(119) || unknown_625 || (vehicleFlags & 16))
        return;
    const bool hard = other->isSprinting;
    unknown_628 = other;
    unknown_62c = hard ? 3 : unknown_62c + 1;
    float strongest = 0.0f;
    int bump;
    int fall = 30;
    int recover = 28;
    float strength = GetFront().dotProduct(Vector3(-direction.X, -direction.Y, -direction.Z));
    if (strongest < strength) {
        strongest = strength;
        if (hard) {
            unknown_890 = 3;
            bump = 26;
        } else {
            bump = 20;
        }
    }
    strength = GetRight().dotProduct(Vector3(-direction.X, -direction.Y, -direction.Z));
    if (strongest < strength) {
        strongest = strength;
        if (hard) {
            unknown_890 = 7;
            bump = 34;
            fall = 36;
            recover = 35;
        } else {
            bump = 22;
        }
    }
    strength = GetFront().dotProduct(direction);
    if (strongest < strength) {
        strongest = strength;
        if (hard) {
            unknown_890 = 2;
            bump = 31;
            fall = 33;
            recover = 32;
        } else {
            bump = 21;
        }
    }
    strength = GetRight().dotProduct(direction);
    if (strongest < strength) {
        if (hard) {
            unknown_890 = 5;
            bump = 37;
            fall = 39;
            recover = 38;
        } else {
            bump = 23;
        }
    }
    other->playSFX(17);
    if (hard) {
        setAction(70, bump);
        setAction(65, fall);
        setAction(67, recover);
        fallDown();
    } else {
        setAction(19, bump);
        if (mass == 0.00005f)
            setMass(0.000001f);
        unknown_625 = true;
    }
}

// Difference: 19 of 89 words differ, first at +0xfc.
unsigned char Character::onSetLod(unsigned char newLod)
{
    const int index = newLod;
    for (int i = 0; i < 6; ++i) {
        if (skinMeshes[i].node.get())
            skinMeshes[i].node->setVisible(false);
    }
    int shown = index;
    while (!skinMeshes[shown].node.get() && --shown >= 0)
        ;
    skinMeshes[shown].node->setVisible(true);
    for (int i = 0; i < newLod + 1; ++i) {
        if (skinMeshes[newLod - i].node.get())
            return newLod - i;
    }
    return 255;
}

// Difference: 27 of 86 words differ, first at +0x20.
void Character::setInSeat()
{
    const int door = vehicleDoor;
    vehicle->setDoorUser(door, this);
    if (glitch::scene::ISceneNode *node = vehicle->getDoorNode(door))
        reparentNodeAndInheritOrientation(node);
    if (vehicle->isDoorTurret(door)) {
        setAnimation(79, 1.0f, 0, onAnimationEnd, false);
        setAnimation(89, 1.0f, 0, onAnimationEnd, false);
    } else if (door != 0) {
        setAnimation(199, 1.0f, 0, onAnimationEnd, false);
    } else {
        setAnimation(177, 1.0f, 0, onAnimationEnd, false);
    }
    assignedVehicleDoor = -1;
    lastVehicle = vehicle;
}

// Difference: 80 of 119 words differ, first at +0x50.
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
            unknown_550 = true;
            animationPlayerBlend = 1;
            rotatesClockwise = !rotatesClockwise;
            if (rotatesClockwise) {
                if (hasState(0x200000ULL))
                    { stateFlags &= ~0x200000ULL; stateFlags |= 0x80000ULL; }
                else
                    { stateFlags &= ~0x400000ULL; stateFlags |= 0x100000ULL; }
            } else {
                if (hasState(0x80000ULL))
                    { stateFlags &= ~0x80000ULL; stateFlags |= 0x200000ULL; }
                else
                    { stateFlags &= ~0x100000ULL; stateFlags |= 0x400000ULL; }
            }
        }
        if (!hasTurnTowardPoint)
            rotate(3.1415927f, !isInTurret());
    } else {
        unknown_9b6 = false;
    }
    applyAim();
}

// Difference: size 9292, retail 9268.
int Character::getProperty(int property) const
{
    int value;
    switch (property) {
    case 130:
        if (!hasTargetLastKnowPosition())
            value = true;
        else
            value = GetPosition().getDistanceFromSQ(getTargetLastKnowPosition()) < 10000.0f;
        break;
    case 76:
        value = physicAttributes->ground->unknown_5c
            && (physicAttributes->ground->unknown_60 - GetPosition()).getLength() - vehicle->unknown_328 * 0.5f < 3000.0f
            && vehicle->GetFront().dotProduct(physicAttributes->ground->unknown_60 - GetPosition()) > 0.0f
            && (driveDestination - GetPosition()).dotProduct(physicAttributes->ground->unknown_60 - GetPosition()) > 0.0f;
        break;
    case 0:
        value = unknown_8c4;
        break;
    case 1:
        value = unknown_8c8;
        break;
    case 3:
        value = unknown_92c;
        break;
    case 5:
        value = isAttacked;
        break;
    case 6:
        value = unknown_6f0 != 0;
        break;
    case 7:
        value = isFleeing;
        break;
    case 9:
        value = getVehicle() && GameObjectManager::isBoat(getVehicle()->metatype);
        break;
    case 10:
        value = !getWeapon() || getWeapon()->getWeaponType() == 1;
        break;
    case 11:
        value = !getWeapon()->isMelee() && (isCurrentPlayer() || unknown_a54);
        break;
    case 12: {
        if (unknown_8e3) {
            value = getWeapon()->getWeaponType() == 5 && getWeapon()->IsVisible();
        } else if (getWeapon()->getWeaponType() == 1) {
            const Weapon *weapon = WeaponManager::getInstance()->getWeaponInList(lastUsedWeapon, *weaponInfos);
            if (lastUsedWeapon != 1 && weapon->isMelee())
                value = false;
            else if (unknown_8e2)
                value = !weapon->isUseableInMelee();
            else
                value = true;
        } else {
            value = (getWeapon()->isMelee() || (unknown_8e2 && getWeapon()->isUseableInMelee())) && getWeapon()->IsVisible();
        }
        break;
    }
    case 13:
        if (getWeapon()) {
            if (getWeapon()->isGun())
                value = getWeapon()->clip <= 0;
            else if (getWeapon()->isProjectile())
                value = getWeapon()->projectileCount == 0;
            else
                value = false;
        } else {
            value = false;
        }
        break;
    case 14:
        value = getWeapon()->hasAmmo(weaponInfos);
        break;
    case 15: {
        bool ready = false;
        if (getWeapon() && !getWeapon()->isMelee()) {
            if (getWeapon()->isGun())
                ready = canBurst();
            else if (getWeapon()->isProjectile())
                ready = getWeapon()->isReady(unknown_a28 * 0.25f);
        }
        value = ready;
        break;
    }
    case 16:
        value = isCurrentPlayer() || !unknown_9b5;
        break;
    case 17: {
        if (target) {
            const float distance = GetPosition().getDistanceFromSQ(target->GetPosition());
            if (meleeRange > 0)
                value = distance < meleeRange * meleeRange;
            else
                value = distance < getMinSweetSpotWeaponRange(0) * getMinSweetSpotWeaponRange(0) && !unknown_900;
        } else {
            value = false;
        }
        break;
    }
    case 18: {
        if (target) {
            const float distance = GetPosition().getDistanceFromSQ(target->GetPosition());
            value = distance > getMaxSweetSpotWeaponRange(0) * getMaxSweetSpotWeaponRange(0) && !unknown_900;
        } else {
            value = false;
        }
        break;
    }
    case 19:
        value = isCurrentPlayer() || unknown_6de;
        break;
    case 21:
        if (followTarget && followTarget->isHuman())
            value = static_cast<Character *>(followTarget)->isInAVehicle();
        else
            value = false;
        break;
    case 28:
        value = static_cast<Character *>(followTarget)->hasState(0x100000ULL) || static_cast<Character *>(followTarget)->hasState(0x400000ULL);
        break;
    case 30: {
        const Character *occupant = static_cast<Vehicle *>(aiVehicle)->getSeatOccupant(
            static_cast<Vehicle *>(aiVehicle)->getSeatDoor(assignedVehicleDoor));
        value = !occupant || !occupant->unknown_622
            || FactionsManager::getInstance()->isFriendly(faction, occupant->faction);
        break;
    }
    case 31: {
        const Character *occupant = static_cast<Vehicle *>(aiVehicle)->getSeatOccupant(
            static_cast<Vehicle *>(aiVehicle)->getSeatDoor(static_cast<Vehicle *>(aiVehicle)->getDoorCloseIndex(vehicleDoor)));
        value = !occupant || !occupant->unknown_622
            || FactionsManager::getInstance()->isFriendly(faction, occupant->faction);
        break;
    }
    case 33:
        value = GetPosition().getDistanceFromSQ(target->GetPosition()) <= 2250000.0f;
        break;
    case 35: {
        const Character *character = static_cast<Character *>(target);
        if (character && character->isHuman()) {
            if (character->isInAVehicle()) {
                value = character->getVehicle()->getSpeed() <= 1.0f;
            } else {
                const Vector3 difference = GetPosition() - character->GetPosition();
                value = !(difference.dotProduct(character->getLinearVelocity()) < 0.0f
                    && character->getSpeed() - getSpeed() > 5.0f);
            }
        } else {
            value = false;
        }
        break;
    }
    case 36:
        value = target && target->isHuman() && static_cast<Character *>(target)->isInDeepWater();
        break;
    case 37:
        value = hasState(STATE_IN_VEHICLE) && vehicleDoor == 0;
        break;
    case 38:
        value = isInAVehicle();
        break;
    case 39:
        value = hasState(STATE_40000000);
        break;
    case 41:
        value = enterVehicleInstantly || (vehicleFlags & 0x102);
        break;
    case 42:
        value = isMeleeFlinching;
        break;
    case 43:
        value = knockedOut;
        break;
    case 44:
        value = isFallenDown;
        break;
    case 45:
        value = unknown_77d;
        break;
    case 46:
        value = unknown_77e;
        break;
    case 47:
        value = unknown_77f;
        break;
    case 48:
        value = target && (GameObjectManager::isCritter(target) || (target->isHuman() && static_cast<Character *>(target)->unknown_77e));
        break;
    case 49:
        value = target && target->isHuman() && static_cast<Character *>(target)->isFallenDown;
        break;
    case 50:
        value = target && GameObjectManager::isCritter(target) && static_cast<Character *>(target)->unknown_77d;
        break;
    case 51:
        value = isOnFire;
        break;
    case 52:
        value = isAtWaterLevel();
        break;
    case 53:
        value = isInDeepWater();
        break;
    case 54:
        value = hasState(STATE_IDLE);
        break;
    case 55:
        value = isHurdling;
        break;
    case 56:
        value = climbKind != 0;
        break;
    case 57:
        value = unknown_625;
        break;
    case 59:
        value = isLockedToTarget();
        break;
    case 60:
        value = unknown_6ea;
        break;
    case 61:
        value = aimingTimer != 0;
        break;
    case 62:
        value = !gDebugAim && isCombatTimerExpired();
        break;
    case 63:
        value = vehicle ? vehicle->getProperty(63) : 0;
        break;
    case 64:
        if (target) {
            if (!target->isHuman())
                value = GameObjectManager::isJetpack(target->metatype);
            else if (static_cast<Character *>(target)->isInAVehicle())
                value = GameObjectManager::isJetpack(static_cast<Character *>(target)->getVehicle()->metatype);
            else
                value = true;
        } else {
            value = false;
        }
        break;
    case 65:
        value = isInMeleeRange(0);
        break;
    case 66:
        value = GetPosition().getDistanceFromSQ(target->GetPosition()) <= 360000.0f;
        break;
    case 67:
        value = target && isInMeleeRange(target);
        break;
    case 68: {
        const float distance = GetPosition().getDistanceFromSQ(target->GetPosition());
        value = distance <= (isCurrentPlayer()
                    ? (getWeapon()->meleeRange * 1.5f) * (getWeapon()->meleeRange * 1.5f)
                    : 90000.0f);
        break;
    }
    case 69:
        value = GetPosition().getDistanceFromSQ(static_cast<Character *>(target)->getVehicle()->GetPosition()) <= 1000000.0f;
        break;
    case 23: {
        if (followTarget) {
            const float distance = GetPosition().getDistanceFromSQ(followTarget->GetPosition());
            float nearRange;
            float farRange;
            if (isInAVehicle()) {
                nearRange = 25000000.0f;
                farRange = 250000000.0f;
            } else {
                farRange = 900000.0f;
                nearRange = 90000.0f;
            }
            value = ((vehicleFlags & 0x10) ? farRange : nearRange) < distance;
        } else {
            value = false;
        }
        break;
    }
    case 24: {
        if (followTarget) {
            const float distance = GetPosition().getDistanceFromSQ(followTarget->GetPosition());
            value = distance <= (isInAVehicle() ? 9000000.0f : 40000.0f);
        } else {
            value = false;
        }
        break;
    }
    case 25: {
        if (followTarget) {
            const float distance = GetPosition().getDistanceFromSQ(followTarget->GetPosition());
            value = distance <= (isInAVehicle() ? 1000000.0f : 15625.0f);
        } else {
            value = false;
        }
        break;
    }
    case 117: {
        Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        if (other && hasAssignedVehicleDoor(other)) {
            Vector3 position = GetPosition();
            Vector3 door = other->getDoorPosition(assignedVehicleDoor);
            if (isInDeepWater())
                door.Z = position.Z = 0.0f;
            value = position.getDistanceFromSQ(door) <= other->destinationRadius * other->destinationRadius;
        } else {
            value = false;
        }
        break;
    }
    case 27: {
        if (followTarget && target) {
            const float distance = target->GetPosition().getDistanceFromSQ(followTarget->GetPosition());
            value = (followTarget->isVehicle() ? 2500000000.0f : 9000000.0f) >= distance;
        } else {
            value = false;
        }
        break;
    }
    case 70:
        value = isCurrentPlayer() || isInAVehicle() || hasCombatToken();
        break;
    case 71:
        value = isCurrentPlayer() || hasCombatToken();
        break;
    case 72:
        value = unknown_66c && Application::s_application->device->timer->getTime() >= attackedShoutTimer + 10000;
        break;
    case 73:
        value = unknown_8e0;
        break;
    case 75:
        value = hasDestination();
        break;
    case 77:
        value = (vehicle->driveFlags & 0x80000) != 0;
        break;
    case 78:
        value = vehicle->unknown_108 && vehicle->unknown_10c;
        break;
    case 79:
        value = !isCurrentPlayer() && hasState(0x800000000ULL);
        break;
    case 80:
        value = (isCurrentPlayer() && ScriptManager::getInstance()->isInCinematic() && (path || pausedPath))
            || (!isCurrentPlayer() && (path || pausedPath || guard.radius > 0.0f));
        break;
    case 81:
        value = (path || pausedPath) && unknown_91e;
        break;
    case 82:
        value = path && unknown_920 == 1;
        break;
    case 83:
        value = hasState(STATE_BOATING);
        break;
    case 84:
        value = getDrivingManeuver() == 5 || getDrivingManeuver() == 6;
        break;
    case 85:
        value = getDrivingManeuver() == 1 || getDrivingManeuver() == 2;
        break;
    case 86:
        value = getDrivingManeuver() == 8;
        break;
    case 87:
        value = getDrivingManeuver() == 4;
        break;
    case 88:
        value = getDrivingManeuver() == 7;
        break;
    case 89:
        value = getDrivingManeuver() == 9;
        break;
    case 90:
        value = hasState(0x40ULL);
        break;
    case 92:
        value = target && !target->isDead();
        break;
    case 93:
        value = target && target->isHuman() && static_cast<Character *>(target)->isInAVehicle();
        break;
    case 94:
        value = aiVehicle != 0;
        break;
    case 95:
        value = unknown_620;
        break;
    case 96:
        value = unknown_6b0;
        break;
    case 97:
        value = (coverFixture && !coverFixture->body->cover->user) || unknown_554;
        break;
    case 98:
        value = unknown_554;
        break;
    case 99:
        value = isCovered();
        break;
    case 100:
        value = isCurrentPlayer() || !target || unknown_6b1;
        break;
    case 101:
        value = unknown_890 == 7;
        break;
    case 102:
        value = unknown_780;
        break;
    case 103:
        value = unknown_8dc;
        break;
    case 104:
        value = unknown_8dd;
        break;
    case 105:
        value = unknown_8c0 == 0;
        break;
    case 106:
        value = unknown_8c0 == 1;
        break;
    case 107:
        value = !isCurrentPlayer() && unknown_8f4 && isAggressive();
        break;
    case 108:
        value = unknown_8f6;
        break;
    case 109:
        value = unknown_8f7;
        break;
    case 110:
        value = unknown_8f8;
        break;
    case 111:
        value = monitoredFinished;
        break;
    case 112:
        value = monitoredAnimation;
        break;
    case 113: {
        const Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        if (enterVehicleInstantly) {
            if (hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)))
                value = other->isDoorClosed(assignedVehicleDoor);
            else
                value = other->isDoorClosed(other->getDoorSeat(vehicleDoor));
        } else {
            value = hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)) && other->isDoorClosed(assignedVehicleDoor);
        }
        break;
    }
    case 114: {
        const Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        if (enterVehicleInstantly) {
            if (hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)))
                value = other->isDoorOpened(assignedVehicleDoor);
            else
                value = other->isDoorOpened(other->getDoorSeat(vehicleDoor));
        } else {
            value = hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)) && other->isDoorOpened(assignedVehicleDoor);
        }
        break;
    }
    case 115: {
        Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        bool usable = false;
        if (hasAssignedVehicleDoor(other) && other->getDriver()) {
            const bool enemy = FactionsManager::getInstance()->isHostile(faction, static_cast<Character *>(other->getDriver())->faction) || GameObjectManager::isCop(metatype);
            if (enemy)
                usable = other->unknown_7d8 && other->unknown_7d9;
        }
        value = usable;
        break;
    }
    case 116: {
        const Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        if (enterVehicleInstantly) {
            if (hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)))
                value = other->isDoorOpening(assignedVehicleDoor);
            else
                value = other->isDoorOpening(other->getDoorSeat(vehicleDoor));
        } else {
            value = hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)) && other->isDoorOpening(assignedVehicleDoor);
        }
        break;
    }
    case 118:
        value = enterVehicleInstantly;
        break;
    case 120:
        value = unknown_901 || unknown_902;
        break;
    case 121:
        value = isDead();
        break;
    case 122:
        value = (unknown_a4c == 0 && unknown_a50 == 0) || Application::getTime() >= (unsigned int)unknown_a48;
        break;
    case 123: {
        const bool ready = (unknown_8fa && busted) || unknown_af2;
        value = ready || (isCurrentPlayer() && StateMachine::s_wasArrested);
        break;
    }
    case 124:
        value = unknown_af1;
        break;
    case 125:
        value = target && target->isHuman() && static_cast<Character *>(target)->unknown_8fa && static_cast<Character *>(target)->busted;
        break;
    case 126:
        value = target && target->isHuman() && static_cast<Character *>(target)->unknown_af1;
        break;
    case 127:
        value = target && target->isHuman() && static_cast<Character *>(target)->isInAVehicle();
        break;
    case 128:
        value = GS3DStuff::isInGame() && !isLockedToTarget() && !aimingTimer && !unknown_901 && !isInDeepWater()
            && !hasState(STATE_IDLE)
            && (!getWeapon() || (getWeapon()->getWeaponType() == 1 && !isCurrentMainAnimation(142)));
        break;
    case 129:
        value = unknown_a70;
        break;
    case 131:
        value = unknown_778 != 0;
        break;
    case 132:
        value = unknown_778 == 1 && !isSprinting && (isCurrentPlayer() || !hasState(0x100000ULL));
        break;
    case 133:
        value = unknown_778 == 1 && (isSprinting || (!isCurrentPlayer() && hasState(0x100000ULL)));
        break;
    case 134:
        value = unknown_778 == 6;
        break;
    case 135:
        value = unknown_778 == 2;
        break;
    case 136:
        value = unknown_778 == 8;
        break;
    case 137:
        value = unknown_778 == 9;
        break;
    case 138:
        value = (vehicleFlags & 0x2) != 0;
        break;
    case 139:
        value = (vehicleFlags & 0x4) != 0;
        break;
    case 140:
        value = (vehicleFlags & 0x100) != 0;
        break;
    case 141:
        value = (vehicleFlags & 0x8) != 0;
        break;
    case 142:
        value = hasState(STATE_THROWN_OUT);
        break;
    case 143:
        value = wantToMeleeHit();
        break;
    case 144:
        if (!isCurrentPlayer() && isInAVehicle() && vehicleDoor > 0 && vehicle->turretWeapon)
            value = false;
        else
            value = (vehicleFlags & 0x210) == 0x210 && hasGun();
        break;
    case 145:
        value = (vehicleFlags & 0x200) != 0;
        break;
    case 146:
        value = (vehicleFlags & 0x10) != 0;
        break;
    case 147:
        value = (vehicleFlags & 0x20) != 0;
        break;
    case 148:
        value = unknown_6b4 == 1;
        break;
    case 149:
        value = unknown_6b4 == 2;
        break;
    case 150:
        value = (vehicleFlags & 0x80) != 0;
        break;
    case 151:
        value = GameObjectManager::isCop(metatype)
            && (!target || !target->isHuman() || !static_cast<Character *>(target)->getVehicle()
                || !GameObjectManager::isJetpack(static_cast<Character *>(target)->getVehicle()->metatype));
        break;
    case 152:
        value = (vehicleFlags & 0x40) != 0;
        break;
    case 153:
        value = hasState(0x100000ULL);
        break;
    case 155:
        value = (!isCurrentPlayer() && hasState(STATE_DRIVING)) || (isCurrentPlayer() && unknown_901 && path);
        break;
    case 156:
        value = isInDeepWater();
        break;
    case 157:
        value = hasState(0x400000ULL);
        break;
    case 158:
        value = hasState(0x200000ULL);
        break;
    case 159:
        value = hasState(STATE_FOLLOWING) && followTarget;
        break;
    case 160:
        value = hasState(STATE_20000000);
        break;
    }
    return value;
}
int xcop0(int a, Vehicle *v, Character *c) { return GameObjectManager::isCop(a); }
int xcop1(int a, Vehicle *v, Character *c) { return GameObjectManager::isCop(a); }
int xcop2(int a, Vehicle *v, Character *c) { return GameObjectManager::isCop(a); }
int xcop3(int a, Vehicle *v, Character *c) { return GameObjectManager::isCop(a); }
int xcop4(int a, Vehicle *v, Character *c) { return GameObjectManager::isCop(a); }
int xcop5(int a, Vehicle *v, Character *c) { return GameObjectManager::isCop(a); }
int xcop6(int a, Vehicle *v, Character *c) { return GameObjectManager::isCop(a); }
int xcop7(int a, Vehicle *v, Character *c) { return GameObjectManager::isCop(a); }

// Difference: 30 words without relocations differ, first at +0x10; .LC0: contents differ from retail at 0xd36a20.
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
    void recordRanOverPed();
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

// Difference with --param large-unit-insns=0 --param inline-unit-growth=5: 157 of
// 284 words, from two causes. Retail places the two rarely run normalise blocks
// before the old calculation, here they follow it; and the inlined product of the
// rotation and the direction loads Z, X, Y in retail, Z, Y, X here. Tried: both
// orders of the branches, separate inline functions, a switch, other normalise
// helpers, a branch hint, a cross product helper and -fno-early-inlining.
extern bool g_oldCalculateRotation;

// Name inferred.
inline Vector3 offsetFrom(const Vector3 &position, const Vector3 &origin)
{
    Vector3 result(position);
    result.X -= origin.X;
    result.Y -= origin.Y;
    result.Z -= origin.Z;
    return result;
}

glitch::core::quaternion Character::calculateRotation(float angle, float)
{
    if (g_oldCalculateRotation) {
        Vector3 direction = offsetFrom(GetPosition(), CameraManager::getInstance()->getPosition());
        direction = direction.normalize();
        Vector3 side = Vector3(0.0f, 0.0f, 1.0f).crossProduct(direction);
        side.normalize();
        const Vector3 front = glitch::core::ZRotation(-angle) * GetFront();
        float turn = (rotatesClockwise ? -1.0f : 1.0f) * side.dotProduct(front);
        if (isLockedToTarget())
            turn = glitch::core::clamp(turn, -0.1f, 0.1f);
        return sceneNode->getRotation() * glitch::core::ZRotation(turn);
    } else {
        const Vector3 forward(0.0f, -1.0f, 0.0f);
        Vector3 direction = GetPosition() - CameraManager::getInstance()->getPosition();
        direction.Z = 0.0f;
        normalizeVector(direction);
        if (!rotatesClockwise)
            angle += 3.14159265f;
        const glitch::core::ZRotation turn(angle);
        const Vector3 heading = turn * direction;
        glitch::core::quaternion rotation;
        rotation.rotationFromTo(forward, heading);
        rotation.normalize();
        return rotation;
    }
}
