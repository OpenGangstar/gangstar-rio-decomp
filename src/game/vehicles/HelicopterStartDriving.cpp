// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Helicopter::startDriving with its tutorial.
#include "Helicopter.h"

// Both helpers have inferred names. The attribute keeps a copy of each, so that GCC inlines them into startDriving late;
// that gives the retail order of the blocks.
__attribute__((used)) inline SoundManager* getSoundManager()
{
    return SoundManager::createInstance();
}

// Shows how to steer the helicopter: with a connected controller, on an Xperia phone, or on the touch screen.
__attribute__((used)) inline void showHelicopterTutorial()
{
    if (Application::s_application->getPowerAConnected()) {
        MenuMgr::getInstance()->inGameText->showTutorial(12556, 12917, 0);
        return;
    }
    if (isFlagPowerAOnHelicopter)
        return;
    if (!glf::App::GetInstance()->isXperia())
        MenuMgr::getInstance()->inGameText->showTutorial(12556, 12557, 0);
    else
        MenuMgr::getInstance()->inGameText->showTutorial(12556, 12889, 0);
}

void Helicopter::startDriving()
{
    engineState = ENGINE_STARTING;
    if (getSoundManager()->isSoundPlaying(stopEmitter)) {
        SoundManager::getInstance()->stop(stopEmitter, 0.5f);
        startEmitter = SoundManager::getInstance()->play("helicopter_start", 0, 0.5f);
    } else if (!SoundManager::getInstance()->isSoundPlaying(startEmitter)) {
        startEmitter = SoundManager::getInstance()->play("helicopter_start", 0, 0.0f);
    }
    if ((StoryManager::getInstance()->flags & 1) && !s_helicopterTutorial
        && !ScriptManager::getInstance()->isInCinematic()) {
        s_helicopterTutorial = true;
        if (MenuMgr::getInstance()->inGameText) {
            showHelicopterTutorial();
            isFlagPowerAOnHelicopter = false;
        }
    }
    Vehicle::startDriving();
}
