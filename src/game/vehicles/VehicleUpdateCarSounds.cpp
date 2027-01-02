// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::UpdateCarSounds passes speed, gear and engine load on to the engine sound.
// The engine load is chosen in a chain of if and else with the negated tests first. Retail then tests the lowest bit of
// vehicleFlags a second time; the same choice written as one && condition folds the two tests.

#include "Vehicle.h"

void Vehicle::UpdateCarSounds()
{
    if (!carSounds || !soundParameters)
        return;
    soundParameters->mode = soundMode;
    if (soundMode == 2) {
        if (burnoutActive) {
            soundParameters->rpm = idleRpm;
            engineLoad = 1;
        } else {
            soundParameters->rpm = static_cast<int>(enginePitchSpeed / npcMaxSpeed * rpmRange) + soundIdleRpm;
        }
        soundParameters->trigger = soundTrigger;
        if (gear != -1)
            soundParameters->gear = gear;
        if (!loadTimer && !burnoutActive) {
            if (previousGear != gear || !(vehicleFlags & 1) || !soundParameters->rpm || soundTrigger)
                soundParameters->load = 0;
            else if (vehicleFlags & 1)
                soundParameters->load = 1;
            else
                soundParameters->load = engineLoad;
            if (engineLoad != soundParameters->load)
                loadTimer = gearProfiles[gearProfile].loadDuration;
        } else {
            soundParameters->load = engineLoad;
        }
        if (gear == -1)
            soundParameters->load = 0;
        loadTimer -= static_cast<unsigned int>(GS3DStuff::s_dt);
        if (loadTimer < 0)
            loadTimer = 0;
        soundParameters->scale = 1.0f;
        soundParameters->unknown_18 = soundParameters->rpm;
        soundParameters->unknown_14 = soundParameters->rpm;
        if (!soundParameters->load && metaType == 292)
            soundParameters->rpm = static_cast<int>(soundParameters->rpm * 0.8f);
        carSounds->Update(soundParameters);
        previousGear = gear;
        currentRpm = soundParameters->rpm;
        engineLoad = soundParameters->load;
        if (soundTrigger)
            soundTrigger = false;
    } else if (soundMode == 0) {
        carSounds->Update(soundParameters);
    }
}
