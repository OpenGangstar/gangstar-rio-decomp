// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::collision applies the damage and the sound of the impact that setCollisionParams stored.

#define VEHICLE_CALLS_SOUND_MANAGER
#include "Vehicle.h"

void Vehicle::collision(float)
{
    if (!pendingCollisions)
        return;
    --pendingCollisions;
    objectFlags = 0;
    const float force = collisionPosition.getLength() * 3.6f;
    impactSpeed = force;

    Vehicle *crusher = 0;
    Vehicle *crushed = 0;
    if (unknown_368)
        crusher = this;
    else if (unknown_369)
        crushed = this;
    if (collisionVehicle) {
        if (collisionVehicle->unknown_368)
            crusher = collisionVehicle;
        else if (collisionVehicle->unknown_369)
            crushed = collisionVehicle;
    }
    if (!crusher || !crushed) {
        // Only one of the vehicles is crushing or being crushed: a normal impact.
    } else {
        return;
    }

    vehicleFlags |= 0x20000;
    if (!(force > 15.0f))
        return;
    const float amount = force / 280.0f * damageFactor;
    const vector3df front = GetFront();
    const float inverse = 1.0f / force;
    const float directionX = collisionPosition.X * inverse;
    const float directionY = collisionPosition.Y * inverse;
    const float directionZ = collisionPosition.Z * inverse;
    const float dot = front.X * directionX + front.Y * directionY + front.Z * directionZ;
    const float scale = collisionVehicle ? collisionVehicle->impactDamageScale : 1.0f;
    int damage;
    if (collisionMaterial == 10 || collisionMaterial == 13) {
        damage = static_cast<int>(scale * amount);
    } else {
        if (morphingMesh) {
            if (morphingMesh->getWeightCount() == 2) {
                morphingMesh->addFrontWeight(amount * 0.5f);
            } else {
                if ((collisionVehicle && dot >= 0.0f) || (!collisionVehicle && !(dot >= 0.0f)))
                    morphingMesh->addBackWeight(amount);
                else
                    morphingMesh->addFrontWeight(amount);
            }
        }
        damage = static_cast<int>(scale * (amount * 50.0f));
    }
    if (collisionMaterial != -2)
        applyDamage(damage, collisionMaterial, 0, -1);

    bool invulnerable = false;
    Character *const driver = getDriver();
    if (driver) {
        if (collisionVehicle) {
            if (Player::s_player == collisionVehicle->getDriver()
                && velocity.getLengthSQ() < collisionVehicle->velocity.getLengthSQ())
                Player::s_player->onVehicleImpact(this);
            if (damage <= 30) {
                driver->onVehicleBumped();
            } else if (WantedLevelManager::getInstance()->isAffected(*driver)
                || Player::s_player == collisionVehicle->getDriver()) {
                if (getSpeed() < collisionVehicle->getSpeed())
                    driver->applyDamage(0, 10, collisionVehicle->getDriver(), -1);
            }
        }
        invulnerable = driver->hasState(4);
    }
    if (this != Player::s_player->getVehicle() && !(vehicleFlags & 0x1000) && !invulnerable) {
        unsigned char flags = objectFlags;
        if (collisionMaterial == 10 || collisionMaterial == 13)
            flags |= 2;
        else
            flags |= 1;
        objectFlags = flags;
    } else {
        pokeHudLifeBar();
        AchievementManager::getInstance()->recordDamage(damage);
    }
    if (collisionMaterial != 10 && collisionMaterial != 13 && isCompletelyGrounded())
        onImpact(collisionPosition, force);

    if (getSpeed() > 15.0f) {
        if (collisionMaterial == 10 || collisionMaterial == 13)
            objectFlags |= 2;
        const char *const sound = getImpactSound(force, collisionMaterial, collisionVehicle);
        if (sound && !Player::s_player->hasState(0x200000000ULL)
            && (this == Player::s_player->getVehicle() || collisionMaterial == 13))
            SoundManager::getInstance()->playSound(sound, GetPosition(), false, 0.0f);
    }
}
