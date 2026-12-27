// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// Does not match yet: 10 words differ: only the registers r5 and r6 are exchanged.
#define VEHICLE_CALLS_SOUND_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

void Vehicle::clearWithNitro()
{
    if (usingNitro) {
        accelerationForce /= 1.4f;
        usingNitro = false;
        stopNitroParticles();
    }
    if (nitroSoundPlaying) {
        SoundManager *manager = SoundManager::getInstance();
        manager->stop(nitroHandle, 0.0f);
        nitroSoundPlaying = false;
        manager->play("sfx_nitro_end", false, 1.0f, 0.0f);
    }
}
