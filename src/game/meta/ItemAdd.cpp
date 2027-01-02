// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Reused from gangstar-mv-decomp (src/game/meta/Item.cpp) and adapted to Rio.

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

}

namespace std {
}

namespace glf {
struct Rtti;
}

namespace glitch {
namespace core {

template <typename T>
struct vector3d {

};

class quaternion;

}

namespace video {
class IVideoDriver;
}

namespace collada {
}

class IReferenceCountedBase {
public:

private:
};

class IReferenceCounted : public IReferenceCountedBase {
public:
};

}

namespace boost {

}

namespace glitch {
namespace scene {

// Circular intrusive list; the header is its own end.

class ISceneNode : public virtual IReferenceCounted {
public:
};

}
}

class b2Body;

namespace Structs {

}

class LevelObject;
class Character;

// The two bases own the virtual tables at +0 and +4; their retail names are not known.
class LevelObjectInterface {
public:
    virtual const glf::Rtti * GetRtti() const;
};

class LevelObjectListener {
public:
    virtual void notify(int, LevelObject *);
};

// Virtual functions follow the retail table. Return types that this file does not use are void.
class LevelObject : public LevelObjectInterface, public LevelObjectListener {
public:
    virtual glitch::scene::ISceneNode * grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual void getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
    virtual void getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual void getSpawnType();
    virtual void getReputationReward() const;
    virtual void getHighlightOffset() const;
    virtual void GetMeshID() const;
    virtual void GetMatID() const;
    virtual void GetTriID() const;
    virtual void GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void GetRotation() const;
    virtual void GetRight() const;
    virtual void GetFront() const;
    virtual void SetPosition(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual b2Body * getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual void isAlive() const;
    virtual void getSpeed() const;
    virtual void getLinearVelocity() const;
    virtual void getHeight() const;
    virtual void getLockScale() const;
    virtual void getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual void getSkinMesh();
    virtual void getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual void hasLod() const;
    virtual void canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    unsigned int flags;                    // +0x08
    class GameObjectManager *manager;      // +0x0c
    unsigned char unknown_10[20];
    glitch::scene::ISceneNode *scene_node; // +0x24
    unsigned char unknown_28[12];
    class ObjectSector *sector;            // +0x34
    unsigned char unknown_38[24];
    int metatype;                          // +0x50
    unsigned char lod;                     // +0x54; name inferred
};

class Transformation : public LevelObject {
public:

private:
    int unknown_58[12];
};

namespace GS3DStuff {
}

class MiniMap {
public:
    void deregisterForMapTracking(LevelObject *object);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void pokeHealthBar(bool unknown);

    unsigned char unknown_00[200];
    MiniMap *mini_map; // +0xc8
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    void reduceWantedLevel(int amount);

};

namespace std {

// The parts of the libstdc++ list and vector that this file uses.

// Only the calls that this file needs; retail keeps push_back and size out of line.

}

class MenuMgr {

public:
    static MenuMgr *getInstance();
    void ReleaseTrackingSpot(LevelObject *object);

private:
};

namespace vox {
}

class ConsumableItem {
public:
    void addOne();
};

class WeaponInfos;

class Weapon {
public:

    unsigned char unknown_00[80];
    int metatype; // +0x50
};

class Character : public LevelObject {
public:
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void setWeapon(int weapon); // The slots from here on are named after their use.
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual struct Vehicle *getVehicle();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual Weapon *getWeapon() const;
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void addHealth(int amount, bool unknown);
};

class Player : public Character {
public:
    static Player *s_player;

    void addCash(int amount, int duration);
    void setArmor(int amount);
    void encode();
    void decode();

    unsigned char unknown_058[1460];
    int armorAbsorption;          // +0x60c
    unsigned char unknown_610[240];
    WeaponInfos *weapon_infos;    // +0x700
    unsigned char unknown_704[384];
    Vehicle *vehicle;             // +0x884
    unsigned char unknown_888[24];
    unsigned char unknown_8a4[20];
    unsigned long long state;     // +0x8b8
    unsigned char unknown_8c0[636];
    int nitro_count;              // +0xb3c
    unsigned char unknown_b40[20];
    ConsumableItem *medkit;       // +0xb54
    ConsumableItem *bloodlust;    // +0xb58
    ConsumableItem *voodoo;       // +0xb5c
    ConsumableItem *defense;      // +0xb60
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    Weapon *getWeaponInList(int weapon, WeaponInfos &infos);
};

class Item;

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    void recordDrink();
    void recordDroppedCash(int amount);
    void recordBadgesEscaped(int amount);
    void recordArmor(const Item &item);
    void recordHealthPack(const Item &item);
    void recordBloodlustPack(const Item &item);
    void recordVoodooScrollPack(const Item &item);
    void recordDefensePack(const Item &item);
    void recordNitroPack(const Item &item);
    void recordBallCollectible(const Item &item);
    void recordCarCollectible(const Item &item);
    void recordCashCollectible(const Item &item);

private:
};

