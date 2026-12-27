// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partly adapted from the Miami Vindication and West Coast Hustle reconstructions of the same class.
#include "CarSounds.h"

extern "C" double sin(double radians);
extern "C" double cos(double radians);
extern "C" double sqrt(double value);

CarSounds::CarSounds()
{
    pitchFadeTime = 0.0f;
    unknown_78 = -1;
    initialized = false;
    createAsync = false;
    state = STATE_STOPPED;
    onEngineReferenceRpm = 0;
    onEngineLowerRpm = 0;
    onEngineUpperRpm = 0;
    offEngineReferenceRpm = 0;
    offEngineLowerRpm = 0;
    offEngineUpperRpm = 0;
    turboEnabled = false;
    auxiliaryThresholds = 0;
    unknown_74 = 0;
}

CarSounds::~CarSounds()
{
    if (initialized) {
        state = STATE_STOPPED;
        StopAllSounds(true);
        for (int i = 0; i < onEngineCount; ++i)
            onEngineData[i] = vox::DataHandle();
        VoxFree(onEngineReferenceRpm);
        VoxFree(onEngineLowerRpm);
        VoxFree(onEngineUpperRpm);
        for (int i = 0; i < offEngineCount; ++i)
            offEngineData[i] = vox::DataHandle();
        VoxFree(offEngineReferenceRpm);
        VoxFree(offEngineLowerRpm);
        VoxFree(offEngineUpperRpm);
        rumbleData = vox::DataHandle();
        startupData = vox::DataHandle();
        clutchData = vox::DataHandle();
        RemoveTurboSounds();
    }
}

void CarSounds::AddTurboSounds(TurboSoundSettings *settings)
{
    if (!initialized)
        return;
    const float maximum = static_cast<float>(maximumRpm);
    turboEnabled = true;
    secondaryEnabled = settings->secondaryEnabled;
    turboRpm = rpm;
    turboReferenceRpm = static_cast<int>(maximum * 0.3f);
    turboFullRpm = static_cast<int>(maximum * 0.6f);
    turboMinimumRpm = static_cast<int>(maximum * 0.08f);
    if (secondaryEnabled) {
        secondaryFullRpm = maximumRpm;
        secondaryMinimumRpm = 0;
    }
    turboData = settings->turboData;
    turboPitchDepth = 1.0f - settings->turboPitchDepth;
    turboVolume = settings->turboVolume;
    if (secondaryEnabled) {
        secondaryData = settings->secondaryData;
        secondaryVolume = settings->secondaryVolume;
    }
    auxiliaryCount = settings->auxiliaryCount;
    if (auxiliaryCount > 0) {
        auxiliaryIndex = -1;
        for (int i = 0; i < auxiliaryCount; ++i)
            auxiliaryData[i] = settings->auxiliaryData[i];
        auxiliaryThresholds = static_cast<int *>(VoxAlloc((auxiliaryCount + 1) * sizeof(int)));
        previousTurboRpm = rpm;
        auxiliaryThresholds[0] = 0;
        auxiliaryThresholds[auxiliaryCount] = maximumRpm;
        const int step = static_cast<int>(static_cast<float>(maximumRpm) / static_cast<float>(auxiliaryCount));
        for (int i = auxiliaryCount - 1; i != 0; --i)
            auxiliaryThresholds[i] = auxiliaryThresholds[i + 1] - step;
        unknown_9d4 = settings->unknown_100;
        auxiliaryVolume = settings->auxiliaryVolume;
    }
}

int CarSounds::FilterRPMValues(int value)
{
    filteredRpm = static_cast<float>(value) * rpmInputCoefficient - rpmFeedbackCoefficient * filteredRpm;
    return static_cast<int>(filteredRpm);
}

