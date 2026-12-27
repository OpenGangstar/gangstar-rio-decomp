#ifndef RIO_CORE_STRUCTS_PERF_PROFILE_H
#define RIO_CORE_STRUCTS_PERF_PROFILE_H

// The performance profiles read from the game's data files. Member names come from the tweak menu
// (PerfTweak::registerValues) and from the functions that choose a profile.

#define GAME_LIBRARY_CONTAINERS
#include "StructsRecords.h"

namespace Structs {

// Replaces the distances of the level of detail record with the same name.
struct ALodOverride {
    void Read(DataStream &stream);

    String name;
    std::vector<float> unknown_04;
    std::vector<float> unknown_10;
};

struct ATexInfo {
    void Read(DataStream &stream);

    String unknown_00;
    int unknown_04;
};

struct PerfProfile {
#ifdef GAME_PERF_PROFILE_COPY_CALLED
    // Retail calls the shared copies.
    PerfProfile() {}
    PerfProfile(const PerfProfile &other);
    PerfProfile &operator=(const PerfProfile &other);
#elif defined(GAME_PERF_PROFILE_ONLY_ASSIGN_CALLED)
    // The copy constructor is implicit.
    ~PerfProfile();
    PerfProfile &operator=(const PerfProfile &other);
#else
    ~PerfProfile();
#endif
    void Read(DataStream &stream);

    std::vector<String> unknown_00;
    std::vector<String> gpuNames;
    std::vector<int> memoryRange;
    std::vector<String> modelNames;
    String name;
    std::vector<int> screenHeightRange;
    std::vector<int> screenWidthRange;
    int civilianDespawnRadius;
    String unknown_50;
    bool enableStreamingClearOnSuspend;
    int unknown_58;
    int farPlaneHighResDist;
    int farPlaneLowResDist;
    float frameBufferScale;
    int unknown_68;
    int hiResMipMapToSkip;
    float unknown_70;
    int loResMipMapToSkip;
    std::vector<ALodOverride> lodOverrides;
    int maxFemalePedestrianPreloadedInstances;
    int maxMalePedestrianPreloadedInstances;
    int maxSpawn;
    int maxSpawnCivilians;
    int maxSpawnParkedVehicles;
    int maxSpawnVehicles;
    int maxVehicleInstances;
    int unknown_a0;
    int unknown_a4;
    int unknown_a8;
    std::vector<String> unknown_ac;
    int unknown_b8;
    int unknown_bc;
    int unknown_c0;
    String unknown_c4;
    int unknown_c8;
    int snipingViewRangeMod;
    float streamingLookAheadFactor;
    int farPlaneDistance;
    float streamingReduxMinRadiusFactor;
    int streamingReduxSpeed1;
    int streamingReduxSpeed2;
    int fogEndDistance;
    int streamingTexMemThreshold1;
    int streamingTexMemThreshold2;
    std::vector<ATexInfo> unknown_f0;
    int unknown_fc;
    float transparentFadeDist1;
    float transparentFadeDist2;
    bool useBillboardOptim;
    bool useHDCarShaders;
    bool useHDWaterShaders;
    bool unknown_10b;
    bool unknown_10c;
    bool usePostEffects;
    bool useRenderTarget;
    bool useWaterFade;
    bool unknown_110;
    int vehicleDespawnRadius;
    float waterFadeRange;
    float waveFadeDist1;
    float waveFadeDist2;
};

}

#endif
