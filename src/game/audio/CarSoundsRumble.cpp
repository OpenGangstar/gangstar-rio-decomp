// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CarSounds.h"

// Plays the rumble loop while the engine speed and the cross fade lie in its range.
void CarSounds::UpdateRumbleSound()
{
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    const int minimum = rumbleMinimumRpm - rpmMargin;
    const int maximum = rumbleMaximumRpm + rpmMargin;
    const bool playing = engine.IsPlaying(rumbleEmitter);
    if (playing) {
        if (rpm < minimum || rpm > maximum || !(crossFade < rumbleFadeEnd + crossFadeMargin)) {
            engine.Stop(rumbleEmitter, 0.0f);
            rumbleEmitter = vox::EmitterHandle();
            return;
        }
    } else {
        bool start = rpm >= rumbleMinimumRpm && rpm <= rumbleMaximumRpm;
        if (start)
            start = crossFade < rumbleFadeEnd;
        if (!start)
            return;
    }
    // The hint only reproduces retail's registers for the emitter's creation; without it lr and ip change places.
    if (__builtin_expect(!engine.IsValid(rumbleEmitter), true)) {
        rumbleEmitter = createAsync ? engine.CreateEmitterAsync(rumbleData, priority, 0)
                                    : engine.CreateEmitter(rumbleData, priority, 0);
        if (!engine.IsValid(rumbleEmitter))
            return;
        engine.Set3DEmitterParameters(rumbleEmitter, emitterParameters);
    }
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
