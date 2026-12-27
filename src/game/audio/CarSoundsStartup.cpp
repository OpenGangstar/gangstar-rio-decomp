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
