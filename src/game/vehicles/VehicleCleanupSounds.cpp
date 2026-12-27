// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_cleanupSounds matches with the default inlining limits; Vehicle.cpp needs lower ones.

#include "Vehicle.h"

void Vehicle::_cleanupSounds(bool all)
{
    SoundManager *manager = SoundManager::getInstance();
    if (getDriver()) {
        if (turretWeapon)
            turretWeapon->stopShootSound(GetPosition(), getDriver());
        getDriver()->stopShooting();
    }
    if (isPlayerInCar()) {
        radioStation = manager->radioStation;
        manager->stop(engineHandle, 0.0f);
        manager->stop(secondEngineHandle, 0.0f);
        unknown_5d0 = false;
        unknown_5d1 = false;
    } else {
        manager->stop(npcEngineHandle, 1.0f);
        manager->stop(npcSecondEngineHandle, 1.0f);
    }
    soundMode = 0;
    UpdateCarSounds();
    if (all && skidPlaying) {
        manager->stop(skidHandle, 0.0f);
        manager->resetEmitterHandle(skidHandle);
        skidPlaying = false;
    }
    if (manager->isSoundPlaying(sirenHandle))
        manager->stop(sirenHandle, 0.0f);
    manager->resetEmitterHandle(engineHandle);
    manager->resetEmitterHandle(secondEngineHandle);
    manager->resetEmitterHandle(npcEngineHandle);
    manager->resetEmitterHandle(npcSecondEngineHandle);
    manager->resetEmitterHandle(sirenHandle);
    manager->resetEmitterHandle(turretHandle);
}
