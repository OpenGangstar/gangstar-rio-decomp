// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING: Respawn: 1084 of 1088 bytes; retail enters the loop in the middle, after the test of the object
// Adapted from gangstar-mv-decomp src/game/characters/Player.cpp.

#include "../../src/game/characters/PlayerTypes.h"

void Player::Respawn(int metatype, bool resetWeapons)
{
    if (resetWeapons)
        WeaponManager::getInstance()->initCarryingList(*weaponInfos);
    setWeapon(1);
    savedWeapon = -1;
    leaveCover(true);
    GS3DStuff::SwitchLocation(2);
    resetCollisions();
    Character::init();
    getAIController()->setBehavior(BehaviorManager::PLAYER);
    setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    setAnimation(89, 1.0f, 0, onAnimationEnd, false);
    unknown_b6e = false;
    unknown_b6f = false;
    stateFlags = 0;
    unknown_af1[0] = false;
    unknown_af1[1] = false;
    delockTarget();
    aimingTimer = 0;
    unknown_8d4[10] = false;
    WantedLevelManager::expandedInstance()->forceWantedLevel(0);
    maxHealth = unknown_898;
    setHealth(getMaxHealth());
    reparentToWorld(true);
    if (vehicle)
        moveOutOfVehicle();
    s_player->setLastUsedVehicle(0);
    SoundManager::expandedInstance()->stopRadio();

    float closestDistance = -1.0f;
    LevelObject *closest = 0;
    for (LevelObject *object = reinterpret_cast<GameObjectManager *&>(unknown_00c[0])->getObjectList(2)->first;
         object && reinterpret_cast<int &>(object->unknown_030[0]); object = reinterpret_cast<LevelObject *&>(object->unknown_00c[8])) {
        if (object->metatype == metatype) {
            const float distance = (GetPosition() - object->GetPosition()).getLengthSQ();
            if (!closest || distance < closestDistance) {
                closest = object;
                closestDistance = distance;
            }
        }
    }
    if (closest)
        moveTo(closest);

    getWeapon()->show();
    clearPhotoTargets();
    unknown_6b0[0] = true;
    vehicleFlags |= 512;
    CHudManager::getInstance()->activateScreen();
    CameraManager::getInstance()->updateUpVector(0.0f);
    gLastWantedLevelTime = 0;
    unknown_61f[2] = true;
    unknown_61f[3] = true;
    if (CHudManager::getInstance()->isInDriveHud() || CHudManager::getInstance()->isInFlyHud())
        Application::s_application->controlManager->exitVehicle(false, false);
    else if (CHudManager::getInstance()->isInSniperHud() || CHudManager::getInstance()->isInCameraHud())
        Application::s_application->controlManager->exitSniping(false, true);
    show(false);
    if (shield > 0)
        triggerShieldParticles();
}

// NONMATCHING: Update: right size. With -fno-tree-ccp only the block that reports an empty scene
// node pointer is in another place: retail has it before the wanted level record and the test of
// STATE_DYING, the compiler puts it last. isInSnipingHUD() is hinted to reproduce its branch.
inline float distanceBetween(const Vector3 &a, const Vector3 &b)
{
    Vector3 offset(a);
    offset.X -= b.X;
    offset.Y -= b.Y;
    offset.Z -= b.Z;
    return offset.getLength();
}

