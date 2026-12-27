// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted from gangstar-mv-decomp src/game/characters/Player.cpp. The object list ends at the first
// object whose field +0x30 is null; retail's block order shows that the field is a pointer.

#include "PlayerTypes.h"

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
         object && reinterpret_cast<void *&>(object->unknown_030[0]); object = reinterpret_cast<LevelObject *&>(object->unknown_00c[8])) {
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
