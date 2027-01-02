// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=4
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// SideMission::removeCheckpoint() has 328 bytes in place of 204.
// The retail unit was large enough to reach GCC's inline growth limit: only calls inside
// loops are inlined. The two parameters reproduce that in this smaller file.
#include "SideMission.h"

void SideMission::removeCheckpoint(Checkpoint *&checkpoint)
{
    if (checkpoint) {
        CHudManager::displayOnMinimap(checkpoint, false, true);
        MenuMgr::getInstance()->RemoveTrackingSpot(checkpoint);
        GameObjectManager::sGom.disable(checkpoint, false);
        GPSManager::getInstance()->unsetMissionDestination(checkpoint->GetPosition());
    }
    checkpoint = 0;
}

void SideMission::disableCheckpoints(CheckpointVector &checkpoints)
{
    for (int i = 0; i < checkpoints.size(); ++i) {
        if (checkpoints[i]) {
            CHudManager::displayOnMinimap(checkpoints[i], false, true);
            MenuMgr::getInstance()->RemoveTrackingSpot(checkpoints[i]);
            GameObjectManager::sGom.disable(checkpoints[i], false);
        }
    }
}

bool SideMission::isInCheckpointRange(glitch::core::vector3d<float> position, Checkpoint *checkpoint)
{
    const float distance = position.getDistanceFrom(checkpoint->GetPosition());
    return (float)checkpoint->getRadius() >= distance;
}

bool SideMission::isInCheckpointsRange(glitch::core::vector3d<float> position, CheckpointVector &checkpoints)
{
    for (int i = 0; i < checkpoints.size(); ++i) {
        if (isInCheckpointRange(position, checkpoints[i]))
            return true;
    }
    return false;
}

void SideMission::getRange(float &minimum, float &maximum, int level, int base_minimum, int base_maximum,
                           int final_minimum, int final_maximum)
{
    minimum = (base_minimum + level * ((final_minimum - base_minimum) / 10)) * 100;
    maximum = (base_maximum + level * ((final_maximum - base_maximum) / 10)) * 100;
}

int SideMission::calculateTime(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to,
                               int time_per_kilometre, int level)
{
    const float direct = from.getDistanceFrom(to) / 100000.0f;
    const float path = GPSManager::getInstance()->getMissionPathLength() / 100000.0f;
    float distance;
    if (path > direct)
        distance = path;
    else
        distance = direct * 1.6f;
    const float time = time_per_kilometre * distance;
    const float level_factor = (level * -2.5f + 100.0f) * 0.01f;
    const int seconds = (int)(time * level_factor);
    return seconds >= 45 ? seconds * 1000 : 45000;
}

float SideMission::calculateMoney(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to, int base_rate,
                                  int multiplier)
{
    const float distance = from.getDistanceFrom(to);
    return base_rate * (distance / 100000.0f) * multiplier;
}

void SideMission::addNPC(int type, int model, glitch::core::vector3d<float> position, TriangleUID triangle)
{
    npc = GameObjectManager::sGom.spawnNPC(type, model, position, triangle);
    npc->flags &= ~0x80;
    npc->setProperty(120, 1);
    npc->addToDebugger();
}

void SideMission::removeNPC()
{
    GameObjectManager::sGom.disable(npc, true);
    npc = 0;
}

void SideMission::notifyDespawned(LevelObject *object)
{
    if (npc == object)
        npc = 0;
}

void SideMission::init()
{
    state = STATE_IDLE;
    difficulty = 1;
    timer = -9999;
    reward = 0.0f;
    result = RESULT_NONE;
    npc = 0;
    npc_follows_player = false;
}

void SideMission::start()
{
    result = RESULT_NONE;
    state = STATE_BEGIN;
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::ANY_CONTEXT, -1);
}

void SideMission::stop(bool failed)
{
    if (!inProgress())
        return;
    if (failed)
        CHudManager::getInstance()->setMessage(12505, 3000);
    ScriptManager::getInstance()->unlockFrozenScripts();
    timer = -9999;
    reward = 0.0f;
    state = STATE_IDLE;
    difficulty = 0;
    reset();
    if (MenuMgr::getInstance()->getInGameTextLayout())
        MenuMgr::getInstance()->getInGameTextLayout()->setTimer(false, 0, 0, 0);
}

