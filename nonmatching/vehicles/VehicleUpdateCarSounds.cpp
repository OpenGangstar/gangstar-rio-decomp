// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::UpdateCarSounds is 640 bytes, retail 648. Retail tests bit 0 of vehicleFlags a second time for the
// engine load; this source folds the two tests.
// A bool or unsigned local, an accessor, a bit field and a masking helper fold them too. About 10 variants tried.
// Round 10, one attempt: helpers for the flag, the load and the whole condition, used or not (30 variants), give 640 or
// 592 bytes.

#include "../../src/game/vehicles/Vehicle.h"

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
            if (previousGear == gear && (vehicleFlags & 1) && soundParameters->rpm && !soundTrigger)
                soundParameters->load = (vehicleFlags & 1) ? 1 : engineLoad;
            else
                soundParameters->load = 0;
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
