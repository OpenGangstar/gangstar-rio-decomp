// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/vehicles/Airplane.h"

// 2328 bytes, the right size. 4 of 582 words differ, first at +0x678: retail loads the constants of
// the second and the third volume in the other order.
void Airplane::UpdateCarSounds()
{
    if (!carSounds || !carSoundParameters)
        return;
    carSoundParameters->mode = carSoundMode;
    if (carSoundMode == 2) {
        carSoundParameters->rpm = static_cast<int>(enginePitchSpeed / soundMaximumSpeed * rpmRange) + idleRpm;
        carSoundParameters->trigger = carSoundTrigger;
        carSoundParameters->gear = gear;
        if (loadCountdown) {
            carSoundParameters->load = load;
        } else {
            bool throttle;
            if (driveState == 1)
                throttle = soundFlags & 1;
            else if (driveState == 3)
                throttle = (soundFlags >> 1) & 1;
            else
                throttle = false;
            if (gearFloat == static_cast<float>(gear) && throttle && carSoundParameters->rpm != 0 && !carSoundTrigger)
                carSoundParameters->load = 1;
            else
                carSoundParameters->load = 0;
            if (load != carSoundParameters->load)
                loadCountdown = s_vehicleSoundSettings[soundType].loadDuration;
        }
        loadCountdown -= static_cast<unsigned int>(GS3DStuff::s_dt);
        if (loadCountdown < 0)
            loadCountdown = 0;
        if (!carSoundTrigger && !engineLoadFlag)
            carSoundParameters->load = 1;
        carSoundParameters->scale = 1.0f;
        carSoundParameters->rpmCopyB = carSoundParameters->rpm;
        carSoundParameters->rpmCopyA = carSoundParameters->rpm;
        const float engine = carSoundParameters->rpm;
        SoundManager *sounds = SoundManager::getInstance();
        vox::VoxEngine::GetVoxEngine();
        if (vehicleType == 286) {
            float volume;
            float volume1 = 0.0f;
            float volume3 = 0.0f;
            float volume2 = 0.0f;
            if (engine > 0.0f && engine <= 1600.0f) {
                volume = engine * 0.5f / 1600.0f;
                volume1 = 1.0f;
            } else {
                volume = (engine - 1600.0f) * 0.5f / 3900.0f + 0.5f;
                if (volume > 1.0f)
                    volume = 1.0f;
                if (engine > 1600.0f && engine <= 2500.0f) {
                    volume2 = (engine - 1600.0f) / 900.0f;
                    volume1 = 1.0f - volume2;
                } else if (engine > 2500.0f && engine <= 5000.0f) {
                    volume3 = (engine - 2500.0f) / 2500.0f;
                    volume2 = 1.0f - volume3;
                } else if (engine > 5000.0f && engine <= 6000.0f) {
                    volume3 = 1.0f;
                }
            }
            if (volume1 <= 0.0f)
                sounds->stop(emitter_8b8, 0.2f);
            if (volume2 <= 0.0f)
                sounds->stop(emitter_8e0, 0.2f);
            if (volume3 <= 0.0f)
                sounds->stop(emitter_908, 0.2f);
            if (driveState == 1 && (soundFlags & 1) && !wheels[0].onGround && !wheels[1].onGround
                && (wheels[2].onGround || wheels[3].onGround)) {
                if (!sounds->isSoundPlaying(emitter_840) && unknown_958)
                    emitter_840 = sounds->play("jet_up", 0, 0.0f);
            }
            if (volume1 > 0.0f && !carSoundTrigger) {
                sounds->setVolume(emitter_8b8, volume1 * volume);
                if (!sounds->isSoundPlaying(emitter_8b8)) {
                    sounds->setVolume(emitter_8b8, 0.0f);
                    emitter_8b8 = sounds->play("jet_loop_1", 1, 0.2f);
                }
            }
            if (volume2 > 0.0f && !carSoundTrigger) {
                sounds->setVolume(emitter_8e0, volume2 * volume);
                if (!sounds->isSoundPlaying(emitter_8e0)) {
                    sounds->setVolume(emitter_8e0, 0.0f);
                    emitter_8e0 = sounds->play("jet_loop_2", 1, 0.2f);
                }
            }
            if (volume3 > 0.0f && !carSoundTrigger) {
                sounds->setVolume(emitter_908, volume3 * volume);
                if (!sounds->isSoundPlaying(emitter_908)) {
                    sounds->setVolume(emitter_908, 0.0f);
                    emitter_908 = sounds->play("jet_loop_3", 1, 0.2f);
                }
            }
            if (wheels[0].onGround && wheels[1].onGround && wheels[2].onGround && wheels[3].onGround)
                unknown_958 = true;
        } else {
            if (engine >= 1600.0f) {
                float volume = (engine - 1600.0f) / 1600.0f;
                const float pitch = engine / 3200.0f;
                if (volume > 1.0f)
                    volume = 1.0f;
                else if (volume < 0.0f)
                    volume = 0.0f;
                sounds->setPitch(emitter_868, pitch);
                sounds->setVolume(emitter_868, volume);
                if (!sounds->isSoundPlaying(emitter_868) && !sounds->IsSoundPaused(emitter_868))
                    emitter_868 = sounds->play("plane_ride", 1, 0.0f);
            } else {
                sounds->stop(emitter_868, 0.0f);
            }
            const float pitch = engine / 1600.0f;
            float volume = pitch;
            if (volume > 1.0f)
                volume = 1.0f;
            else if (volume < 0.0f)
                volume = 0.0f;
            sounds->setPitch(emitter_890, pitch);
            sounds->setVolume(emitter_890, volume);
            if (!sounds->isSoundPlaying(emitter_890) && !sounds->IsSoundPaused(emitter_890))
                emitter_890 = sounds->play("plane_idle", 1, 0.0f);
        }
        carSounds->Update(carSoundParameters);
        gearFloat = static_cast<float>(gear);
        rpm = carSoundParameters->rpm;
        load = carSoundParameters->load;
        if (carSoundTrigger)
            carSoundTrigger = false;
    } else if (carSoundMode == 0) {
        carSounds->Update(carSoundParameters);
    }
}
