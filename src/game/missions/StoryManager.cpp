// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Partly adapted from gangstar-mv-decomp src/game/missions/StoryManager.cpp; the
// layout and most bodies follow the Rio bytes.
#include "StoryManager.h"

namespace std {
// Retail keeps this destructor out of line.
template <> StoryManager::StringListByLevel::~vector();
}

StoryManager::StoryManager()
    : unknown_00(1), failureStringID(-1), failurable(true), maxWavesSucceeded(0), bestWavesSurvived(0),
      lastKillTime(0), killStreak(0), detected(false), savedInvulnerable(false), savedArrestable(true),
      missionSkipping(false)
{
    mission = new (STORY_MANAGER_SOURCE, 70, 1) Mission();
    race = new (STORY_MANAGER_SOURCE, 71, 1) Race();
}

StoryManager::~StoryManager()
{
    delete mission;
    delete race;
}

StoryManager *StoryManager::getInstance()
{
    return s_instance;
}

void StoryManager::setup()
{
    if (!s_instance)
        s_instance = new (STORY_MANAGER_SOURCE, 89, 1) StoryManager();
}

void StoryManager::tearDown()
{
    delete s_instance;
    s_instance = 0;
}

void StoryManager::gameSave()
{
    SaveGame game;
    game.SampleAndSave(SaveGame::GetDefaultFilename());
}

// Returns whether a stored game was applied; a new game starts otherwise.
bool StoryManager::gameLoad(bool reset)
{
    Application::GetInstance()->cleanAllReleasedGamePadBtns();
    SaveGame game;
    if (reset || !game.LoadAndApply(SaveGame::GetDefaultFilename()) ||
        !game.LoadAndApplyScripts(SaveGame::GetDefaultScriptsFilename())) {
        getInstance()->gameReset(false, -1);
        ScriptManager::getInstance()->unlockAlwaysUnlockedScripts();
        return false;
    }
    ScriptManager::getInstance()->unlockAlwaysUnlockedScripts();
    s_SaveLoadDoneIAP = true;
    return true;
}

bool StoryManager::isInMission() const
{
    return mission && mission->getState() != 0;
}

void StoryManager::missionStart(int id, int duration, bool unknown)
{
    if (mission) {
        mission->start(id, duration, unknown);
        setDetected(false);
        RandomEncounterManager::getInstance()->Stop(true);
        setFailureStringID(-1);
    }
}

void StoryManager::missionStop(bool unknown)
{
    if (mission) {
        mission->end(unknown);
        clearProtectList();
        Player::s_player->unknown_621 = true;
        Player::s_player->unknown_622 = true;
        RandomEncounterManager::getInstance()->Start();
    }
}

void StoryManager::missionFail()
{
    if (mission)
        mission->fail();
}

void StoryManager::missionAbort()
{
    ScriptManager::getInstance()->rewindRunningScripts(-1);
    GPSManager *manager = GPSManager::getInstance();
    manager->gps->clean();
    manager->unknown_48 = manager->unknown_44;
    Player *current = Player::s_player;
    Player::switchPlayer(Player::s_defaultPlayer);
    if (current != Player::s_player)
        GameObjectManager::sGom.disable(current, false);
    RandomEncounterManager::getInstance()->Start();
}

void StoryManager::missionSkip()
{
    const int unknown = getInstance()->mission->unknown_14;
    getInstance()->mission->SendTrackingInfoOfSkippedMission();
    Script *script = ScriptManager::getInstance()->missionScript;
    script->setState(Script::STATE_2, Player::CONTEXT_NONE);
    ScriptManager::getInstance()->rewindRunningScripts(124);
    getInstance()->mission->resume(unknown);
    script->skipInGame(-1);
    restoreInvulnerable();
    restoreArrestable();
    endMissionSkipping();
    CHudManager::getInstance()->show();
    CHudManager::getInstance()->activateScreen();
}

void StoryManager::startMissionSkipping()
{
    missionSkipping = true;
}

void StoryManager::endMissionSkipping()
{
    missionSkipping = false;
}

bool StoryManager::isMissionSkipping()
{
    return missionSkipping;
}

void StoryManager::setInvulnerable()
{
    savedInvulnerable = Player::s_player->isInvulnerable;
    Player::s_player->isInvulnerable = true;
}

