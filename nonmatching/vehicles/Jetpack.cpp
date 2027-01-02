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

// 1344 bytes as retail; one word differs, at +0x1b0: retail has cmp r7, r3 for "volume == volumes.end()", here the
// operands are swapped. GCC puts the SSA name with the lower number first. The induction variable pass (ivopts) gives
// "it" and "volume" new names just before that, and takes their numbers from the list of names that earlier passes
// freed. Retail's number for "it" was above that of the reloaded end (656 here) and its number for "volume" below 187, so
// its list still held one high and then one low number. The local "boost" removes one freed name and corrects the
// comparison of "it"; the list is then empty, and "volume" gets a new, high number.
// With ++volume in the loop header both comparisons are right, but volume then stays a pointer instead of an ivopts
// name, and the loads of the two begin() values at +0x1a0 change places.
// "used" copies of the inline functions, 20 forms of this loop and 17 changes elsewhere leave the word as it is.
// Tried as well: other forms of hasDriver(), the two state tests nested or with flags in locals, setTargetVolume()
// written out, references to the emitter, while loops, declaration orders.
// Round 12, UpdateSoundsAndParticles(): a scratch copy against the original libstdc++ 4.4.3 headers gives the same 1,344
// bytes and the same single word at +0x1b0 (cmp r3, r7; retail cmp r7, r3), so the containers are not the cause.
// Round 13, five attempts: SoundManager::getInstance() as a shared inline member (the only library or inline member here
// of which retail holds a copy), the function compiled together with the others of the class, other loop headers,
// const iterators, and other orders of increments and declarations. None is better than this word.
// Round 14, one attempt of 44 forms: each && condition of the function and the test of the volume as a local bool, the
// boost amount read again in place of the local, and the increment of volume apart. None is better than this word.
// Round 16, four attempts of 48 forms each, all outside the loop, guided by the SSA names in the tree dumps: the state
// flags and moveStrength as locals or references; hasDriver() written out and through getDriver(); the && conditions as
// inline predicates with reference parameters; those predicates together with locals for their results. At ivopts the
// list holds only six names, all taken by the induction variables, so "it" and "volume" get new, high numbers.
// One combination corrects the word at +0x1b0: no local for boostAmount, and inline predicates with reference parameters
// for the conditions !unknown_4f4 && !unknown_56d && unknown_5dc > 0 and unknown_793 && unknown_5dc > 0. It swaps the
// comparison at +0x1d8 (retail cmp r3, r6) instead, so one word still differs.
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
