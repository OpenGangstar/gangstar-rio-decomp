// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted from the Miami Vindication reconstruction of the same class.
#include "Race.h"

// Stores the value multiplied by a randomly chosen key.
void Race::encode()
{
    const int keys[] = { 13, 17, 19, 29, 31, 57, 97 };
    key = keys[lrand48() % 7];
    encodedValue = value * key;
}

Race::Race()
    : currentCheckpoint(0), finishCheckpoint(0), opponentCount(0), playerRank(0), state(STATE_NONE), unknown_24(0),
      value(0)
{
    encode();
    opponents[0] = 0;
    opponents[1] = 0;
    opponents[2] = 0;
}

Race::~Race()
{
}

void Race::setPlayerPath(const Path *path)
{
    Player::s_player->setFollowPath(path, false, false, false, 1, 0);
    Player::s_player->currentWaypoint = 0;
    Vector3 position(0.0f, 0.0f, 0.0f);
    if (!currentCheckpoint) {
        currentCheckpoint = static_cast<Checkpoint *>(ScriptManager::findObject("CheckpointRace_dummy"));
        finishCheckpoint = static_cast<Checkpoint *>(ScriptManager::findObject("CheckpointRaceEnd_dummy"));
    }
    if (path->getWaypoint(Player::s_player->currentWaypoint, position)) {
        setNextTurnRotation(position);
        GameObjectManager::sGom.enable(currentCheckpoint);
        currentCheckpoint->SetPosition(position);
        MenuMgr::getInstance()->AddTrackingSpot(currentCheckpoint);
        CHudManager::displayOnMinimap(currentCheckpoint, true, true);
    }
    Player::s_player->passedCheckpoints = 0;
    Player::s_player->lastCheckpoint = -1;
}

// Turns the checkpoint so that it faces the waypoint after the target.
void Race::setNextTurnRotation(const Vector3 &target)
{
    Vector3 next(0.0f, 0.0f, 0.0f);
    if (!Player::s_player->getNextWaypoint(next))
        return;
    next -= target;
    next.Z = 0.0f;
    glitch::core::quaternion rotation(0.0f, 0.0f, 0.0f, 1.0f);
    rotation.rotationFromTo(Vector3(0.0f, 1.0f, 0.0f), next);
    currentCheckpoint->SetRotation(rotation);
}

bool Race::addOpponent(Character *opponent, const Path *path, float speed)
{
    if (!opponent)
        return false;
    opponent->allowCatchup();
    opponent->aiSetDestination(0);
    opponents[opponentCount++] = opponent;
    Vehicle *vehicle = opponent->getVehicle();
    const float target = speed * 1000.0f / 3600.0f;
    vehicle->vehicleFlags &= ~Vehicle::FLAG_RACING;
    vehicle->setTargetSpeed(target, false);
    vehicle->vehicleFlags |= Vehicle::FLAG_RACING;
    vehicle->maximumSpeed = target;
    vehicle->showHighlight(0);
    CHudManager::displayOnMinimap(vehicle, true, true);
    MenuMgr::getInstance()->AddTrackingSpot(vehicle);
    opponent->setFollowPath(path, false, false, false, 1, 0);
    opponent->setDriveRecklessly(true);
    opponent->characterFlags |= 0x800000;
    state = STATE_RUNNING;
    return true;
}

void Race::reset()
{
    state = STATE_NONE;
    Player::s_player->clearFollowPath();
    Player::s_player->passedCheckpoints = 0;
    Player::s_player->lastCheckpoint = -1;
    playerRank = 0;
    for (int i = 0; i < opponentCount; ++i) {
        Vehicle *vehicle = opponents[i]->getVehicle();
        if (vehicle) {
            CHudManager::displayOnMinimap(vehicle, false, true);
            MenuMgr::getInstance()->trackingSpots.remove(vehicle);
            vehicle->showHighlight(-1);
        }
        opponents[i]->clearFollowPath();
        opponents[i]->passedCheckpoints = 0;
        opponents[i]->lastCheckpoint = -1;
        opponents[i]->setDriveRecklessly(false);
        opponents[i]->Stop();
        opponents[i] = 0;
    }
    opponentCount = 0;
    if (finishCheckpoint) {
        CHudManager::displayOnMinimap(finishCheckpoint, false, true);
        MenuMgr::getInstance()->trackingSpots.remove(finishCheckpoint);
        GameObjectManager::sGom.disable(finishCheckpoint, true);
    }
    if (currentCheckpoint) {
        CHudManager::displayOnMinimap(currentCheckpoint, false, true);
        MenuMgr::getInstance()->trackingSpots.remove(currentCheckpoint);
        GameObjectManager::sGom.disable(currentCheckpoint, true);
    }
    if (MenuMgr::getInstance()->inGameText) {
        MenuMgr::getInstance()->inGameText->setRacePosition("");
        MenuMgr::getInstance()->inGameText->setRaceTimer("");
    }
}

bool Race::isPlayerWinner() const
{
    return playerRank == 1;
}

int Race::getState() const
{
    return state;
}

void Race::ready()
{
    state = STATE_READY;
}

void Race::go()
{
    state = STATE_RUNNING;
}

Checkpoint *Race::getCheckpoint() const
{
    return currentCheckpoint ? currentCheckpoint : finishCheckpoint;
}
