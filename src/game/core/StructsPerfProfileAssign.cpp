// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=57
// The assignment of the performance profiles, written out member by member. The two limits stand for
// the inlining budget of the retail unit. The explicit instances give the inlined library members the
// same order as in retail.

#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
#define GAME_VECTOR_COPY
#define GAME_INLINE_STRING_GRAB
#define GAME_PERF_PROFILE_COPY_CALLED
#include "StructsPerfProfile.h"

namespace std {

// Retail calls the shared copies.
template <>
vector<String>::vector(const vector &other);
template <>
vector<String> &vector<String>::operator=(const vector &other);
template <>
vector<int>::vector(const vector &other);
template <>
vector<int> &vector<int>::operator=(const vector &other);
template <>
vector<float> &vector<float>::operator=(const vector &other);

}

// Stand-ins for uses elsewhere in the retail file, here and below: without the first Structs::PerfProfile::operator= has 3308
// bytes in place of 3412.
template size_t std::vector<Structs::ATexInfo>::size() const;
template size_t std::vector<Structs::ALodOverride>::size() const;
// Stand-in for instances elsewhere in the retail code: without it 18 of the 853 words of Structs::PerfProfile::operator=
// differ.
extern template void GameAllocator<Structs::ATexInfo>::construct(Structs::ATexInfo *, const Structs::ATexInfo &);

namespace Structs {

PerfProfile &PerfProfile::operator=(const PerfProfile &other)
{
    unknown_00 = other.unknown_00;
    gpuNames = other.gpuNames;
    memoryRange = other.memoryRange;
    modelNames = other.modelNames;
    name = other.name;
    screenHeightRange = other.screenHeightRange;
    screenWidthRange = other.screenWidthRange;
    civilianDespawnRadius = other.civilianDespawnRadius;
    unknown_50 = other.unknown_50;
    enableStreamingClearOnSuspend = other.enableStreamingClearOnSuspend;
    unknown_58 = other.unknown_58;
    farPlaneHighResDist = other.farPlaneHighResDist;
    farPlaneLowResDist = other.farPlaneLowResDist;
    frameBufferScale = other.frameBufferScale;
    unknown_68 = other.unknown_68;
    hiResMipMapToSkip = other.hiResMipMapToSkip;
    unknown_70 = other.unknown_70;
    loResMipMapToSkip = other.loResMipMapToSkip;
    lodOverrides = other.lodOverrides;
    maxFemalePedestrianPreloadedInstances = other.maxFemalePedestrianPreloadedInstances;
    maxMalePedestrianPreloadedInstances = other.maxMalePedestrianPreloadedInstances;
    maxSpawn = other.maxSpawn;
    maxSpawnCivilians = other.maxSpawnCivilians;
    maxSpawnParkedVehicles = other.maxSpawnParkedVehicles;
    maxSpawnVehicles = other.maxSpawnVehicles;
    maxVehicleInstances = other.maxVehicleInstances;
    unknown_a0 = other.unknown_a0;
    unknown_a4 = other.unknown_a4;
    unknown_a8 = other.unknown_a8;
    unknown_ac = other.unknown_ac;
    unknown_b8 = other.unknown_b8;
    unknown_bc = other.unknown_bc;
    unknown_c0 = other.unknown_c0;
    unknown_c4 = other.unknown_c4;
    unknown_c8 = other.unknown_c8;
    snipingViewRangeMod = other.snipingViewRangeMod;
    streamingLookAheadFactor = other.streamingLookAheadFactor;
    farPlaneDistance = other.farPlaneDistance;
    streamingReduxMinRadiusFactor = other.streamingReduxMinRadiusFactor;
    streamingReduxSpeed1 = other.streamingReduxSpeed1;
    streamingReduxSpeed2 = other.streamingReduxSpeed2;
    fogEndDistance = other.fogEndDistance;
    streamingTexMemThreshold1 = other.streamingTexMemThreshold1;
    streamingTexMemThreshold2 = other.streamingTexMemThreshold2;
    unknown_f0 = other.unknown_f0;
    unknown_fc = other.unknown_fc;
    transparentFadeDist1 = other.transparentFadeDist1;
    transparentFadeDist2 = other.transparentFadeDist2;
    useBillboardOptim = other.useBillboardOptim;
    useHDCarShaders = other.useHDCarShaders;
    useHDWaterShaders = other.useHDWaterShaders;
    unknown_10b = other.unknown_10b;
    unknown_10c = other.unknown_10c;
    usePostEffects = other.usePostEffects;
    useRenderTarget = other.useRenderTarget;
    useWaterFade = other.useWaterFade;
    unknown_110 = other.unknown_110;
    vehicleDespawnRadius = other.vehicleDespawnRadius;
    waterFadeRange = other.waterFadeRange;
    waveFadeDist1 = other.waveFadeDist1;
    waveFadeDist2 = other.waveFadeDist2;
    return *this;
}

}
