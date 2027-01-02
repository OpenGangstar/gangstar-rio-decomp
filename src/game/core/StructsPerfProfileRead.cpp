// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reader of the performance profiles.
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_SIZE_CALLED
#include "StructsPerfProfile.h"

// Retail emits this inline function, so it is marked used.
#define USED __attribute__((used))

// The local copy of vector<int>::resize() at 0x419dec has the zero value folded in. It has no
// symbol; the name is inferred.
void resizeProfileValues(std::vector<int> &values, size_t count);

namespace std {

// Retail calls the shared copies.
template <>
void vector<String>::resize(size_t count, String value);
template <>
size_t vector<float>::size() const;

}

namespace Structs {

// vector::resize(), in which retail calls size() once and inlines it once.
USED static inline void resizeDistances(std::vector<float> &values, size_t count, float value = 0.0f)
{
    if (count < values.inlineSize())
        values._M_erase_at_end(values.begin().base() + count);
    else
        values.insert(values.end(), count - values.size(), value);
}

inline void ALodOverride::Read(DataStream &stream)
{
    stream.ReadString(name);
    resizeDistances(unknown_04, stream.ReadInt());
    for (int i = 0; i < unknown_04.inlineSize(); ++i)
        unknown_04[i] = stream.ReadFloat();
    unknown_10.resize(stream.ReadInt());
    for (int i = 0; i < unknown_10.inlineSize(); ++i)
        unknown_10[i] = stream.ReadFloat();
}

inline void ATexInfo::Read(DataStream &stream)
{
    stream.ReadString(unknown_00);
    unknown_04 = stream.ReadInt();
}

USED inline void PerfProfile::Read(DataStream &stream)
{
    unknown_00.resize(stream.ReadInt());
    for (int i = 0; i < unknown_00.inlineSize(); ++i)
        stream.ReadString(unknown_00[i]);
    gpuNames.resize(stream.ReadInt());
    for (int i = 0; i < gpuNames.inlineSize(); ++i)
        stream.ReadString(gpuNames[i]);
    resizeProfileValues(memoryRange, stream.ReadInt());
    for (int i = 0; i < memoryRange.inlineSize(); ++i)
        memoryRange[i] = stream.ReadInt();
    modelNames.resize(stream.ReadInt());
    for (int i = 0; i < modelNames.inlineSize(); ++i)
        stream.ReadString(modelNames[i]);
    stream.ReadString(name);
    resizeProfileValues(screenHeightRange, stream.ReadInt());
    for (int i = 0; i < screenHeightRange.inlineSize(); ++i)
        screenHeightRange[i] = stream.ReadInt();
    resizeProfileValues(screenWidthRange, stream.ReadInt());
    for (int i = 0; i < screenWidthRange.inlineSize(); ++i)
        screenWidthRange[i] = stream.ReadInt();
    civilianDespawnRadius = stream.ReadInt();
    stream.ReadString(unknown_50);
    enableStreamingClearOnSuspend = stream.ReadBoolean();
    unknown_58 = stream.ReadInt();
    farPlaneHighResDist = stream.ReadInt();
    farPlaneLowResDist = stream.ReadInt();
    frameBufferScale = stream.ReadFloat();
    unknown_68 = stream.ReadInt();
    hiResMipMapToSkip = stream.ReadInt();
    unknown_70 = stream.ReadFloat();
    loResMipMapToSkip = stream.ReadInt();
    lodOverrides.resize(stream.ReadInt());
    for (int i = 0; i < lodOverrides.inlineSize(); ++i)
        lodOverrides[i].Read(stream);
    maxFemalePedestrianPreloadedInstances = stream.ReadInt();
    maxMalePedestrianPreloadedInstances = stream.ReadInt();
    maxSpawn = stream.ReadInt();
    maxSpawnCivilians = stream.ReadInt();
    maxSpawnParkedVehicles = stream.ReadInt();
    maxSpawnVehicles = stream.ReadInt();
    maxVehicleInstances = stream.ReadInt();
    unknown_a0 = stream.ReadInt();
    unknown_a4 = stream.ReadInt();
    unknown_a8 = stream.ReadInt();
    unknown_ac.resize(stream.ReadInt());
    for (int i = 0; i < unknown_ac.inlineSize(); ++i)
        stream.ReadString(unknown_ac[i]);
    unknown_b8 = stream.ReadInt();
    unknown_bc = stream.ReadInt();
    unknown_c0 = stream.ReadInt();
    stream.ReadString(unknown_c4);
    unknown_c8 = stream.ReadInt();
    snipingViewRangeMod = stream.ReadInt();
    streamingLookAheadFactor = stream.ReadFloat();
    farPlaneDistance = stream.ReadInt();
    streamingReduxMinRadiusFactor = stream.ReadFloat();
    streamingReduxSpeed1 = stream.ReadInt();
    streamingReduxSpeed2 = stream.ReadInt();
    fogEndDistance = stream.ReadInt();
    streamingTexMemThreshold1 = stream.ReadInt();
    streamingTexMemThreshold2 = stream.ReadInt();
    unknown_f0.resize(stream.ReadInt());
    for (int i = 0; i < unknown_f0.inlineSize(); ++i)
        unknown_f0[i].Read(stream);
    unknown_fc = stream.ReadInt();
    transparentFadeDist1 = stream.ReadFloat();
    transparentFadeDist2 = stream.ReadFloat();
    useBillboardOptim = stream.ReadBoolean();
    useHDCarShaders = stream.ReadBoolean();
    useHDWaterShaders = stream.ReadBoolean();
    unknown_10b = stream.ReadBoolean();
    unknown_10c = stream.ReadBoolean();
    usePostEffects = stream.ReadBoolean();
    useRenderTarget = stream.ReadBoolean();
    useWaterFade = stream.ReadBoolean();
    unknown_110 = stream.ReadBoolean();
    vehicleDespawnRadius = stream.ReadInt();
    waterFadeRange = stream.ReadFloat();
    waveFadeDist1 = stream.ReadFloat();
    waveFadeDist2 = stream.ReadFloat();
}

}

// Stand-in for uses elsewhere in the retail file: without it Structs::PerfProfile::Read does not match.
template void std::vector<float>::resize(size_t count, float value);
