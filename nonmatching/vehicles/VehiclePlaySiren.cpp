// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: playSiren 25 words and playTurret 16 words differ: only registers are rotated.
// With -fno-early-inlining and an early return for isSuspended() in SoundManager::play, 14 words of playSiren differ.
#include "../../src/game/vehicles/Vehicle.h"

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
