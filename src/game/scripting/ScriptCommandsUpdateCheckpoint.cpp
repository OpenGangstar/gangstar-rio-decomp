// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ScriptCommands::UpdateCheckpoint, the shared test for a player who reaches a
// checkpoint. The helper functions are inferred: the block order and registers
// of the retail code follow from these boundaries.

#include "ScriptCommands.h"

namespace ScriptCommands {

// Inferred name. A call for each kind keeps two comparisons; written in one
// condition, the compiler turns the two neighbouring kinds into a range test.
static inline bool isType(const LevelObject *object, int kind)
{
    return object->type->kind == kind;
}

// Inferred name: the player's state lets a checkpoint react at all.
static inline bool canTrigger()
{
    if (Player::s_player->hasState(0x80000000ULL) || Player::s_player->hasState(0x100000000ULL)
        || (Player::s_player->unknown_670 & 4) || Player::s_player->hasState(0x400000000ULL)
        || (Player::s_player->unknown_670 & 8) || Player::s_player->unknown_77c || Player::s_player->unknown_77d
        || Player::s_player->unknown_77e || Player::s_player->getHealth() <= 0
        || (!Player::s_player->isInVehicle() && Player::s_player->unknown_778))
        return false;
    return true;
}

// Inferred name: checkpoint 100 needs a vehicle and checkpoint 155 a player on
// foot. The message says which.
static inline bool isAllowed(Checkpoint *checkpoint, bool inside, int &message)
{
    switch (checkpoint->id) {
    case 100:
        if (!Player::s_player->isInVehicle()) {
            if (inside) {
                message = 0x301b;
                return false;
            }
        }
        break;
    case 155:
        if (Player::s_player->isInVehicle()) {
            if (inside) {
                message = 0x301c;
                return false;
            }
        }
        break;
    }
    return inside;
}

// Inferred name: the wanted level lies within the checkpoint's limits.
static inline bool isWanted(Checkpoint *checkpoint, int &message)
{
    int minimum = checkpoint->minimumWantedLevel;
    int maximum = checkpoint->maximumWantedLevel;
    int wanted = WantedLevelManager::getInstance()->level;
    const bool inRange = (maximum == -1 || maximum >= wanted) && (minimum == -1 || minimum <= wanted);
    if (!inRange)
        message = minimum > wanted ? 0x301a : maximum < wanted ? 0x3019 : -1;
    return inRange;
}

// Inferred name: the wanted level, the reputation level and the vehicle all let
// the player complete the checkpoint.
static inline bool canComplete(Checkpoint *checkpoint, const int &level, int &message)
{
    if (!isWanted(checkpoint, message))
        return false;
    if (StoryManager::getInstance()->getLevel(Player::s_player->getReputation()) < level) {
        message = 0x301d;
        return false;
    }
    return !(checkpoint->unknown_95 && Player::s_player->getVehicle()
        && !Player::s_player->getVehicle()->isCompletelyGrounded() && !Player::s_player->getVehicle()->isOnWater());
}

bool UpdateCheckpoint(Checkpoint *checkpoint, bool enter, int level, bool tracked)
{
    if (!canTrigger())
        return false;
    LevelObject *object = Player::s_player;
    if (Player::s_player->isInVehicle())
        object = Player::s_player->getVehicle();
    float distance = (object->GetPosition() - checkpoint->GetPosition()).getLength();
    bool reached;
    if (checkpoint->type->kind == TypeInfo::KIND_SHOP) {
        reinterpret_cast<Shop *>(checkpoint)->unlock();
        reached = reinterpret_cast<Shop *>(checkpoint)->triggered();
    } else {
        const bool inside = distance < checkpoint->unknown_88;
        int message = -1;
        reached = false;
        if (isAllowed(checkpoint, inside, message) && !Player::s_player->unknown_623 && !Player::s_player->unknown_668) {
            if (enter)
                reached = canComplete(checkpoint, level, message);
            else
                reached = true;
        }
        const bool shown = checkpoint->unknown_96 && tracked && !(reached && enter);
        if (shown)
            MenuMgr::getInstance()->AddTrackingSpot(checkpoint);
        else
            MenuMgr::getInstance()->ReleaseTrackingSpot(checkpoint);
        if (checkpoint->unknown_96)
            CHudManager::displayOnMinimap(checkpoint, shown, true);
        if (reached && enter) {
            if (checkpoint->unknown_94)
                Player::s_player->Stop();
            if (!isType(checkpoint, TypeInfo::KIND_SHOP) && !isType(checkpoint, TypeInfo::KIND_UNKNOWN_22))
                GameObjectManager::sGom.disable(checkpoint, false);
            ScriptManager::getInstance()->message(-1);
        } else if (message != -1) {
            ScriptManager::getInstance()->message(message);
        }
    }
    if (reached && enter) {
        ScriptManager::getInstance()->objectiveText = -1;
        Player::s_player->unknown_770 = 0;
        GPSManager::getInstance()->unsetMissionDestination(checkpoint->GetPosition());
    }
    return reached;
}

}
