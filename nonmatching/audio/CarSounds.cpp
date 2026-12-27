// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/audio/CarSounds.h"

extern "C" double sin(double radians);
extern "C" double cos(double radians);
extern "C" double sqrt(double value);

// Not matching: 1208 bytes, retail 1204. Retail folds the pitch into one multiply-add and searches the
// thresholds with a rotated loop.
void CarSounds::UpdateTurboSounds()
{
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    bool valid = engine.IsValid(turboEmitter);
    if (!valid) {
        turboEmitter = !createAsync ? engine.CreateEmitter(turboData, priority, 0)
                                    : engine.CreateEmitterAsync(turboData, priority, 0);
        valid = engine.IsValid(turboEmitter);
        if (valid)
            engine.Set3DEmitterParameters(turboEmitter, emitterParameters);
    }
    if (valid) {
        const float fullVolume = volume * turboVolume;
        float gain;
        if (turboRpm >= turboFullRpm)
            gain = fullVolume;
        else if (turboRpm <= turboMinimumRpm)
            gain = 0.0f;
        else
            gain = InterpolateFlatEnded(turboMinimumRpm, turboFullRpm, turboRpm, 0.0f, fullVolume);
        float pitch = static_cast<float>(turboRpm) / static_cast<float>(turboReferenceRpm);
        pitch += (1.0f - pitch) * turboPitchDepth;
        engine.SetGain(turboEmitter, gain, 0.0f);
        engine.SetPitch(turboEmitter, pitch, pitchFadeTime);
        if (!engine.IsPlaying(turboEmitter))
            engine.Play(turboEmitter, true, 0.0f);
    }
    if (secondaryEnabled) {
        bool valid = engine.IsValid(secondaryEmitter);
        if (!valid) {
            secondaryEmitter = createAsync ? engine.CreateEmitterAsync(secondaryData, priority, 0)
                                           : engine.CreateEmitter(secondaryData, priority, 0);
            valid = engine.IsValid(secondaryEmitter);
            if (valid)
                engine.Set3DEmitterParameters(secondaryEmitter, emitterParameters);
        }
        if (valid) {
            const float fullVolume = volume * secondaryVolume;
            float gain;
            if (turboRpm >= secondaryFullRpm)
                gain = fullVolume;
            else if (turboRpm <= secondaryMinimumRpm)
                gain = 0.0f;
            else
                gain = InterpolateFlatEnded(secondaryMinimumRpm, secondaryFullRpm, turboRpm, 0.0f, fullVolume);
            engine.SetGain(secondaryEmitter, gain, 0.0f);
            if (!engine.IsPlaying(secondaryEmitter))
                engine.Play(secondaryEmitter, true, 0.0f);
        }
    }
    if (auxiliaryCount > 0) {
        if (auxiliaryIndex >= 0) {
            if (engine.IsDone(auxiliaryEmitter)) {
                auxiliaryEmitter = vox::EmitterHandle();
                auxiliaryIndex = -1;
            } else if (previousState == STATE_PAUSED) {
                engine.Resume(auxiliaryEmitter, 0.0f);
            }
        } else if (throttle == 0 && previousThrottle > 0 && previousTurboRpm > auxiliaryThresholds[0] &&
                   previousTurboRpm < auxiliaryThresholds[auxiliaryCount]) {
            int i = 1;
            while (previousTurboRpm > auxiliaryThresholds[i] && i != auxiliaryCount)
                ++i;
            --i;
            auxiliaryEmitter = createAsync ? engine.CreateEmitterAsync(auxiliaryData[i], priority, 0)
                                           : engine.CreateEmitter(auxiliaryData[i], priority, 0);
            if (engine.IsValid(auxiliaryEmitter)) {
                engine.Set3DEmitterParameters(auxiliaryEmitter, emitterParameters);
                engine.SetGain(auxiliaryEmitter, volume * auxiliaryVolume, 0.0f);
                engine.Play(auxiliaryEmitter, false, 0.0f);
                auxiliaryIndex = i;
            }
        }
    }
}

// Not matching: 752 bytes, retail 732. GCC duplicates the emitter check for the silent case here.
void CarSounds::UpdateRumbleSound()
{
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    const int minimum = rumbleMinimumRpm - rpmMargin;
    const int maximum = rumbleMaximumRpm + rpmMargin;
    const bool playing = engine.IsPlaying(rumbleEmitter);
    if (playing && (rpm < minimum || rpm > maximum || !(crossFade < rumbleFadeEnd + crossFadeMargin))) {
        engine.Stop(rumbleEmitter, 0.0f);
        rumbleEmitter = vox::EmitterHandle();
    } else if (playing || (rpm >= rumbleMinimumRpm && rpm <= rumbleMaximumRpm && crossFade < rumbleFadeEnd)) {
        bool valid = engine.IsValid(rumbleEmitter);
        if (!valid) {
            rumbleEmitter = createAsync ? engine.CreateEmitterAsync(rumbleData, priority, 0)
                                        : engine.CreateEmitter(rumbleData, priority, 0);
            valid = engine.IsValid(rumbleEmitter);
            if (valid)
                engine.Set3DEmitterParameters(rumbleEmitter, emitterParameters);
        }
        if (valid) {
            float fullVolume = volume * rumbleVolume;
            if (crossFade <= rumbleFadeStart)
                ;
            else if (crossFade < rumbleFadeEnd)
                fullVolume = InterpolateLinearf(rumbleFadeStart, rumbleFadeEnd, crossFade, fullVolume, 0.0f);
            else
                fullVolume = 0.0f;
            float gain;
            if (rpm >= rumbleRampEndRpm)
                gain = fullVolume;
            else if (rpm <= rumbleMinimumRpm)
                gain = 0.0f;
            else
                gain = InterpolateLinear(rumbleMinimumRpm, rumbleRampEndRpm, rpm, 0.0f, fullVolume);
            float pitch = 1.0f;
            if (rumbleVariablePitch)
                pitch = static_cast<float>(rpm) / static_cast<float>(rumbleReferenceRpm);
            engine.SetGain(rumbleEmitter, gain, 0.0f);
            engine.SetPitch(rumbleEmitter, pitch, pitchFadeTime);
            if (!playing)
                engine.Play(rumbleEmitter, true, 0.0f);
        }
    }
}

