// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::freeParticles: releases the particle pools that characters share.
#include "CharacterInternal.h"

void Character::freeParticles()
{
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    manager->drop(s_bloodSplashParticlePoolId, 0);
    manager->drop(s_bloodPuddleParticlePoolId, 0);
    manager->drop(s_fireParticlePoolId, 0);
    manager->drop(s_bigWaterSplashParticlePoolId, 0);
    manager->drop(s_smallWaterSplashParticlePoolId, 0);
    manager->drop(s_bloodExplosionParticlePoolId, 0);
    manager->drop(s_miniBloodExplosionParticlePoolId, 0);
    manager->drop(s_voodooParticlePoolId, 0);
    manager->drop(-1, 0);
    manager->drop(s_shieldParticlePoolId, 0);
    manager->drop(s_secondShieldParticlePoolId, 0);
}
