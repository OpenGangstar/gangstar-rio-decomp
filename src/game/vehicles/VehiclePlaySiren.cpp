// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The siren of police cars and the turning sound of the tank turret.

#define VEHICLE_KEEPS_SOUND_HELPERS
#include "Vehicle.h"

void Vehicle::playSiren()
{
    const char *const sounds[4] = { "sfx_cop_siren_1", "sfx_cop_siren_2", "sfx_cop_siren_3", "sfx_cop_siren_4" };
    const int index = lrand48() % 4;
    sirenHandle = SoundManager::getInstance()->play(sounds[index], GetPosition(), true, 1.0f, 1.0f);
    sirenPlaying = true;
}

void Vehicle::playTurret()
{
    turretHandle = SoundManager::getInstance()->play("tank_turret_move", GetPosition(), true, 1.0f, 0.25f);
}
