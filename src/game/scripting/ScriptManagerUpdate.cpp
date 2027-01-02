// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-inline-insns-single=31
//
// ScriptManager::update. Its start follows gangstar-mv-decomp src/game/scripting/ScriptManager.cpp.
//
// What the exact code depends on:
// - The limit of the inliner is fitted and stands in for retail's: 30 and 32 give other sizes.
// - The order of the three tutorials follows their estimated frequencies. The test of the flag has to lead to the keys in 41 to
//   49 percent. showPowerATutorial() gives 45, because GCC takes the returned number of a text for the likely result. The split
//   into two functions is inferred; only the matching bytes support it.
// - startsMission() and isWait() with written-out results decide which push_back() is expanded, and isDone() the operands of
//   two compares.
#include "ScriptManager.h"

extern "C" int sprintf(char *text, const char *format, ...);

extern bool isFlagPowerAOnScriptManager;

namespace glf {

class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};

}

class StateBase {
public:
    virtual ~StateBase();
};

class GSFailure : public StateBase {
public:
    GSFailure();

private:
    unsigned char unknown_04[20];
};

class SideMissionManager {
public:
    static void stop(bool unknown);
};

class Explosion {
public:
    static float s_cameraShakeTimer;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    void SampleAndSave(const char *filename);
    static const char *GetDefaultFilename();

private:
    int unknown_00[3]; // size inferred from the frame
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    bool showWeaponSelector(WeaponInfos &infos);
    int getKeepWeaponsWhenBustedCost(Player *player);
};

namespace ScriptCommands {

class VarWait : public IScriptCommand {
public:
    void setVariableId();
};

}

inline bool isAboveWantedLevel(const WantedLevelManager *manager) { return wll.level > manager->level; }

static const AchievementManager::Achievement *g_currentAchievement;

inline bool ScriptManager::isVehicleReturned() const
{
    return currentScript && currentScript->unknown_29;
}

inline bool isBusted(const Player *player)
{
    return player->unknown_8fa && player->unknown_af0;
}

inline bool startsMission(int type)
{
    if (type != 190 && type != 207 && type != 212)
        return false;
    return true;
}

inline bool isWait(int chapter, int type)
{
    if (chapter <= 5 && type == 261)
        return true;
    return false;
}

// Shows the tutorial for a connected Power A controller. Without one it returns the text for the keys, or 0 if none is
// due; the name is inferred. "used" is a stand-in for the unknown reason why GCC expanded the function late.
__attribute__((used)) static inline int showPowerATutorial()
{
    if (!Application::GetInstance()->getPowerAConnected()) {
        if (isFlagPowerAOnScriptManager)
            return 0;
        if (!glf::App::GetInstance()->isXperia())
            return 12569;
        return 12895;
    }
    MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12568, 12923, 0);
    return 0;
}

// Shows the text for the control scheme in use; the name is inferred.
static inline void showWeaponSelectorTutorial()
{
    const int text = showPowerATutorial();
    if (text == 12895)
        MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12568, 12895, 0);
    else if (text == 12569)
        MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12568, 12569, 0);
}

// Tells whether the mission that the script starts is finished; the name is inferred.
static bool isDone(Mission *mission, Script *script)
{
    const int id = script->getMissionID();
    if (!mission->mission(id))
        return false;
    return mission->mission(id)->state > 5;
}

