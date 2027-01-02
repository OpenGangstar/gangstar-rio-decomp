// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-inline-insns-single=24
// Not matching, but the size is right (4480 bytes) and only 19 of 1120 words differ, in two places:
//   +0xea8..+0xee8  the isXperia and Power A tutorials lie in the other order (estimated frequencies 41 and 43)
//   +0xd68          the compare of the iterator with end() has its operands the other way round
// GCC orders these blocks by estimated frequency. Retail needs 43..54 for the isXperia test and 36..53 for the Power A
// tutorial. The test of the flag gives the isXperia block 39% here; with 50% (a static predicate with two returns) it is
// expanded in line and the function has 4476 bytes, so retail lies between the two.
// Tried: nested ifs and helpers for all three tutorials, eight forms of the finished missions loop, six of the script loop.
// isWait() with two returns puts waits.push_back() in line; the allDone flag gives the missions loop its shape.
// Also tried: every if/else of the function inverted once, helpers with a second caller (they are then not expanded with
// this limit of the inliner), and about 65 single flags. None matches.
// Round 8: std::vector of the original libstdc++ 4.4.3 headers gives the same words as the partial class, so the source of
// the loops decides. Named bools for the conditions, 23 more forms of the finished missions loop (among them end() != it,
// a counter, one test of the flag), and the tutorial with equals(const T &, const T &) as in setState(), in line and as a
// helper, do not give both ranges. equals() lowers the Power A tutorial to 14..20; !equals(flag, true) gives 54 and 43, in
// range, but 4468 bytes, as the constant 0 is then no longer shared.
// Round 9, three attempts: 22 combinations of helpers marked as used, so that GCC expands them after branch prediction (45
// words at best, with the same two sections open), 50 forms of the two loops and of the test for waits, and a helper
// areFinished() for the finished missions in 20 forms (80 words or other sizes).
// Round 11, six attempts, closed the section of the finished missions: isDone() gives the compare of the loop its operands,
// and startsMission() with "return false" first puts missionStarts.push_back() before the waits test. 35 forms of the two
// sections, 19 of the tests for the type, 24 and 12 of the tutorial helper, 22 of the conditions around it and 20
// combinations; for the tutorials none is better.
// Round 13, in a merged file of the unit with the original libstdc++ headers and -finline-limit=300 -fno-unit-at-a-time
// (no fitted limit): 4480 bytes, 72 words, only the order of the tutorials and of the blocks behind them. The loop of the finished
// missions is then right with the two tests written out in the loop (||) instead of isDone(). The isXperia block has the
// frequency 31 there, because the tutorial helper is expanded before branch prediction. Five attempts, 100 forms.
// Round 14, four attempts: equals() as an extern template, by reference (66 words at best) and by value (no change); 27
// tutorial helpers with other returns or with more of the code around them; 15 that hold the test of the layout or the
// whole block; 16 pairs of nested helpers. With the layout test and a return for the flag inside the helper, the isXperia
// block reaches the frequency 46 and the Power A tutorial 49, but the reset of the flag is then skipped (4472 bytes).
// Round 16, three attempts, 74 forms of the tutorial helper: with the layout test inside it and "return" after the Power A
// tutorial, each path with its own reset of the flag, the tutorials lie in retail's order, but the Power A path keeps its
// own store (4484 bytes). With one reset in the caller the order is wrong again. A returned bool changes nothing.
// Round 20, six attempts. The whole tutorial block has the frequency 149; the Power A branch takes 29% of it (43) and the
// isXperia block 71% x 39% (41). Retail needs 41% to 49% for the test of the flag. A call with an early return gives 39% and two
// early returns give 50%; only a call with a returned constant gives 45%, and no natural source for that was found.
// Separate guards and named bools for the two tests, goto past the isXperia block, a helper that returns the control scheme
// as a number, and redundant tests and one-pass loops around the texts all leave the order as it is or change the size.
// isDone() with written-out results gives the branches at +0xda0 (19 words in place of 20). With "if (!mission) return false;
// return state > 5;" the compare at +0xd68 is right as well, but then the one at +0x78c, in the loop over the running
// scripts, changes its operands. A guarded do-while for the finished missions gives other sizes.
// Round 21, 91 forms of the tutorial helper, none better. With "if (getPowerAConnected()) ... else if (!flag)" the frequencies are
// 46 for isXperia and 31 for Power A, so isXperia comes first as in retail, but Power A then lies too late (+0xf64 in place of
// +0xed8) and the two texts of the isXperia test are exchanged; "if (!isXperia())" puts the texts right. Returns in place of
// else change nothing. A predicate with two returns for the connected controller puts Power A before isXperia again, and one
// for the flag gives 4476 bytes.
// Round 24, one attempt, 18 forms, none better: the flag, the whole tutorial, the two keyboard texts or the text call as an extern
// template with a constant argument, which GCC expands after the estimates, and the flag tested twice (the same order, or
// 4472 and 4476 bytes).
// Round 25, three attempts, none better. 11 do-while and while forms of the two loops over the story scripts: 19 or 21 words, or
// 4468 bytes with a do-while for the loop that fills the lists. 18 forms of the tutorial with the flag, the keyboard texts, the
// layout or one of the two predicates in a helper, expanded late or not: 19 or 89 words, 4384 or 4476 bytes. 11 forms of the
// compare with end() and of isDone() as helpers: the same code.
// Round 27, four attempts, none better. The function has no intrusive_ptr, list or clear(), so the forms that solved
// playCinematic have nothing to act on. By the replay of the block order, either 44 to 54 for the isXperia test or 36 to 41
// for the Power A tutorial is enough. A predicate with two returns for the flag gives 53 and 43, but the function then has
// 4476 bytes, as that block moves into an earlier round. With that predicate and the whole block at 124 to 138 in place of
// 149 both would be in range (computed, not reached). Tried: 20 tutorial helpers that return a value, 7 forms of the
// predicate, 21 helpers for the layout test and the condition around it, and 18 with the whole block in a helper. GCC merges
// plain static helpers before the estimates (149 again, or 43 with nested ifs); helpers marked as used give other sizes.
// The start of the function follows gangstar-mv-decomp src/game/scripting/ScriptManager.cpp.
#include "../../src/game/scripting/ScriptManager.h"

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

// Shows the text for the control scheme in use; the name is inferred.
static inline void showWeaponSelectorTutorial()
{
    if (!Application::GetInstance()->getPowerAConnected()) {
        if (!isFlagPowerAOnScriptManager) {
            if (glf::App::GetInstance()->isXperia())
                MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12568, 12895, 0);
            else
                MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12568, 12569, 0);
        }
    } else {
        MenuMgr::getInstance()->getInGameTextLayout()->showTutorial(12568, 12923, 0);
    }
}

// Tells whether the mission that the script starts is finished; the name is inferred.
template <class T>
static bool isDone(T *mission, Script *script)
{
    const int id = script->getMissionID();
    if (!mission->mission(id) || mission->mission(id)->state <= 5)
        return false;
    return true;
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
