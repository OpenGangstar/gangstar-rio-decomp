// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The settings of a car's engine sounds. CarSounds.h describes the same structure for its reader.

void *VoxAlloc(unsigned int size);
void VoxFree(void *memory);

namespace vox {

class Handle {
public:
    Handle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}

    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class DataHandle : public Handle {
public:
    DataHandle() {}
    virtual ~DataHandle();
};

struct Vox3DEmitterParameters {
    Vox3DEmitterParameters()
        : unknown_00(0), maxDistance(3.4028235e+38f), unknown_08(1.0f), unknown_0c(1.0f), unknown_10(360.0f),
          unknown_14(360.0f), unknown_18(0.0f), unknown_1c(3.4028235e+38f)
    {
    }

    int unknown_00;
    float maxDistance;
    float unknown_08;
    float unknown_0c;
    float unknown_10;
    float unknown_14;
    float unknown_18;
    float unknown_1c;
};

} // namespace vox

struct CSInitParameters {
    CSInitParameters(int onCount, int offCount);
    ~CSInitParameters();

    vox::Vox3DEmitterParameters emitterParameters;
    int startupPriority; // 0x20
    int priority;
    int minimumRpm;
    int maximumRpm;
    int rpm; // 0x30
    int rpmMargin;
    float crossFadeVariation;
    float crossFadeDuration;
    float crossFadeMargin; // 0x40
    int gear;
    int unknown_48;
    int unknown_4c;
    int onEngineCount; // 0x50
    vox::DataHandle onEngineData[10]; // 0x58
    float onEngineVolume;             // 0x1e8
    int *onEngineReferenceRpm;
    int *onEngineLowerRpm;
    int *onEngineUpperRpm;
    float onEngineFadeStart;
    float onEngineFadeEnd;
    int offEngineCount;                // 0x200
    vox::DataHandle offEngineData[10]; // 0x208
    float offEngineVolume;             // 0x398
    int *offEngineReferenceRpm;
    int *offEngineLowerRpm;
    int *offEngineUpperRpm;
    float offEngineFadeStart;
    float offEngineFadeEnd;
    bool rumbleEnabled; // 0x3b0
    bool rumbleVariablePitch;
    vox::DataHandle rumbleData; // 0x3b8
    float rumbleVolume;         // 0x3e0
    int rumbleReferenceRpm;
    int rumbleRampEndRpm;
    int rumbleMinimumRpm;
    int rumbleMaximumRpm;
    float rumbleFadeStart;
    float rumbleFadeEnd;
    bool startupEnabled;         // 0x3fc
    vox::DataHandle startupData; // 0x400
    float startupVolume;         // 0x428
    bool clutchEnabled;          // 0x42c
    vox::DataHandle clutchData;  // 0x430
    float clutchVolume;          // 0x458
    bool filterRpm;              // 0x45c
    float filterFrequency;
    bool createAsync; // 0x464
};

CSInitParameters::CSInitParameters(int onCount, int offCount)
{
    crossFadeMargin = 0.04f;
    rpm = 0;
    rpmMargin = 20;
    crossFadeVariation = 0.5f;
    crossFadeDuration = 5.0f;
    emitterParameters.unknown_00 = 1;
    emitterParameters.maxDistance = 3.4028235e+38f;
    emitterParameters.unknown_08 = 1.0f;
    emitterParameters.unknown_0c = 1.0f;
    emitterParameters.unknown_10 = 360.0f;
    emitterParameters.unknown_14 = 360.0f;
    emitterParameters.unknown_18 = 0.0f;
    startupPriority = 100;
    priority = 50;
    onEngineCount = onCount;
    onEngineReferenceRpm = static_cast<int *>(VoxAlloc(onCount * sizeof(int)));
    onEngineLowerRpm = static_cast<int *>(VoxAlloc(onCount * sizeof(int)));
    onEngineUpperRpm = static_cast<int *>(VoxAlloc(onCount * sizeof(int)));
    onEngineFadeStart = 0.45f;
    onEngineFadeEnd = 0.55f;

    offEngineCount = offCount;
    offEngineReferenceRpm = static_cast<int *>(VoxAlloc(offCount * sizeof(int)));
    offEngineLowerRpm = static_cast<int *>(VoxAlloc(offCount * sizeof(int)));
    offEngineUpperRpm = static_cast<int *>(VoxAlloc(offCount * sizeof(int)));
    offEngineFadeStart = 0.45f;
    offEngineFadeEnd = 0.55f;

    rumbleVariablePitch = false;
    rumbleFadeStart = 0.2f;
    rumbleFadeEnd = 0.3f;
    startupEnabled = false;
    clutchEnabled = false;
    filterRpm = false;
    filterFrequency = 0.1f;
    createAsync = false;
}

CSInitParameters::~CSInitParameters()
{
    if (onEngineReferenceRpm)
        VoxFree(onEngineReferenceRpm);
    if (onEngineLowerRpm)
        VoxFree(onEngineLowerRpm);
    if (onEngineUpperRpm)
        VoxFree(onEngineUpperRpm);
    if (offEngineReferenceRpm)
        VoxFree(offEngineReferenceRpm);
    if (offEngineLowerRpm)
        VoxFree(offEngineLowerRpm);
    if (offEngineUpperRpm)
        VoxFree(offEngineUpperRpm);
}