void CarSounds::Init(CSInitParameters *parameters)
{
    createAsync = parameters->createAsync;
    emitterParameters = parameters->emitterParameters;
    startupPriority = parameters->startupPriority;
    priority = parameters->priority;
    minimumRpm = parameters->minimumRpm;
    maximumRpm = parameters->maximumRpm;
    previousRpm = rpm = parameters->rpm;
    crossFade = 0.5f;
    previousThrottle = -1;
    previousCrossFade = 0.5f;
    crossFadeVariation = parameters->crossFadeVariation;
    crossFadeDuration = parameters->crossFadeDuration * 100.0f;
    if (crossFadeDuration < 1.0f)
        crossFadeDuration = 1.0f;
    crossFadeOffset = 0.0f;
    crossFadeMargin = parameters->crossFadeMargin;
    rpmMargin = parameters->rpmMargin;
    unknown_98 = parameters->unknown_48;
    unknown_9c = parameters->unknown_4c;
    previousGear = gear = parameters->gear;
    gearChanged = false;
    filterRpm = parameters->filterRpm;
    filterFrequency = parameters->filterFrequency;
    if (filterRpm)
        SetRPMFilterCoefficients(filterFrequency);

    onEngineCount = parameters->onEngineCount;
    onEngineVolume = parameters->onEngineVolume;
    onEngineReferenceRpm = static_cast<int *>(VoxAlloc(onEngineCount * sizeof(int)));
    onEngineLowerRpm = static_cast<int *>(VoxAlloc(onEngineCount * sizeof(int)));
    onEngineUpperRpm = static_cast<int *>(VoxAlloc(onEngineCount * sizeof(int)));
    for (int i = 0; i < onEngineCount; ++i) {
        onEngineData[i] = parameters->onEngineData[i];
        onEngineReferenceRpm[i] = parameters->onEngineReferenceRpm[i];
        onEngineLowerRpm[i] = parameters->onEngineLowerRpm[i];
        onEngineUpperRpm[i] = parameters->onEngineUpperRpm[i];
    }
    onEngineState = 0;
    onEngineFadeStart = parameters->onEngineFadeStart;
    if (onEngineFadeStart - crossFadeMargin < 0.0f)
        onEngineFadeStart = crossFadeMargin + 0.0f;
    onEngineFadeEnd = parameters->onEngineFadeEnd;
    if (onEngineFadeEnd > 1.0f)
        onEngineFadeEnd = 1.0f;

    offEngineCount = parameters->offEngineCount;
    offEngineVolume = parameters->offEngineVolume;
    offEngineReferenceRpm = static_cast<int *>(VoxAlloc(offEngineCount * sizeof(int)));
    offEngineLowerRpm = static_cast<int *>(VoxAlloc(offEngineCount * sizeof(int)));
    offEngineUpperRpm = static_cast<int *>(VoxAlloc(offEngineCount * sizeof(int)));
    for (int i = 0; i < offEngineCount; ++i) {
        offEngineData[i] = parameters->offEngineData[i];
        offEngineReferenceRpm[i] = parameters->offEngineReferenceRpm[i];
        offEngineLowerRpm[i] = parameters->offEngineLowerRpm[i];
        offEngineUpperRpm[i] = parameters->offEngineUpperRpm[i];
    }
    offEngineState = 0;
    offEngineFadeStart = parameters->offEngineFadeStart;
    if (offEngineFadeStart < 0.0f)
        offEngineFadeStart = 0.0f;
    offEngineFadeEnd = parameters->offEngineFadeEnd;
    if (offEngineFadeEnd + crossFadeMargin > 1.0f)
        offEngineFadeEnd = 1.0f - crossFadeMargin;

    rumbleEnabled = parameters->rumbleEnabled;
    if (rumbleEnabled) {
        rumbleVariablePitch = parameters->rumbleVariablePitch;
        rumbleData = parameters->rumbleData;
        rumbleVolume = parameters->rumbleVolume;
        rumbleReferenceRpm = parameters->rumbleReferenceRpm;
        rumbleRampEndRpm = parameters->rumbleRampEndRpm;
        rumbleMinimumRpm = parameters->rumbleMinimumRpm;
        rumbleMaximumRpm = parameters->rumbleMaximumRpm;
        rumbleFadeStart = parameters->rumbleFadeStart;
        rumbleFadeEnd = parameters->rumbleFadeEnd;
    }
    startupEnabled = parameters->startupEnabled;
    if (startupEnabled) {
        playStartup = false;
        startupData = parameters->startupData;
        startupState = 0;
        startupVolume = parameters->startupVolume;
    }
    clutchEnabled = parameters->clutchEnabled;
    if (clutchEnabled) {
        clutchData = parameters->clutchData;
        clutchState = 0;
        clutchVolume = parameters->clutchVolume;
    }

    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    for (int i = 0; i < onEngineCount; ++i) {
        onEngineEmitters[i] = createAsync ? engine.CreateEmitterAsync(onEngineData[i], priority, 0)
                                          : engine.CreateEmitter(onEngineData[i], priority, 0);
        engine.Set3DEmitterParameters(onEngineEmitters[i], emitterParameters);
    }
    for (int i = 0; i < offEngineCount; ++i) {
        offEngineEmitters[i] = createAsync ? engine.CreateEmitterAsync(offEngineData[i], priority, 0)
                                           : engine.CreateEmitter(offEngineData[i], priority, 0);
        engine.Set3DEmitterParameters(offEngineEmitters[i], emitterParameters);
    }
    if (rumbleEnabled) {
        rumbleEmitter = createAsync ? engine.CreateEmitterAsync(rumbleData, priority, 0)
                                    : engine.CreateEmitter(rumbleData, priority, 0);
        engine.Set3DEmitterParameters(rumbleEmitter, emitterParameters);
    }
    if (startupEnabled) {
        startupEmitter = createAsync ? engine.CreateEmitterAsync(startupData, startupPriority, 0)
                                     : engine.CreateEmitter(startupData, startupPriority, 0);
        if (engine.IsValid(startupEmitter)) {
            startupState = 1;
            engine.Set3DEmitterParameters(startupEmitter, emitterParameters);
        }
    }
    if (clutchEnabled) {
        clutchEmitter = createAsync ? engine.CreateEmitterAsync(clutchData, priority, 0)
                                    : engine.CreateEmitter(clutchData, priority, 0);
        if (engine.IsValid(clutchEmitter)) {
            clutchState = 1;
            engine.Set3DEmitterParameters(clutchEmitter, emitterParameters);
        }
    }
    if (turboEnabled) {
        turboEmitter = createAsync ? engine.CreateEmitterAsync(turboData, priority, 0)
                                   : engine.CreateEmitter(turboData, priority, 0);
        if (engine.IsValid(turboEmitter))
            engine.Set3DEmitterParameters(turboEmitter, emitterParameters);
        secondaryEmitter = createAsync ? engine.CreateEmitterAsync(secondaryData, priority, 0)
                                       : engine.CreateEmitter(secondaryData, priority, 0);
        if (engine.IsValid(secondaryEmitter))
            engine.Set3DEmitterParameters(secondaryEmitter, emitterParameters);
    }
    initialized = true;
}

