// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Functions whose rarely taken blocks retail moved to the end. The hint in MoveTo() only reproduces
// that block order.

#include "PlayerTypes.h"

// The order of the conditions follows gangstar-mv-decomp src/game/characters/Player.cpp.
// "used" is a stand-in: it keeps GCC from expanding the function before it estimates the branches, and the block of a pressed button
// then stands at the end, as in retail. The function is inferred; retail has only its code, expanded.
__attribute__((used)) static inline bool isAttackPressed()
{
    if (CHudManager::getInstance()->screen->isAttackPressed)
        return true;
    return false;
}

void Player::updateLockTarget()
{
    if ((!unknown_9b4
         && (aimingTimer
             || ((isInsideVehicle() || unknown_554) && CHudManager::getInstance()->screen->isAttackPressed)))
        || (unknown_9b3 && !isMeleeing && (!animator.isCurrentMainAnimation(119) || mainAnimation.clip.unknown_02))
        || wantsLockToggle) {
        unknown_964 = getAttackableTarget();
        if (unknown_964 && unknown_964->isVisibleOnScreen()) {
            if (canSeeTarget(unknown_964))
                lockTarget(unknown_964, false);
        }
        if (wantsLockToggle) {
            if (unknown_9b4) {
                unknown_9b4 = false;
                unknown_9b3 = false;
            } else if (unknown_9b3) {
                unknown_9b3 = false;
                unknown_9b4 = true;
            }
            wantsLockToggle = false;
        }
    }
    if (unknown_9b4 || unknown_9b3) {
        if (!target || target->isDead()) {
            delockTarget();
            if (isAttackPressed())
                setAimingTimer();
            else
                Character::leaveCombat();
        } else if (unknown_9b3
                   && ((!target->isVisibleOnScreen() && !g_throwGrenadeStarted)
                       || (getWeapon()->isMelee() && !isInMeleeRange(target)))) {
            delockTarget();
            if (isAttackPressed())
                setAimingTimer();
            else
                Character::leaveCombat();
        } else if (!aimingTimer && !isInMeleeRange(target) && !getWeapon()->isMelee() && !isCovered()
                   && !animator.isCurrentMainAnimation(163) && !isSprinting) {
            drawWeapon();
            setAimingTimer();
        }
    } else if (aimingTimer) {
        if (CHudManager::getInstance()->screen->isAttackPressed) {
            setAimingTimer();
        } else if (isCombatTimerExpired()) {
            aimingTimer = 0;
            if (isInTurret())
                lowerWeapon(false);
        }
    }
}

// Two calls keep the two comparisons apart, as in VehicleUpdate.cpp.
static inline bool hasType(const Vehicle *vehicle, int type) { return vehicle->metatype == type; }

// Whether the sounds of the surroundings stop in a vehicle. The function and its name are inferred: retail has only its code, expanded.
static inline bool stopsAmbientSounds(const Vehicle *vehicle)
{
    if (vehicle && !vehicle->unknown_0f8[424 - 0xf8])
        return true;
    return false;
}

void Player::finalizeEnterVehicle(bool unknown)
{
    Character::finalizeEnterVehicle(unknown);
    if (isCurrentPlayer()) {
        Application::s_application->controlManager->enterVehicle(
            this, vehicle, !ScriptManager::getInstance()->isInCinematic(), unknown);
        if (stopsAmbientSounds(vehicle))
            EnvZoneMgr::Get()->StopAmbientSounds();
        CHudManager::getInstance()->radio->setOn(Vehicle::s_radioOn);
        CHudManager *const hud = CHudManager::getInstance();
        Vehicle *const owner = vehicle;
        if (hud->unknown_c8)
            hud->unknown_c8->owner = owner;
        if (vehicle->turretWeapon) {
            CHudManager::getInstance()->setHUDWeapon(vehicle->turretWeapon);
            CHudManager::getInstance()->lockWeaponSelector(true);
        } else {
            setNextWeapon(savedWeapon);
        }
        vehicle->unknown_7d9 = true;
        if (hasState(STATE_DRIVING)) {
            int metatype = vehicle->metatype;
            int type = GameObjectManager::sGom.infos[metatype].type;
            if (type == 6)
                playSFX(33);
            else if (type == 7)
                playSFX(34);
            else if (GameObjectManager::isAirplane(metatype))
                playSFX(35);
            else if (hasType(vehicle, 491) || hasType(vehicle, 492))
                playSFX(36);
            vehicle->driveFlags &= ~0x20000000;
            vehicle->setTargetSpeed(vehicle->getMaxSpeed(), false);
            vehicle->startDriving();
            g_lockFreelook = false;
        } else {
            g_lockFreelook = true;
        }
        GPSManager::getInstance()->update(GetPosition(), true);
    }
    isGotoVehicle = false;
    isNeedClearGoto = false;
}

