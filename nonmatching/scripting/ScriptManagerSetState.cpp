// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-function-growth=0 --param large-function-insns=100
#include "../../src/game/scripting/ScriptManager.h"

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

// Not matching: 18 of 278 words differ, only in the order of the blocks. Retail places the block that
// tests isXperia() before the one that shows text 12927.
// Tried: both orders of each of the three conditions, an else-if chain, switch with an empty case, a common call with
// the text number chosen first, nested outer conditions, other limits of the inliner.
// Cause: GCC orders these blocks by estimated frequency, 38 for the isXperia() test and 53 for text 12927; retail needs the
// opposite. Also tried: helpers for the flag, for isXperia() and for the whole tutorial, and about 65 single flags.
void ScriptManager::setState(State newState)
{
    if (state == newState)
        return;
    Application *application = Application::GetInstance();
    switch (newState) {
    case STATE_1:
    case STATE_4: {
        IsFlyBefore = IsFlyBefore == 1 ? 2 : 0;
        screenPressed = false;
        CHudManager::getInstance()->hide();
        MenuMgr::getInstance()->createCinematicLayout();
        gIsStreamingEnabled = true;
        application->SetDrawAll(true);
        Player::s_player->delockTarget();
        Player::s_player->goToIdle();
        Player::s_player->slot_28(61, 0);
        Player::s_player->slot_158();
        CHudManager::getInstance()->deactivateScreen();
        CameraManager::getInstance()->updateUpVector(0);
        WantedLevelManager::getInstance()->storeWantedLevel();
        WantedLevelManager::getInstance()->resetWantedLevel();
        WantedLevelManager::getInstance()->lock(0);
        GS3DStuff::forceDespawn(4);
        GS3DStuff::forceDespawn(5);
        GS3DStuff::forceDespawn(6);
        GS3DStuff::forceDespawn(7);
        GS3DStuff::forceDespawn(10);
        GS3DStuff::forceDespawn(13);
        for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
            if (object->type->flags & LevelObject::FLAG_CHARACTER)
                static_cast<Character *>(object)->stopAllParticles(false);
        }
        Player::s_player->stopAllParticles(false);
        enableCinematicCombat(false);
        if (MenuMgr::getInstance()->getInGameTextLayout()) {
            MenuMgr::getInstance()->getInGameTextLayout()->closeTutorial();
            MenuMgr::getInstance()->getInGameTextLayout()->clearAllText();
        }
        Vehicle *vehicle = Player::s_player->vehicle;
        if (vehicle && vehicle->slot_68() && vehicle->unknown_7d0 > 0 && *vehicle->unknown_7dc)
            StoryManager::getInstance()->getMission()->getState();
        break;
    }
    case STATE_2:
        break;
    case NO_CINEMATIC:
        unknown_5a8 = false;
        MenuMgr::getInstance()->destroyCinematicLayout();
        CHudManager::getInstance()->show();
        CHudManager::getInstance()->activateScreen();
        if (StoryManager::getInstance()->isInFreeRoam()
            && StoryManager::getInstance()->getMission()->failureCount() > 0 && !s_bTutoCallContact
            && Player::s_player == Player::s_defaultPlayer) {
            s_bTutoCallContact = true;
            if (MenuMgr::getInstance()->getInGameTextLayout()) {
                MenuMgr::getInstance()->getInGameTextLayout()->closeTutorial();
                if (!Application::GetInstance()->getPowerAConnected()) {
                    if (!isFlagPowerAOnScriptManager) {
                        if (glf::App::GetInstance()->isXperia())
                            MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12576, 12899, 0);
                        else
                            MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12576, 12577, 0);
                    }
                } else {
                    MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12576, 12927, 0);
                }
                isFlagPowerAOnScriptManager = false;
            }
        }
        break;
    case STATE_3:
        if (cutsceneSkipped) {
            resumeBlockingCommands();
            cutsceneSkipped = false;
        }
        WantedLevelManager::getInstance()->unlock();
        WantedLevelManager::getInstance()->restoreWantedLevel();
        Player::s_player->unknown_b9d = false;
        break;
    default:
        break;
    }
    state = newState;
}
