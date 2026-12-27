#ifndef GANGSTAR_RIO_AUDIO_CARSOUNDS_H
#define GANGSTAR_RIO_AUDIO_CARSOUNDS_H

// Member names follow the use in the retail functions; retail carries no names for them.

void *VoxAlloc(unsigned int size);
void VoxFree(void *memory);

namespace vox {

// The vtable pointer is stored after these members, so they belong to a base class without virtual
// functions. The base class name is not known.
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
    DataHandle &operator=(const DataHandle &other);
};

class EmitterHandle : public Handle {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);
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

class VoxEngine {
public:
    enum { STATUS_PAUSED = 2 }; // inferred from its use next to IsPlaying

    static VoxEngine &GetVoxEngine();
    bool IsPlaying(EmitterHandle &emitter);
    bool IsValid(EmitterHandle &emitter);
    bool IsDone(EmitterHandle &emitter);
    int GetStatus(EmitterHandle &emitter);
    void Play(EmitterHandle &emitter, bool loop, float fadeTime);
    void Pause(EmitterHandle &emitter, float fadeTime);
    void Resume(EmitterHandle &emitter, float fadeTime);
    void Stop(EmitterHandle &emitter, float fadeTime);
    void SetGain(EmitterHandle &emitter, float gain, float fadeTime);
    void SetPitch(EmitterHandle &emitter, float pitch, float fadeTime);
    void Set3DEmitterParameters(EmitterHandle &emitter, const Vox3DEmitterParameters &parameters);
    EmitterHandle CreateEmitter(DataHandle &data, int priority, void *driver);
    EmitterHandle CreateEmitterAsync(DataHandle &data, int priority, void *driver);
};

} // namespace vox

struct CSInitParameters {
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

struct CSUpdateParameters {
    int state;
    bool playStartup;
    int rpm;
    int gear;
    float volume; // 0x10
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int throttle; // 0x20
};

struct TurboSoundSettings {
    int unknown_00;
    vox::DataHandle turboData; // 0x08
    float turboPitchDepth;     // 0x30
    int unknown_34;
    float turboVolume; // 0x38
    int unknown_3c;
    int unknown_40;
    bool secondaryEnabled;         // 0x44
    vox::DataHandle secondaryData; // 0x48
    float secondaryVolume;         // 0x70
    int unknown_74;
    int unknown_78;
    int auxiliaryCount;              // 0x7c
    vox::DataHandle auxiliaryData[3]; // 0x80
    int unknown_f8;
    float auxiliaryVolume; // 0xfc
    float unknown_100;
};

class CarSounds {
public:
    enum State { STATE_STOPPED, STATE_PAUSED, STATE_PLAYING };

    CarSounds();
    ~CarSounds();
    void Init(CSInitParameters *parameters);
    void Update(CSUpdateParameters *parameters);
    void PauseAllSounds();
    void StopAllSounds(bool release);
    void AddTurboSounds(TurboSoundSettings *settings);
    void RemoveTurboSounds();
    void SetRPMFilterCoefficients(float frequency);
    int FilterRPMValues(int value);
    float InterpolateLinear(int begin, int end, int value, float from, float to);
    float InterpolateLinearf(float begin, float end, float value, float from, float to);
    float InterpolateSine(int begin, int end, int value, float from, float to);
    float InterpolateFlatEnded(int begin, int end, int value, float from, float to);
    float InterpolateFlatEndedf(float begin, float end, float value, float from, float to);
    void UpdateOnOffCrossFadeParameter(CSUpdateParameters *parameters);
    void UpdateOffSoundsExclusive();
    void UpdateOnSoundsExclusive();
    void UpdateRumbleSound();
    void UpdateStartupSound();
    void UpdateClutchSound();
    void UpdateTurboSounds();

    int state;
    int previousState;
    bool initialized;
    float volume;
    float pitchFadeTime; // 0x10
    bool createAsync;
    vox::Vox3DEmitterParameters emitterParameters; // 0x18
    int startupPriority;                           // 0x38
    int priority;
    int minimumRpm; // 0x40
    int maximumRpm;
    int rpm;
    int previousRpm;
    int rpmMargin; // 0x50
    int throttle;
    int previousThrottle;
    float crossFade;
    float previousCrossFade; // 0x60
    float crossFadeVariation;
    float crossFadeDuration;
    float crossFadeOffset;
    float crossFadeMargin; // 0x70
    int unknown_74;
    int unknown_78;
    bool filterRpm;
    float filterFrequency; // 0x80
    float filteredRpm;
    float rpmInputCoefficient;
    float rpmFeedbackCoefficient;
    int gear; // 0x90
    int previousGear;
    int unknown_98;
    int unknown_9c;
    bool gearChanged; // 0xa0
    int onEngineCount;
    vox::DataHandle onEngineData[10];        // 0xa8
    vox::EmitterHandle onEngineEmitters[10]; // 0x238
    float onEngineVolume;                    // 0x3c8
    int *onEngineReferenceRpm;
    int *onEngineLowerRpm;
    int *onEngineUpperRpm;
    int onEngineState;
    float onEngineFadeStart;
    float onEngineFadeEnd;
    int offEngineCount;                       // 0x3e4
    vox::DataHandle offEngineData[10];        // 0x3e8
    vox::EmitterHandle offEngineEmitters[10]; // 0x578
    float offEngineVolume;                    // 0x708
    int *offEngineReferenceRpm;
    int *offEngineLowerRpm;
    int *offEngineUpperRpm;
    int offEngineState;
    float offEngineFadeStart;
    float offEngineFadeEnd;
    bool rumbleEnabled; // 0x724
    bool rumbleVariablePitch;
    vox::DataHandle rumbleData;       // 0x728
    vox::EmitterHandle rumbleEmitter; // 0x750
    float rumbleVolume;               // 0x778
    int rumbleReferenceRpm;
    int rumbleRampEndRpm;
    int rumbleMinimumRpm;
    int rumbleMaximumRpm;
    float rumbleFadeStart;
    float rumbleFadeEnd;
    bool startupEnabled; // 0x794
    bool playStartup;
    vox::DataHandle startupData;       // 0x798
    vox::EmitterHandle startupEmitter; // 0x7c0
    int startupState;                  // 0x7e8
    float startupVolume;
    bool clutchEnabled;               // 0x7f0
    vox::DataHandle clutchData;       // 0x7f8
    vox::EmitterHandle clutchEmitter; // 0x820
    int clutchState;                  // 0x848
    float clutchVolume;
    bool turboEnabled; // 0x850
    int turboRpm;
    int previousTurboRpm;
    vox::DataHandle turboData;       // 0x860
    vox::EmitterHandle turboEmitter; // 0x888
    float turboPitchDepth;           // 0x8b0
    int turboReferenceRpm;
    float turboVolume;
    int turboFullRpm;
    int turboMinimumRpm;
    bool secondaryEnabled;               // 0x8c4
    vox::DataHandle secondaryData;       // 0x8c8
    vox::EmitterHandle secondaryEmitter; // 0x8f0
    float secondaryVolume;               // 0x918
    int secondaryFullRpm;
    int secondaryMinimumRpm;
    int auxiliaryCount;
    vox::DataHandle auxiliaryData[3];    // 0x928
    vox::EmitterHandle auxiliaryEmitter; // 0x9a0
    int auxiliaryIndex;                  // 0x9c8
    int *auxiliaryThresholds;
    float auxiliaryVolume;
    float unknown_9d4;
};

#endif
