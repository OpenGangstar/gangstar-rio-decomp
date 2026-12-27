// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::InitPools creates the scene node pools that all vehicles share.

#include "Vehicle.h"

extern int gWaterPoolId;
extern int gFireJetpackBoostPoolId;
extern int gFireJetpackIdlePoolId;
extern int gFireJetpackSmokePoolId;

void Vehicle::InitPools()
{
    SceneNodeManager *const manager = SceneNodeManager::getInstance();
    const int count = gPhonePerf->vehicleCount + 2;
    manager->findOrCreatePool(gCarLightBdae[0].file, count * 2, 0);
    manager->findOrCreatePool(gCarLightBdae[1].file, count * 2, 0);
    manager->findOrCreatePool(gCarLightBdae[2].file, count * 2, 0);
    gSmoke00PoolId = manager->findOrCreatePool("./p_smoke_00.bdae", count, 0);
    gFirePoolId = manager->findOrCreatePool("./p_fire_00.bdae", count, 0);
    gWaterPoolId = manager->findOrCreatePool("./p_water_boat_00.bdae", 4, 0);
    gSmoke01PoolId = manager->findOrCreatePool("./p_smoke_01.bdae", count * 4, 0);
    gFireJetpackBoostPoolId = manager->findOrCreatePool("./p_firejetpack_00.bdae", 2, 0);
    gFireJetpackIdlePoolId = manager->findOrCreatePool("./p_jetpack_fire.bdae", 2, 0);
    gFireJetpackSmokePoolId = manager->findOrCreatePool("./p_jetpack_smoke.bdae", 2, 0);
    gCrushedPoolId = manager->findOrCreatePool("./p_crushed_car_00.bdae", 4, 0);
    manager->findOrCreatePool("./light_car_bearcat.bdae", 6, 0);
    manager->findOrCreatePool("./light_car_police_rich.bdae", 6, 0);
    manager->findOrCreatePool("./light_boat_speedboat_police.bdae", 6, 0);
    m_singleNitroParticlePoolId = manager->findOrCreatePool("./p_nitro_moto.bdae", 8, CLightFactory::getInstance());
    m_doubleNitroParticlePoolId = manager->findOrCreatePool("./p_nitro.bdae", 8, CLightFactory::getInstance());
    m_heavyHitParticlePoolId = manager->findOrCreatePool("./p_heavy_hit.bdae", 8, CLightFactory::getInstance());
}