void Player::setWeapon(int type)
{
    if (type == 5) {
        glf::Console::Println("tdtanvn setWeapon reset");
        type = 1;
    }
    if (isInsideVehicle()) {
        if (vehicle->turretWeapon)
            return;
    }
    if (getWeapon()) {
        getWeapon()->stopVxnSound();
        getWeapon()->stopShootSound(GetPosition(), this);
    }
    Weapon *weapon = WeaponManager::getInstance()->getWeaponInList(type, *weaponInfos);
    int ammo = WeaponManager::getInstance()->getAmmo(weapon->getAmmoType(), *weaponInfos);
    int clip = weapon->clip;
    if (!weapon->isMelee() && clip == 0 && !weapon->hasAmmo(weaponInfos))
        return;
    if (ammo < clip)
        weapon->clip = ammo;
    bool &debugWeapons = reinterpret_cast<bool &>(unknown_732[8]);
    if (debugWeapons) {
        glf::Console::Println("SWITCH WEAPON\n");
        glf::Console::Println("\tBEFORE class: %s type: %s\n", getWeapon()->getClassName(), getWeapon()->getTypeName());
    }
    WeaponManager::getInstance()->swapWeapon(*this, type, *weaponInfos);
    if (isCurrentPlayer() && (g_grenadesInSelector || !getWeapon()->isGrenade()))
        CHudManager::getInstance()->setHUDWeapon(getWeapon());
    equipWeapon(getWeapon(), true, true);
    if (isCurrentPlayer() && getWeapon())
        getWeapon()->initializeGlobalConeVars();
    const bool isTargeting = target && target->info->type == 10;
    if (isTargeting)
        target->notifyTargeted(true, this);
    if (debugWeapons)
        glf::Console::Println("\tAFTER class: %s type: %s\n", getWeapon()->getClassName(), getWeapon()->getTypeName());
    weapon->playVxnSound();
    if (weapon->metatype == 80) {
        weapon->changeVxnState("initial");
        weapon->stopVxnSound();
    }
    resetTimedKillStreak();
}

void Player::MoveTo(int metatype)
{
    WantedLevelManager::expandedInstance()->forceWantedLevel(0);
    if (vehicle)
        moveOutOfVehicle();
    if (GS3DStuff::GetCurrentLocation() != 2) {
        const WorldLocation *location = World::sWorld.GetLocation(GS3DStuff::GetCurrentLocation());
        if (location->isInterior && location->name.compare("") != 0)
        {
            LevelObject *const place = GameObjectManager::sGom.GetGameObjectByName(location->name.c_str(), false);
            moveTo(place);
        }
        GS3DStuff::SwitchLocation(2);
    }
    SoundManager::expandedInstance()->stopRadio();

    float closestDistance = -1.0f;
    LevelObject *closest = 0;
    for (LevelObject *object = reinterpret_cast<GameObjectManager *&>(unknown_00c[0])->getObjectList(2)->first; object && __builtin_expect(reinterpret_cast<int &>(object->unknown_030[0]) != 0, true); object = reinterpret_cast<LevelObject *&>(object->unknown_00c[8])) {
        if (object->metatype == metatype) {
            float distance = (GetPosition() - object->GetPosition()).getLengthSQ();
            if (!closest || distance < closestDistance) {
                closest = object;
                closestDistance = distance;
            }
        }
    }
    if (closest)
        moveTo(closest);
}