void ScriptManager::update(int elapsed)
{
    if (paused)
        return;
    glitch::scene::ITimelineController *controller = cinematicController;
    if (waitForStreaming) {
        waitForStreaming = !GS3DStuff::IsAllStreamingDone();
        if (!waitForStreaming) {
            if (s_fadeIntensity == NO_FADE) {
                if (controller)
                    controller->setSpeed(1.0f);
                hideLoading();
            }
        } else if (controller) {
            controller->setSpeed(0.0f);
        }
        return;
    }

    if (lockedVehicle) {
        if (isVehicleReturned()) {
            getInstance()->returnedToVehicle(*lockedVehicle);
            getInstance()->resumeScripts();
            const_cast<Script *>(currentScript)->unknown_29 = false;
        } else if (lockedVehicle != Player::s_player->getVehicle() || Player::s_player->hasVehicleFlags(0x40000000) ||
                   Player::s_player->getProperty(141) || Player::s_player->getProperty(139)) {
            if (!vehicleReturned) {
                vehicleReturned = true;
                getInstance()->returnToVehicle(*lockedVehicle);
                getInstance()->suspendScripts();
            }
        } else if (vehicleReturned) {
            getInstance()->returnedToVehicle(*lockedVehicle);
            getInstance()->resumeScripts();
            vehicleReturned = false;
        }
    }

    if (unknown_577) {
        if (currentScript)
            const_cast<Script *>(currentScript)->setState(Script::IDLE, Player::AnyContext);
        StoryManager::getInstance()->startMissionSkipping();
        StoryManager::getInstance()->clearFailConditions();
        StoryManager::getInstance()->setInvulnerable();
        StoryManager::getInstance()->setArrestable();
        if (Player::s_player->isInAVehicle() && !Player::s_player->isInTurret()) {
            Script *script = getInstance()->getScriptFromName("SKIP_inVehicleScript", Script::STORY);
            script->run();
            script->update(0);
        } else {
            Script *script = getInstance()->getScriptFromName("SKIP_onFootScript", Script::STORY);
            script->run();
            script->update(0);
        }
        unknown_577 = false;
    }

    if (elapsed > 70)
        elapsed = 70;

    if (!vehicleReturned && wll.keepAfterMission) {
        if (isAboveWantedLevel(WantedLevelManager::getInstance()) && !wll.expired) {
            wll.expired = true;
            savedObjective = StoryManager::getInstance()->getMission()->getLastObjectiveText();
            StoryManager::getInstance()->missionObjective(12314, false);
            getInstance()->suspendScripts();
        } else if ((wll.isRaised() || wll.active) &&
                   !(isAboveWantedLevel(WantedLevelManager::getInstance()))) {
            if (wll.active)
                savedObjective = StoryManager::getInstance()->getMission()->getLastObjectiveText();
            WantedLevelManager::getInstance()->setWantedLevelMin(1);
            wll.remaining = wll.duration;
        } else if (wll.remaining > 0) {
            if (wll.remaining == wll.duration) {
                StoryManager::getInstance()->missionObjective(savedObjective, false);
                wll.expired = false;
                getInstance()->resumeScripts();
            }
            wll.remaining -= elapsed;
            if (wll.remaining <= 0)
                WantedLevelManager::getInstance()->setWantedLevelMin(0);
        }
        wll.active = false;
        wll.previousLevel = WantedLevelManager::getInstance()->level;
    }

    if (isInCinematic() && !s_isInMenu) {
        if (MenuMgr::getInstance()->getCinematicLayout())
            MenuMgr::getInstance()->getCinematicLayout()->update(elapsed);
    }

    if (variableStringIndex != -1) {
        if (unknown_824 != unknown_5ac[variableStringIndex]) {
            unknown_824 = unknown_5ac[variableStringIndex];
            sprintf(formattedVariableString, variableString, unknown_824);
            if (MenuMgr::getInstance()->getInGameTextLayout())
                MenuMgr::getInstance()->getInGameTextLayout()->setRacePosition(formattedVariableString);
        }
    } else if (unknown_824 != -1) {
        variableString = 0;
        if (MenuMgr::getInstance()->getInGameTextLayout())
            MenuMgr::getInstance()->getInGameTextLayout()->setRacePosition("");
        unknown_824 = -1;
    }

    if (state == STATE_1) {
        if (Player::s_player->isInSnipingHUD())
            Application::GetInstance()->controlManager->exitSniping(s_useSnipingTransition, true);
        setState(STATE_2);
        if (Player::s_player->getVehicle() && !CHudManager::getInstance()->isRadioOff())
            SoundManager::getInstance()->stopRadio();
    } else if (state == STATE_3) {
        setState(NO_CINEMATIC);
        if (Player::s_player->isInAVehicle() && !CHudManager::getInstance()->isRadioOff()) {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        }
    } else if (state == STATE_4) {
        setState(STATE_5);
    } else if (state == STATE_6) {
        setState(NO_CINEMATIC);
    }

    CHudManager::getInstance();
    Mission *mission = StoryManager::getInstance()->getMission();
    if (!s_failure && !StateMachine::s_isInInGameMenu) {
        if (!Player::s_player->hasVehicleFlags(0x80000000ULL) && !Player::s_player->hasVehicleFlags(0x100000000ULL)) {
            if (Player::s_player->hasVehicleFlags(0x2000) && !Player::s_player->hasVehicleFlags(0x1000) &&
                !Player::s_player->isInSnipingHUD()) {
                s_failure |= 5;
                StoryManager::getInstance()->setFailurable(true);
                Structs::Mission *current = mission->mission(mission->getCurrentMission());
                StoryManager::getInstance()->setXtraMissionCurrent(current);
            } else if (mission->getState() == 7) {
                s_failure |= 1;
            } else if (Player::s_player->unknown_af2) {
                s_failure |= FAILURE_BUSTED;
            } else if (isBusted(Player::s_player) && !StateMachine::s_isBeingBusted) {
                StateMachine::s_isBeingBusted = true;
                s_failure |= 2;
                WeaponManager::getInstance()->getKeepWeaponsWhenBustedCost(Player::s_player);
            } else if (mission->getState() == 5 && StoryManager::getInstance()->protectFailed()) {
                s_failure |= 8;
            } else if (mission->getState() == 5 && StoryManager::getInstance()->isDetected()) {
                s_failure |= 16;
            }

            if (s_failure) {
                StoryManager::getInstance()->clearProtectList();
                getInstance()->setState(NO_CINEMATIC);
                SideMissionManager::stop(false);
                Explosion::s_cameraShakeTimer = 0.0f;
                if (Player::s_player->isInSnipingHUD())
                    Application::GetInstance()->controlManager->exitSniping(false, true);
                if (s_failureScriptID < 0) {
                    if (StoryManager::getInstance()->isFailurable()) {
                        StateMachine::getInstance()->pushState<GSFailure>();
                        Mission *failed = StoryManager::getInstance()->getMission();
                        const Structs::Mission *current = failed->mission(failed->getCurrentMission());
                        if (current && current->type == 10 && current->state == 7) {
                            StoryManager::getInstance()->setFailurable(false);
                            const int waves = getInstance()->unknown_5ac[87] - 1;
                            StoryManager::getInstance()->setMaxWavesSucceeded(waves);
                            if (waves > StoryManager::getInstance()->getBestWavesSurvived()) {
                                StoryManager::getInstance()->setBestWavesSurvived(waves);
                                SaveGame save;
                                save.SampleAndSave(SaveGame::GetDefaultFilename());
                            }
                            MenuMgr::getInstance()->getInGameTextLayout()->showXtraMissionComplete(
                                true, StoryManager::getInstance()->getXtraMissionCurrent());
                        }
                    } else {
                        MenuMgr::getInstance()->getInGameTextLayout()->setXtraMissionCompleteSurvival();
                    }
                }
            }
        }
    } else if (s_failureScriptID >= 0) {
        if (!s_failureScript) {
            Script *script = getScript(s_failureScriptID, Script::STORY);
            s_failureScript = script;
            script->run();
            script->update(0);
        } else if (s_failureScript->state == Script::RUNNING) {
            s_failureScript->update(elapsed);
        } else {
            s_failureScriptID = -1;
            s_failureScript = 0;
            StateMachine::getInstance()->pushState<GSFailure>();
        }
    } else if (!(s_failure & 2)) {
        Player *player = Player::s_player;
        rewindRunningScripts(193);
        if (player != Player::s_defaultPlayer) {
            Player::switchPlayer(player);
            handleMissionFail(s_failure);
        }
        s_failure = 0;
    }

    if (!s_failure) {
        StoryManager::getInstance()->getMission()->update(elapsed);
        for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
            if (scripts[Script::STORY][i]->state == Script::RUNNING)
                scripts[Script::STORY][i]->update(elapsed);
        }
    }

    if (unknown_28 > 0) {
        unknown_28 -= elapsed;
        if (unknown_28 < 0)
            unknown_28 = 0;
    }
    if (AchievementManager::getInstance()->hasNewCompletedAchievements() && !isInCinematic() && unknown_28 <= 0) {
        unknown_28 = 5000;
        g_currentAchievement = AchievementManager::getInstance()->popCompletedAchievement();
        if (MenuMgr::getInstance()->getInGameTextLayout())
            MenuMgr::getInstance()->getInGameTextLayout()->showAchievementCompleted(g_currentAchievement);
        playSound(SoundManager::getInstance(), "trophy", false);
    }
    if (unknown_2c > 0) {
        unknown_2c -= elapsed;
        if (unknown_2c < 0)
            unknown_2c = 0;
    }
    if (!AchievementManager::getInstance()->hasNewCompletedAchievements() && unknown_28 == 0 &&
        Player::s_player->hasNewLvlupAnimation() && GS3DStuff::isInGame())
        Player::s_player->showCurrentLvlupAnimation();

    if (StoryManager::getInstance()->isInFreeRoam() && !isInCinematic() &&
        (mission->getState() == 0 || mission->getState() == 5)) {
        if (!Player::s_weaponTutoPopped &&
            WeaponManager::getInstance()->showWeaponSelector(*Player::s_player->weaponInfos)) {
            if (MenuMgr::getInstance()->getInGameTextLayout()) {
                showWeaponSelectorTutorial();
                isFlagPowerAOnScriptManager = false;
            }
            CHudManager::getInstance()->blink(6);
            Player::s_weaponTutoPopped = true;
        }
    }

    if (cinematicNode) {
        if (cinematicEnded && !cutsceneSkipped)
            cleanCinematic();
        else
            updateCinematic();
        if (cinematicEnded)
            cutsceneSkipped = false;
    }
    setCanSkipDialog(true);

    if (mission->getCurrentMission() == -1 && Application::isGameLoaded() && GS3DStuff::isInGame() &&
        !StateMachine::s_isInMainMenu && !StateMachine::s_isInLoadingMenu) {
        ScriptList missionStarts; // both names inferred
        ScriptList waits;
        for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
            if (scripts[Script::STORY][i]->state != Script::RUNNING)
                continue;
            const int id = scripts[Script::STORY][i]->getMissionID();
            const int chapter = mission->getMissionChapter(id);
            if (id != -1) {
                IScriptCommand *command = scripts[Script::STORY][i]->peekCommand(0);
                if (command) {
                    const int type = command->getType();
                    if (startsMission(type)) {
                        missionStarts.push_back(scripts[Script::STORY][i]);
                        continue;
                    }
                    if (isWait(chapter, type))
                        waits.push_back(scripts[Script::STORY][i]);
                }
            }
        }
        ScriptList::iterator it = missionStarts.begin();
        if (getInstance()->unknown_5ac[53] == 0) {
            bool allDone = true;
            for (; it != missionStarts.end(); ++it) {
                if (!isDone(mission, *it)) {
                    allDone = false;
                    break;
                }
            }
            if (allDone && waits.begin() != waits.end()) {
                ScriptCommands::VarWait *command =
                    static_cast<ScriptCommands::VarWait *>(waits[0]->getCurrentCommand());
                if (command)
                    command->setVariableId();
            }
        }
    }
}
