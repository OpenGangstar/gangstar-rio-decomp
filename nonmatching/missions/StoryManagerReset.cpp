// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// The parts of StoryManager that start a new game. MenuMgr::getInstance is in line
// here and a call in StoryManager.cpp.
#include "../../src/game/missions/StoryManager.h"

inline MenuMgr *MenuMgr::getInstance()
{
    static MenuMgr mgr;
    return &mgr;
}

class WantedLevelManager {
public:
    WantedLevelManager();
    void forceWantedLevel(int level);

    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }

    static bool s_bTutoWantedLevel;

private:
    static WantedLevelManager *sWlm;

    char unknown_00[0x80];
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void lockAllWeapons(WeaponInfos &weapons);
};

class GSFailure {
public:
    static bool s_bCutsceneDie;
    static bool s_bCutsceneBusted;
    static bool s_bCutsceneMissionFailed;
};

class CControlManager {
public:
    static bool s_cameraTutorial;
    static bool s_sniperTutorial;
};

class Moto {
public:
    static bool s_motoTutorial;
};

namespace glitch {
namespace scene {
class ICameraSceneNode;
}
}

class CameraManager {
public:
    static CameraManager *getInstance();
    void enterMode(int mode, LevelObject *target, float time, int unknown);
    void setCinematicCameraNode(glitch::scene::ICameraSceneNode *node);
};

class Item {
public:
    typedef std::vector<Item *, GameAllocator<Item *> > ItemList;

    void unlock();

    static ItemList s_carCollectibles;
    static ItemList s_cashCollectibles;
    static ItemList s_ballCollectibles;

    char unknown_00[0x9c];
    bool collected; // +0x9c
};

class GameObject : public LevelObject {
public:
    typedef std::vector<GameObject *, GameAllocator<GameObject *> > GameObjectList;

    static GameObjectList s_parrotCollectibles;

    char unknown_054[0xfc - 0x54];
    bool collected; // +0xfc
};

inline void resetItems(Item::ItemList &items)
{
    for (int i = 0; i < items.size(); ++i) {
        Item *item = items[i];
        item->unlock();
        item->collected = false;
    }
}

// StoryManager::gameReset at 0x460f40: only the register allocation differs. Retail keeps
// chapter on the stack and the address of the MenuMgr destructor in sl; GCC does the opposite.
// The allocator dump (-fdump-rtl-ira) gives chapter a spill cost of 1280 (priority 67) and the two offsets that
// only the construction of the MenuMgr uses 660 each (priorities 41 and 47), so GCC spills the offsets. Five
// other forms of the first loop and of the call before it give the same code.
// Starts a new game.
void StoryManager::gameReset(bool keepProgress, int chapter)
{
    getInstance()->mission->idle();
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
        if (object->kind->type == 11) {
            CHudManager::displayOnMinimap(object, false, true);
            MenuMgr::getInstance()->removeTrackingSpot(object);
            object->node->setVisible(false);
        }
    }

    Player *player = Player::s_player;
    player->setHealth(player->getMaxHealth());
    player->setCash(0);
    player->setArmor(0);
    player->unknown_60c = 0;
    player->setLevel(0, true);
    player->setReputation(0);
    player->resetRentedVehicle();
    WantedLevelManager::getInstance()->forceWantedLevel(0);
    WantedLevelManager::s_bTutoWantedLevel = false;
    WeaponManager::getInstance()->lockAllWeapons(*Player::s_player->weapons);
    GSFailure::s_bCutsceneDie = false;
    GSFailure::s_bCutsceneBusted = false;
    GSFailure::s_bCutsceneMissionFailed = false;
    AchievementManager::getInstance()->resetNumMissionStat();
    mission->setUnknown_2c(0);
    mission->setUnknown_34(0);
    race->setUnknown_28(0);
    ScriptManager::s_bTutoCallContact = false;
    CControlManager::s_cameraTutorial = false;
    CControlManager::s_sniperTutorial = false;
    Moto::s_motoTutorial = false;
    memset(ScriptManager::getInstance()->unknown_5ac, 0, sizeof(ScriptManager::getInstance()->unknown_5ac));
    ScriptManager::getInstance()->resetStoryScripts(keepProgress, chapter);
    CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
    CameraManager::getInstance()->setCinematicCameraNode(0);
    s_bribeTimer = -9999;
    memset(mission->getMissionMasks(), 0, 8 * sizeof(int));

    SaveGame game;
    game.MiniSaveErase();
    CHudManager::getInstance()->hideMinisave();
    AchievementManager::getInstance()->reset();
    getInstance()->LockAllSafeHouses();
    if (Player::s_player->startLevel < 0)
        UnlockSpecialLevelFeatures();
    resetItems(Item::s_carCollectibles);
    resetItems(Item::s_cashCollectibles);
    for (int i = 0; i < GameObject::s_parrotCollectibles.size(); ++i) {
        GameObject *parrot = GameObject::s_parrotCollectibles[i];
        parrot->unknown_10();
        parrot->collected = false;
    }
    resetItems(Item::s_ballCollectibles);
}
