// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/vehicles/Jetpack.h"

namespace glitch {
namespace core {
template <> vector3d<float> &vector3d<float>::operator/=(float divisor);

template <class T> inline vector3d<T> &vector3d<T>::normalize()
{
    const T length = X * X + Y * Y + Z * Z;
    if (length == 0)
        return *this;
    return *this *= 1.0f / sqrtf(length);
}
}
}


static inline bool isZero(float value)
{
    return value + 0.000001f >= 0.0f && value - 0.000001f <= 0.0f;
}

// 1344 bytes as retail; two words differ, at +0x1b0 and +0x1d8: the operands of the two comparisons in the loop that sets
// the volumes. Retail has cmp r7, r3 and cmp r3, r6, here they are swapped. With ++volume in the loop header the
// first one is right, but then the loop before it and the order of the two begin() loads differ.
// Tried: 32 combinations of increments and declaration order, a shared iterator, references to the elements, swapped
// operands in the source, explicit instances of the operators, -O2, clean() in the same file.
void Jetpack::UpdateSoundsAndParticles(float)
{
    SoundManager *sounds = SoundManager::createInstance();
    const vector3df position = GetPosition();
    if (hasDriver() && !unknown_4f4 && !unknown_56d && unknown_5dc > 0) {
        if (boostAmount == 0.0f)
            setTargetVolume(1, (moveStrength * 0.7f + 0.3f) * g_jetpackFireVolumeIdle);
        if (!unknown_8e4 && boostAmount > 0.0f) {
            unknown_874 = 150;
            unknown_878 = 800;
            setTargetVolume(1, g_jetpackFireVolumeBoost1);
            sounds->setInteractiveMusicState(emitters[0], "ride");
            if (sounds->isSoundPlaying(emitters[3]))
                sounds->stop(emitters[3], 0.1f);
            setBoostAnim(true);
            unknown_8e4 = true;
        } else if (unknown_8e4 && boostAmount == 0.0f) {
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
    if (hasDriver() && unknown_793 && unknown_5dc > 0) {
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
            if (hasDriver())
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
