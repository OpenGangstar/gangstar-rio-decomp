// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

void *Character::getSunOcclusion()
{
    return &sunOcclusion;
}

int Character::getTargetingOffset() const
{
    return 100;
}

bool Character::hasFinishedEnteringVehicle() const
{
    return true;
}

LevelObject *Character::getAttacker() const
{
    return attacker;
}

int Character::getSpawnType()
{
    return spawnType;
}

void Character::setSpawnType(int type)
{
    spawnType = type;
}

Vehicle *Character::getVehicle() const
{
    return vehicle;
}

float Character::getHeight() const
{
    return GetPosition().Z;
}

void Character::debug() const
{
}

b2Body *Character::getBody() const
{
    return body;
}

const BoundingBox &Character::getBoundingBox()
{
    return getSkinMesh()->getTransformedBoundingBox();
}

int Character::getMaxHealth() const
{
    return maxHealth;
}

int Character::getHealth() const
{
    return health;
}

bool Character::isDead() const
{
    return hasState(STATE_DEAD) || hasState(STATE_DYING);
}

glitch::scene::ISceneNode *Character::getSkinMesh()
{
    int index = lod;
    if (index > 6)
        index = 0;
    for (; index >= 0; --index)
        if (skinMeshes[index].skin)
            return skinMeshes[index].skin;
    return 0;
}

AIController *Character::getAIController() const
{
    return aiController;
}

void Character::restoreWeapon()
{
}

void Character::removeWeapon()
{
}

void Character::setBusted(bool value)
{
    busted = value;
}

const Rtti *Character::GetRtti() const
{
    return &sRtti;
}

void Character::setWeapon(int)
{
}

bool Character::isDriving() const
{
    return hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING);
}

bool Character::isTargetable()
{
    return (objectFlags & 4) != 0;
}

unsigned int Character::getDebugColor() const
{
    if (isCurrentPlayer())
        return 2;
    if (strcmp(getIdString().c_str(), gDebugNPCWithID) == 0)
        return 4;
    return isActor() ? 9 : 7;
}

glitch::collada::CModularSkinnedMeshSceneNode *Character::GetModularSkinMesh()
{
    return ::GetModularSkinMesh(sceneNode.get());
}

void Character::Dress(glitch::scene::ISceneNode *node)
{
    glitch::collada::CModularSkinnedMeshSceneNode *mesh = GetModularSkinMesh();
    glitch::collada::CModularSkinnedMeshSceneNode *other = ::GetModularSkinMesh(node);
    for (unsigned int i = 0; i < mesh->getCategoryCount(); ++i) {
        const char *category = mesh->getCategoryName(i);
        const int from = mesh->getCategoryId(category);
        const int to = other->getCategoryId(category);
        if (from >= 0 && to >= 0) {
            const int module = mesh->getCurrentModuleId(from);
            if (module >= 0) {
                const int otherModule = other->getModuleId(mesh->getModuleName(from, module));
                if (otherModule >= 0)
                    other->setCategoryModule(to, otherModule, true);
            }
        }
    }
}

void Character::setSkinModule(const char *category, const char *module)
{
    glitch::collada::CModularSkinnedMeshSceneNode *mesh = GetModularSkinMesh();
    if (mesh) {
        int categoryId = mesh->getCategoryId(category);
        mesh->setCategoryModule(categoryId, mesh->getModuleId(module), true);
    }
}

int Character::getSkinCategoryCount()
{
    glitch::collada::CModularSkinnedMeshSceneNode *mesh = GetModularSkinMesh();
    if (mesh)
        return mesh->getCategoryCount();
    return -1;
}

int Character::getSkinModuleCount(const char *category)
{
    glitch::collada::CModularSkinnedMeshSceneNode *mesh = GetModularSkinMesh();
    if (mesh)
        return mesh->getCategoryModuleCount(mesh->getCategoryId(category));
    return -1;
}

int Character::getAnimationDataBaseID()
{
    if (GameObjectManager::isCritter(this))
        return 2;
    return animationDatabase;
}

void Character::onAnimationStart(Character *character, AnimationManager::Clip *clip)
{
    switch (clip->action) {
    case 119:
    case 212:
        return;
    }
    if (character && character->getWeapon() && character->getWeapon()->metatype == 80)
        character->getWeapon()->changeVxnState("idle");
}

void Character::onAnimationInterupt(Character *character)
{
    switch (character->mainAnimation.clip.action) {
    case 1:
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
        if (g_throwGrenadeStarted && character->isCurrentPlayer() && character->isFallDown())
            Player::s_player->grenadeAbort();
        break;
    case 163:
        if (g_throwGrenadeStarted && character->isCurrentPlayer())
            Player::s_player->grenadeAbort();
        break;
    }
}

void Character::onAnimationTransitionEnd(Character *character)
{
    switch (character->mainAnimation.clip.action) {
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
    case 178:
    case 205:
        character->readyToShoot = true;
        break;
    }
}

Character *Character::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Character(unknown);
}

Character *Character::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::GameObjectBasic data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

Character *Character::NewAndLoad(const Structs::GameObjectBasic &data, bool unknown)
{
    Character *character = New(unknown);
    character->Load(data, 0);
    character->WarmUp();
    return character;
}

void Character::setAnimationToMonitor(int animation, bool uninterruptible)
{
    monitoredFinished = false;
    monitoredUninterruptible = uninterruptible;
    monitoredAnimation = animation;
}

void Character::resetAnimationToMonitor()
{
    monitoredAnimation = -1;
    monitoredUninterruptible = false;
    monitoredFinished = true;
}

bool Character::isMonitoredAnimation(int animation) const
{
    return monitoredAnimation != -1 && monitoredAnimation == animation;
}

bool Character::hasMonitoredAnimation() const
{
    return monitoredAnimation != -1 && !monitoredFinished;
}

bool Character::hasUninterruptibleMonitoredAnimation() const
{
    return hasMonitoredAnimation() && monitoredUninterruptible;
}

void Character::Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory)
{
    LevelObject::Load(data, factory);
    unknown_678 = data.unknown_4c;
    setTypeFlag(1);
}

bool Character::isInMeleeRange(LevelObject *object) const
{
    if (!object)
        object = target;
    if (!object)
        object = unknown_964;
    if (!object)
        return false;
    if (object->isHuman() && static_cast<Character *>(object)->isInAVehicle()
        && !GameObjectManager::isJetpack(static_cast<Character *>(object)->getVehicle()->metatype))
        return false;
    float distance;
    if (isCurrentPlayer() && object->isVehicle() && coverFixture && coverFixture->body->cover->object == object)
        distance = (GetPosition() - getCoverDestination()).getLengthSQ();
    else
        distance = (GetPosition() - object->GetPosition()).getLengthSQ();
    float range;
    if (meleeRange > 0 && meleeRange <= 300)
        range = meleeRange * meleeRange;
    else if (isCurrentPlayer() && !(object->isHuman() && static_cast<Character *>(object)->unknown_77e))
        range = getWeapon()->meleeRange * getWeapon()->meleeRange;
    else
        range = 90000.0f;
    const LevelObject *currentTarget = target;
    if (object == currentTarget) {
        if (isCurrentPlayer())
            range *= 3.0f;
        else if (isMeleeing)
            range += range;
    }
    return distance <= range;
}

bool Character::wantToMeleeHit() const
{
    return kickState != -1 || kicksLeft > 0;
}

bool Character::isAtWaterLevel() const
{
    glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
    return transform[14] <= physicAttributes->groundHeight;
}

bool Character::isInWater() const
{
    return isInDeepWater();
}

bool Character::isInDeepWater() const
{
    glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
    return transform[14] <= physicAttributes->groundHeight - 140.0f;
}

void Character::setFollowPath(const Path *value, bool loop, bool unknown1, bool unknown2, int unknown3, int unknown4)
{
    path = value;
    pausedPath = 0;
    loopPath = loop;
    unknown_91d = loop && unknown1;
    unknown_91e = unknown2;
    unknown_920 = unknown3;
    waypoint = -1;
    unknown_928 = unknown4;
    reversePath = false;
    if (!path)
        return;
    int count = path->getWaypointCount();
    if (count == 0)
        return;
    if (count == 1 && loopPath) {
        loopPath = false;
        unknown_91d = false;
    }
    resumeFollowPath();
}

void Character::pauseFollowPath()
{
    if (path && unknown_91e)
        pausedPath = waypoint < path->getWaypointCount() - 1 ? path : 0;
    else
        pausedPath = path;
    path = 0;
}

void Character::resumeFollowPath()
{
    if (pausedPath) {
        path = pausedPath;
        pausedPath = 0;
    } else if (!path) {
        if (guard.radius > 0.0f)
            setDestination(getGuardZoneCenter(), 100, true, false, false);
        return;
    }
    aiSetDestination(0);
    hasDestination(true);
    physicAttributes->unknown_58 = 0;
    physicAttributes->unknown_54 = -1;
    if (waypoint == -1)
        physicAttributes->unknown_5c = 0;
    else
        physicAttributes->unknown_5c = waypoint;
    if (loopPath)
        destination.set(0.0f, 0.0f, 0.0f);
    else
        path->getWaypoint(path->getWaypointCount() - 1, destination);
    physicAttributes->unknown_60 = 0.0f;
}

void Character::clearFollowPath()
{
    setFollowPath(0, false, false, false, 0, 0);
}

bool Character::getNextWaypoint(Vector3 &position)
{
    if (!path)
        return false;
    if (!loopPath) {
        if (waypoint + 1 >= path->getWaypointCount())
            return false;
        return path->getWaypoint(waypoint + 1, position);
    }
    if (waypoint + 1 >= path->getWaypointCount())
        return path->getWaypoint(0, position);
    return path->getWaypoint(waypoint + 1, position);
}

