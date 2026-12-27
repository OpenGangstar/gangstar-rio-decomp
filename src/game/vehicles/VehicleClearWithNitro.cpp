// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::clearWithNitro ends the nitro boost: the force, the particles and the sound.

#define VEHICLE_CALLS_SOUND_MANAGER
#define VEHICLE_KEEPS_SOUND_HELPERS
#include "Vehicle.h"

void Vehicle::clearWithNitro()
{
    if (usingNitro) {
        accelerationForce /= 1.4000001f;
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
