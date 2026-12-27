// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 648 bytes against 652, retail moves the block that starts the sound behind the function.
// Block order follows the branch estimate of that block: 39 % here (call 29 % combined with early return 61 %), while
// retail needs less than a third, so the block that sets the position may not lead straight to the return. The first
// comparison with the player also has its operands swapped.
//
// Vehicle::updateNitro drives the speed limit, the field of view and the sound of the player's nitro.

#define VEHICLE_CALLS_SOUND_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

void Vehicle::updateNitro(int elapsed)
{
    if (seatCount > 0 && seats[0].occupant && Player::s_player == seats[0].occupant) {
        if (usingNitro) {
            nitroTimer += elapsed;
            if (nitroTimer <= 10000) {
                if (isPlayerDriving()) {
                    if (unknown_4f8 > 0.0f) {
                        CameraManager::getInstance()->addFov(elapsed, 75, unknown_4f8);
                        if (!nitroSoundPlaying) {
                            nitroHandle = SoundManager::getInstance()->playSound("sfx_nitro", GetPosition(), true, 0.0f);
                            nitroSoundPlaying = true;
                        }
                        SoundManager::getInstance()->setSourcePos(nitroHandle, GetPosition());
                    } else {
                        CameraManager::getInstance()->subFov(elapsed, 50, 1.0f);
                        if (nitroSoundPlaying) {
                            SoundManager *const manager = SoundManager::getInstance();
                            manager->stop(nitroHandle, 0.0f);
                            nitroSoundPlaying = false;
                            manager->playSound("sfx_nitro_end");
                        }
                    }
                }
            } else {
                clearWithNitro();
            }
        } else {
            if (speed > baseMaxSpeed) {
                maxSpeed = speed;
                npcMaxSpeed = speed * 3600.0f / 1000.0f;
                setTargetSpeed(speed, true);
            } else {
                resetMaxSpeeds();
            }
            if (CameraManager::getInstance()->getFOV() > 50.0f && isPlayerDriving())
                CameraManager::getInstance()->subFov(elapsed, 50, 1.0f);
        }
    }
}