bool Character::lastWaypoint(Vector3 &position)
{
    if (path)
        return path->getWaypoint(path->getWaypointCount() - 1, position);
    return false;
}

bool Character::currentWaypoint(Vector3 &position)
{
    if (path)
        return path->getWaypoint(waypoint, position);
    return false;
}

void Character::bumpManeuver()
{
    Vehicle *targetVehicle = static_cast<Character *>(target)->getVehicle();
    if (targetVehicle && targetVehicle != (Vehicle *)unknown_76c)
        setDestination(targetVehicle->GetPosition(), 100, true, false, false);
    else
        setDrivingManeuver(CHASE_7);
}

void Character::copStop()
{
    if (unknown_af5) {
        if (stopAndLeaveVehicle())
            unknown_af5 = false;
        return;
    }
    Vehicle *car = static_cast<Character *>(target)->getVehicle();
    if (car && car == static_cast<Vehicle *>(unknown_76c)) {
        stopAndLeaveVehicle();
        return;
    }
    const Vector3 position = translated(target->GetPosition(), target->GetFront() * 600.0f);
    if (!((GetPosition() - position).getLengthSQ() <= 250000.0f))
        setDestination(position, 100, true, false, false);
    else
        stopAndLeaveVehicle();
}

void Character::setDriveRecklessly(bool reckless)
{
    if (reckless) {
        if (vehicle)
            vehicle->driveRecklessly();
        stateFlags |= STATE_BOATING;
    } else {
        if (vehicle) {
            vehicle->clearChase();
            clearDrivingManeuver();
            aiSetDestination(0);
        }
        stateFlags &= ~STATE_BOATING;
    }
}

bool Character::isPlayer() const
{
    return info->type == 13;
}

bool Character::isCurrentPlayer() const
{
    return Player::s_player == this;
}

void Character::accelerate(float amount)
{
    if (vehicle)
        vehicle->accelerate(amount);
}

void Character::brake(float amount) const
{
    if (vehicle)
        vehicle->brake(amount);
}

void Character::turn(bool right, float intensity)
{
    if (vehicle)
        vehicle->turn(right, intensity);
}

void Character::motionPitch(float pitch)
{
    vehiclePitch = pitch;
    if (vehicle)
        vehicle->motionPitch(pitch);
}

float Character::getSpeed() const
{
    if (vehicle && hasState(STATE_IN_VEHICLE))
        return getVehicle()->getSpeed();
    return speed;
}

Vector3 Character::getLinearVelocity() const
{
    if (vehicle && hasState(STATE_IN_VEHICLE))
        return Vector3(getVehicle()->getBody()->linearVelocity.x, getVehicle()->getBody()->linearVelocity.y, 0.0f);
    return Vector3(getBody()->linearVelocity.x, getBody()->linearVelocity.y, 0.0f);
}

void Character::filterSpeed(int)
{
    const float current = isInAVehicle() ? bodySpeed(getVehicle()->getBody()) : bodySpeed(getBody());
    speed = current * 0.010000001f + speed * 0.99f;
}

void Character::fireUpdate()
{
    if (isOnFire) {
        applyDamage(0, 6, 0, -1);
        if (currentTime() - fireStartTime > 3000) {
            isOnFire = false;
            stopParticlesFX(fireParticles);
        }
    }
}

bool Character::isCovered() const
{
    return coverState == 1;
}

bool Character::isBehindCover() const
{
    return isCurrentMainAnimation(84) || isCurrentMainAnimation(216)
        || isCurrentMainAnimation(218) || isCurrentMainAnimation(82)
        || isCurrentMainAnimation(144);
}

bool Character::isGoingBehindCover() const
{
    return isCurrentMainAnimation(155) || isCurrentMainAnimation(156);
}

Vector3 Character::getCoverDestination() const
{
    return coverDestination;
}

Vector3 Character::getCoverFacing() const
{
    Vector3 facing;
    facing = Vector3(-coverNormal.X - coverNormal.Y / (coverFacingLeft ? 8.0f : -8.0f), coverNormal.X / (coverFacingLeft ? 8.0f : -8.0f) - coverNormal.Y, coverNormal.Z);
    return facing;
}

void Character::updateCoverFacing()
{
    turnToward(getCoverFacing());
    if (coverCameraState <= 1 && isCurrentPlayer() && isCovered()) {
        if (!ScriptManager::getInstance()->isInCinematic() && coverCameraState == 1)
            CameraManager::getInstance()->enterMode(0, this, 0.3f, coverMovingLeft ? 5 : 4);
        ++coverCameraState;
    }
}

bool Character::canMoveInCover(bool left) const
{
    b2Segment segment;
    const b2Vec2 &position = body->transform.position;
    segment.p1 = position;
    const b2Vec2 normal = makeVec2(coverNormal.X, coverNormal.Y);
    const b2Vec2 behind = position - 0.5f * normal;
    const b2Vec2 side = makeVec2(-coverNormal.Y, coverNormal.X);
    const b2Vec2 offset = 0.5f * (1.001f * side);
    if (left) {
        segment.p1 = segment.p1 - side;
        segment.p2 = behind - offset;
    } else {
        segment.p1 = segment.p1 + side;
        segment.p2 = behind + offset;
    }
    float fraction;
    b2Vec2 point;
    const int result = getCoverPoint(coverFixture, fraction, point, segment, unknown_554, false);
    if (debugCover) {
        glitch::video::SColor color(255, 255, 255, 255);
        GS3DStuff::drawShape(coverFixture, color);
        if (result != -1) {
            color.g = 0;
            color.b = 0;
        }
        GS3DStuff::drawSegment(segment, 400.0f, color);
    }
    return result != -1;
}

void Character::takeCover(bool enter)
{
    if (isCovered())
        return;
    if (enter) {
        vehicleFlags |= 0x40;
        stateFlags &= ~0x780000ULL;
        setClimbing(false);
        climbKind = 0;
        isHurdling = false;
        unknown_554 = true;
        coverFixture->body->cover->user = this;
        unknown_557 = true;
        unknown_555 = true;
        coverEdge = -1;
    }
    reloadingTimer2 = currentTime();
    aimingTimer = 0;
    readyToShoot = false;
    AnimationManager::getInstance()->getCombatAnimList(*this, *getWeapon());
    if (coverFacingLeft)
        setAction(163, 155);
    else
        setAction(163, 156);
    if (isAnimationValid(163))
        setAnimation(163, 1.0f, 1, onAnimationEnd, false);
    else
        setCoverState(true);
}

void Character::leaveCover(bool leave)
{
    if (isCovered()) {
        aimingTimer = 0;
        if (coverFacingLeft)
            setAction(112, 83);
        else
            setAction(112, 85);
        if (isAnimationValid(112))
            setAnimation(112, 1.0f, 1, onAnimationEnd, false);
        setCoverState(false);
    }
    if (leave) {
        if (unknown_554 && coverFixture)
            coverFixture->body->cover->user = 0;
        unknown_554 = false;
        AnimationManager::getInstance()->getCombatAnimList(*this, *getWeapon());
        leaveCombat();
        setMoveAnimation(0.0f, true);
        vehicleFlags &= ~0x20;
        if (g_throwGrenadeStarted && isCurrentPlayer())
            Player::s_player->grenadeAbort();
    }
}

void Character::elevate(float height)
{
    glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
    transform[14] += height;
    sceneNode->setAbsoluteTransformation(transform);
    sceneNode->updateAbsolutePosition(false);
}

void Character::setBlastVelocity(const b2Vec2 &velocity)
{
    blastVelocity = velocity;
}

void Character::setBlastZVelocity(float velocity)
{
    blastZVelocity += velocity;
}

void Character::updateSceneNode(int)
{
}

void Character::render()
{
}

void Character::loadAnimationFiles()
{
    SceneAnimationSet::getColladaDatabase(0, "./anim_ingame_male.bdae");
    SceneAnimationSet::getColladaDatabase(1, "./anim_ingame_female.bdae");
    SceneAnimationSet::getColladaDatabase(2, "./anim_alligator_nostream.bdae");
    InitAllInOnes();
}

void Character::setMass(float value)
{
    mass = value;
    hasCustomMass = true;
}

void Character::resetMass()
{
    if (isCurrentPlayer())
        setMass(0.0001f);
    else
        setMass(0.00005f);
}

void Character::updateMass()
{
    if (body && !body->world->IsLocked()) {
        b2MassData data;
        body->GetMassData(&data);
        data.mass = mass;
        body->SetMassData(&data);
    }
}

void Character::cleanPhysic()
{
    removeCollisions(false);
    if (physicAttributes)
        physicAttributes->ResetPlaneGrounds();
    if (!isPlayer()) {
        DestroyBody(PhysicAttributes::s_world, body, true);
        if (physicAttributes) {
            delete physicAttributes;
            physicAttributes = 0;
        }
    }
}

void Character::loadAnimationSet(int)
{
}

void Character::ready(float)
{
}

void Character::removeCollisions(bool keepActive)
{
    if (!body)
        return;
    if (keepActive) {
        for (b2Fixture *fixture = body->fixtures; fixture; fixture = fixture->next) {
            if (fixture->filter.maskBits) {
                b2Filter filter;
                filter.maskBits = 0;
                filter.categoryBits = 0;
                filter.groupIndex = 0;
                fixture->SetFilterData(filter);
            }
        }
    } else {
        body->SetActive(false);
    }
}

void Character::resetCollisions()
{
    if (!body)
        return;
    body->SetActive(true);
    for (b2Fixture *fixture = body->fixtures; fixture; fixture = fixture->next)
        fixture->SetFilterData(collisionFilter);
}