struct Mission {
    unsigned char unknown_00[188];
    float collected_cash; // +0xbc
};

class StoryManager {
public:
    static StoryManager *getInstance();
    bool isInMission() const;

    int flags; // Name inferred.
    Mission *mission;
};

class Item : public Transformation {
public:

    void add(bool unknown);
    void addWeapon(int weapon, int ammo, bool select);
    int getWeaponType() const;

private:
    enum { NO_ICON = -1, NO_WEAPON = -1, NO_AMOUNT = -1 };

    // Names follow the function that each type leads to.
    enum Metatype {
        ARMOR_LIGHT = 17,
        ARMOR_HEAVY = 19,
        BLOODLUST = 53,
        CASH = 78,
        DROPPED_CASH = 79,
        BALL_COLLECTIBLE = 157,
        CAR_COLLECTIBLE = 158,
        CASH_COLLECTIBLE = 159,
        DEFENSE = 181,
        DRINK = 206,
        HEALTH_PACK = 247,
        MEDKIT = 273,
        CASH_BAG = 320,
        NITRO = 336,
        BADGE = 367,
        VOODOO_SCROLL = 522
    };

    bool skip_update;           // +0x88
    int weapon_type;            // +0x8c
    unsigned int respawn_delay; // +0x90
    unsigned int respawn_timer; // +0x94
    short amount;               // +0x98
    short armor_type;           // +0x9a
};

#define GAME_OBJECT_MANAGER_FILE "../../sources/Game/World/GameObjectManager.h"

void Item::add(bool unknown)
{
    const int weapon = getWeaponType();
    if (weapon != NO_WEAPON) {
        WeaponInfos *infos = Player::s_player->weapon_infos;
        const int type = WeaponManager::getInstance()->getWeaponInList(weapon, *infos)->metatype;
        if (type == 326) {
        } else if (type == 268) {
        } else if (type != 248) {
            unknown = false;
        }
        addWeapon(weapon, amount, unknown);
        return;
    }

    switch (metatype) {
    case CASH:
    case CASH_BAG:
        Player::s_player->addCash(amount, 3000);
        AchievementManager::getInstance()->recordDroppedCash(amount);
        if (StoryManager::getInstance()->isInMission())
            StoryManager::getInstance()->mission->collected_cash += amount;
        break;
    case ARMOR_LIGHT:
    case ARMOR_LIGHT + 1:
    case ARMOR_HEAVY:
        Player::s_player->setArmor(amount);
        Player::s_player->armorAbsorption = armor_type;
        AchievementManager::getInstance()->recordArmor(*this);
        break;
    case DRINK:
        if (Player::s_player->getHealth() < Player::s_player->getMaxHealth())
            Player::s_player->addHealth(amount, false);
        AchievementManager::getInstance()->recordDrink();
        break;
    case MEDKIT:
        Player::s_player->medkit->addOne();
        CHudManager::getInstance()->pokeHealthBar(false);
        AchievementManager::getInstance()->recordHealthPack(*this);
        break;
    case HEALTH_PACK:
        if (Player::s_player->getHealth() < Player::s_player->getMaxHealth())
            Player::s_player->addHealth(amount, false);
        AchievementManager::getInstance()->recordHealthPack(*this);
        break;
    case BLOODLUST:
        Player::s_player->bloodlust->addOne();
        AchievementManager::getInstance()->recordBloodlustPack(*this);
        break;
    case VOODOO_SCROLL:
        Player::s_player->voodoo->addOne();
        AchievementManager::getInstance()->recordVoodooScrollPack(*this);
        break;
    case DEFENSE:
        Player::s_player->defense->addOne();
        AchievementManager::getInstance()->recordDefensePack(*this);
        break;
    case NITRO: {
        Player *player = Player::s_player;
        player->decode();
        ++player->nitro_count;
        player->encode();
        AchievementManager::getInstance()->recordNitroPack(*this);
        break;
    }
    case BALL_COLLECTIBLE:
        AchievementManager::getInstance()->recordBallCollectible(*this);
        break;
    case CAR_COLLECTIBLE:
        AchievementManager::getInstance()->recordCarCollectible(*this);
        break;
    case CASH_COLLECTIBLE:
        Player::s_player->addCash(amount, 3000);
        AchievementManager::getInstance()->recordCashCollectible(*this);
        break;
    case BADGE:
        WantedLevelManager::getInstance()->reduceWantedLevel(amount);
        AchievementManager::getInstance()->recordBadgesEscaped(amount);
        if (MiniMap *mini_map = CHudManager::getInstance()->mini_map)
            mini_map->deregisterForMapTracking(this);
        MenuMgr::getInstance()->ReleaseTrackingSpot(this);
        break;
    }
}

// Counts the reference in place; retail does not call intrusive_ptr_add_ref here.

// Moves the glow out of sight.