void SideMission::update(int elapsed)
{
    Player *player = Player::s_player;
    Vehicle *vehicle = player->getVehicle();

    if (npc && npc_follows_player) {
        if (player->GetPosition().getDistanceFrom(npc->GetPosition()) < 5000.0f) {
            NPC *follower = npc;
            follower->setTurnTowardPoint(player->GetPosition());
        }
    }
    if (!vehicle)
        return;

    const glitch::core::vector3d<float> position = vehicle->GetPosition();
    switch (state) {
    case STATE_BEGIN: {
        char text[32];
        StringManager *strings = Application::s_application->strings;
        const char *goal = strings->getString(getGoalMessage());
        sprintf(text, "%s %i/%i", goal, difficulty, 10);
        message = text;
        CHudManager *hud = CHudManager::getInstance();
        hud->setMissionObjective(getObj1Message(), 4000);
        if (reward > 0.0f)
            reward = 0.0f;
        else
            timer = 0;
        begin(position, difficulty, timer, reward);
        state = STATE_PICK_UP;
        break;
    }
    case STATE_PICK_UP:
        if (pickUp(position, timer, reward, elapsed))
            state = STATE_PICKED_UP;
        break;
    case STATE_PICKED_UP: {
        CHudManager *hud = CHudManager::getInstance();
        hud->setMissionObjective(getObj2Message(), 4000);
        Script *script = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0);
        script->run();
        script->update(0);
        script = ScriptManager::getInstance()->getScriptFromName("CloseInGameMenu", Script::TYPE_0);
        script->run();
        script->update(0);
        state = STATE_DROP_OFF;
        break;
    }
    case STATE_DROP_OFF:
        updateTimer(elapsed);
        if (dropOff(position, elapsed))
            state = STATE_DROPPED_OFF;
        break;
    case STATE_DROPPED_OFF:
        state = STATE_NEXT;
        break;
    case STATE_NEXT:
        if (this == SideMissionManager::s_taxiSideMission)
            AchievementManager::getInstance()->recordTaxiSideMission(difficulty);
        else if (this == SideMissionManager::s_deliverySideMission)
            AchievementManager::getInstance()->recordDeliverySideMission(difficulty);
        else if (this == SideMissionManager::s_ambulanceSideMission)
            AchievementManager::getInstance()->recordAmbulanceSideMission(difficulty);

        ++difficulty;
        if (difficulty > 10) {
            reward += getMoneyReward();
            CHudManager::getInstance()->setBigMessage(12500, 3000);
            CHudManager *hud = CHudManager::getInstance();
            hud->setMessage(getEndMessage(), 3000);
            result = RESULT_COMPLETED;
            ScriptManager::getInstance()->unlockFrozenScripts();
            if (MenuMgr::getInstance()->getInGameTextLayout())
                MenuMgr::getInstance()->getInGameTextLayout()->setTimer(false, 0, 0, 0);
        } else {
            CHudManager::getInstance()->setBigMessage(message.c_str(), 3000);
        }
        state = STATE_IDLE;
        timer = -9999;
        break;
    }
}

bool SideMission::inProgress()
{
    return state != STATE_IDLE;
}

int SideMission::getTimer()
{
    return timer;
}

bool SideMission::finished()
{
    return result == RESULT_COMPLETED || result == RESULT_TIME_OUT;
}

int SideMission::getReward()
{
    return (int)reward;
}

void SideMission::updateTimer(int elapsed)
{
    if (timer != -9999) {
        timer -= elapsed;
        if (timer <= 0) {
            result = RESULT_TIME_OUT;
            stop(true);
        }
    }
}

bool SideMission::fadeOut(int duration)
{
    const unsigned int elapsed = (unsigned int)GS3DStuff::s_dt;
    if (ScriptManager::s_fadeTime == -999) {
        Player::s_player->getVehicle()->immobilize();
        CHudManager::getInstance()->deactivateScreen();
        CHudManager::getInstance()->hide();
        ScriptManager::s_fadeTime = duration;
        ScriptManager::s_fadeIntensity = 0;
        return false;
    }
    if (ScriptManager::s_fadeTime <= 0) {
        ScriptManager::s_fadeTime = -999;
        ScriptManager::s_fadeIntensity = 255;
        return true;
    }
    ScriptManager::s_fadeTime -= elapsed;
    ScriptManager::s_fadeIntensity = 255 - ScriptManager::s_fadeTime * 255 / duration;
    return false;
}

bool SideMission::fadeIn(int duration)
{
    const unsigned int elapsed = (unsigned int)GS3DStuff::s_dt;
    if (ScriptManager::s_fadeTime == -999) {
        ScriptManager::s_fadeTime = duration;
        ScriptManager::s_fadeIntensity = 255;
        return false;
    }
    if (ScriptManager::s_fadeTime <= 0) {
        ScriptManager::s_fadeTime = -999;
        ScriptManager::s_fadeIntensity = 0;
        CHudManager::getInstance()->show();
        CHudManager::getInstance()->activateScreen();
        Player::s_player->getVehicle()->mobilize();
        return true;
    }
    ScriptManager::s_fadeTime -= elapsed;
    ScriptManager::s_fadeIntensity = ScriptManager::s_fadeTime * 255 / duration;
    return false;
}