bool Character::isTargetInRange(float range, float degrees)
{
    if (target) {
        Vector3 direction = target->GetPosition() - GetPosition();
        if (direction.getLength() <= range) {
            direction.normalize();
            Vector3 front = GetFront();
            front.Z = direction.Z;
            const float angle = acosf(glitch::core::clamp(direction.dotProduct(front), -1.0f, 1.0f)) * (180.0f / 3.1415927f);
            return angle < degrees && -degrees < angle;
        }
    }
    return false;
}

void Character::setTurnTowardPoint(const Vector3 &point)
{
    if (isHurdling || isClimbing)
        return;
    turnTowardPoint = point;
    hasTurnTowardPoint = true;
}

void Character::turnToward(Vector3 direction)
{
    direction.Z = 0.0f;
    glitch::core::quaternion rotation;
    rotation.rotationFromTo(Vector3(0.0f, -1.0f, 0.0f), direction);
    rotation.normalize();
    getSceneNode()->setRotation(rotation);
    getSceneNode()->updateAbsolutePosition(false);
}

void Character::setTurnDirection(Vector3 direction)
{
    turnDirection = direction;
}

void Character::startTurn(float intensity)
{
    if (turnDirection.getLengthSQ() > 0.0f) {
        turnIntensity = intensity;
        isTurning = true;
        setAnimation(171, 1.0f, 125, onAnimationEnd, false);
    }
}

void Character::fall()
{
    setAnimation(69, 1.0f, 125, onAnimationEnd, false);
}

void Character::land()
{
    setAnimation(109, 1.0f, 125, onAnimationEnd, false);
}

void Character::enable()
{
    bool wasEnabled = isEnabled();
    LevelObject::enable();
    setAttacked(0, false);
    unknown_66c = true;
    vehicleFlags = 0;
    if (!wasEnabled) {
        init();
        setAnimation(79, 1.0f, 0, onAnimationEnd, false);
        setAnimation(89, 1.0f, 0, onAnimationEnd, false);
    }
    physicAttributes->ResetPlaneGrounds();
}

void Character::disable()
{
    if (isEnabled()) {
        reparentToWorld(false);
        LevelObject::disable();
        clean();
        updateParticles();
    }
}

void Character::SetPosition(const Vector3 &position)
{
    LevelObject::SetPosition(position);
    if (body) {
        if (physicAttributes) {
            PhysicAttributes::Ground *ground = physicAttributes->ground;
            ground->unknown_38 = 0.0f;
            ground->unknown_3c = 0.0f;
            ground->unknown_40 = 999999.0f;
        }
        positionChanged = true;
        Vector3 current = GetPosition();
        setBodyElevation(body, current.Z / 100.0f, sceneNode->getAbsoluteTransformation());
        body->SetTransform(makeVec2(current.X / 100.0f, current.Y / 100.0f), body->angle);
    }
    stateFlags &= ~0x10ULL;
}

void Character::followWall(const Vector3 &wall)
{
    Vector3 position = GetPosition();
    Vector3 front = GetFront();
    const float distance = wall.dotProduct(front) < 0.0f ? -500.0f : 500.0f;
    Vector3 destination;
    destination.X = distance * wall.X + position.X;
    destination.Y = distance * wall.Y + position.Y;
    destination.Z = distance * wall.Z + position.Z;
    setDestination(destination, 100, true, false, false);
}

bool Character::isKnockedOut() const
{
    return knockedOut;
}

void Character::show(bool update)
{
    stateFlags &= ~STATE_HIDDEN;
    if (update)
        updateVisibility();
}

void Character::hide(bool update)
{
    stateFlags |= STATE_HIDDEN;
    if (update)
        updateVisibility();
}

void Character::loadSceneNode(bool unknown)
{
    if (hasNodePool() && !sceneNode.get()) {
        sceneNode = grabSceneNode(unknown, 0, true);
        initSunOcclusion();
    }
}

void Character::OnSpawn()
{
    loadSceneNode(true);
    objectFlags |= 2;
    LevelObject::OnSpawn();
    init();
    setAnimation(79, 1.0f, 0, onAnimationEnd, false);
    setAnimation(89, 1.0f, 0, onAnimationEnd, false);
}

void Character::OnDespawn()
{
    LevelObject::OnDespawn();
    if (physicAttributes)
        physicAttributes->ResetPhysicInfo();
    if (getVehicle() && getVehicle()->getDriver() == this)
        getVehicle()->clearDriver();
    setVehicle(0);
    objectFlags &= ~2;
    clean();
    if (hasNodePool())
        dropSceneNode();
}

void Character::triggerBloodSplash(const Vector3 &position, const Vector3 &)
{
    if (bloodSplashParticles.system)
        return;
    bloodSplashParticles.grab(s_bloodSplashParticlePoolId);
    bloodSplashParticles.system->setPosition(position);
    startParticlesFX(bloodSplashParticles, false, true);
}

void Character::stopShieldParticles()
{
    shieldParticles.drop();
    secondShieldParticles.drop();
}

void Character::triggerBloodExplosion()
{
    if (bloodExplosionParticles.system)
        return;
    bloodExplosionParticles.grab(s_bloodExplosionParticlePoolId);
    bloodExplosionParticles.unknown_0c = false;
    bloodExplosionParticles.system->setPosition(sceneNode->getPosition());
    startParticlesFX(bloodExplosionParticles, false, false);
}

void Character::triggerMiniBloodExplosion()
{
    if (miniBloodExplosionParticles.system)
        return;
    miniBloodExplosionParticles.grab(s_miniBloodExplosionParticlePoolId);
    miniBloodExplosionParticles.unknown_0c = false;
    miniBloodExplosionParticles.system->setPosition(sceneNode->getPosition());
    startParticlesFX(miniBloodExplosionParticles, false, false);
}

void Character::stopAllParticles(bool shields)
{
    bloodSplashParticles.drop();
    bloodPuddleParticles.drop();
    fireParticles.drop();
    bigWaterSplashParticles.drop();
    smallWaterSplashParticles.drop();
    bloodExplosionParticles.drop();
    miniBloodExplosionParticles.drop();
    voodooParticles.drop();
    handParticles.drop();
    if (shields) {
        shieldParticles.drop();
        secondShieldParticles.drop();
    }
}

void Character::setDestination(int kind)
{
    aiSetDestination(0);
    switch (kind) {
    case 15:
        setDestination(getCoverDestination(), 31, true, false, false);
        break;
    case 11:
        if (hasTargetLastKnowPosition())
            setDestination(getTargetLastKnowPosition(), 100, true, false, false);
        break;
    }
}

void Character::aiSetDestination(LevelObject *object)
{
    hasDestination(false);
    if (object && ((!object->isVehicle() && !object->isHuman()) || object->getSceneNode())) {
        if (object->isHuman()) {
            Character *character = static_cast<Character *>(object);
            if (character->isInAVehicle()) {
                object = character->getVehicle();
                destinationRadius = g_enterCarThreshold;
            } else {
                destinationRadius = 85;
            }
        } else if (object->isVehicle()) {
            if (aiDestination != object && aiVehicle != object)
                assignedVehicleDoor = -1;
            destinationRadius = int(static_cast<Vehicle *>(object)->destinationRadius);
        } else {
            if (isDriving())
                destinationRadius = 500;
            else
                destinationRadius = 15;
        }
    }
    aiDestination = object;
    setDestinationFromAIDestination();
}

void Character::drive()
{
    if (hasState(STATE_CATCHUP) && Player::s_player->getVehicle())
        vehicle->driveFlags |= 0x10000000;
    const Vector3 direction = driveDestination - vehicle->GetPosition();
    Vector3 side = direction;
    side.rotateXYBy(90.0, Vector3());
    const float turnSide = side.dotProduct(vehicle->GetFront());
    float angle = 0.0f;
    const float length = direction.getLengthSQ();
    if (!(length < 0.1)) {
        const float cosine = direction.dotProduct(vehicle->GetFront()) / (__builtin_sqrtf(length) * vehicle->GetFront().getLength());
        if (!(cosine > 1.0f)) {
            // The hint reproduces the block order of the retail code.
            if (__builtin_expect(cosine < -1.0f, false))
                angle = 3.14159265f;
            else
                angle = (float)acos(cosine);
        }
    }
    const float intensity = getTurnIntensity(angle);
    turn(!(turnSide < 0.0f), intensity);
    if (getDrivingManeuver() != CHASE_7)
        accelerate(hasState(STATE_BOATING) ? 1.0f : 0.5f);
}

void Character::stopForObject()
{
    brake(1.0f);
}

void Character::sail()
{
    if (getDrivingManeuver() == CHASE_7)
        return;
    vehicle->accelerate(hasState(STATE_BOATING) ? 1.0f : 0.5f);
}

void Character::allowCatchup()
{
    stateFlags |= STATE_CATCHUP;
}

void Character::setAction(int action, int variant)
{
    AnimationManager::getInstance()->switchAnimation(animations, action, animations, variant);
}

void Character::setAnimationSet(int action, int variant, float speed, float blend)
{
    setAction(action, variant);
    setAnimation(action, speed, blend, onAnimationEnd, false);
}

