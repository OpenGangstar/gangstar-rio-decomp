// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=6
// The two limits are fitted, a stand-in for the inlining budget of the original file: without them 2 functions do not match.
// End of a cinematic. The functions share one unit because the calls that
// the compiler inlines depend on the number of callers of each getInstance.
#include "ScriptManager.h"

void ScriptManager::reinitScripts()
{
    rewindRunningScripts(-1);
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i)
        SafeDelete(scripts[Script::STORY][i]);
    SafeDeleteArray(scripts[Script::STORY]);
    scriptCapacities[Script::STORY] = 0;
    scriptCounts[Script::STORY] = 0;
    loadScriptFile("./allscripts_pyarray.bin", Script::STORY);
    unlockStoryScripts();
    RandomEncounterManager::getInstance()->despawnEncounter();
    GameObjectManager::sGom.RemoveAllInteractions();
    unknown_828 = false;
}

void ScriptManager::setup()
{
    carNameAnimation = new (SCRIPT_MANAGER_FILE, 639, 1) AnimObject;
    carNameAnimation->sprite = CHudManager::getInstance()->sprite;
    carNameAnimation->SetPosition(0, 0, 0);
    EventManager::getInstance()->attach(EvVirtualButton::TYPE, this);
}

void ScriptManager::cleanCinematic()
{
    if (!cinematicNode.get())
        return;
    SpawnMgr::Get()->Pause(false);
    float end = cinematicController->getEndTime();
    if (end < cinematicTime)
        glf::Console::Println("WARNING: CINEMATIC HAS %f FRAMES BUT SHOULD CONTAIN AT LEAST %f FRAMES\n",
                              end / (1000.0f / 30.0f), cinematicTime / (1000.0f / 30.0f));
    updateCinematic();
    for (int i = 0; (unsigned int)i < cinematicScripts.size(); ++i) {
        Script *script = getScript(cinematicScripts[i], Script::STORY);
        script->cinematic = false;
        script->lock();
    }
    swapNodesWithObjects();
    setCanSkipDialog(true);
    resumeBlockingCommands();
    cinematicEnded = false;
    if (!StoryManager::getInstance()->isInMission())
        RandomEncounterManager::getInstance()->Start();
    Player::s_player->flags &= ~Player::FLAG_IN_CINEMATIC;
    if (!StateMachine::s_isInMainMenu) {
        setState(STATE_3);
        if (Player::s_player->isInAVehicle()) {
            if (GameObjectManager::isHelicopter(Player::s_player->getVehicle()))
                CameraManager::getInstance()->enterMode(CameraManager::MODE_HELICOPTER, Player::s_player->getVehicle(), 0, 0);
            else if (GameObjectManager::isJetpack(Player::s_player->getVehicle()->metatype))
                CameraManager::getInstance()->enterMode(CameraManager::MODE_JETPACK, Player::s_player->getVehicle(), 0, 0);
            else
                CameraManager::getInstance()->enterMode(CameraManager::MODE_VEHICLE, Player::s_player->getVehicle(), 0, 0);
        } else {
            CameraManager::getInstance()->enterMode(CameraManager::MODE_PLAYER, Player::s_player, 0, 0);
        }
        CameraManager::getInstance()->setCinematicCameraNode(0);
        Player::s_player->slot_e0(false);
        CHudManager::getInstance()->show();
    }
    cleanCinematicNode();
    if (StateMachine::s_isInMainMenu)
        unknown_5a8 = false;
    DayTime::Get()->ClearCinematicLightZone();
}
