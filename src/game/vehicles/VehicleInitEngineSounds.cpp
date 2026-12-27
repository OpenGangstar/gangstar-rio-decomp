// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::initEngineSounds creates the engine sounds from the sound pack of the vehicle type.

#define VEHICLE_CALLS_SOUND_MANAGER
#define VEHICLE_USES_SOUND_VECTORS
#include "Vehicle.h"

extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

void Vehicle::initEngineSounds()
{
    Structs::VehicleSoundPack *const pack = soundPack;
    carSounds = VEHICLE_NEW(1995) CarSounds();
    soundParameters = VEHICLE_NEW(1996) CSUpdateParameters();
    if (!pack)
        return;

    soundMode = 0;
    soundParameters->load = 0;
    loadTimer = 0;
    engineLoad = pack->engineLoad;
    soundIdleRpm = pack->minimumRpm;
    const int maximumRpm = pack->maximumRpm;
    currentRpm = soundIdleRpm;
    rpmRange = maximumRpm - soundIdleRpm;
    idleRpm = maximumRpm;
    gear = pack->gear;
    previousGear = gear;

    CSInitParameters parameters(pack->loadSoundCount, pack->coastSoundCount);
    parameters.createAsync = true;
    parameters.startupPriority = 100;
    parameters.priority = 50;
    parameters.minimumRpm = pack->minimumRpm;
    parameters.maximumRpm = pack->maximumRpm;
    parameters.rpm = soundIdleRpm;
    parameters.unknown_04c = pack->unknown_34;
    parameters.unknown_048 = pack->unknown_a4;
    parameters.gear = pack->gear;
    previousGear = parameters.gear;
    parameters.filterRpm = pack->filterRpm;
    parameters.filterFrequency = pack->filterFrequency;

    parameters.loadVolume = pack->loadVolume;
    loadReferenceRpm = pack->loadReferenceRpm;
    loadUpperRpm = pack->loadUpperRpm;
    loadLowerRpm = pack->loadLowerRpm;
    if (!loadReferenceRpm.empty() && !loadLowerRpm.empty() && !loadUpperRpm.empty()) {
        memcpy(parameters.loadReferenceRpm, &loadReferenceRpm[0], loadReferenceRpm.size() * sizeof(int));
        memcpy(parameters.loadLowerRpm, &loadLowerRpm[0], loadLowerRpm.size() * sizeof(int));
        memcpy(parameters.loadUpperRpm, &loadUpperRpm[0], loadUpperRpm.size() * sizeof(int));
    }

    parameters.coastVolume = pack->coastVolume;
    coastReferenceRpm = pack->coastReferenceRpm;
    coastLowerRpm = pack->coastLowerRpm;
    coastUpperRpm = pack->coastUpperRpm;
    if (!coastReferenceRpm.empty() && !coastLowerRpm.empty() && !coastUpperRpm.empty()) {
        memcpy(parameters.coastReferenceRpm, &coastReferenceRpm[0], coastReferenceRpm.size() * sizeof(int));
        memcpy(parameters.coastLowerRpm, &coastLowerRpm[0], coastLowerRpm.size() * sizeof(int));
        memcpy(parameters.coastUpperRpm, &coastUpperRpm[0], coastUpperRpm.size() * sizeof(int));
    }

    parameters.rumbleEnabled = pack->rumbleEnabled;
    parameters.rumbleVariablePitch = pack->rumbleVariablePitch;
    parameters.rumbleVolume = pack->rumbleVolume;
    parameters.rumbleRampEndRpm = pack->rumbleRampEndRpm;
    parameters.rumbleMinimumRpm = pack->rumbleMinimumRpm;
    parameters.rumbleMaximumRpm = pack->rumbleMaximumRpm;
    parameters.startupEnabled = pack->startupEnabled;
    parameters.startupVolume = pack->startupVolume;
    parameters.clutchEnabled = pack->clutchEnabled;
    parameters.clutchVolume = pack->clutchVolume;
    _getDataHandles(parameters, pack);
    carSounds->Init(&parameters);

    if (pack->turboEnabled) {
        TurboSoundSettings settings(pack->turboSoundCount);
        unknown_588 = idleRpm;
        SoundManager *const manager = SoundManager::getInstance();
        settings.turboPitchDepth = pack->turboPitchDepth;
        settings.turboVolume = pack->turboVolume;
        settings.unknown_3c = pack->unknown_110;
        settings.unknown_40 = pack->unknown_114;
        settings.unknown_34 = pack->unknown_10c;
        settings.unknown_08 = manager->getDataHandle(pack->unknown_100);
        settings.secondaryEnabled = pack->secondaryTurboEnabled;
        settings.secondaryVolume = pack->secondaryTurboVolume;
        settings.unknown_74 = pack->unknown_f4;
        settings.unknown_78 = pack->unknown_f8;
        settings.unknown_48 = manager->getDataHandle(pack->unknown_ec);
        for (int i = 0; i < pack->turboSoundCount; ++i)
            settings.loads[i] = pack->turboLoads[i];
        settings.auxiliaryVolume = pack->auxiliaryTurboVolume;
        _getTurboDataHandles(settings, pack);
        carSounds->AddTurboSounds(&settings);
    }
}