bool Character::setAnimation(int action, float speed, int blend, AnimationCallback callback, bool force)
{
    if (firstRandomAnimation != -1)
        removeRandomAnimation();
    pendingAnimation.clip.action = action;
    pendingAnimation.clip.id = AnimationManager::getInstance()->getAnimation(animations, action);
    const AnimationManager::Descriptor *descriptor = AnimationManager::getInstance()->getAnimationDescriptor(pendingAnimation.clip.id);
    if (!unknown_731 && gDebugAllNPCsAnimation)
        isCurrentPlayer();
    if (mainAnimation.clip.action != action)
        onAnimationInterupt(this);
    if (!hasUninterruptibleMonitoredAnimation() && isMonitoredAnimation(mainAnimation.clip.action)) {
        const int monitored = AnimationManager::getInstance()->getAnimation(animations, monitoredAnimation);
        if (AnimationManager::isFullAnimation(pendingAnimation.clip.id))
            onMonitoredAnimationInterupt(this);
        else if (AnimationManager::isMainAnimation(pendingAnimation.clip.id) && AnimationManager::isMainAnimation(monitored))
            onMonitoredAnimationInterupt(this);
    } else if (!force && !ScriptManager::getInstance()->isInCinematic() && hasUninterruptibleMonitoredAnimation()
        && !isMonitoredAnimation(action)) {
        const int monitored = AnimationManager::getInstance()->getAnimation(animations, monitoredAnimation);
        if (AnimationManager::isFullAnimation(pendingAnimation.clip.id))
            return false;
        if (AnimationManager::isMainAnimation(pendingAnimation.clip.id) && AnimationManager::isMainAnimation(monitored))
            return false;
        if (AnimationManager::isSubAnimation(pendingAnimation.clip.id) && AnimationManager::isSubAnimation(monitored))
            return false;
        onMonitoredAnimationInterupt(this);
    }
    if (!force && !ScriptManager::getInstance()->isInCinematic()) {
        // The empty branch gives the order of the retail blocks.
        if (AnimationManager::isSubAnimation(pendingAnimation.clip.id) && !subAnimation.clip.unknown_02) {
            if (!AnimationManager::isFullAnimation(mainAnimation.clip.id)
                && AnimationManager::canBeInterrupted(subAnimation.clip.action, subAnimation.clip.id, animations)) {
            } else {
                return false;
            }
        } else if (AnimationManager::isMainAnimation(pendingAnimation.clip.id) && !mainAnimation.clip.unknown_02
            && !AnimationManager::canBeInterrupted(mainAnimation.clip.action, mainAnimation.clip.id, animations)) {
            return false;
        }
    }
    if (unknown_521) {
        mainAnimation.clip.blend = 125;
        unknown_521 = false;
    }
    pendingAnimation.clip.fallback = descriptor->fallback;
    pendingAnimation.clip.speed = speed;
    pendingAnimation.clip.loop = descriptor->loop;
    pendingAnimation.clip.priority = descriptor->priority;
    pendingAnimation.clip.unknown_01 = false;
    pendingAnimation.clip.unknown_02 = false;
    pendingAnimation.clip.callback = callback;
    pendingAnimation.clip.blend = blend;
    onAnimationStart(this, &pendingAnimation.clip);
    return setAnimationClip(pendingAnimation.clip, blend);
}

void Character::setNextAnimation(int action, float speed, int blend, AnimationCallback callback)
{
    int id = AnimationManager::getInstance()->getAnimation(animations, action);
    int fallback = AnimationManager::getInstance()->getAnimationDescriptor(id)->fallback;
    if (AnimationManager::isSubAnimation(id))
        nextSubAnimation.clip.setNext(action, id, fallback, speed, blend, callback);
    else
        nextMainAnimation.clip.setNext(action, id, fallback, speed, blend, callback);
}

bool Character::removeMainAnimation(int blend)
{
    AnimationManager::Clip &clip = pendingAnimation.clip;
    clip.fallback = -1;
    clip.id = -1;
    clip.priority = 6;
    clip.loop = false;
    clip.unknown_01 = false;
    clip.speed = 1.0f;
    clip.unknown_02 = false;
    clip.callback = 0;
    clip.blend = blend;
    return setAnimationClip(clip, blend);
}

bool Character::removeSubAnimation(int blend)
{
    AnimationManager::Clip &clip = pendingAnimation.clip;
    clip.fallback = -2;
    clip.id = -2;
    clip.priority = 6;
    clip.loop = false;
    clip.unknown_01 = false;
    clip.speed = 1.0f;
    clip.unknown_02 = false;
    clip.callback = 0;
    clip.blend = blend;
    return setAnimationClip(clip, blend);
}

void Character::computeAim()
{
    Vector3 direction;
    if (target) {
        if (target->info->flags & 2) {
            direction = static_cast<Character *>(target)->aimNode->getAbsolutePosition() - aimNode->getAbsolutePosition();
            normalizeVector(direction);
        } else {
            direction = target->GetPosition() - GetPosition();
            normalizeVector(direction);
        }
    } else {
        direction = CameraManager::getInstance()->camera->getDirection();
    }
    unknown_98c = Vector3(direction.X, direction.Y, 0.0f);
    normalizeVector(unknown_98c);
    unknown_998 = Vector3(unknown_98c.Y, -unknown_98c.X, 0.0f);
    normalizeVector(unknown_998);
    aimPitch = (float)acos(glitch::core::clamp(direction.dotProduct(unknown_98c), -1.0f, 1.0f));
    if (direction.Z < 0.0f)
        aimPitch = -aimPitch;
    aimYaw = (float)acos(glitch::core::clamp(unknown_98c.dotProduct(GetFront()), -1.0f, 1.0f));
    if (unknown_998.dotProduct(GetFront()) >= 0.0f)
        aimYaw = -aimYaw;
    if (aimPitch > 0.392699093f)
        aimPitch = 0.392699093f;
    else if (aimPitch < -0.392699093f)
        aimPitch = -0.392699093f;
}

void Character::applyAim()
{
    const glitch::core::quaternion first(-aimYaw, Vector3(1.0f, 0.0f, 0.0f));
    const glitch::core::quaternion second(-aimPitch, Vector3(0.0f, 0.0f, 1.0f));
    const glitch::core::quaternion current = aimNode->getRotation();
    glitch::core::quaternion rotation = !unknown_522 ? (first * second) * current : first * second;
    aimNode->setRotation(rotation);
}

void Character::aim(float horizontal, float vertical)
{
    int animation;
    if (isInAVehicle()) {
        animation = AnimationManager::getInstance()->getAnimation(animations, 178);
        if (animation == mainAnimation.clip.id) {
            animatorTree->setBlend2_5Weights(AnimationManager::getInstance()->getAnimationDescriptor(animation)->fallback, horizontal, vertical);
            return;
        }
        animation = AnimationManager::getInstance()->getAnimation(animations, 205);
        if (animation == mainAnimation.clip.id)
            animatorTree->setBlend2_5Weights(AnimationManager::getInstance()->getAnimationDescriptor(animation)->fallback, horizontal, vertical);
    } else {
        animation = AnimationManager::getInstance()->getAnimation(animations, 1);
        if (animation == subAnimation.clip.id) {
            animatorTree->setBlend9Weights(AnimationManager::getInstance()->getAnimationDescriptor(animation)->fallback, horizontal, vertical);
            return;
        }
        animation = AnimationManager::getInstance()->getAnimation(animations, 150);
        if (animation == subAnimation.clip.id)
            animatorTree->setBlend9Weights(AnimationManager::getInstance()->getAnimationDescriptor(animation)->fallback, horizontal, vertical);
    }
}

int Character::calculateBurstLength() const
{
    return randomBelow(maxBurstLength - minBurstLength) + minBurstLength;
}

int Character::calculateBurstWait() const
{
    return randomBelow(maxBurstWait - minBurstWait) + minBurstWait;
}

bool Character::canBurst() const
{
    Character *self = const_cast<Character *>(this);
    if (!unknown_9d8) {
        if (lrand48() % 2 > 0) {
            self->unknown_9e0 = calculateBurstWait();
            self->unknown_9dc = 0;
        } else {
            self->unknown_9dc = calculateBurstLength();
            self->unknown_9e0 = 0;
        }
    }
    if (unknown_9e0) {
    if (currentTime() >= (unsigned int)(unknown_9d8 + unknown_9e0)) {
        self->unknown_9dc = calculateBurstLength();
        self->unknown_9e0 = 0;
        self->unknown_9d8 = Application::getTime();
    }
    }
    bool result = false;
    if (unknown_9dc) {
        if (currentTime() >= (unsigned int)(unknown_9d8 + unknown_9dc)) {
        self->unknown_9e0 = calculateBurstWait();
        self->unknown_9dc = 0;
        self->unknown_9d8 = currentTime();
        } else
        result = true;
    }
    return result;
}

void Character::resetBurst()
{
    unknown_9d8 = 0;
    unknown_9dc = 0;
    unknown_9e0 = 0;
    burstCount = 0;
}

bool Character::isInSnipingHUD() const
{
    return false;
}

void Character::stopShooting()
{
    if (getWeapon() && !unknown_a07)
        getWeapon()->stopShootSound(GetPosition(), this);
    if (unknown_554)
        burstCount--;
}

bool Character::canAttack() const
{
    if (unknown_778)
        return false;
    if (!isInWater() && !isHurdling && !isClimbing)
        return true;
    return isInAVehicle();
}

bool Character::isReadyToShoot() const
{
    return readyToShoot;
}

int Character::getShootAnimation() const
{
    if (isInAVehicle() && !isInTurret()) {
        if (hasState(STATE_IN_VEHICLE) && vehicleDoor == 0)
            return 178;
        return 205;
    }
    int animation = -1;
    if (!hasState(STATE_IDLE))
        animation = 153;
    else if (hasState(0x400000ULL))
        animation = 151;
    else if (hasState(0x200000ULL))
        animation = 152;
    else if (hasState(0x80000ULL))
        animation = 157;
    else if (hasState(0x100000ULL))
        animation = 154;
    return animation;
}

void Character::leaveCombat()
{
    lowerWeapon(true);
    attackTimer = 0;
    readyToShoot = false;
}

bool Character::hasAttacked(unsigned int period)
{
    return currentTime() - attackTimer <= period;
}

