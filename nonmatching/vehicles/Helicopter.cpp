// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished functions of src/game/vehicles/Helicopter.cpp, all semantically complete:
// - Constructors: 804 bytes, retail 796. Only the order of the member initializers differs. Retail stores the
//   vtables of startEmitter and stopEmitter first and the one of loopEmitter last.
// - startDriving: 17 of 148 words. Retail places the call with text 12917 after the one with text 12889.
// - isStopped: 12 of 39 words. Retail places the call of isInWater before "return true".
//
#include "../../src/game/vehicles/Helicopter.h"

Helicopter::Helicopter(bool unknown)
    : Vehicle(unknown), tiltRate(0.0f), unknown_820(0.0f), rotorNode(0), tailRotorNode(0), rotorPitch(0.0f),
      rotorRoll(0.0f), unknown_834(0.0f), engineState(ENGINE_OFF), rotorSpeed(0.0f), maxRotorSpeed(0.03f), unknown_8cc(0.0f)
{
    unknown_324 = false;
    wheelCount = 4;
    wheels = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Helicopter.cpp", 82, 2)
        VehicleWheel[4];
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].reset();
}

void Helicopter::startDriving()
{
    engineState = ENGINE_STARTING;
    if (SoundManager::createInstance()->isSoundPlaying(stopEmitter)) {
        SoundManager::getInstance()->stop(stopEmitter, 0.5f);
        startEmitter = SoundManager::getInstance()->play("helicopter_start", 0, 0.5f);
    } else if (!SoundManager::getInstance()->isSoundPlaying(startEmitter)) {
        startEmitter = SoundManager::getInstance()->play("helicopter_start", 0, 0.0f);
    }
    if ((StoryManager::getInstance()->flags & 1) && !s_helicopterTutorial
        && !ScriptManager::getInstance()->isInCinematic()) {
        s_helicopterTutorial = true;
        if (MenuMgr::getInstance()->inGameText) {
            if (Application::s_application->getPowerAConnected())
                MenuMgr::getInstance()->inGameText->showTutorial(12556, 12917, 0);
            else if (isFlagPowerAOnHelicopter)
                ;
            else if (glf::App::GetInstance()->isXperia())
                MenuMgr::getInstance()->inGameText->showTutorial(12556, 12889, 0);
            else
                MenuMgr::getInstance()->inGameText->showTutorial(12556, 12557, 0);
            isFlagPowerAOnHelicopter = false;
        }
    }
    Vehicle::startDriving();
}

bool Helicopter::isStopped() const
{
    if (linearVelocity.equals(vector3df(0.0f, 0.0f, 0.0f)) && !isAirborne())
        return true;
    return isInWater();
}
