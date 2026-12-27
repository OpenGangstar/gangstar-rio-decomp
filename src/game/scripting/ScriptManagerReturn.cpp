// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=35
// Return to a mission vehicle and the cinematic timeline.
// The first two follow gangstar-mv-decomp src/game/scripting/ScriptManager.cpp.
// The growth limit reproduces which singleton accessors retail inlined.
#include "ScriptManager.h"

extern int IsFlyBefore;
extern bool gIsStreamingEnabled;
extern bool gIsControllingTime;
extern bool isFlagPowerAOnScriptManager;

namespace glf {
class SimpleButton { public: bool IsDown() const; };
class Keyboard { public: unsigned char unknown_00[258]; SimpleButton button; };
class InputManager { public: Keyboard *GetKeyboard(unsigned int index); };
class App { public: static App *GetInstance(); InputManager *GetInputMgr(); bool isXperia() const; };
}

void ScriptManager::returnToVehicle(Vehicle &vehicle)
{
    getInstance()->savedObjective = StoryManager::getInstance()->getMission()->getLastObjectiveText();
    StoryManager::getInstance()->missionObjective(getInstance()->getVehicleReturnStringID(&vehicle), false);
    vehicle.showHighlight(1);
    CHudManager::getInstance()->displayOnMinimap(&vehicle, true, true);
    MenuMgr::getInstance()->addMapObject(&vehicle);
}

void ScriptManager::returnedToVehicle(Vehicle &vehicle)
{
    if (getInstance()->savedObjective >= 0)
        StoryManager::getInstance()->missionObjective(getInstance()->savedObjective, false);
    vehicle.showHighlight(-1);
    CHudManager::getInstance()->displayOnMinimap(&vehicle, false, true);
    MenuMgr::getInstance()->removeMapObject(&vehicle);
}

void ScriptManager::updateCinematic()
{
    if (waitForStreaming || GS3DStuff::isStreaming())
        return;
    if (cinematicHasSound && !cinematicSoundPlaying) {
        playSound(SoundManager::getInstance(), cinematicSound.c_str(), true);
        cinematicSoundPlaying = true;
    }
    float time;
    if (cinematicEnded) {
        time = cinematicTime;
    } else {
        time = cinematicController->currentTime;
        cinematicTime = time;
    }
    int frame = time / (1000.0f / 30.0f);
    while ((unsigned int)cinematicScriptIndex < cinematicScriptFrames.size()
           && cinematicScriptFrames[cinematicScriptIndex] <= frame + 1) {
        Script *script = getScript(cinematicScripts[cinematicScriptIndex], Script::STORY);
        script->cinematic = true;
        script->run();
        script->update(0);
        ++cinematicScriptIndex;
    }
    reinterpret_cast<glf::App *>(Application::GetInstance())->GetInputMgr()->GetKeyboard(0)->button.IsDown();
    glitch::scene::ITimelineController *controller = cinematicController;
    float current = controller->currentTime;
    if (!gIsControllingTime) {
        controller->setSpeed(1);
        cinematicUpdatePending = true;
    } else {
        int milliseconds = current;
        controller->setSpeed(0);
        controller->setCurrentTime(milliseconds);
    }
    if (debugOn)
        glf::Console::Println("TIME IS %i, FRAME IS %i\n", (int)(frame * (1000.0f / 30.0f)), frame);
}