// Not matching: 1052 bytes, retail 1008. Retail calls the emitter constructor in the stop loop instead of
// inlining it.
void CarSounds::UpdateOffSoundsExclusive()
{
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    float fadeTime = 0.0f;
    if (previousThrottle != throttle) {
        if (throttle == 0) {
            offEngineState = 1;
            fadeTime = 0.25f;
        } else if (previousThrottle <= 0) {
            for (int i = 0; i < offEngineCount; ++i) {
                if (engine.IsPlaying(offEngineEmitters[i])) {
                    engine.Stop(offEngineEmitters[i], 0.25f);
                    offEngineEmitters[i] = vox::EmitterHandle();
                }
            }
            offEngineState = 0;
            return;
        }
    }
    if (offEngineState != 1)
        return;

    const float fullVolume = offEngineVolume * volume;
    int previousUpper = 0;
    for (int i = 0; i < offEngineCount; ++i) {
        const int lower = offEngineLowerRpm[i];
        const int upper = offEngineUpperRpm[i];
        const int nextLower = i < offEngineCount - 1 ? offEngineLowerRpm[i + 1] : maximumRpm;
        const int minimum = lower - rpmMargin;
        const int maximum = upper + rpmMargin;
        const bool playing = engine.IsPlaying(offEngineEmitters[i]);
        if (playing && (rpm < minimum || rpm > maximum)) {
            engine.Stop(offEngineEmitters[i], 0.0f);
            offEngineEmitters[i] = vox::EmitterHandle();
        } else if (playing || (rpm >= lower && rpm <= upper)) {
            bool valid = engine.IsValid(offEngineEmitters[i]);
            if (!valid) {
                offEngineEmitters[i] = createAsync ? engine.CreateEmitterAsync(offEngineData[i], priority, 0)
                                                 : engine.CreateEmitter(offEngineData[i], priority, 0);
                valid = engine.IsValid(offEngineEmitters[i]);
                if (valid)
                    engine.Set3DEmitterParameters(offEngineEmitters[i], emitterParameters);
            }
            if (valid) {
                const float pitch = static_cast<float>(rpm) / static_cast<float>(offEngineReferenceRpm[i]);
                float gain;
                if (rpm <= lower)
                    gain = 0.0f;
                else if (rpm < previousUpper)
                    gain = InterpolateLinear(lower, previousUpper, rpm, 0.0f, fullVolume);
                else if (rpm <= nextLower)
                    gain = fullVolume;
                else if (rpm < upper)
                    gain = InterpolateLinear(nextLower, upper, rpm, fullVolume, 0.0f);
                else
                    gain = 0.0f;
                engine.SetGain(offEngineEmitters[i], gain, 0.0f);
                engine.SetPitch(offEngineEmitters[i], pitch, pitchFadeTime);
                if (!playing)
                    engine.Play(offEngineEmitters[i], true, fadeTime);
            }
        }
        previousUpper = upper;
    }
}

// Not matching: 39 of 112 words differ. Retail tests the stopped state in line and compares the minimum speed in
// the opposite operand order.
void CarSounds::Update(CSUpdateParameters *parameters)
{
    state = parameters->state;
    if (state != STATE_PLAYING) {
        if (state == STATE_STOPPED && previousState != STATE_STOPPED)
            StopAllSounds(false);
        else if (state == STATE_PAUSED && previousState == STATE_PLAYING)
            PauseAllSounds();
    } else {
        volume = parameters->volume;
        gear = parameters->gear;
        gearChanged = false;
        if (gear != previousGear && gear != unknown_98 && gear != unknown_9c && previousGear != unknown_98 &&
            previousGear != unknown_9c)
            gearChanged = true;
        rpm = parameters->rpm;
        if (filterRpm)
            rpm = FilterRPMValues(rpm);
        if (minimumRpm > rpm)
            rpm = minimumRpm;
        else if (rpm > maximumRpm)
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
        previousRpm = rpm;
        unknown_78 = unknown_74;
        previousGear = parameters->gear;
    }
    previousState = state;
}
