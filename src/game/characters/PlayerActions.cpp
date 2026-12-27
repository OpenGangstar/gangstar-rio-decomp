// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Longer functions that are adapted in part from gangstar-mv-decomp src/game/characters/Player.cpp.

#include "PlayerTypes.h"

void Player::grenadePressed()
{
    if (g_throwGrenadeInterupt)
        g_throwGrenadeInterupt = false;
    if (!g_throwGrenadeEnded)
        return;
    Weapon *grenade = WeaponManager::getInstance()->getWeaponOfClass(s_player, 4);
    if (!grenade)
        return;
    if (!grenade->hasAmmo(weaponInfos))
        return;
    if (isSprinting) {
        stopSprinting();
        CHudManager::getInstance()->hideSprint(true);
    }
    meleeReset();
    if (!target)
        unknown_964 = getAttackableTarget();
    if (!unknown_554 && !isInsideVehicle() && isInMeleeRange(0)) {
        if (!unknown_9b4) {
            unknown_964 = getAttackableTarget();
            if (unknown_964 && canSeeTarget(unknown_964))
                lockTarget(unknown_964, false);
        }
        Character *victim = static_cast<Character *>(target);
        if (!victim)
            return;
        if (!victim->isHuman())
            return;
        if (victim->isInsideVehicle())
            return;
        if (victim->isFallenDown)
            return;
        setGrenade();
        AnimationManager::getInstance()->switchAnimation(animations, 119, animations, 128);
        if (AnimationManager::getInstance()->getAnimation(animations, 119) > 0) {
            bool &canFlinch = reinterpret_cast<bool &>(unknown_8e0[0]);
            g_canFlinch = canFlinch;
            canFlinch = false;
            setAnimation(119, 1.0f, 1, onMeleeHitAnimationEnd, false);
            setAnimationToMonitor(119, false);
            rushTarget();
            target->applyDamage(-(grenade->damage + grenade->bonusDamage), grenade->damageType, this, grenade->metatype);
            reinterpret_cast<int &>(victim->unknown_901[3]) =
                Weapon::getProjectileMetatypeFromAmmoType(grenade->getAmmoType());
            WeaponManager::getInstance()->subAmmo(grenade->getAmmoType(), 1, *weaponInfos);
            victim->setTurnTowardPoint(GetPosition());
            AnimationManager::getInstance()->switchAnimations(
                *victim, victim->animations, AnimationManager::getInstance()->getAnimationSet(grenade->animationSet));
            victim->setAction(70, 122);
            victim->fallDown();
            victim->setProperty(42, 0);
            g_throwGrenadeStarted = true;
        } else {
            setWeapon(getWeapon()->getWeaponType());
            Character::leaveCombat();
        }
    } else {
        setGrenade();
        grenade->checkSound(this);
        move(0.0f, 0.0f);
        g_throwTimer = Application::getTime();
        if (grenade->getWeaponType() == 28) {
            SoundManager::getInstance()->playInterfaceSound("grenade_arm", false, 0.0f);
            grenade->startGrenadeTimer();
        } else {
            SoundManager::getInstance()->playInterfaceSound("molotov_arm", false, 0.0f);
        }
        CHudManager::getInstance()->pokeThrowBar(false);
        g_throwGrenadeEnded = false;
        g_throwGrenadeStarted = true;
    }
}

void Player::switchPlayer(Player *player)
{
    if (s_player == player) {
        s_player->getAIController()->setBehavior(BehaviorManager::PLAYER);
        return;
    }
    if (s_player) {
        s_player->removeFromDebugger();
        s_player->Stop();
        GameObjectManager::sGom.Add(s_player, 0);
        if (s_player->getVehicle()) {
            const Vector3 position = s_player->getVehicle()->GetPosition();
            s_player->moveOutOfVehicle();
            s_player->SetPosition(position);
        }
        s_player->unknown_6b0[0] = false;
        s_player->vehicleFlags &= ~16;
        s_player->setAttacked(0, false);
        s_player->unknown_8d4[10] = false;
        reinterpret_cast<int &>(s_player->unknown_5f8[0]) = -1;
        s_player->getAIController()->setBehavior(BehaviorManager::CHARACTER);
        WeaponManager::getInstance()->unlimitedAmmo(*s_player->weaponInfos, true);
    }

    s_player = player;
    player->init();
    player->addToDebugger();
    player->getAIController()->setBehavior(BehaviorManager::PLAYER);
    player->currentContext = CONTEXT_NONE;
    player->switchContext(CONTEXT_DEFAULT, false);
    if (player->vehicle) {
        player->moveTo(player->vehicle);
    } else {
        player->reparentToWorld(true);
        Application::s_application->controlManager->exitVehicle(true, false);
        player->setAnimation(79, 1.0f, 125, onAnimationEnd, false);
        player->setAnimation(89, 1.0f, 125, onAnimationEnd, false);
    }
    player->unknown_6b0[0] = true;
    GameObjectManager::sGom.Remove(player);
    Application::s_application->controlManager->resetToPlayer();
    CHudManager *const hud = CHudManager::getInstance();
    if (hud->unknown_c8)
        hud->unknown_c8->owner = player;
    AnimationManager::getInstance()->getCombatAnimList(*player, *player->getWeapon());
    WeaponManager::getInstance()->unlimitedAmmo(*player->weaponInfos, false);
}