bool Character::isWeaponClipFull() const
{
    return getWeapon()->isClipFull(weaponInfos);
}

int Character::getCoverIdleAnim() const
{
    return coverFacingLeft ? 82 : 84;
}

float Character::calculateScale(float value)
{
    if (value > 0.35000002f)
        return 0.5f + (value - 0.35000002f) / 0.65f * 0.5f;
    return 0.25f + value / 0.35000002f * 1.5000001f;
}

bool Character::canRotate(float angle, float distance, float tolerance)
{
    const bool small = __builtin_fabsf(angle) < 1.5707964f;
    const bool negative = angle < 0.0f;
    float previous = previousRotationDistance;
    if (previous < 0.0f) {
        previousRotationDistance = previous = distance;
        previousRotatesClockwise = rotatesClockwise;
        previousRotationSmall = small;
        previousRotationNegative = negative;
    }
    const float delta = __builtin_fabsf(previous - distance);
    bool result;
    if (distance >= previous && delta <= tolerance) {
        previousRotatesClockwise = rotatesClockwise;
        previousRotationSmall = small;
        previousRotationNegative = negative;
        result = true;
    } else {
        if (delta > 0.0f && (previousRotationSmall != small || previousRotationNegative != negative)) {
            if (previousRotatesClockwise == rotatesClockwise)
                rotatesClockwise = !rotatesClockwise;
        }
        result = false;
    }
    previousRotationDistance = distance;
    return result;
}

bool Character::isLockedToTarget() const
{
    return unknown_9b3 || unknown_9b4;
}

int Character::getOverTimeDamage(int interval, int damage, bool absorb)
{
    unsigned int time = currentTime();
    if (lastOverTimeDamage + interval > time)
        return 0;
    int taken = damageAbsorbtion(damage);
    if (absorb)
        damageArmor(taken);
    lastOverTimeDamage = time;
    return taken;
}

int Character::damageArmor(int damage)
{
    float absorbed = damage * armorAbsorption * 0.01f;
    float remaining = damage - absorbed;
    if (armor < absorbed) {
        absorbed -= armor;
        armor = 0;
        remaining += absorbed;
    } else {
        armor = armor - absorbed;
    }
    return remaining;
}

int Character::damageAbsorbtion(int damage)
{
    if (shield > 0) {
        if (shield < damage) {
            const int left = damage - shield;
            shield = 0;
            stopShieldParticles();
            damage = left;
        } else {
            shield -= damage;
            damage = 0;
        }
    }
    return damage;
}

bool Character::onMeleeKickAnimationEnd(Character *character, AnimationManager::Clip)
{
    if (character->isCurrentPlayer())
        Player::s_player->resetMeleeZoom();
    if (character->kicksLeft > 0) {
        character->kicksLeft--;
        character->kickState = 0;
    } else {
        character->kickState = -1;
    }
    if (character->target && !character->target->isHuman())
        character->target->applyDamage(0, 14, 0, -1);
    return character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
}

bool Character::onMeleeHitReturnAnimationEnd(Character *character, AnimationManager::Clip)
{
    if (character->isCurrentPlayer())
        Player::s_player->resetMeleeZoom();
    character->meleeReset();
    character->unknown_6eb = true;
    character->resetAnimationToMonitor();
    return character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
}

bool Character::onMeleeFlinchReturnAnimationEnd(Character *character, AnimationManager::Clip)
{
    character->isMeleeFlinching = false;
    character->meleeRecoverTime = currentTime();
    if (!character->getWeapon()->isMelee())
        character->setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    return character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
}

bool Character::onMeleeKickedAnimationEnd(Character *character, AnimationManager::Clip)
{
    character->playSFX(20);
    character->applyDamage(0, 14, 0, -1);
    AnimationManager::getInstance()->switchAnimation(character->animations, 119, character->animations, 65);
    if (AnimationManager::getInstance()->getAnimation(character->animations, 119) <= 0)
        return false;
    character->setAnimationToMonitor(119, false);
    return character->setAnimation(119, 1.0f, 1, onAnimationEnd, false);
}

void Character::AOEDamage()
{
    const Vector3 position = GetPosition();
    const float radius = float(getWeapon()->meleeRange);
    b2AABB area;
    area.lowerBound.x = (position.X - radius) / 100.0f;
    area.lowerBound.y = (position.Y - radius) / 100.0f;
    area.lowerZ = (position.Z - radius) / 100.0f;
    area.upperBound.x = (position.X + radius) / 100.0f;
    area.upperBound.y = (position.Y + radius) / 100.0f;
    area.upperZ = (position.Z + radius) / 100.0f;
    AABBQueryCallback callback(QUERY_AREA_DAMAGE);
    callback.radius = radius;
    callback.source = this;
    Weapon *weapon = getWeapon();
    callback.damage = (weapon->damage + weapon->extraDamage) * 2;
    callback.damageType = getWeapon()->unknown_e0;
    callback.angle = float(getWeapon()->getAngle());
    callback.direction = GetFront();
    PhysicAttributes::s_world->QueryAABB(&callback, area);
}

// Name inferred.
inline int meleeDamage(const Weapon *weapon)
{
    return weapon->damage + weapon->extraDamage;
}

void Character::meleeKick()
{
    if (isCovered() || (isCurrentPlayer() && Application::s_application->controls->isLocked())) {
        kicksLeft = 0;
        isMeleeing = false;
        kickState = -1;
        return;
    }
    if (!isCurrentMainAnimation(119) || mainAnimation.clip.unknown_02) {
        if (kicksLeft > 0 && kickState == -1)
            --kicksLeft;
        kickState = 0;
        AnimationManager::getInstance()->switchAnimation(animations, 119, animations, 132 + lrand48() % 2);
        if (AnimationManager::getInstance()->getAnimation(animations, 119) > 0) {
            setAnimation(119, 1.0f, 1, onMeleeKickAnimationEnd, false);
            if (target && isInMeleeRange(0)) {
                rushTarget();
                Character *victim = static_cast<Character *>(target);
                if (!(victim->info->flags & 2) || (!victim->unknown_77d && !victim->isFallenDown))
                    victim->applyDamage(-meleeDamage(getWeapon()), getWeapon()->unknown_e0, this, getWeapon()->metatype);
            }
        }
    }
}

void Character::meleeKicked()
{
    if (unknown_77d || isFallenDown)
        return;
    AnimationManager::getInstance()->switchAnimation(animations, 119, animations, 66);
    if (AnimationManager::getInstance()->getAnimation(animations, 119) > 0) {
        setAnimation(119, 1.0f, 1, onMeleeKickedAnimationEnd, false);
        setAnimationToMonitor(119, false);
    }
}

void Character::fallDown()
{
    isFallenDown = true;
}

bool Character::isFallDown()
{
    return isFallenDown;
}

void Character::knockOut()
{
    if (!unknown_77d) {
        knockedOut = true;
        if (!unknown_77e)
            fallDown();
    }
}

void Character::meleeReset()
{
    kickState = -1;
    kicksLeft = 0;
    isMeleeing = false;
}

void Character::teleportShapeToVehicle()
{
    if (getBody() && getVehicle()) {
        Vector3 door = vehicle->getDoorPosition(0);
        setBodyElevation(getBody(), door.Z / 100.0f, sceneNode->getAbsoluteTransformation());
        getBody()->SetTransform(makeVec2(door.X / 100.0f, door.Y / 100.0f), 0.0f);
    }
}

Vector3 Character::GetPosition() const
{
    if (isInAVehicle())
        return vehicle->GetPosition();
    Vector3 position;
    if (mainAnimation.clip.priority == 8) {
        Vector3 absolute = attachNode->getAbsolutePosition();
        position.X = absolute.X;
        position.Y = absolute.Y;
        position.Z = LevelObject::GetPosition().Z;
    } else {
        position = LevelObject::GetPosition();
    }
    return position;
}

void Character::aiSetVehicle(LevelObject *object)
{
    if (object && object->isHuman())
        aiVehicle = static_cast<Character *>(object)->getVehicle();
    else
        aiVehicle = object;
}

void Character::setTaggedVehicle(Vehicle *value)
{
    if (taggedVehicle)
        taggedVehicle->taggedBy = 0;
    taggedVehicle = value;
    if (value)
        value->taggedBy = this;
}

// 0.974 5 of 114 words differ, first at +0x9c
bool Character::isUnderVehicle() const
{
    if (!collidingVehicle)
        return false;
    Vector3 corners[4];
    collidingVehicle->getCollisionRect(corners, 50.0f);
    const Vector3 position = GetPosition();
    const float height = position.Z;
    const Vector3 from0 = position - corners[0];
    const Vector3 from1 = position - corners[1];
    const Vector3 from2 = position - corners[2];
    const Vector3 from3 = position - corners[3];
    const Vector3 edge0 = corners[1] - corners[0];
    const Vector3 edge1 = corners[2] - corners[1];
    const Vector3 edge2 = corners[3] - corners[2];
    const Vector3 edge3 = corners[0] - corners[3];
    if (debugVehicleCollision) {
        for (int i = 0; i < 4; ++i)
            corners[i].Z = height + 200.0f;
        GS3DStuff::draw3DLineBuffered(corners[0], corners[1], glitch::video::SColor(255, 255, 255, 255));
        GS3DStuff::draw3DLineBuffered(corners[1], corners[2], glitch::video::SColor(255, 255, 255, 255));
        GS3DStuff::draw3DLineBuffered(corners[2], corners[3], glitch::video::SColor(255, 255, 255, 255));
        GS3DStuff::draw3DLineBuffered(corners[3], corners[0], glitch::video::SColor(255, 255, 255, 255));
    }
    if (from0.Y * edge0.X - from0.X * edge0.Y < 0.0f)
        return false;
    if (from1.Y * edge1.X - from1.X * edge1.Y < 0.0f)
        return false;
    if (from2.Y * edge2.X - from2.X * edge2.Y < 0.0f)
        return false;
    return !(from3.Y * edge3.X - from3.X * edge3.Y < 0.0f);
}

