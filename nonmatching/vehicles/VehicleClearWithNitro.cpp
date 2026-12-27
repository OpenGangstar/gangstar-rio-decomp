// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 17 words differ: only the registers r4 to r7 are rotated.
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