void StoryManager::restoreInvulnerable()
{
    Player::s_player->isInvulnerable = savedInvulnerable;
}

// Retail saves one flag of the player and clears another.
void StoryManager::setArrestable()
{
    savedArrestable = Player::s_player->unknown_8fa;
    Player::s_player->isArrestable = false;
}

void StoryManager::restoreArrestable()
{
    Player::s_player->isArrestable = savedArrestable;
}

void StoryManager::missionObjective(int id, bool silent)
{
    if (mission)
        mission->objective(id, silent);
}

void StoryManager::missionSkipFadeOut()
{
    if (mission)
        mission->skipFadeOut();
}

void StoryManager::missionResumeFadeOut()
{
    if (mission)
        mission->resumeFadeOut();
}

void StoryManager::clearFailConditions()
{
    if (mission)
        mission->clearConditions();
    clearProtectList();
}

void StoryManager::addEscapeTarget(LevelObject *object, int failureString)
{
    escapeTargets.push_back(Target(object, failureString));
}

void StoryManager::removeEscapeTarget(const LevelObject *object)
{
    for (TargetList::iterator target = escapeTargets.begin(); target != escapeTargets.end(); ++target) {
        if (target->first == object) {
            escapeTargets.erase(target);
            return;
        }
    }
}

const StoryManager::TargetList &StoryManager::getEscapeList() const
{
    return escapeTargets;
}

void StoryManager::clearEscapeList()
{
    escapeTargets.clear();
}

void StoryManager::addHitTarget(ObjectList &targets, LevelObject *object)
{
    targets.push_back(object);
}

void StoryManager::removeHitTarget(ObjectList &targets, LevelObject *object)
{
    for (ObjectList::iterator target = targets.begin(); target != targets.end(); ++target) {
        if (*target == object) {
            targets.erase(target);
            return;
        }
    }
}

int StoryManager::getNumHitTargets(ObjectList &targets) const
{
    return targets.size();
}

void StoryManager::addProtectTarget(LevelObject *object, int failureString)
{
    protectTargets.push_back(Target(object, failureString));
}

void StoryManager::removeProtectTarget(LevelObject *object)
{
    for (TargetList::iterator target = protectTargets.begin(); target != protectTargets.end(); ++target) {
        if (target->first == object) {
            protectTargets.erase(target);
            return;
        }
    }
}

bool StoryManager::isProtected(LevelObject *object)
{
    for (TargetList::iterator target = protectTargets.begin(); target != protectTargets.end(); ++target) {
        if (target->first == object)
            return true;
    }
    return false;
}

bool StoryManager::protectFailed()
{
    for (TargetList::iterator target = protectTargets.begin(); target != protectTargets.end(); ++target) {
        if (!target->first->unknown_9c()) {
            setFailureStringID(target->second);
            return true;
        }
    }
    return false;
}

void StoryManager::clearProtectList()
{
    protectTargets.clear();
}

void StoryManager::draw()
{
    if (mission)
        mission->draw();
}

void StoryManager::setDetected(bool value)
{
    detected = value;
}

bool StoryManager::isDetected() const
{
    return detected;
}

void StoryManager::setFailureStringID(int value)
{
    failureStringID = value;
}

int StoryManager::getFailureStringID() const
{
    return failureStringID;
}

void StoryManager::setFailurable(bool value)
{
    failurable = value;
}

bool StoryManager::isFailurable()
{
    return failurable;
}

void StoryManager::setXtraMissionCurrent(Structs::Mission *value)
{
    xtraMissionCurrent = value;
}

Structs::Mission *StoryManager::getXtraMissionCurrent()
{
    return xtraMissionCurrent;
}

void StoryManager::setMaxWavesSucceeded(int value)
{
    maxWavesSucceeded = value;
}

int StoryManager::getMaxWavesSucceeded() const
{
    return maxWavesSucceeded;
}

void StoryManager::setBestWavesSurvived(int value)
{
    bestWavesSurvived = value;
}

int StoryManager::getBestWavesSurvived() const
{
    return bestWavesSurvived;
}

int StoryManager::getLevel(int reputation) const
{
    for (int level = reputationLevels.size() - 1; level >= 0; --level) {
        if (reputation >= reputationLevels[level])
            return level;
    }
    return reputationLevels.size();
}

int StoryManager::getMaximumLevel() const
{
    return reputationLevels.size();
}

