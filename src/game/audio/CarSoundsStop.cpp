// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-vrp
// -fno-tree-vrp is fitted, a stand-in for a source form that is not known.
// Separate from CarSounds.cpp: value range propagation swaps the operands of two loop comparisons that retail keeps
// in source order. That retail used this flag is not proved; the other CarSounds functions match without it.
#include "CarSounds.h"

void CarSounds::StopAllSounds(bool release)
{
    if (!initialized)
        return;
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    for (int i = 0; i < onEngineCount; ++i) {
        if (engine.IsPlaying(onEngineEmitters[i]) || engine.GetStatus(onEngineEmitters[i]) == vox::VoxEngine::STATUS_PAUSED)
            engine.Stop(onEngineEmitters[i], 0.5f);
        if (release)
            onEngineEmitters[i] = vox::EmitterHandle();
    }
    for (int i = 0; i < offEngineCount; ++i) {
        if (engine.IsPlaying(offEngineEmitters[i]) || engine.GetStatus(offEngineEmitters[i]) == vox::VoxEngine::STATUS_PAUSED)
            engine.Stop(offEngineEmitters[i], 0.5f);
        if (release)
            offEngineEmitters[i] = vox::EmitterHandle();
    }
    if (startupEnabled && startupState == 1) {
        if (engine.IsPlaying(startupEmitter) || engine.GetStatus(startupEmitter) == vox::VoxEngine::STATUS_PAUSED)
            engine.Stop(startupEmitter, 0.5f);
        if (release) {
            startupEmitter = vox::EmitterHandle();
            startupState = 0;
        }
    }
    if (rumbleEnabled) {
        if (engine.IsPlaying(rumbleEmitter) || engine.GetStatus(rumbleEmitter) == vox::VoxEngine::STATUS_PAUSED)
            engine.Stop(rumbleEmitter, 0.5f);
        if (release)
            rumbleEmitter = vox::EmitterHandle();
    }
    if (clutchEnabled && clutchState == 1) {
        if (engine.IsPlaying(clutchEmitter) || engine.GetStatus(clutchEmitter) == vox::VoxEngine::STATUS_PAUSED)
            engine.Stop(clutchEmitter, 0.5f);
        if (release) {
            clutchEmitter = vox::EmitterHandle();
            clutchState = 0;
        }
    }
    if (turboEnabled) {
        if (engine.IsPlaying(turboEmitter) || engine.GetStatus(turboEmitter) == vox::VoxEngine::STATUS_PAUSED)
            engine.Stop(turboEmitter, 0.5f);
        if (release)
            turboEmitter = vox::EmitterHandle();
        if (secondaryEnabled) {
            if (engine.IsPlaying(secondaryEmitter) || engine.GetStatus(secondaryEmitter) == vox::VoxEngine::STATUS_PAUSED)
                engine.Stop(secondaryEmitter, 0.5f);
            if (release)
                secondaryEmitter = vox::EmitterHandle();
        }
        if (auxiliaryCount > 0 && auxiliaryIndex >= 0) {
            if (engine.IsPlaying(auxiliaryEmitter) || engine.GetStatus(auxiliaryEmitter) == vox::VoxEngine::STATUS_PAUSED)
                engine.Stop(auxiliaryEmitter, 0.5f);
            auxiliaryEmitter = vox::EmitterHandle();
            auxiliaryIndex = -1;
        }
    }
}