bool Character::isStopped() const
{
    if (vehicle && hasState(STATE_IN_VEHICLE))
        return getVehicle()->isStopped();
    return !(stateFlags & STATE_IDLE);
}

void Character::setGuard(float radius, bool unknown)
{
    if (radius > 0.0f) {
        if (!path)
            setGuardZone(GetPosition(), GetRotation());
        unknown_948 = unknown;
    }
    guard.radius = radius;
    if (maxGuardRadius < radius)
        guard.currentRadius = radius;
}

void Character::setGuardZone(Vector3 position, glitch::core::quaternion rotation)
{
    guard.zone->SetPosition(position);
    guard.zone->SetRotation(rotation);
}

void Character::setGuardZone(Vector3 position, Vector3 direction)
{
    glitch::core::quaternion rotation;
    rotation.rotationFromTo(direction, Vector3(0.0f, 1.0f, 0.0f));
    rotation.normalize();
    setGuardZone(position, rotation);
}

Transformation *Character::getGuardZone()
{
    if (path)
        path->getWaypoint(waypoint, guard.zone->getPosition());
    return guard.zone;
}

Vector3 Character::getGuardZoneCenter() const
{
    if (path)
        return GetPosition();
    return guard.zone->GetPosition();
}

int Character::getPreviousWeapon() const
{
    return previousWeapon;
}

void Character::setPreviousWeapon(int weapon)
{
    if (previousWeapon >= 0)
        lastUsedWeapon = previousWeapon;
    previousWeapon = weapon;
}

int Character::getWeaponRange(LevelObject *object) const
{
    if (canMelee(object))
        return getWeapon()->meleeRange;
    return getWeapon()->getRange();
}

float Character::getMinSweetSpotWeaponRange(LevelObject *object) const
{
    float scale = minSweetSpot + minSweetSpot * (1.0f - (float)health / maxHealth);
    if (scale > 1.0f)
        scale = 1.0f;
    return getWeaponRange(object) * scale;
}

float Character::getMaxSweetSpotWeaponRange(LevelObject *object) const
{
    float scale = maxSweetSpot + maxSweetSpot * (1.0f - (float)health / maxHealth);
    if (scale > 1.0f)
        scale = 1.0f;
    return getWeaponRange(object) * scale;
}

bool Character::canMelee(LevelObject *object) const
{
    return !unknown_554 && !isInAVehicle() && (getWeapon()->isMelee() || (getWeapon()->isUseableInMelee() && isInMeleeRange(object)));
}

void Character::setOnFire()
{
    if (IsVisible()) {
        isOnFire = true;
        if (b_isFireOn)
            triggerFire();
        onFireTime = currentTime();
        fireStartTime = currentTime();
        isBurning = true;
        if (!isDead())
            shout(29);
    }
}

bool Character::playSFX(int sound)
{
    return CharacterSFXManager::getInstance()->playSFX(this, sound);
}

void Character::stopSprinting()
{
    if (isSprinting) {
        if (!sprint.stopTime)
            sprint.stopTime = currentTime();
        float used = (float(currentTime()) - float(sprint.startTime)) / float(sprint.duration);
        sprint.stamina -= used;
        if (sprint.stamina < 0.0f)
            sprint.stamina = 0.0f;
        setIsSprinting(false);
        unknown_aae = false;
    }
}

void Character::startSprinting()
{
    if (currentTime() >= sprint.stopTime + 500 && (stateFlags & STATE_IDLE) != 0 && !isSprinting && !sprint.exhausted
        && (!isCurrentMainAnimation(119) || mainAnimation.clip.unknown_02)) {
    const float now = float(currentTime());
    sprint.stamina += (now - float(sprint.stopTime)) / float((unsigned int)sprint.unknown_0c);
    if (sprint.stamina > 1.0f)
        sprint.stamina = 1.0f;
    if (!sprint.exhausted) {
        sprint.duration = (unsigned int)(sprint.unknown_14 * 5000.0f);
        sprint.unknown_0c = 2500;
        sprint.stopTime = 0;
        sprint.startTime = currentTime();
        setIsSprinting(true);
    }
    leaveCombat();
    unknown_aae = true;
    }
}

float Character::getCurrentStamina()
{
    return sprint.getCurrentStamina(isSprinting);
}

float Character::SprintManagement::getCurrentStamina(bool sprinting)
{
    if (sprinting) {
        const float used = (float(currentTime()) - float(startTime)) / float(duration);
        return stamina - used <= 0.0f ? 0.0f : stamina - used;
    }
    if (exhausted)
        return 0.0f;
    const float restored = (float(currentTime()) - float(stopTime)) / float((unsigned int)unknown_0c);
    return restored + stamina >= 1.0f ? 1.0f : restored + stamina;
}

void Character::setIsSprinting(bool value)
{
    isSprinting = value && !sprint.exhausted && !isHurdling && !isClimbing;
}

bool Character::canClimb(float height)
{
    bool allowed = isSprinting || height <= 50.0f || (!isCurrentPlayer() && hasState(0x100000ULL));
    if (!isCurrentPlayer()) {
        const unsigned int now = Application::s_application->device->timer->getTime();
        if (now > climbTimer + 500)
            climbTimer = now;
        else if (now >= climbTimer + 250)
            allowed = true;
    }
    return allowed && !isHurdling && !isClimbing && !unknown_66a && hasState(STATE_IDLE);
}

void Character::hurdle(float, float, Vector3 normal)
{
    unknown_900 = false;
    turnToward(Vector3(-normal.X, -normal.Y, -normal.Z));
    isSprinting = false;
    isHurdling = true;
}

void Character::setClimbing(bool climbing)
{
    if (isCurrentPlayer())
        CameraManager::getInstance()->setClimbingMode(climbing);
    if (isClimbing != climbing) {
        isClimbing = climbing;
        if (climbing)
            isSprinting = false;
    }
}

void Character::climb(float height, Vector3 wall)
{
    if (height > 150.0f || isInWater())
        startClimbing(8, height - 300.0f);
    else if (height > 50.0f)
        startClimbing(5, height - 100.0f);
    else if (height >= 30.0f)
        startClimbing(2, height - 50.0f);
    if (climbKind == 0)
        return;
    unknown_900 = false;
    turnToward(Vector3(-wall.X, -wall.Y, -wall.Z));
    setClimbing(true);
    unknown_63c = true;
}

bool Character::shout(int sound)
{
    ITimer *timer = Application::s_application->device->timer;
    unsigned int time = timer->getTime();
    if (time < shoutTimer + 2000)
        return false;
    bool played = playSFX(sound);
    shoutTimer = time;
    return played;
}

void Character::onVehicleBumped()
{
    shout(5);
}

void Character::onCombat()
{
    getWeapon();
    if (!target)
        return;
    const unsigned int now = Application::s_application->device->timer->getTime();
    if (now < attackedShoutTimer + 10000)
        return;
    if (GameObjectManager::isCop(target->metatype))
        shout(38);
    else if (GameObjectManager::isCritter(target))
        shout(39);
    else if (target->isHuman())
        shout(12);
    attackedShoutTimer = now;
}

void Character::onAttacked()
{
    ITimer *timer = Application::s_application->device->timer;
    unsigned int time = timer->getTime();
    if (time < attackedShoutTimer + 10000)
        return;
    if (shout(11))
        attackedShoutTimer = time;
}

int Character::getNameStrID() const
{
    return nameStringId;
}

void Character::setNameStrID(int id)
{
    nameStringId = id;
}

TriangleUID Character::teleportToNearestTriangle(unsigned short unknown)
{
    TriangleUID triangle;
    if (isInAVehicle())
        moveOutOfVehicle();
    Vector3 destination = PhysicAttributes::GetRandomDestination(unknown, triangle, GetPosition(), 0.0f, 0.0f, false);
    SetPosition(destination);
    glitch::core::quaternion rotation;
    const Vector3 up(0.0f, 0.0f, 1.0f);
    const glitch::core::CMatrix4<float> &transformation = sceneNode->getAbsoluteTransformation();
    const Vector3 front(transformation.M[8], transformation.M[9], transformation.M[10]);
    rotation.rotationFromTo(up, front);
    SetRotation(rotation * GetRotation());
    physicAttributes->Init(GetPosition(), boxHeight(getBoundingBox()));
    destination.Z = physicAttributes->GetHeight(destination, boxHeight(getBoundingBox()), 0, 0.0f);
    SetPosition(destination);
    goToIdle();
    return triangle;
}

void Character::shutDown(bool value)
{
    if (value)
        aiController->setBehavior(BehaviorManager::SHUTDOWN);
    else
        aiController->setBehavior(defaultBehavior);
    isShutDown = value;
}

void Character::flee(bool value)
{
    isFleeing = value;
    setProperty(160, value);
}

void Character::forceVehicleDoor(Vehicle *target, int door)
{
    removeWeapon();
    glitch::scene::ISceneNode *dummy = target->getDoorDummy(door);
    if (dummy)
        teleport(dummy, true);
    setAnimation(72, 1.0f, 125, onAnimationEnd, false);
}

