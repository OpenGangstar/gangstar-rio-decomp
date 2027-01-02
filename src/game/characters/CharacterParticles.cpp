// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=3
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// Character::canDetect() has 720 bytes in place of 640.
//
// Character functions in which the retail compiler left the intrusive_ptr
// members out of line, because the retail source file had reached the limit for
// inlining. This smaller file needs lower limits for the same result. The limits
// also leave some of the getInstance() calls in canDetect out of line.
#include "CharacterInternal.h"

void Character::triggerBloodPuddle()
{
    if (bloodPuddleParticles.system)
        return;
    bloodPuddleParticles.grab(s_bloodPuddleParticlePoolId);
    bloodPuddleParticles.unknown_0c = false;
    bloodPuddleParticles.fade(1.0f);
    if (shadowNode)
        shadowNode->setVisible(false);
    sceneNode->addChild(bloodPuddleParticles.system);
    bloodPuddleParticles.system->setPosition(Vector3(0.0f, 0.0f, 3.0f));
    startParticlesFX(bloodPuddleParticles, false, false);
}

void Character::triggerFire()
{
    if (fireParticles.system)
        return;
    fireParticles.grab(s_fireParticlePoolId);
    sceneNode->addChild(fireParticles.system);
    fireParticles.system->setPosition(Vector3(0.0f, 0.0f, 3.0f));
    startParticlesFX(fireParticles, true, false);
}

void Character::triggerVoodooParticles()
{
    if (voodooParticles.system)
        return;
    voodooParticles.grab(s_voodooParticlePoolId);
    sceneNode->addChild(voodooParticles.system);
    voodooParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    voodooParticles.unknown_0c = true;
    startParticlesFX(voodooParticles, false, false);
}

void Character::triggerShieldParticles()
{
    if (shieldParticles.system || secondShieldParticles.system)
        return;
    shieldParticles.grab(s_shieldParticlePoolId);
    sceneNode->addChild(shieldParticles.system);
    shieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    shieldParticles.unknown_0c = true;
    startParticlesFX(shieldParticles, true, false);
    secondShieldParticles.grab(s_secondShieldParticlePoolId);
    sceneNode->addChild(secondShieldParticles.system);
    secondShieldParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    secondShieldParticles.unknown_0c = false;
    startParticlesFX(secondShieldParticles, false, false);
}

void Character::triggerHandParticles()
{
    if (handParticles.system)
        return;
    handParticles.grab(-1);
    handNode->addChild(handParticles.system);
    handParticles.system->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    handParticles.unknown_0c = false;
    startParticlesFX(handParticles, false, false);
}

void Character::triggerBigWaterSplash()
{
    if (!bigWaterSplashParticles.system) {
        bigWaterSplashParticles.grab(s_bigWaterSplashParticlePoolId);
        sceneNode->addChild(bigWaterSplashParticles.system);
        startParticlesFX(bigWaterSplashParticles, false, false);
    }
    Vector3 position = bigWaterSplashParticles.system->getPosition();
    position.Z = 140.0f;
    bigWaterSplashParticles.system->setPosition(position);
}

void Character::triggerSmallWaterSplash(float height)
{
    if (!smallWaterSplashParticles.system) {
        smallWaterSplashParticles.grab(s_smallWaterSplashParticlePoolId);
        sceneNode->addChild(smallWaterSplashParticles.system);
        startParticlesFX(smallWaterSplashParticles, true, false);
    }
    Vector3 position = smallWaterSplashParticles.system->getPosition();
    position.Z = height;
    smallWaterSplashParticles.system->setPosition(position);
}

bool Character::canDetect(LevelObject *object)
{
    if (object->isHuman()) {
        Character *character = static_cast<Character *>(object);
        if (!character->unknown_903 && !FactionsManager::getInstance()->isFriendly(faction, character->faction) && !character->unknown_6df
            && (character->isCurrentPlayer() || character->GetPosition().getDistanceFromSQ(GetPosition()) < 9000000.0f)) {
            if (GameObjectManager::isCop(metatype) && WantedLevelManager::getInstance()->unknown_6b)
                return true;
            return FactionsManager::getInstance()->isHostile(faction, character->faction);
        }
        return false;
    }
    if (object->info->flags & 8)
        return (object->GetPosition() - GetPosition()).getLengthSQ() < 9000000.0f;
    if (object->isVehicle() && object != getVehicle())
        return object->GetPosition().getDistanceFromSQ(GetPosition()) < 9000000.0f;
    return false;
}