void Player::Update(int elapsed)
{
    if (isCurrentPlayer()) {
        updateBloodlust(elapsed);
        updateControlsLock();
        Character::Update(elapsed);
        if (!hasState(STATE_DEAD) || hasState(STATE_DYING) || __builtin_expect(isInSnipingHUD(), true)) {
            if (WantedLevelManager::getInstance()->wantedLevel == 5)
                AchievementManager::getInstance()->recordWantedLevel(5);
        }
        if (isCovered()) {
            timeInCover += elapsed;
            if (timeInCover > 60000) {
                timeInCover = 0;
                AchievementManager::getInstance()->recordTimeInCover(1);
            }
        }
        if (isSprinting) {
            sprintTime += Application::s_application->frameTime;
            if (sprintTime > 60000) {
                sprintTime -= 60000;
                AchievementManager::getInstance()->recordTimeSprinting(1);
            }
        }
        if (!isInsideVehicle()) {
            const float distance = distanceBetween(GetPosition(), previousPosition);
            if (distance < 300.0f && distance > 0.0f)
                addDistanceTravelled(distance, 0);
        }
        previousPosition = GetPosition();
        if (GS3DStuff::isInGame())
            updateHUD();
        if (isInDeepWater() && g_throwGrenadeStarted) {
            g_throwGrenadeStarted = false;
            g_throwGrenadeInterupt = true;
            g_throwGrenadeEnded = true;
            s_player->grenadeReleased();
            CHudManager::getInstance()->toggleAttackButton(true);
            s_player->setWeapon(getWeapon()->getWeaponType());
            getWeapon()->hide();
        }
        if (!hasState(STATE_DYING) && !hasState(STATE_ENTERING_VEHICLE) && !hasState(STATE_EXITING_VEHICLE)
            && !isInDeepWater() && !Application::s_application->controlManager->isInTransition())
            updateLockTarget();
        if (unknown_6b0[0] && !isInsideVehicle()) {
            pollForCover();
        } else {
            if (unknown_554 && coverFixture() && !coverFixture()->isSensor)
                coverFixture()->userData->cover->userCount = 0;
            unknown_557 = true;
            unknown_554 = false;
            coverCameraState = 4;
            coverMovingLeft = false;
            *reinterpret_cast<int *>(unknown_560) = -1;
            unknown_559[0] = false;
            reinterpret_cast<b2Fixture *&>(unknown_580[0x2c]) = 0;
            unknown_5b0 = false;
            reinterpret_cast<float &>(unknown_560[4]) = 0.0f;
        }
        if (!Application::s_application->controlManager->isLocked() && !areControlsUnlocked && isSprinting)
            stopSprinting();
        updateState();
        updateSafehouseVehicles();

        glitch::core::CMatrix4<float> matrix(sceneNode->getAbsoluteTransformation());
        if (!unknown_b0d) {
            if (matrix[14] <= physicAttributes->groundHeight - 1.0f) {
                SoundManager::getInstance()->play("env_swim_sprint", GetPosition(), false, true, 0.0f);
                unknown_b0d = true;
            }
        } else if (matrix[14] > physicAttributes->groundHeight + 1.0f) {
            unknown_b0d = false;
        }
    } else {
        animator.updateAnimation(elapsed);
    }
}

// NONMATCHING: switchContext: 7 of 253 words differ with -fno-early-inlining. The address of the
// context's node is computed in r1 instead of r3, so that the calls of operator= use r1 directly.
void Player::switchContext(eContext context, bool save)
{
    const eContext previous = currentContext;
    if (previous == context)
        return;
    if (StoryManager::getInstance()->mission->getState() != 5) {
        ScriptManager::getInstance()->freezeRunningScripts(0, currentContext, -1);
        currentContext = context;
        ScriptManager::getInstance()->unlockFrozenScripts();
    }
    currentContext = context;

    Vector3 position;
    glitch::core::quaternion rotation;
    if (sceneNode.px) {
        position = sceneNode->getPosition();
        rotation = sceneNode->getRotation();
    }
    WantedLevelManager::expandedInstance()->resetWantedLevel();

    if (contextNodes[currentContext].px) {
        sceneNode = contextNodes[currentContext];
        animationInfo = contextAnimations[currentContext];
    } else {
        contextNodes[currentContext] = sceneNode;
        bindAnimation(animationInfo, 0, true);
        contextAnimations[currentContext] = animationInfo;
    }
    sceneNode->setRotation(rotation);
    sceneNode->setPosition(position);

    delete body->userInfo;
    b2Body *const owned = body;
    owned->userInfo = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Player.cpp", 1629, 1)
        Box2DUserInfo(this, 0.0f, 0.0f);
    setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    resetCollisions();
    CHudManager::getInstance()->showCash(currentContext == CONTEXT_DEFAULT);
    if (save && previous != CONTEXT_NONE) {
        SaveGame game;
        game.SampleAndSave(SaveGame::GetDefaultFilename());
    }
}