void Character::startEnterVehicle(Vehicle *car, int seat)
{
    stopSprinting();
    car->immobilize();
    removeCollisions(false);
    vehicleDoor = car->getSeatDoor(seat);
    AnimationManager::getInstance()->getDrivingAnimList(*this, *car);
    const int animation = car->getEnterAnimation(seat);
    if (!isAnimationValid(animation) || car->isOnWater()) {
        enterVehicleInstantly = true;
        resetAnimationToMonitor();
        return;
    }
    if (glitch::scene::ISceneNode *node = car->getDoorDummy(seat))
        reparentNodeAndInheritOrientation(node);
    setAnimationSet(184, animation, car->enterAnimationSpeed, 125.0f);
    setAnimationToMonitor(184, false);
}

void Character::startExitVehicle(Vehicle *car)
{
    setVehicle(car);
    if (shield > 0 && isShieldVehicle(car)) {
        shieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
        secondShieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    }
    setAssignedVehicleDoor(hasAssignedVehicleDoor(car) ? assignedVehicleDoor : car->getDoorSeat(vehicleDoor), car);
    const int door = assignedVehicleDoor;
    car->immobilize();
    const int animation = car->getExitAnimation(door);
    if (!isAnimationValid(animation) || car->isOnWater()) {
        enterVehicleInstantly = false;
        resetAnimationToMonitor();
        return;
    }
    if (glitch::scene::ISceneNode *node = car->getDoorDummy(door))
        reparentNodeAndInheritOrientation(node);
    setAnimationSet(187, animation, 1.0f, 0.0f);
    setAnimationToMonitor(187, false);
}

void Character::endEjectVehicle()
{
    stateFlags &= ~STATE_EJECTED;
    vehicleFlags &= ~8;
    if (shield > 0)
        triggerShieldParticles();
}

void Character::endThrownOutVehicle()
{
    if (!isAggressive())
        stateFlags |= STATE_20000000;
    if (shield > 0)
        triggerShieldParticles();
    resetCollisions();
    stateFlags &= ~(STATE_THROWN_OUT | STATE_EJECTED | STATE_40000000 | 0x2000000ULL);
}

void Character::startThrowOutOfVehicle(Vehicle *car, int seat)
{
    car->immobilize();
    AnimationManager::getInstance()->getDrivingAnimList(*this, *car);
    const int animation = car->getThrowOutAnimation(seat);
    if (!isAnimationValid(animation) || car->isOnWater()) {
        resetAnimationToMonitor();
    } else {
        if (glitch::scene::ISceneNode *node = car->getDoorDummy(seat))
            teleport(node, true);
        setAnimationSet(206, animation, 1.0f, 125.0f);
        setAnimationToMonitor(206, false);
    }
    Character *occupant = car->getSeatOccupant(car->getSeatDoor(seat));
    occupant->setAssignedVehicleDoor(seat, 0);
    occupant->stateFlags |= STATE_40000000;
    occupant->stateFlags &= ~STATE_IN_VEHICLE;
    if (!occupant->isCurrentPlayer()) {
        occupant->setAttacked(this, true);
        occupant->target = this;
        if (isCurrentPlayer())
            Player::s_player->onHijacking(occupant);
    }
}

void Character::endThrowOutOfVehicle(Vehicle *target, int)
{
    if (!(vehicleFlags & 2))
        assignedVehicleDoor = -1;
    vehicleFlags &= ~0x100;
    if (target)
        target->mobilize();
}

void Character::startPushOutOfVehicle(Vehicle *car, int)
{
    const int seat = car->isDoorIndex(vehicleDoor) ? car->doors[vehicleDoor].seat : -1;
    const int door = car->getDoorSeat(getSeatValue(car, seat));
    if (!car->isDoorOpened(door))
        car->openDoor(door);
    Character *occupant = car->getSeatOccupant(door);
    occupant->setAssignedVehicleDoor(door, 0);
    occupant->stateFlags |= STATE_40000000;
    if (!occupant->isCurrentPlayer()) {
        occupant->setAttacked(this, true);
        occupant->target = this;
        if (isCurrentPlayer())
            Player::s_player->onHijacking(occupant);
    }
    occupant->stateFlags |= 0x2000000ULL;
    occupant->stateFlags &= ~(STATE_IN_VEHICLE | STATE_EXITING_VEHICLE);
    if (occupant->hasState(STATE_DRIVING))
        occupant->stateFlags &= ~STATE_DRIVING;
    const int animation = car->getPushOutAnimation(seat);
    if (!isAnimationValid(animation) || car->isOnWater()) {
        resetAnimationToMonitor();
        return;
    }
    setAnimationSet(206, animation, 1.0f, 125.0f);
    setAnimationToMonitor(206, false);
}

void Character::onVehicleDespawn()
{
    objectFlags |= 0x80;
    reparentToWorld(false);
    GS3DStuff::forceDespawn(this);
}

void Character::initializeEnterVehicle(bool)
{
    stateFlags |= STATE_ENTERING_VEHICLE;
}

void Character::finalizeEnterVehicle(bool unknown)
{
    if (hasState(STATE_DRIVING) && vehicleDoor != 0)
        vehicle->swapSeats(vehicleDoor, 0, false);
    const int door = vehicleDoor;
    if (vehicle->isDoorTurret(door)) {
        setAnimation(79, 1.0f, 0, onAnimationEnd, false);
        setAnimation(89, 1.0f, 0, onAnimationEnd, false);
    } else if (door == 0) {
        setAnimation(177, 1.0f, 125, onAnimationEnd, false);
    } else {
        setAnimation(199, 1.0f, 125, onAnimationEnd, false);
    }
    aiSetDestination(0);
    vehicleFlags &= ~2;
    stateFlags |= STATE_IN_VEHICLE;
    stateFlags &= ~STATE_THROWN_OUT;
    if (spawner && (spawner->flags & 0x18) == 0x18) {
        vehicle->showHighlight(highlight);
        setHighlightVisible(false);
    }
    stateFlags &= ~0x80000000ULL;
}

void Character::initializeExitVehicle(bool)
{
    vehiclePitch = 0.0f;
    stateFlags |= STATE_EXITING_VEHICLE;
}

void Character::finalizeExitVehicle(bool)
{
    vehicleDoor = -1;
    stateFlags &= ~STATE_EXITING_VEHICLE;
}

void Character::removeRandomAnimation()
{
    if (firstRandomAnimation != -1)
        firstRandomAnimation = -1;
}

void Character::updateRandomAnimations()
{
    int animation = AnimationManager::getInstance()->getAnimation(animations, randomAnimation);
    if (isAnimationEnded(!AnimationManager::isSubAnimation(animation)))
        setRandomAnimation(firstRandomAnimation, randomAnimationCount);
}

void Character::setRandomAnimation(int first, int count)
{
    removeRandomAnimation();
    int previous = randomAnimation;
    for (int i = 0; i < 3; ++i) {
        randomAnimation = lrand48() % count + first;
        if (previous != randomAnimation)
            break;
    }
    setAnimation(randomAnimation, 1.0f, 300, onAnimationEnd, false);
    firstRandomAnimation = first;
    randomAnimationCount = count;
}

void Character::updateShader()
{
    glitch::video::CGlobalMaterialParameterManager *parameters = GetVideoDriver()->globalParameters;
    parameters->setParameter(GetVideoDriver()->globalParameters->getId("LambertPower"), 0, s_lambertPower);
}

void Character::addToDebugger()
{
    if (!debugTab)
        debugTab = new (CHARACTER_FILE, 14105, 1) CharacterTab(this, "", "");
}

void Character::removeFromDebugger()
{
    delete debugTab;
    debugTab = 0;
}

void Character::setCollisionMask(int mask)
{
    if (!body)
        return;
    for (b2Fixture *fixture = body->fixtures; fixture; fixture = fixture->next) {
        if (fixture->filter.maskBits != mask) {
            b2Filter filter = collisionFilter;
            filter.maskBits = mask;
            fixture->SetFilterData(filter);
        }
    }
}

void Character::addHealth(int amount, bool raiseMaximum)
{
    health += amount;
    if (health > maxHealth) {
        if (raiseMaximum)
            maxHealth = health;
        else
            health = maxHealth;
    }
}

void Character::updateState()
{
}

void Character::debugWeaponClear()
{
    debugWeaponStarts.clear();
    debugWeaponEnds.clear();
    debugWeaponColors.clear();
}

void Character::debugSweetSpot()
{
    Vector3 position = GetPosition();
    position.Z += 100.0f;
    float scale = minSweetSpot + minSweetSpot * (1.0f - (float)health / maxHealth);
    if (scale > 1.0f)
        scale = 1.0f;
    GS3DStuff::drawCircle(position, getWeapon()->getRange() * scale, 360, glitch::video::SColor(0, 255, 0, 255));
    scale = maxSweetSpot + maxSweetSpot * (1.0f - (float)health / maxHealth);
    if (scale > 1.0f)
        scale = 1.0f;
    GS3DStuff::drawCircle(position, getWeapon()->getRange() * scale, 360, glitch::video::SColor(0, 0, 255, 255));
}

void Character::debugGuard()
{
    glitch::video::SColor color(255, 255, 255, 255);
    if (canDetectTarget(Player::s_player) && canSeeTarget(Player::s_player))
        color.set(255, 255, 0, 0);
    Vector3 position = GetPosition();
    position.Z += 100.0f;
    const Vector3 front = GetFront();
    const Vector3 edge(position.X + guard.currentRadius * front.X, position.Y + guard.currentRadius * front.Y, position.Z);
    float angle = guard.viewAngle;
    if (unknown_6de)
        angle = 180.0f;
    {
        Vector3 left = edge;
        left.rotateXYBy(angle, position);
        GS3DStuff::draw3DLineBuffered(position, left, color);
        Vector3 right = edge;
        right.rotateXYBy(-angle, position);
        GS3DStuff::draw3DLineBuffered(position, right, color);
    }
    GS3DStuff::drawCircle(position, guard.radius, 360, color);
    GS3DStuff::drawCircle(position, guard.currentRadius, 360, color);
    GS3DStuff::drawCircle(position, guard.nearDetectionRadius, 360, color);
    if (target) {
        const Vector3 start = headNode->getAbsolutePosition();
        const Vector3 end = static_cast<Character *>(target)->headNode->getAbsolutePosition();
        GS3DStuff::draw3DLineBuffered(start, end, color);
    }
}

