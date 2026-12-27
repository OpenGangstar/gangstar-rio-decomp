// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

void Character::loadParticles()
{
    TimedScope scope("load particles", true);
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    s_fireParticlePoolId = gFirePoolId;
    s_bloodSplashParticlePoolId = manager->findOrCreatePool("./p_blood_00.bdae", 8, CLightFactory::getInstance());
    s_bloodPuddleParticlePoolId = manager->findOrCreatePool("./blood_puddle.bdae", 8, CLightFactory::getInstance());
    s_bigWaterSplashParticlePoolId = manager->findOrCreatePool("./p_water_01.bdae", 8, CLightFactory::getInstance());
    s_smallWaterSplashParticlePoolId = manager->findOrCreatePool("./p_water_00.bdae", 8, CLightFactory::getInstance());
    s_bloodExplosionParticlePoolId = manager->findOrCreatePool("./p_explosion_blood.bdae", 8, CLightFactory::getInstance());
    s_miniBloodExplosionParticlePoolId = manager->findOrCreatePool("./p_shotgun_blood.bdae", 8, CLightFactory::getInstance());
    s_voodooParticlePoolId = manager->findOrCreatePool("./p_voodoo.bdae", 8, CLightFactory::getInstance());
    s_shieldParticlePoolId = manager->findOrCreatePool("./p_sculls_01.bdae", 8, CLightFactory::getInstance());
    s_secondShieldParticlePoolId = manager->findOrCreatePool("./p_sculls_02.bdae", 8, CLightFactory::getInstance());
}
