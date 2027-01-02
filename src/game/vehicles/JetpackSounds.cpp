// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "Jetpack.h"

// The name is inferred. With reference parameters, and with getDriver() as the last test of the driver, GCC releases the
// SSA names that put the operands of the two comparisons in the loop over the volumes into retail's order.
static inline bool isFailing(const bool &failing, const int &health)
{
    return failing && health > 0;
}

void Jetpack::UpdateSoundsAndParticles(float)
{
    SoundManager *sounds = SoundManager::createInstance();
    const vector3df position = GetPosition();
    if (hasDriver() && !unknown_4f4 && !unknown_56d && unknown_5dc > 0) {
        if (boostAmount == 0.0f)
            setTargetVolume(1, (moveStrength * 0.7f + 0.3f) * g_jetpackFireVolumeIdle);
        const float boost = boostAmount;
        if (!unknown_8e4 && boost > 0.0f) {
            unknown_874 = 150;
            unknown_878 = 800;
            setTargetVolume(1, g_jetpackFireVolumeBoost1);
            sounds->setInteractiveMusicState(emitters[0], "ride");
            if (sounds->isSoundPlaying(emitters[3]))
                sounds->stop(emitters[3], 0.1f);
            setBoostAnim(true);
            unknown_8e4 = true;
        } else if (unknown_8e4 && boost == 0.0f) {
            unknown_874 = -1;
            sounds->setInteractiveMusicState(emitters[0], "initial");
            if (sounds->isSoundPlaying(emitters[2]))
                sounds->stop(emitters[2], 0.2f);
            if (static_cast<float>(unknown_878) < 0.0f)
                sounds->playEmitterAt(emitters[3], position);
            setBoostAnim(false);
            unknown_8e4 = false;
        }
        if (!unknown_8e5 && moveStrength > 0.0f) {
            setIdleAnim(true);
            unknown_8e5 = true;
        } else if (unknown_8e5 && moveStrength == 0.0f) {
            setIdleAnim(false);
            unknown_8e5 = false;
        }
    }
    if (hasDriver() && isFailing(unknown_793, unknown_5dc)) {
        if (!unknown_870) {
            emitter = sounds->playAt("car_failing", position, 1, 1, 0.2f);
            unknown_870 = sounds->isSoundPlaying(emitter);
        } else {
            sounds->setSourcePos(emitter, position);
        }
    } else if (unknown_870) {
        sounds->stop(emitter, 0.2f);
        sounds->resetEmitterHandle(emitter);
        unknown_870 = false;
        if (static_cast<float>(unknown_5dc) <= 0.0f) {
            _cleanupSounds(false);
            if (getDriver())
                getDriver()->stateFlags &= ~0x800000ULL;
        }
    }
    for (std::vector<vox::EmitterHandle>::iterator it = emitters.begin(); it != emitters.end(); ++it)
        sounds->setSourcePos(*it, position);
    if (volumesChanged) {
        std::vector<vox::EmitterHandle>::iterator it = emitters.begin();
        std::vector<float>::iterator volume = volumes.begin();
        for (; it != emitters.end(); ++it) {
            if (volume == volumes.end())
                break;
            sounds->setVolume(*it, *volume++ * masterVolume);
        }
        volumesChanged = false;
    }
}