void Character::debugState()
{
    glf::Console::Println("Health: %i / %i\n", getHealth(), getMaxHealth());
    glf::Console::Println("\tFaction: %s\n", FactionsManager::getInstance()->getFactionName(faction));
    getProperty(97);
    glf::Console::Println("\t[hasDestination]: %s\n", hasDestination() ? "true" : "false");
    glf::Console::Println("\t[isDriving]: %s\n", hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING) ? "true" : "false");
    glf::Console::Println("\t\t[IS_IN_VEHICLE]: %s\n", hasState(STATE_IN_VEHICLE) ? "true" : "false");
    glf::Console::Println("\t\t[getVehicle]: %s\n", getVehicle() ? "true" : "false");
    glf::Console::Println("\t[getFollowPath]: %s\n", path ? "true" : "false");
    glf::Console::Println("\t[m_isHijackable]: %s\n", unknown_621 ? "true" : "false");
    glf::Console::Println("\t[m_isThrowableOutOfVehicle]: %s\n", unknown_622 ? "true" : "false");
    glf::Console::Println("\t[current weapon]: %i\n", getWeapon()->getWeaponType());
    glf::Console::Println("\t[m_reputationReward]: %i\n", unknown_678);
    glf::Console::Println("\t[m_level]: %i\n", level);
    if (AnimationManager::isFullAnimation(mainAnimation.clip.id)) {
        glf::Console::Println("\t[Full anim]: [%i %s]\n", mainAnimation.clip.action, animationSetNames[mainAnimation.clip.action]);
    } else {
        glf::Console::Println("\t[Main anim]: [%i %s]\n", mainAnimation.clip.action, animationSetNames[mainAnimation.clip.action]);
        glf::Console::Println("\t[Sub anim ]: [%i %s]\n", subAnimation.clip.action, animationSetNames[subAnimation.clip.action]);
    }
}

void Character::setFollowTarget(LevelObject *object)
{
    if (!isActor()) {
        if (Player::s_player == object && GS3DStuff::isInGame())
            Player::s_player->addFollower(this);
        else if (!object && followTarget == Player::s_player)
            Player::s_player->removeFollower(this);
    }
    followTarget = object;
    aiSetDestination(0);
    if (followTarget)
        stateFlags |= STATE_FOLLOWING;
    else
        stateFlags &= ~STATE_FOLLOWING;
}

bool Character::isCombatTimerExpired() const
{
    return currentTime() >= aimingTimer + 1500;
}

bool Character::isInTurret() const
{
    if (isInAVehicle() && vehicleDoor != -1) {
        Vehicle *current = getVehicle();
        if (current->isDoorIndex(vehicleDoor))
            return current->doors[vehicleDoor].isTurret;
    }
    return false;
}

bool Character::hasCombatToken() const
{
    if (target && target->isHuman())
        return combatTokenOwner && combatTokenOwner->combatToken == this;
    return true;
}

void Character::setCombatToken(Character *owner, unsigned int id)
{
    combatToken = owner;
    owner->combatTokenOwner = this;
    combatTokenId = id;
}

void Character::resetCombatToken()
{
    if (combatToken)
        combatToken->combatTokenOwner = 0;
    combatToken = 0;
    combatTokenId = 0;
    tokenHolders.clear();
}

void Character::relinquishCombatToken()
{
    if (combatTokenOwner) {
        Character *holder = combatTokenOwner->combatToken;
        if (holder == this && combatTokenOwner->tokenHolders.size() > 1)
            holder->combatTokenOwner->resetCombatToken();
    }
}

bool Character::onAnimationPlayerEnd(Character *character, AnimationManager::Clip)
{
    const int elapsed = currentTime() - character->animationPlayerStartTime;
    glf::Console::Println("\t");
    const int length = int(character->animatorTree->getAnimator(0)->getTracks()[0]->getLength());
    glf::Console::Println(" time[%i / %i (%f)]\n", elapsed, length, float(length) / float(elapsed));
    character->animationPlayerTime += elapsed;
    character->animationPlayerLength += length;
    character->animationPlayerStartTime = currentTime();
    const unsigned int next = character->animationPlayerIndex + 1;
    if (next < (unsigned int)(character->playerAnimations.finish - character->playerAnimations.start)) {
        character->animationPlayerIndex = next;
        return character->setAnimation(character->playerAnimations[next], character->animationPlayerSpeed, character->animationPlayerBlend, onAnimationPlayerEnd, false);
    }
    {
        glf::Console::Println("ENDED total time[%i / %i (%f)]\n", character->animationPlayerTime, character->animationPlayerLength,
            float(character->animationPlayerLength) / float(character->animationPlayerTime));
        return character->setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    }
}

void Character::animationPlayerClear()
{
    playerAnimations.clear();
}

void Character::animationPlayerStart()
{
    if (playerAnimations.empty())
        return;
    animationPlayerIndex = 0;
    animationPlayerTime = 0;
    animationPlayerLength = 0;
    animationPlayerStartTime = currentTime();
    glf::Console::Println("STARTED\n");
    setAnimation(playerAnimations[animationPlayerIndex], animationPlayerSpeed, animationPlayerBlend, onAnimationPlayerEnd, false);
}

void Character::animationPlayerMelee()
{
    animationPlayerClear();
    animationPlayerAdd(126);
    animationPlayerAdd(127);
    animationPlayerAdd(128);
    animationPlayerStart();
}

bool Character::heardGunshot(LevelObject *)
{
    bool heard = false;
    if (isHuman())
        heard = (GetPosition() - s_shooter->GetPosition()).getLengthSQ() <= 9000000.0f;
    return heard;
}

void Character::setScared(LevelObject *)
{
    if (!isHuman())
        return;
    if (GameObjectManager::isCop(metatype))
        s_shooter->isCurrentPlayer(); // The result is not used.
    else if (!isAggressive())
        isFleeing = true;
}

Weapon *Character::getWeapon() const
{
    if (vehicle && hasState(STATE_IN_VEHICLE) && vehicle->turretWeapon)
        return vehicle->turretWeapon;
    return WeaponManager::getInstance()->getCurrentWeapon(*weaponInfos);
}

void Character::setAimingTimer()
{
    aimingTimer = currentTime();
}

void Character::setReloadingTimer()
{
    reloadingTimer = currentTime();
}

void Character::initCatchUp(LevelObject *object, int factor, int unknown1, int unknown2)
{
    catchUpTarget = object;
    catchUpFactor = factor / 100.0f;
    unknown_6a0 = unknown1;
    unknown_6a4 = unknown2;
    animationPlayerSpeed = 1.0f;
}

void Character::setAssignedVehicleDoor(int door, Vehicle *target)
{
    if (target) {
        if (!hasAssignedVehicleDoor(target))
            target->grabDoor(this, door);
    } else {
        assignedVehicleDoor = door;
    }
}

bool Character::hasAssignedVehicleDoor(Vehicle *target) const
{
    if (target) {
        const int door = assignedVehicleDoor;
        if (this == target->getDoorUser(door))
            return target->isDoorUsable(this, door);
    }
    return false;
}

bool Character::hasReachedDestination() const
{
    Vector3 position = GetPosition();
    Vector3 offset(position.X - destination.X, position.Y - destination.Y, 0.0f);
    return offset.getLengthSQ() <= destinationRadius * destinationRadius;
}

Character::eChaseDrivingAction Character::getDrivingManeuver() const
{
    return drivingManeuver;
}

void Character::setDrivingManeuver(eChaseDrivingAction action)
{
    drivingManeuver = action;
}

void Character::clearDrivingManeuver()
{
    drivingManeuver = CHASE_NONE;
}

void Character::setCoverState(bool covered)
{
    if (covered) {
        coverState = 1;
        if (getBody()) {
            getBody()->fixtures->shape->SetZMax(0.9f);
            getBody()->height = 0.9f;
        }
    } else {
        coverState = 0;
        if (getBody()) {
            getBody()->fixtures->shape->SetZMax(1.85f);
            getBody()->height = 1.85f;
        }
    }
}

bool Character::isAlive() const
{
    if (!LevelObject::isAlive())
        return false;
    if (hasState(STATE_DEAD) && !hasState(STATE_DYING))
        return isInSnipingHUD();
    return true;
}

bool Character::hasDestination() const
{
    return destinationSet && (isActor() || !unknown_af5);
}

void Character::hasDestination(bool value)
{
    destinationSet = value;
}

void Character::setTargetLastKnowPosition(Vector3 position)
{
    targetLastKnownPosition = position;
    knowsTargetLastPosition = true;
}

Vector3 Character::getTargetLastKnowPosition() const
{
    if (knowsTargetLastPosition || !GameObjectManager::isCop(metatype) || !s_hasCopsTargetLastKnowPosition)
        return targetLastKnownPosition;
    return s_copsTargetLastKnowPosition;
}

void Character::setHasTargetLastKnowPosition(bool value)
{
    knowsTargetLastPosition = value;
}

void Character::setLevel(int value)
{
    level = value;
}

void Character::turnIntoZombie(Character *source)
{
    attacker = source;
    if (objectFlags & 0x80000)
        objectFlags |= 0x800;
    Application::s_application->addDelayedTask(new TurnCharacterIntoZombie(this, source));
}

void Character::setHealth(int value)
{
    health = value;
    if (value <= 0)
        shield = 0;
}
