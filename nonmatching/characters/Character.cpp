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

// Difference (clean): needs -fno-early-inlining; then 2208 bytes against 2212 and
// the stores, calls and constants agree. Retail keeps the removal from the
// intersection queue in line, moves the deletion of the material out of line, and
// orders the out-of-line blocks differently. Tried: the queue search in seven
// forms, the material loop with nested and early exits, option sets for inlining
// and jump threading.
// Names inferred.
struct EnvZone {
    struct Lighting {
        unsigned char unknown_00[8];
        bool unknown_08;
    };

    unsigned char unknown_00[228];
    const Lighting *lighting;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();

    int unknown_00;
    const EnvZone *zone;
};

inline WeaponManager *WeaponManager::getInstance()
{
    static WeaponManager s_weaponManager;
    return &s_weaponManager;
}

namespace glitch {
namespace collada {

// Names of the members inferred.
class CResFile : public IReferenceCounted {
public:
    struct Library {
        unsigned char unknown_00[100];
        int materialCount;
    };

    struct Document {
        unsigned char unknown_00[32];
        Library *library;
    };

    unsigned char unknown_08[8];
    Document *document;
};

// The collada root node; its name is uncertain.
class CRootSceneNode : public scene::ISceneNode {
public:
    int getLibraryMaterialCount() const { return resource->document->library->materialCount; }

    unsigned char unknown_100[36];
    boost::intrusive_ptr<CResFile> resource;
};

}
}

void Character::clean()
{
    if (getWeapon() && !GameObjectManager::sGom.unknown_f0)
        getWeapon()->cleanShootSound();
    SoundManager::getInstance()->stop(emitter, 0.0f);
    if (vehicle) {
        vehicle->removeOccupant(this);
        stateFlags &= ~STATE_IN_VEHICLE;
    }
    getAIController()->reset();
    setAnimation(79, 1.0f, 125, 0, true);
    resetMass();
    unknown_77d = false;
    isFallenDown = false;
    unknown_77e = false;
    resetAnimationToMonitor();
    stopAllParticles(true);

    const bool keep4 = (objectFlags & 4) != 0;
    const bool keep256 = (objectFlags & 0x100) != 0;
    objectFlags = 0;
    if (keep4)
        objectFlags |= 4;
    else
        objectFlags &= ~4u;
    if (keep256)
        objectFlags |= 0x100;
    else
        objectFlags &= ~0x100u;

    turnDirection = Vector3(0.0f, 0.0f, 0.0f);
    isTurning = false;
    if (physicAttributes && physicAttributes->intersectionQueue) {
        IntersectionQueue &queue = *static_cast<IntersectionQueue *>(physicAttributes->intersectionQueue);
        DriverIterator found = findDriver(DriverIterator(queue.next), DriverIterator(&queue), this);
        if (found != DriverIterator(&queue)) {
            if (gDebugIntersectionQueue)
                glf::Console::Println("%s is cleared (despawned) of the wait queue for intersection %i\n", (*found)->getIdString().c_str(), physicAttributes->intersection);
            queue.erase(found.node);
        }
    }
    cleanPhysic();
    setVehicle(0);
    target = 0;
    vehiclePitch = 0.0f;
    aiSetDestination(0);
    target = 0;
    clearFollowPath();
    if (taggedVehicle) {
        taggedVehicle->taggedBy = 0;
        taggedVehicle = 0;
    }
    if (prop)
        detachProp();
    lastVehicle = 0;
    unknown_6ea = false;
    unknown_6eb = false;
    vehicleFlags = 0;
    mainAnimation.reset();
    subAnimation.reset();
    if (!GameObjectManager::isCritter(this))
        AnimationManager::getInstance()->resetCombatAnimList(*this);
    setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    setAnimation(89, 1.0f, 125, onAnimationEnd, false);
    unknown_6b0 = false;
    assignedVehicleDoor = -1;
    meleeRange = 0;
    enterVehicleInstantly = false;
    setAttacked(0, false);
    if (unknown_554 && coverFixture && !coverFixture->isSensor)
        coverFixture->body->cover->user = 0;
    unknown_554 = false;
    unknown_557 = true;
    coverMovingLeft = false;
    unknown_559 = false;
    coverCameraState = 4;
    coverEdge = -1;
    unknown_564 = 0.0f;
    coverFixture = 0;
    unknown_5b0 = false;
    setCoverState(false);
    unknown_600 = -1;
    unknown_621 = true;
    unknown_622 = true;
    setPreviousWeapon(-1);
    unknown_a07 = false;
    unknown_a08 = false;
    stateFlags = 0;
    if (weaponInfos)
        WeaponManager::getInstance()->releaseWeaponInfos(weaponInfos);
    weaponInfos = 0;
    collidingVehicle = 0;
    unknown_88c = 0;
    removeFromDebugger();

    glitch::collada::CRootSceneNode *node = static_cast<glitch::collada::CRootSceneNode *>(sceneNode.get());
    if (!node)
        return;
    for (int i = 0; i < node->getLibraryMaterialCount(); ++i) {
        glitch::video::MaterialPointer material = node->getMaterial(i);
        if (material.get()) {
            const unsigned short alpha = material->renderer->getParameterID("Object_Alpha", 0);
            if (alpha != 0xffff)
                material->setParameter(alpha, 0, 1.0f);
            const unsigned char technique = material->renderer->getTechniqueID("L1_----_Al_----_----_----_Dm");
            if (technique != 0xff && material->technique == technique) {
                material->technique = material->renderer->getTechniqueID("L1_----_----_----_----_----_----");
                updateShaderTechnique(EnvZoneMgr::Get()->zone->lighting->unknown_08);
            }
        }
    }
}