void CarSounds::RemoveTurboSounds()
{
    if (!turboEnabled)
        return;
    turboEnabled = false;
    turboData = vox::DataHandle();
    if (secondaryEnabled)
        secondaryData = vox::DataHandle();
    for (int i = 0; i < auxiliaryCount; ++i)
        auxiliaryData[i] = vox::DataHandle();
    if (auxiliaryCount > 0)
        VoxFree(auxiliaryThresholds);
}

float CarSounds::InterpolateFlatEnded(int begin, int end, int value, float from, float to)
{
    if (to != from) {
        const float difference = to - from;
        const float ratio = static_cast<float>(value - begin) / static_cast<float>(end - begin);
        const float angle = ratio * 3.14159265358979323846f;
        const float weight = static_cast<float>((1.0 - cos(static_cast<double>(angle))) * 0.5);
        from += difference * weight;
    }
    return from;
}

float CarSounds::InterpolateFlatEndedf(float begin, float end, float value, float from, float to)
{
    if (to != from) {
        const float difference = to - from;
        const float ratio = (value - begin) / (end - begin);
        const float angle = ratio * 3.14159265358979323846f;
        const float weight = static_cast<float>((1.0 - cos(static_cast<double>(angle))) * 0.5);
        from += difference * weight;
    }
    return from;
}

float CarSounds::InterpolateLinear(int begin, int end, int value, float from, float to)
{
    return static_cast<float>(value - begin) * ((to - from) / static_cast<float>(end - begin)) + from;
}

float CarSounds::InterpolateLinearf(float begin, float end, float value, float from, float to)
{
    return (value - begin) * ((to - from) / (end - begin)) + from;
}

float CarSounds::InterpolateSine(int begin, int end, int value, float from, float to)
{
    if (from != to) {
        const float difference = to - from;
        const float ratio = static_cast<float>(value - begin) / static_cast<float>(end - begin);
        const float angle = ratio * 1.57079632679489661923f;
        from += difference * sin(static_cast<double>(angle));
    }
    return from;
}

void CarSounds::PauseAllSounds()
{
    if (!initialized)
        return;
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    for (int i = 0; i < onEngineCount; ++i) {
        if (engine.IsPlaying(onEngineEmitters[i]))
            engine.Pause(onEngineEmitters[i], 0.5f);
    }
    for (int i = 0; i < offEngineCount; ++i) {
        if (engine.IsPlaying(offEngineEmitters[i]))
            engine.Pause(offEngineEmitters[i], 0.5f);
    }
    if (startupEnabled && startupState == 1) {
        if (engine.IsPlaying(startupEmitter))
            engine.Pause(startupEmitter, 0.5f);
    }
    if (rumbleEnabled) {
        if (engine.IsPlaying(rumbleEmitter))
            engine.Pause(rumbleEmitter, 0.5f);
    }
    if (clutchEnabled && clutchState == 1) {
        if (engine.IsPlaying(clutchEmitter))
            engine.Pause(clutchEmitter, 0.5f);
    }
    if (turboEnabled) {
        if (engine.IsPlaying(turboEmitter))
            engine.Pause(turboEmitter, 0.5f);
        if (secondaryEnabled) {
            if (engine.IsPlaying(secondaryEmitter))
                engine.Pause(secondaryEmitter, 0.5f);
        }
        if (auxiliaryCount > 0 && auxiliaryIndex >= 0) {
            if (engine.IsPlaying(auxiliaryEmitter))
                engine.Pause(auxiliaryEmitter, 0.5f);
        }
    }
}