StoryManager::IntList StoryManager::getFollowers(int level) const
{
    return followers[level];
}

void StoryManager::LockAllShopItem()
{
    Application::GetInstance()->getShopItemManager()->LockAllShopItems();
}

void StoryManager::UnequipAllShopItem()
{
    Application::GetInstance()->getShopItemManager()->UnequipAllShopItems();
}

void StoryManager::ThrowOutAllShopItem()
{
    Application::GetInstance()->getShopItemManager()->ThrowOutAllShopItems();
}

void StoryManager::UnlockAllSafeHousesWithLevel(int level) const
{
    if (level < 0)
        return;
    if (level < safeHouses.size()) {
        for (StringList::const_iterator name = safeHouses[level].begin(); name != safeHouses[level].end(); ++name)
            UnlockSafeHouse(name->c_str());
    }
}

void StoryManager::LockAllSafeHousesWithLevel(int level) const
{
    if (level < 0)
        return;
    if (level < safeHouses.size()) {
        for (StringList::const_iterator name = safeHouses[level].begin(); name != safeHouses[level].end(); ++name)
            LockSafeHouse(name->c_str());
    }
}

int StoryManager::GetLevelThatUnlockWeaponItem(int name) const
{
    for (int level = 0; level < weaponItems.size(); ++level) {
        const IntList &items = weaponItems[level];
        for (IntList::const_iterator item = items.begin(); item != items.end(); ++item) {
            if (*item == name)
                return level;
        }
    }
    return -1;
}

int StoryManager::GetLevelThatUnlockCustomItem(int name) const
{
    for (int level = 0; level < customItems.size(); ++level) {
        const IntList &items = customItems[level];
        for (IntList::const_iterator item = items.begin(); item != items.end(); ++item) {
            if (*item == name)
                return level;
        }
    }
    return -1;
}

int StoryManager::GetLevelThatUnlockCarRentalItem(int name) const
{
    for (int level = 0; level < carRentalItems.size(); ++level) {
        const IntList &items = carRentalItems[level];
        for (IntList::const_iterator item = items.begin(); item != items.end(); ++item) {
            if (*item == name)
                return level;
        }
    }
    return -1;
}

void StoryManager::UnlockSafeHouse(const char *name) const
{
    LevelObject *house = GameObjectManager::sGom.GetGameObjectByName(name, false);
    if (house && !house->isEnabled()) {
        MenuMgr::getInstance()->AddTrackingSpot(house);
        MiniMap *miniMap = CHudManager::getInstance()->miniMap;
        if (miniMap)
            miniMap->registerForMapTracking(house, false);
        GameObjectManager::sGom.enable(house);
    }
}

void StoryManager::LockSafeHouse(const char *name) const
{
    LevelObject *house = GameObjectManager::sGom.GetGameObjectByName(name, false);
    if (house && house->isEnabled()) {
        MiniMap *miniMap = CHudManager::getInstance()->miniMap;
        if (miniMap)
            miniMap->deregisterForMapTracking(house);
        MenuMgr::getInstance()->removeTrackingSpot(house);
        GameObjectManager::sGom.disable(house, true);
    }
}

// Kills within five seconds of each other form a streak, which adds to the
// player's reputation.
void StoryManager::recordKill()
{
    const unsigned int time = Application::GetInstance()->getDevice()->timer->getTime();
    if (time - lastKillTime < 5000) {
        ++killStreak;
        if (killStreak > 1) {
            Player *player = Player::s_player;
            player->setReputation(player->getReputation() + 7);
            char text[256];
            sprintf(text, Application::GetInstance()->getStringManager()->getString(0x321c), killStreak, killStreak * 7);
            if (MenuMgr::getInstance()->inGameText)
                MenuMgr::getInstance()->inGameText->setReputationGainTextLong(text);
            AchievementManager::getInstance()->recordKillStreak(killStreak);
        }
    } else {
        killStreak = 1;
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->setReputationGainTextLong("");
    }
    lastKillTime = time;
}