// Difference (die): size and every instruction agree, but the block that creates
// the SoundManager (13 words) comes before the out-of-line playSFX(25) call in
// retail and after the setAnimation(62) block here. GCC orders these blocks by
// frequency: it estimates 672 for the creation and 973 for playSFX(25), so retail
// must have estimated the creation as likelier. Tried: six forms of getInstance(),
// the forms of the conditions around it, inlining options. __builtin_expect was
// not tried.
class StoryManager {
public:
    static StoryManager *getInstance();
    void recordKill();
};

// The character behind an attack: a character itself or the owner of a
// projectile. Name inferred.
inline Character *killerBehind(LevelObject *object)
{
    if (object->isHuman())
        return static_cast<Character *>(object);
    if (object->info->flags & 8) {
        LevelObject *owner = static_cast<Character *>(object)->getAttacker();
        if (owner && owner->isHuman())
            return static_cast<Character *>(owner);
    }
    return 0;
}

void Character::die(bool animated, bool)
{
    if (getWeapon())
        getWeapon()->stopShootSound(GetPosition(), this);
    SoundManager::getInstance()->stop(emitter, 0.0f);
    resetAnimationToMonitor();
    if (unknown_554)
        leaveCover(true);
    unknown_6b0 = false;
    if (!unknown_908)
        removeSubAnimation(0);

    if (isCurrentMainAnimation(109)) {
        stateFlags |= STATE_DEAD;
    } else if (mainAnimation.clip.action == 70 || mainAnimation.clip.action == 65 || mainAnimation.clip.action == 67) {
        setAnimation(65, 1.0f, 125, onAnimationEnd, false);
        stateFlags |= STATE_DYING;
    } else if (animated && !isCurrentMainAnimation(66) && !isCurrentMainAnimation(65) && !isCurrentMainAnimation(62)
        && !isCurrentMainAnimation(63) && !isCurrentMainAnimation(67) && !isCurrentMainAnimation(25)
        && !isCurrentMainAnimation(26) && !isCurrentMainAnimation(31) && !isCurrentMainAnimation(34)
        && !isCurrentMainAnimation(37) && !isInAVehicle() && sceneNode.get()->isTrulyVisible() && !unknown_908
        && !hasState(STATE_HIDDEN)) {
        if (isInDeepWater())
            setAnimation(63, 1.0f, 125, onAnimationEnd, false);
        else
            setAnimation(64, 1.0f, 125, onAnimationEnd, false);
        stateFlags |= STATE_DYING;
    } else {
        removeCollisions(false);
        if (isInDeepWater())
            setAnimation(63, 1.0f, 125, onAnimationEnd, false);
        else
            setAnimation(62, 1.0f, 125, onAnimationEnd, false);
        stateFlags |= STATE_DEAD;
    }

    if (isInAVehicle() && getVehicle()->unknown_4f4) {
        playSFX(53);
    } else {
        if (unknown_778 == 8)
            playSFX(25);
        if (unknown_778 != 9)
            playSFX(22);
    }

    if (!isPlayer() && attacker) {
        LevelObject *source = attacker;
        Character *killer = 0;
        if (source->isHuman()) {
            killer = static_cast<Character *>(source);
        } else if (source->info->flags & 8) {
            LevelObject *owner = static_cast<Character *>(source)->getAttacker();
            if (owner && owner->isHuman())
                killer = static_cast<Character *>(owner);
        }
        Player *player = Player::s_player;
        if (killer == player) {
            if (isOnFire)
                AchievementManager::getInstance()->recordNumPplBurntStat();
            AchievementManager::getInstance()->recordDeath(*this);
            StoryManager::getInstance()->recordKill();
            player->setLastKillTime();
            if (killer->getWeapon()->getWeaponType() == 7 && player->getTotalTimedKillStreak(true) > 2)
                player->resetBloodlustTimer();
        }
    } else if (isPlayer()) {
        AchievementManager::getInstance()->recordDeath(*this);
    }

    if (vehicle && vehicle->getDriver() == this)
        vehicle->clearDriver();
    setAttacked(0, false);
    unknown_97d = false;
    stateFlags &= ~STATE_IDLE;
    stopShooting();
    GameObjectManager::sGom.SetInteraction(this, -1, -1, -1, -1, -1.0f);
    aiSetVehicle(0);
    if (objectFlags & 0x80000)
        objectFlags |= 0x800;
}