void CarSounds::SetRPMFilterCoefficients(float frequency)
{
    const float pi = 3.14159265358979323846f;
    const float factor = static_cast<float>(2.0 - cos(frequency * pi));
    rpmFeedbackCoefficient = static_cast<float>(sqrt(factor * factor - 1.0f) - factor);
    rpmInputCoefficient = rpmFeedbackCoefficient + 1.0f;
    filteredRpm = 0.0f;
}

void CarSounds::UpdateOnSoundsExclusive()
{
    vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
    float fadeTime = 0.0f;
    if (previousThrottle != throttle) {
        if (throttle == 0) {
            for (int i = 0; i < onEngineCount; ++i) {
                if (engine.IsPlaying(onEngineEmitters[i])) {
                    engine.Stop(onEngineEmitters[i], 0.25f);
                    onEngineEmitters[i] = vox::EmitterHandle();
                }
            }
            onEngineState = 0;
        } else if (previousThrottle <= 0) {
            onEngineState = 1;
            fadeTime = 0.25f;
        }
    }
    if (onEngineState != 1)
        return;

    const float fullVolume = onEngineVolume * volume;
    int previousUpper = 0;
    for (int i = 0; i < onEngineCount; ++i) {
        const int lower = onEngineLowerRpm[i];
        const int upper = onEngineUpperRpm[i];
        const int nextLower = i < onEngineCount - 1 ? onEngineLowerRpm[i + 1] : maximumRpm;
        const int minimum = lower - rpmMargin;
        const int maximum = upper + rpmMargin;
        const bool playing = engine.IsPlaying(onEngineEmitters[i]);
        if (playing && (rpm < minimum || rpm > maximum)) {
            engine.Stop(onEngineEmitters[i], 0.0f);
            onEngineEmitters[i] = vox::EmitterHandle();
        } else if (playing || (rpm >= lower && rpm <= upper)) {
            bool valid = engine.IsValid(onEngineEmitters[i]);
            if (!valid) {
                onEngineEmitters[i] = createAsync ? engine.CreateEmitterAsync(onEngineData[i], priority, 0)
                                                 : engine.CreateEmitter(onEngineData[i], priority, 0);
                valid = engine.IsValid(onEngineEmitters[i]);
                if (valid)
                    engine.Set3DEmitterParameters(onEngineEmitters[i], emitterParameters);
            }
            if (valid) {
                const float pitch = static_cast<float>(rpm) / static_cast<float>(onEngineReferenceRpm[i]);
                float gain;
                if (rpm <= lower)
                    gain = 0.0f;
                else if (rpm < previousUpper)
                    gain = InterpolateLinear(lower, previousUpper, rpm, 0.0f, fullVolume);
                else if (rpm <= nextLower)
                    gain = fullVolume;
                else if (rpm < upper)
                    gain = InterpolateLinear(nextLower, upper, rpm, fullVolume, 0.0f);
                else
                    gain = 0.0f;
                engine.SetGain(onEngineEmitters[i], gain, 0.0f);
                engine.SetPitch(onEngineEmitters[i], pitch, pitchFadeTime);
                if (!playing)
                    engine.Play(onEngineEmitters[i], true, fadeTime);
            }
        }
        previousUpper = upper;
    }
}

void CarSounds::UpdateOnOffCrossFadeParameter(CSUpdateParameters *parameters)
{
    throttle = parameters->throttle;
    if (rumbleEnabled) {
        crossFadeOffset =
            (static_cast<float>(rpm) - static_cast<float>(previousRpm)) / crossFadeDuration + crossFadeOffset;
        crossFadeOffset *= crossFadeVariation;
        crossFade = crossFadeOffset + 0.5f;
        if (crossFade < 0.0f)
            crossFade = 0.0f;
        else if (crossFade > 1.0f)
            crossFade = 1.0f;
    }
}