// Drops the targets that are gone, wrecked, dead or knocked out.
void StoryManager::updateHitList(ObjectList &targets, bool keepKnockedOut, bool updateHud)
{
    ObjectList::iterator position = targets.begin();
    while (position.base() != targets.end().base()) {
        LevelObject *target = *position;
        bool remove = false;
        if (!target->isEnabled()) {
            remove = true;
        } else if (target->kind->isVehicle) {
            if (static_cast<Vehicle *>(target)->isWrecked())
                remove = true;
        } else if (target->isDead() && keepKnockedOut) {
            remove = true;
        } else if (target->kind->kinds & LevelObject::KIND_CHARACTER) {
            if (!keepKnockedOut && static_cast<Character *>(target)->isKnockedOut()) {
                static_cast<Character *>(target)->setHealth(target->getMaxHealth());
                remove = true;
            } else if (target->getVehicle()) {
                target->getVehicle()->showHighlight(target->highlight);
                target->hideHighlight();
            }
        } else if ((target->kind->kinds & LevelObject::KIND_8) && target->isDead()) {
            remove = true;
        }

        if (remove) {
            targets.erase(position);
            if (updateHud) {
                if ((target->kind->kinds & LevelObject::KIND_CHARACTER) && target->getVehicle())
                    target->getVehicle()->showHighlight(-1);
                target->showHighlight(-1);
                CHudManager::getInstance()->displayOnMinimap(target, false, true);
                MenuMgr::getInstance()->removeTrackingSpot(target);
            }
        } else {
            ++position;
        }
    }
}

void StoryManager::UnlockAllShopItemWithLevel(int level, bool unknown)
{
    if (level >= 0 && level < customItems.size()) {
        for (IntList::iterator name = customItems[level].begin(); name != customItems[level].end(); ++name)
            Application::GetInstance()->getShopItemManager()->UnlockByName(*name, unknown, 0);
    }
    if (level >= 0 && level < weaponItems.size()) {
        for (IntList::iterator name = weaponItems[level].begin(); name != weaponItems[level].end(); ++name)
            Application::GetInstance()->getShopItemManager()->UnlockByName(*name, unknown, 0);
    }
    if (level >= 0 && level < carRentalItems.size()) {
        for (IntList::iterator name = carRentalItems[level].begin(); name != carRentalItems[level].end(); ++name)
            Application::GetInstance()->getShopItemManager()->UnlockByName(*name, unknown, 0);
    }
}

void StoryManager::LockAllShopItemWithLevel(int level)
{
    if (level >= 0 && level < customItems.size()) {
        for (IntList::iterator name = customItems[level].begin(); name != customItems[level].end(); ++name)
            Application::GetInstance()->getShopItemManager()->Lock(*name, 0);
    }
    if (level >= 0 && level < weaponItems.size()) {
        for (IntList::iterator name = weaponItems[level].begin(); name != weaponItems[level].end(); ++name)
            Application::GetInstance()->getShopItemManager()->Lock(*name, 0);
    }
    if (level >= 0 && level < carRentalItems.size()) {
        for (IntList::iterator name = carRentalItems[level].begin(); name != carRentalItems[level].end(); ++name)
            Application::GetInstance()->getShopItemManager()->Lock(*name, 0);
    }
}

// Reports every item that a new level unlocks.
void StoryManager::TrackItemUnlockForLevel(int level)
{
    if (level >= 0 && level < customItems.size()) {
        for (IntList::iterator name = customItems[level].begin(); name != customItems[level].end(); ++name) {
            ShopItemManager *manager = Application::GetInstance()->getShopItemManager();
            glot::TrackingManager::GetInstance()->trackItemUnlock(
                level + 1, manager->getShopItemByName(*name)->trackingId, 9013);
        }
    }
    if (level >= 0 && level < weaponItems.size()) {
        for (IntList::iterator name = weaponItems[level].begin(); name != weaponItems[level].end(); ++name) {
            ShopItemManager *manager = Application::GetInstance()->getShopItemManager();
            manager->getShopItemByName(*name);
            glot::TrackingManager::GetInstance()->trackItemUnlock(
                level + 1, manager->getShopItemByName(*name)->trackingId, 9010);
        }
    }
    if (level >= 0 && level < carRentalItems.size()) {
        for (IntList::iterator name = carRentalItems[level].begin(); name != carRentalItems[level].end(); ++name) {
            ShopItemManager *manager = Application::GetInstance()->getShopItemManager();
            glot::TrackingManager::GetInstance()->trackItemUnlock(
                level + 1, manager->getShopItemByName(*name)->trackingId, 9014);
        }
    }
}

int StoryManager::s_bribeTimer = -9999;
