// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Commands whose code does not match retail yet. Each comment gives what still
// differs; the matching commands are in src/game/scripting/ScriptCommands.cpp.

#include "../../src/game/scripting/ScriptCommands.h"

namespace ScriptCommands {

// Differs: compiles to 1480 bytes, retail has 1460.
bool UpdateCheckpoint(Checkpoint *checkpoint, bool enter, int level, bool tracked)
{
    if (Player::s_player->hasState(0x80000000ULL) || Player::s_player->hasState(0x100000000ULL)
        || (Player::s_player->unknown_670 & 4) || Player::s_player->hasState(0x400000000ULL)
        || (Player::s_player->unknown_670 & 8) || Player::s_player->unknown_77c || Player::s_player->unknown_77d
        || Player::s_player->unknown_77e || Player::s_player->getHealth() <= 0)
        return false;
    if (!Player::s_player->isInVehicle() && Player::s_player->unknown_778)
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
        int message = -1;
        bool inside = distance < checkpoint->unknown_88;
        reached = false;
        if (checkpoint->id == 100 && !Player::s_player->isInVehicle()) {
            if (inside)
                message = 0x301b;
        } else if (checkpoint->id == 155 && Player::s_player->isInVehicle()) {
            if (inside)
                message = 0x301c;
        } else if (inside && !Player::s_player->unknown_623 && !Player::s_player->unknown_668) {
            if (enter) {
                int minimum = checkpoint->minimumWantedLevel;
                int maximum = checkpoint->maximumWantedLevel;
                int wanted = WantedLevelManager::getInstance()->level;
                if ((maximum == -1 || maximum >= wanted) && (minimum == -1 || minimum <= wanted)) {
                    if (StoryManager::getInstance()->getLevel(Player::s_player->getReputation()) < level)
                        message = 0x301d;
                    else if (!checkpoint->unknown_95 || !Player::s_player->getVehicle()
                        || Player::s_player->getVehicle()->isCompletelyGrounded()
                        || Player::s_player->getVehicle()->isOnWater())
                        reached = true;
                } else if (minimum > wanted) {
                    message = 0x301a;
                } else if (maximum < wanted) {
                    message = 0x3019;
                }
            } else {
                reached = true;
            }
        }
        bool shown;
        if (checkpoint->unknown_96 && tracked && !(reached && enter)) {
            MenuMgr::getInstance()->AddTrackingSpot(checkpoint);
            shown = true;
        } else {
            MenuMgr::getInstance()->ReleaseTrackingSpot(checkpoint);
            shown = false;
        }
        if (checkpoint->unknown_96)
            CHudManager::displayOnMinimap(checkpoint, shown, true);
        if (reached && enter) {
            if (checkpoint->unknown_94)
                Player::s_player->Stop();
            if (checkpoint->type->kind != TypeInfo::KIND_SHOP && checkpoint->type->kind != TypeInfo::KIND_UNKNOWN_22)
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

// Differs: 1,684 bytes, retail has 1,676; multiplications by 5, 10 and 25 compile to mul where retail shifts, and the script loops are laid out differently.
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
        int level = WantedLevelManager::getInstance()->level;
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
    if (previousScore > score) {
        int threshold = 1000 / (unknown_08 + 1);
        int step = threshold;
        for (unsigned int i = 0; i < unknown_08; i++) {
            if (threshold >= score) {
                if (threshold < previousScore) {
                    Script *next = ScriptManager::getInstance()->getScript(unknown_0c[i], Script::TYPE_MISSION);
                    next->run();
                    next->update(0);
                    return false;
                }
            }
            threshold += step;
        }
    }
    return false;
}

// Differs: 3 of 30 words differ, first at +0x34.
void ActorSetAnim2::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (!actor->isDead()) {
        actor->setAnimation(firstAnimation, 1.0f, 125, Character::onAnimationEnd, false);
        actor->setNextAnimation(animation, 1.0f, 125, Character::onAnimationEnd);
    }
}

// Differs: 9 of 104 words differ, first at +0x58.
bool CineEnd::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CineEnd(%i): s_fadeTime: %i, s_fadeIntensity: %i\n", unknown_08,
            ScriptManager::s_fadeTime, ScriptManager::s_fadeIntensity);
    bool done = false;
    if (unknown_08 > 0) {
        if (ScriptManager::s_fadeIntensity == -999) {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut fadeintensity init\n");
            ScriptManager::s_fadeIntensity = 0;
            ScriptManager::s_fadeTime = unknown_08;
        } else if (ScriptManager::s_fadeTime > 0) {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut update\n");
            ScriptManager::s_fadeTime -= elapsed;
            ScriptManager::s_fadeIntensity = 255 - 255 * ScriptManager::s_fadeTime / unknown_08;
        } else {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut fadetime done\n");
            done = true;
        }
    } else {
        done = true;
    }
    if (!done)
        return false;
    ScriptManager::s_fadeIntensity = 255;
    ScriptManager::s_fadeTime = -999;
    StoryManager::getInstance()->missionSkipFadeOut();
    ScriptManager::getInstance()->skipCinematic();
    return true;
}

// Differs: 19 of 88 words differ, first at +0x14.
void ObjectEnable::revert()
{
    LevelObject *object = script->findObject(unknown_10);
    if (object && object->type->kind == TypeInfo::KIND_DOOR) {
        static_cast<Door *>(object)->unknown_e4 = false;
        return;
    }
    GameObjectManager::sGom.RequestOwnership(object, 0);
    if (object->type->vehicle && !object->isDead() && Player::s_player->getVehicle() == object
        && Player::s_player->isInVehicle()) {
        if (Player::s_player->seat == 0) {
            object->flags |= LevelObject::FLAG_RELEASED;
        } else {
            Player::s_player->moveOutOfVehicle();
            GameObjectManager::sGom.disable(object, false);
        }
        return;
    }
    GameObjectManager::sGom.disable(object, false);
    if (object->isCharacter())
        static_cast<Character *>(object)->unknown_774 = false;
}

// Differs: 2 of 37 words differ, first at +0x58.
void ObjectMoveTo::skip()
{
    LevelObject *object = script->findObject(objectName);
    if (object && object->isCharacter()) {
        static_cast<Character *>(object)->resetAnimationToMonitor();
        if (static_cast<Character *>(object)->unknown_97c) {
            static_cast<Character *>(object)->setAnimation(79, 1.0f, 125, Character::onAnimationEnd, false);
            static_cast<Character *>(object)->resetTurning(true);
        }
    }
}

// Differs: compiles to 644 bytes, retail has 620.
void SystemOpenShop::setup()
{
    LevelObject *object = script->findObject(unknown_08);
    const char *name = object->name.c_str();
    if (strstr(name, "CheckpointShopClothes_"))
        StateMachine::getInstance()->pushState<GSCustomShopMenu>()->setShop(true, object->name.c_str());
    else if (strstr(name, "Marker_SAFEHOUSE_WARDROBE"))
        StateMachine::getInstance()->pushState<GSCustomShopMenu>()->setShop(false, object->name.c_str());
    else if (strstr(name, "Marker_SAFEHOUSE_GUNRACK"))
        StateMachine::getInstance()->pushState<GSWeaponShopMenu>()->setShop(false, object->name.c_str());
    else if (strstr(name, "CheckpointShopWeapon_"))
        StateMachine::getInstance()->pushState<GSWeaponShopMenu>()->setShop(true, object->name.c_str());
    else if (strstr(name, "CheckpointShopCarRental_"))
        StateMachine::getInstance()->pushState<GSCarRentalMenu>()->setShop(true, object->name.c_str());
}

}
