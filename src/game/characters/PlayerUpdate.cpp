// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-tree-ccp
// -fno-tree-ccp is fitted and stands for something in retail's source that is not known: without it Player::Update()
// has 1612 bytes in place of 1620.
// Player::Update, apart from PlayerActions.cpp because -fno-tree-ccp decides the place of the block
// that reports an empty scene node pointer. Adapted from gangstar-mv-decomp
// src/game/characters/Player.cpp. isInSnipingHUD() is hinted to reproduce its branch.

#include "PlayerTypes.h"

// The class uses this member in other functions too; one call alone is laid out differently.
// Stand-in for uses elsewhere in the retail file: without it Player::Update does not match.
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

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
