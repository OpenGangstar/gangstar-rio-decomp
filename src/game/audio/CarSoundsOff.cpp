// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-function-insns=190 --param large-function-growth=0
// Separate from CarSounds.cpp: here retail inlines the vox::EmitterHandle constructor in the second loop but calls it in
// the first. The parameters stand in for the inlining limit that the larger retail source file reached.
#include "CarSounds.h"

// Plays the engine loops for a released throttle.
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
    for (int i = 0, previousUpper = 0; i < offEngineCount; ++i) {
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
