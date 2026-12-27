// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ActorDriveBad::update() alone: the search for the reached script is a helper function in retail as well. Its variables
// must be numbered after those of rewindScripts(), otherwise GCC swaps the operands of that function's loop test.

#include "ScriptCommands.h"

namespace ScriptCommands {

// Inferred: retail orders the comparisons with the level as after an inline getter.
static inline int getLevel(WantedLevelManager *manager) { return manager->level; }

// Inferred: runs the script whose threshold the falling score has just passed.
static inline void runPassedScript(ActorDriveBad *command, int previousScore)
{
    if (command->unknown_08) {
        int step = 1000 / (command->unknown_08 + 1);
        int threshold = 0;
        unsigned int i = 0;
        do {
            threshold += step;
            if (threshold >= command->score) {
                if (threshold < previousScore) {
                    Script *next = ScriptManager::getInstance()->getScript(command->unknown_0c[i], Script::TYPE_MISSION);
                    next->run();
                    next->update(0);
                    return;
                }
            }
            i++;
        } while (i < command->unknown_08);
    }
}

bool ActorDriveBad::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing WaitDriveBad()\n", this);
    Vehicle *vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle != target) {
        target = vehicle;
        score = 1000.0f;
        health = vehicle->getHealth();
        destroyedCount = AchievementManager::getInstance()->getDestroyedDestructiblesCount();
        speedTime = 0.0f;
        airTime = 0.0f;
        wantedLevel = WantedLevelManager::getInstance()->level;
        CHudManager::getInstance()->showSpyGauge(true);
        ScriptManager::getInstance()->objectiveText = StoryManager::getInstance()->mission->getLastObjectiveText();
    }
    if (!target)
        return false;
    int previousScore = score;
    CHudManager *hud = CHudManager::getInstance();
    Vehicle *current = Player::s_player->getVehicle();
    if (current != target) {
        if (StoryManager::getInstance()->mission->getLastObjectiveText()
            != ScriptManager::getInstance()->getVehicleReturnStringID(target)) {
            ScriptManager::getInstance()->returnToVehicle(*target);
            hud->showSpyGauge(false);
        }
    } else if (current == Player::s_player->getVehicle()) {
        StoryManager::getInstance()->mission->getLastObjectiveText();
        ScriptManager::getInstance();
        if (StoryManager::getInstance()->mission->getLastObjectiveText() != ScriptManager::getInstance()->objectiveText) {
            ScriptManager::getInstance()->returnedToVehicle(*target);
            hud->showSpyGauge(true);
            health = target->getHealth();
        }
        int newHealth = target->getHealth();
        if (newHealth != health) {
            if (newHealth < health) {
                int lost = health - newHealth;
                float penalty = lost * 5;
                if (penalty > 0.0f)
                    score -= penalty > 180.0f ? 180.0f : penalty;
            }
            health = newHealth;
        }
        if (target->contactFlags & 2) {
            target->contactFlags &= ~2;
            score -= 50.0f;
        }
        if (target->getSpeed() > 75.0f) {
            addPenalty(speedTime, elapsed * 25 / 1000.0f);
        } else if (speedTime > 0.0f) {
            speedTime = 0.0f;
        }
        bool airborne;
        if (!target->hasAWheelDown()) {
            addPenalty(airTime, elapsed * 50 / 1000.0f);
            airborne = true;
        } else {
            if (airTime > 0.0f)
                airTime = 0.0f;
            airborne = false;
        }
        if (target->unknown_100 > 0.0f) {
            addPenalty(unknown_30, elapsed * 50 / 1000.0f);
        } else if (unknown_30 > 0.0f) {
            unknown_30 = 0.0f;
        }
        int level = getLevel(WantedLevelManager::getInstance());
        if (level) {
            float penalty = elapsed * 10 / 1000.0f;
            if (penalty > 0.0f) {
                wantedTime += penalty;
                score += -(elapsed * 10 / 1000.0f);
            }
        } else if (wantedTime > 0.0f) {
            wantedTime = 0.0f;
        }
        if (wantedLevel != level) {
            if (wantedLevel < level) {
                float penalty = (level - wantedLevel) * 100;
                if (penalty > 0.0f)
                    score -= penalty;
            }
            wantedLevel = level;
        }
        if (destroyedCount != AchievementManager::getInstance()->getDestroyedDestructiblesCount()) {
            score -= (AchievementManager::getInstance()->getDestroyedDestructiblesCount() - destroyedCount) * 10;
            destroyedCount = AchievementManager::getInstance()->getDestroyedDestructiblesCount();
        }
        if (score < 0.0f)
            score = 0.0f;
        hud->spyGauge->setPercentage(score / 1000.0f);
        if ((!airborne && score <= 0.0f) || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
            hud->showSpyGauge(false);
            ScriptManager::getInstance()->objectiveText = -1;
            rewindScripts();
            return true;
        }
    }
    score += elapsed * 0.01f;
    if (score > 1000.0f)
        score = 1000.0f;
    if (previousScore > score)
        runPassedScript(this, previousScore);
    return false;
}

}
