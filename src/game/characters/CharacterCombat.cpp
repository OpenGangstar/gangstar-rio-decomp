// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character functions for detecting and attacking targets.
#include "CharacterInternal.h"

bool Character::canDetectTarget(Character *other)
{
    const float distance = (other->GetPosition() - GetPosition()).getLengthSQ();
    if (guard.nearDetectionRadius * guard.nearDetectionRadius >= distance
        || (guard.currentRadius * guard.currentRadius >= distance && unknown_6de))
        return true;
    if (!(guard.currentRadius * guard.currentRadius >= distance))
        return false;
    const Vector3 target = other->GetPosition();
    const Vector3 position = GetPosition();
    Vector3 offset;
    offset.X = target.X - position.X;
    offset.Y = target.Y - position.Y;
    offset.Z = target.Z - position.Z;
    const Vector3 direction = offset.normalize();
    return direction.dotProduct(GetFront()) >= cosf(guard.viewAngle * 0.0174532924f);
}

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
        bool attacks = false;
        if (chance > roll)
            attacks = elapsed <= 300;
        if (!attacks && elapsed < 1000)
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
    if (!isCurrentPlayer())
        weapon->startGrenadeTimer();
    const bool fired = weapon->shoot(this);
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
