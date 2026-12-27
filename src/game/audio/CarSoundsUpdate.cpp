// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CarSounds.h"

void CarSounds::Update(CSUpdateParameters *parameters)
{
    state = parameters->state;
    if (state == STATE_PLAYING) {
        volume = parameters->volume;
        gear = parameters->gear;
        gearChanged = false;
        if (gear != previousGear && gear != unknown_98 && gear != unknown_9c && previousGear != unknown_98 &&
            previousGear != unknown_9c)
            gearChanged = true;
        int current = parameters->rpm;
        rpm = current;
        if (filterRpm)
            rpm = current = FilterRPMValues(current);
        if (minimumRpm > rpm)
            rpm = minimumRpm;
        else if (current > maximumRpm)
            rpm = maximumRpm;
        UpdateOnOffCrossFadeParameter(parameters);
        UpdateOffSoundsExclusive();
        UpdateOnSoundsExclusive();
        if (rumbleEnabled)
            UpdateRumbleSound();
        playStartup = parameters->playStartup;
        if (startupEnabled)
            UpdateStartupSound();
        if (clutchEnabled)
            UpdateClutchSound();
        if (turboEnabled) {
            previousTurboRpm = turboRpm = rpm;
            UpdateTurboSounds();
        }
        previousThrottle = throttle;
        previousCrossFade = crossFade;
        unknown_78 = unknown_74;
        previousGear = parameters->gear;
        previousRpm = rpm;
    } else {
        if (state != STATE_STOPPED) {
            const bool pause = state == STATE_PAUSED && previousState == STATE_PLAYING;
            if (pause)
                PauseAllSounds();
        } else if (__builtin_expect(previousState != STATE_STOPPED, false)) // the hint only reproduces retail's block order
            StopAllSounds(false);
    }
    previousState = state;
}
