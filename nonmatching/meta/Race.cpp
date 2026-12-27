// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Not matching: 1704 bytes, retail 1712. Retail keeps the address of a temporary vector in r6
// during the opponent loop and saves r6 (the offset of __stack_chk_guard) on the stack instead,
// and it places the block for a race without opponents before the one for a finished race.
#include "../../src/game/meta/Race.h"

static inline float distanceSQ(const Vector3 &a, const Vector3 &b)
{
    Vector3 offset(a.X - b.X, a.Y - b.Y, a.Z - b.Z);
    return offset.getLengthSQ();
}

// Shows the player's place, moves the player to the next checkpoint once the
// vehicle is inside the current one, and counts the opponents that finished.
bool Race::evaluate()
{
    int place = 0;
    for (int i = 0; i < opponentCount; ++i) {
        if (Player::s_player->passedCheckpoints < opponents[i]->passedCheckpoints) {
            ++place;
        } else {
            float playerDistance = distanceSQ(Player::s_player->GetPosition(), currentCheckpoint->GetPosition());
            if (playerDistance > distanceSQ(opponents[i]->GetPosition(), currentCheckpoint->GetPosition()))
                ++place;
        }
    }
    char text[16];
    sprintf(text, "%d/%d", place + 1, opponentCount + 1);
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->setRacePosition(text);

    // Inferred: a redundant null test, removed by GCC after it has estimated the branches.
    if (!this)
        return false;
    if (Player::s_player->path && currentCheckpoint) {
        if (Player::s_player->currentWaypoint == Player::s_player->path->countWaypoints()) {
            ++playerRank;
            state = STATE_OVER;
            race_isInRaceMission = false;
            return false;
        }
        const int radius = currentCheckpoint->getRadius();
        Vehicle *vehicle = Player::s_player->getVehicle();
        if (vehicle && playerRank <= 0) {
            Vector3 position = vehicle->GetPosition();
            position.Z = 0;
            Vector3 checkpointPosition = currentCheckpoint->GetPosition();
            checkpointPosition.Z = 0;
            const int waypoint = Player::s_player->getCurrentWaypoint();
            if (static_cast<float>(radius * radius) > position.getDistanceFromSQ(checkpointPosition)) {
                if (waypoint != Player::s_player->getLastCheckpoint()) {
                    Player::s_player->lastCheckpoint = waypoint;
                    ++Player::s_player->passedCheckpoints;
                }
                ++Player::s_player->currentWaypoint;
                if (Player::s_player->getCurrentWaypoint() < Player::s_player->path->getSize() - 1) {
                    Vector3 next(0.0f, 0.0f, 0.0f);
                    if (Player::s_player->path->getWaypoint(Player::s_player->currentWaypoint, next)) {
                        GameObjectManager::sGom.disable(currentCheckpoint, true);
                        setNextTurnRotation(next);
                        GameObjectManager::sGom.enable(currentCheckpoint);
                        currentCheckpoint->SetPosition(next);
                    }
                } else if (Player::s_player->getCurrentWaypoint() == Player::s_player->path->getSize() - 1) {
                    Vector3 next(0.0f, 0.0f, 0.0f);
                    if (Player::s_player->path->getWaypoint(Player::s_player->currentWaypoint, next)) {
                        currentCheckpoint->SetPosition(next);
                        currentCheckpoint->sceneNode->setVisible(false);
                        GameObjectManager::sGom.enable(finishCheckpoint);
                        finishCheckpoint->SetPosition(next);
                        CHudManager::displayOnMinimap(finishCheckpoint, true, true);
                        CHudManager::displayOnMinimap(currentCheckpoint, false, true);
                        MenuMgr::getInstance()->AddTrackingSpot(finishCheckpoint);
                        MenuMgr::getInstance()->ReleaseTrackingSpot(currentCheckpoint);
                    }
                }
                playSound(SoundManager::getInstance(), "race_checkpoint", 0);
            }
            for (int i = 0; i < opponentCount; ++i) {
                if (opponents[i]->path) {
                    if (opponents[i]->hasReachedDestination() && !opponents[i]->hasNextWaypoint())
                        ++playerRank;
                } else if (!opponents[i]->isDead() && opponents[i]->isEnabled()) {
                    ++playerRank;
                }
                Vector3 target(0.0f, 0.0f, 0.0f);
                if (opponents[i]->getLastCheckpoint() == Player::s_player->path->getSize()) {
                    Player::s_player->path->getWaypoint(0, target);
                    if (static_cast<float>(radius * radius) > opponents[i]->GetPosition().getDistanceFromSQ(target)) {
                        opponents[i]->lastCheckpoint = 0;
                        ++opponents[i]->passedCheckpoints;
                    }
                } else {
                    Player::s_player->path->getWaypoint(opponents[i]->lastCheckpoint + 1, target);
                    if (static_cast<float>(radius * radius) > opponents[i]->GetPosition().getDistanceFromSQ(target)) {
                        ++opponents[i]->lastCheckpoint;
                        ++opponents[i]->passedCheckpoints;
                    }
                }
            }
            return true;
        }
    }
    state = STATE_OVER;
    playerRank = 0;
    race_isInRaceMission = false;
    return false;
}
