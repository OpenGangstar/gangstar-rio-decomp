// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-inline-insns-single=1
// Separate from CarSounds.cpp: here retail calls the vox::EmitterHandle constructor that GCC inlines elsewhere in the
// class. The parameter stands in for the inlining limit that the larger retail source file reached.
#include "CarSounds.h"

void CarSounds::UpdateClutchSound()
{
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    if (gearChanged) {
        if (!engine.IsValid(clutchEmitter)) {
            clutchEmitter = createAsync ? engine.CreateEmitterAsync(clutchData, priority, 0)
                                        : engine.CreateEmitter(clutchData, priority, 0);
        }
        if (engine.IsValid(clutchEmitter)) {
            clutchState = 1;
            engine.Set3DEmitterParameters(clutchEmitter, emitterParameters);
            engine.SetGain(clutchEmitter, volume * clutchVolume, 0.0f);
            engine.Play(clutchEmitter, false, 0.0f);
        }
    }
    if (clutchState == 1) {
        if (engine.IsDone(clutchEmitter)) {
            clutchEmitter = vox::EmitterHandle();
            clutchState = 0;
        } else if (previousState == STATE_PAUSED) {
            engine.Resume(clutchEmitter, 0.0f);
        }
    }
}

void CarSounds::UpdateStartupSound()
{
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    if (playStartup) {
        if (!engine.IsValid(startupEmitter)) {
            startupEmitter = createAsync ? engine.CreateEmitterAsync(startupData, startupPriority, 0)
                                         : engine.CreateEmitter(startupData, startupPriority, 0);
        }
        if (engine.IsValid(startupEmitter)) {
            startupState = 1;
            engine.Set3DEmitterParameters(startupEmitter, emitterParameters);
            engine.SetGain(startupEmitter, volume * startupVolume, 0.0f);
            engine.Play(startupEmitter, false, 0.0f);
        }
    }
    if (startupState == 1) {
        if (engine.IsDone(startupEmitter)) {
            startupEmitter = vox::EmitterHandle();
            startupState = 0;
        } else if (previousState == STATE_PAUSED) {
            engine.Resume(startupEmitter, 0.0f);
        }
    }
}

void CarSounds::UpdateTurboSounds()
{
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    bool valid = engine.IsValid(turboEmitter);
    if (!valid) {
        turboEmitter = createAsync ? engine.CreateEmitterAsync(turboData, priority, 0) : engine.CreateEmitter(turboData, priority, 0);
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
        const float ratio = static_cast<float>(turboRpm) / static_cast<float>(turboReferenceRpm);
        const float pitch = ratio + (1.0f - ratio) * turboPitchDepth;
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
        if (auxiliaryIndex < 0) {
            if (throttle == 0 && previousThrottle > 0 && previousTurboRpm > auxiliaryThresholds[0] &&
                   previousTurboRpm < auxiliaryThresholds[auxiliaryCount]) {
            int i = 1;
            for (int threshold = auxiliaryThresholds[i]; previousTurboRpm > threshold && i < auxiliaryCount; threshold = auxiliaryThresholds[i])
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
        } else {
            if (engine.IsDone(auxiliaryEmitter)) {
                auxiliaryEmitter = vox::EmitterHandle();
                auxiliaryIndex = -1;
            } else if (previousState == STATE_PAUSED) {
                engine.Resume(auxiliaryEmitter, 0.0f);
            }
        }
    }
}
