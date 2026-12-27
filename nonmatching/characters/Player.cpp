// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING: triggerEnterVehicle: register pair allocation of the 64-bit flags differs in 11 of 74 words
// NONMATCHING: resetBloodlustTimer: 388 of 396 bytes; retail duplicates the isSuspended test after the singleton is created
// NONMATCHING: getThreatFactor: two tail blocks in the other order, 12 of 135 words
// NONMATCHING: canDetect: 940 of 944 bytes; retail moves the test of a human followTarget to the end
// The other functions here match and live in src/game; they are kept so the file compiles.
// Several functions are adapted from gangstar-mv-decomp src/game/characters/Player.cpp;
// offsets and logic follow Rio.
#include "../../src/game/characters/Player.h"

extern "C" long lrand48();
extern "C" int sprintf(char *buffer, const char *format, ...);

template <class T>
class GameAllocator {
};

namespace std {
template <class T, class Traits, class Allocator>
class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }
    unsigned int size() const { return reinterpret_cast<const _Rep *>(data)[-1].length; }
    const T *c_str() const { return data; }
    int compare(const T *text) const;
    void clear() { _M_mutate(0, size(), 0); }

private:
    struct _Rep {
        void _M_dispose(const Allocator &allocator);

        unsigned int length;
        unsigned int capacity;
        int references;
    };

    void _M_mutate(unsigned int position, unsigned int length, unsigned int newLength);

    T *data;
};
}

namespace glitch {
namespace video {
class SColor {
public:
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b) : R(r), G(g), B(b), A(a) {}

    unsigned char R, G, B, A;
} __attribute__((aligned(4)));
}
}

struct ObjectListHead {
    unsigned char unknown_00[8];
    LevelObject *first;
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace vox {
class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};

enum EmitterExternState {
    EMITTER_STATE_FIRST
};

// Name inferred; retail's code for an empty EmitterHandle requires a polymorphic base.
class HandleBase {
public:
    HandleBase() : unknown_08(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~HandleBase() {}

private:
    long long unknown_08;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public HandleBase {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
};
}

class b2CircleShape {
public:
    void SetZMax(float height);
};

class FactionsManager {
public:
    static FactionsManager *getInstance();
    bool isFriendly(int faction, int other);
    int getReputationLevel(int faction, int other);
};

class WantedLevelManager {
public:
    WantedLevelManager();
    static WantedLevelManager *getInstance();
    // Body of getInstance, which the retail build expanded in some callers only.
    static WantedLevelManager *expandedInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }
    bool isAffected(const LevelObject &object) const;
    void incrementMayhemPoints(int offence);
    void forceWantedLevel(int level);

    static WantedLevelManager *sWlm;

private:
    unsigned char unknown_00[128];
};

class StringManager {
public:
    const char *getString(int id) const;
};

class RentedItem {
public:
    virtual ~RentedItem();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void giveTo(class Player *player); // name inferred
};

class ShopItemManager {
public:
    RentedItem *GetRentedCar();
    RentedItem *GetRentedBoat();
    RentedItem *GetRentedAir();
};

class JumpParentMarker {
public:
    static bool s_isInSlowMotion;
    static int s_running;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();
    void StartAmbientSound();
    void StopAmbientSounds();
};

class Explosion {
public:
    static float s_cameraShakeTimer;
};

class Location {
public:
    int unknown_00;
};

class UnderlayLayout {
public:
    void enterBloodlust(int percent, bool unknown);
    void exitBloodlust(bool unknown);
};

class Weapon {
public:
    int getWeaponType() const;
    bool isGrenade() const;
    bool isMelee() const;
    Character *getTargetPointedByWeapon(Character *owner);
    void stopShootSound(Vector3 position, Character *owner);
    void initializeGlobalConeVars();
    void reloadProjectile(WeaponInfos *infos);
    int getRange() const;
    void playShootSound(Character *owner);
    void checkSound(Character *owner);
    bool hasAmmo(WeaponInfos *infos) const;
    void reload(WeaponInfos *infos);
    unsigned int getProjectileFuseTime() const;
    int getAmmoType() const;
    static int getProjectileMetatypeFromAmmoType(int ammoType);
    void startGrenadeTimer();
    void playVxnSound();
    void stopVxnSound();
    void changeVxnState(const GameString &state);
    const char *getClassName() const;
    const char *getTypeName() const;
    void shoot(Character *owner);

    unsigned char unknown_00[80];
    int metatype; // name inferred
    unsigned char unknown_54[40];
    int animationSet; // name inferred
    unsigned char unknown_80[28];
    int clip; // name inferred
    unsigned char unknown_a0[64];
    int damageType;  // name inferred
    int damage;      // name inferred
    int bonusDamage; // name inferred
    unsigned char unknown_ec[20];
    void *projectile; // name inferred
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    int nextWeaponIndex(Character &owner, WeaponInfos &infos, int direction, int from);
    void addWeapon(WeaponInfos &infos, int type, bool unknown);
    int nextWeapon(Character &owner, WeaponInfos &infos, int direction);
    Weapon *removeWeapon(int type, WeaponInfos &infos);
    bool hasWeapon(int type, WeaponInfos &infos) const;
    bool hasUnlockedGun(WeaponInfos &infos);
    int getBestUsableSafeWeapon(Character *owner);
    int getBestUnlockedWeapon(WeaponInfos &infos);
    int getBestUnlockedMeleeWeapon(WeaponInfos &infos);
    bool showWeaponSelector(WeaponInfos &infos);
    bool isWeaponUsable(Character &owner, Weapon *weapon);
    bool hasUsableWeapon(Character *owner);
    void clearAltVehicleWeapon(WeaponInfos &infos);
    Weapon *getWeaponInList(int type, WeaponInfos &infos);
    int getAmmo(int ammoType, WeaponInfos &infos);
    void subAmmo(int ammoType, int amount, WeaponInfos &infos);
    void swapWeapon(Character &owner, int type, WeaponInfos &infos);
    Weapon *getWeaponOfClass(Character *owner, int type) const;
};

class Radio {
public:
    void setStation(int station);
    void setOn(bool on)
    {
        if (on)
            flags |= 1;
        else
            flags &= ~1;
    }

    unsigned char unknown_00[192];
    int flags; // name inferred
};

class SoundManager {
public:
    // Marks the listener object while its sound starts. Name and purpose inferred.
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance();
    // Body of getInstance, which the retail build expanded in some callers only.
    static SoundManager *expandedInstance()
    {
        if (!s_soundManager) {
            vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }
    static bool isSuspended();
    vox::EmitterHandle playEx(const char *name, const Vector3 *position, bool unknown1, float unknown2, float unknown3,
                              bool unknown4, float unknown5,
                              void (*callback)(vox::EmitterHandle &, void *, vox::EmitterExternState));
    vox::EmitterHandle playInterfaceSound(const char *name, bool loop, float fade); // unnamed in retail; name inferred
    void stopRadio();
    static SoundManager *s_soundManager;
    void changeRadioStation(int station, bool unknown);

    unsigned char unknown_000[316];
    bool unknown_13c;
    unsigned char unknown_13d[27];
};

class Gauge {
public:
    void setBarWidthScale(float scale);
};

class HudScreen {
public:
    bool isInsideScreenInnerZone(LevelObject *object) const;
    bool isInsideScreenOuterZone(LevelObject *object) const;
};

struct HudOwnerWidget {
    unsigned char unknown_00[132];
    LevelObject *owner;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void hideSprint(bool hidden);
    float getThrowBarPercent() const;
    void pokeThrowBar(bool unknown);
    bool isInSniperHud() const;
    bool isInCameraHud() const;
    void pokeHealthBar(bool unknown);
    void pokeAbsorbtionBar(bool unknown);
    void pokeArmorBar(bool unknown);
    void setCash(int amount);
    void lockWeaponSelector(bool locked);
    void toggleAttackButton(bool enabled);
    void setHUDWeapon(Weapon *weapon);
    void setHUDConsumable(ConsumableType::Enum type);

    void notNearInteraction();

    unsigned char unknown_00[164];
    Radio *radio;
    unsigned char unknown_a8[20];
    HudScreen *screen; // name inferred
    unsigned char unknown_c0[8];
    HudOwnerWidget *unknown_c8;
    int unknown_cc;
    Gauge *absorbtionGauge;
    Gauge *armorGauge;
};

class CameraMode {
public:
    virtual ~CameraMode();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual Vector3 getDirection(); // name inferred

    LevelObject *object;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    bool isTarget(const LevelObject *object) const { return object == unknown_1c->object; }
    void enterMode(int mode, LevelObject *target, float blend, int flags);
    void updateUpVector(float angle);
    void addFov(int elapsed, int target, float speed);
    void subFov(int elapsed, int target, float speed);
    void zoom(float amount, float time);
    void resetZoom(float time);

    unsigned char unknown_00[28];
    CameraMode *unknown_1c;
    unsigned char unknown_20[22];
    bool unknown_36;
};

class Script {
public:
    enum eType {
        TypeDefault
    };

    void run();
    void update(int elapsed);
};

class GameObjectManager {
public:
    void SetInteraction(LevelObject *object, int script, int unknown1, int unknown2, int unknown3, float radius);

    void despawn(LevelObject *object);
    ObjectListHead *getObjectList(int type);
    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
    static bool isAirplane(int metatype);

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    ObjectInfo *infos;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    Script *getScript(int id, Script::eType type) const;
    bool areBlockingCommandsSkipped() const;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int getLevel(int reputation) const;
    int getReputation(int level) const;
    int getMaximumLevel() const;
    bool isInMission() const;
    void LockAllShopItem();
    void LockAllShopItemWithLevel(int level);
    void LockAllSafeHouses() const;
    void UnlockAllShopItemWithLevel(int level, bool unknown);
    void UnlockAllSafeHousesWithLevel(int level) const;
    void TrackItemUnlockForLevel(int level);
    std::vector<int, GameAllocator<int> > getFollowers(int level) const;

    int unknown_00;
};

class SideMissionManager {
public:
    static void stop(bool unknown);
};

class Lock {
public:
    static Lock *getInstance();
    void setTarget(LevelObject *target, bool unknown);

    LevelObject *getTarget() const { return target; }

    int unknown_00;
    LevelObject *target;
};

class CControlManager {
public:
    void exitSniping(bool restoreCamera, bool force);
    void enterVehicle(Character *driver, Vehicle *vehicle, bool unknown1, bool unknown2);
    void exitVehicle(bool unknown1, bool unknown2);
    bool isLocked() const;
    void lock();
    void unlock();
    bool isInTransition();
};

class ITimer {
public:
    virtual ~ITimer();
    virtual void unknown_08();
    virtual unsigned int getRealTime();
    virtual unsigned int getTime();
};

struct Device {
    unsigned char unknown_00[28];
    ITimer *timer;
};

class Application {
public:
    static Application *s_application;
    static bool s_isNeedResetKey;
    static unsigned int getTime();

    unsigned char unknown_00000[0x17abc];
    Device *device;                  // 0x17abc
    unsigned char unknown_17ac0[0x17ae8 - 0x17ac0];
    StringManager *stringManager;    // 0x17ae8
    ShopItemManager *shopItemManager; // 0x17aec
    int unknown_17af0;
    CControlManager *controlManager; // 0x17af4
};

class InGameTextLayout {
public:
    void setlevelUp(const char *text);
    void setReputationGainTextShort(const char *text);
    void setUnlockedItemInfo(int level, bool unknown1, int unknown2, int unknown3);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
    int unknown_08;
    UnderlayLayout *underlay;
    unsigned char unknown_10[209];
    bool unknown_e1;
};

class Shop {
public:
    void trigger(bool enabled);
};

class SpawnPoint {
public:
    LevelObject *spawnAtPlace(int metatype);
};

class SpawnMgr {
public:
    void IgnoreIgnoreSpawnRadius(float radius);
    SpawnPoint *GetClosestFreeSpawnPoint(const Vector3 &position, int type, int subtype, bool unknown) const;
    SpawnPoint *GetClosestSafehouseSpawnCar(const Vector3 &position);
    SpawnPoint *GetClosestSafehouseSpawnBoat(const Vector3 &position);
    SpawnPoint *GetClosestSafehouseSpawnAir(const Vector3 &position);
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00;
    int unknown_04;
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    void trackLevelUp(int level); // unnamed in retail; the name is inferred
};
}

class BehaviorManager {
public:
    static BehaviorManager *getInstance();
    const Behavior *getBehavior(int id) const;
};

struct WorldLocation {
    int unknown_00;
    GameString name;
    bool isInterior; // name inferred
};

class World {
public:
    const WorldLocation *GetLocation(int location) const;
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

class b2World;
void DestroyBody(b2World *world, b2Body *&body, bool unknown);

class GS3DStuff {
public:
    static int GetCurrentLocation();
    static void SwitchLocation(int location);
    static void draw3DLineBuffered(const Vector3 &start, const Vector3 &end, glitch::video::SColor color);
};

class Tracking {
public:
    Tracking();
    ~Tracking();
    static Tracking *getInstance()
    {
        static Tracking instance;
        return &instance;
    }
    void sampleAndSave();

private:
    int unknown_00;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordReputationLevel(int level);
    void recordAllCar(int car);
    void recordCarStolen(int car);
    void recordCashSpent(int amount);
    void recordDistanceOnFoot();
    void recordDistanceByCarBike();
    void recordDistanceByChopper();
    void recordDistanceByBoat();
    void recordDrift(int meters);
    void recordJump(int meters);
    void recordBulletHit();

private:
    int unknown_00;
};

namespace Structs {
class Player : public GameObjectBasic {
public:
    unsigned char unknown_50[20];
    int unknown_64;
    int animationSet;
    int unknown_6c;
    int behavior;
    int unknown_74;
    int unknown_78;
    int nameStringId;
    int unknown_80;
    int unknown_84;
    int unknown_88;
    int unknown_8c;
    int unknown_90;
    int unknown_94;
};
}

class GPSManager {
public:
    static GPSManager *getInstance();
    void update(const Vector3 &position, bool unknown);
};

extern bool g_canFlinch;
extern bool g_grenadesInSelector;
extern bool gDebugTestRay;
extern bool gDebugPlayerReputation;
extern SpawnMgr gSpawnMgr;
extern bool isPlayerDie;
extern bool isGotoVehicle;
extern bool g_throwGrenadeEnded;
extern bool g_throwGrenadeStarted;
extern bool g_throwGrenadeInterupt;
extern bool *g_isJumpCompleted;
extern bool s_teleportGateOpen;
extern bool isNeedClearGoto;
extern bool g_lockFreelook;
extern unsigned int g_throwTimer;
extern int g_trakingCash;
extern int g_trakingRespectLevel;

bool Player::hasFinishedEnteringVehicle() const
{
    return hasState(0x800);
}

void Player::SetPosition(const Vector3 &position)
{
    Character::SetPosition(position);
}

Player *Player::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Player(unknown);
}

Player *Player::NewAndLoad(const Structs::Player &data, bool unknown)
{
    Player *player = New(unknown);
    player->Load(data, 0);
    player->WarmUp();
    return player;
}

void Player::DeletePlayer()
{
    if (s_player) {
        s_player->Release();
        s_player = 0;
    }
    s_defaultPlayer = 0;
}

void Player::die(bool unknown1, bool unknown2)
{
    isPlayerDie = true;
    Stop();
    leaveCombat();
    if (isInSnipingHUD())
        Application::s_application->controlManager->exitSniping(true, false);
    Character::die(unknown1, unknown2);
    if (isCurrentPlayer())
        CHudManager::getInstance()->hide();
}

void Player::disable()
{
    if (!isEnabled() || this == s_player)
        return;
    if (getVehicle())
        moveOutOfVehicle();
    hide(false);
    Character::disable();
}

void Player::enable()
{
    if (isCurrentPlayer())
        return;
    resetCollisions();
    Character::enable();
    show(false);
}

void Player::hide(bool update)
{
    Character::hide(update);
}

void Player::show(bool update)
{
    Character::show(update);
}

void Player::delockTarget()
{
    if (unknown_9b4 && target)
        target->notifyTargeted(false, this);
    else if (unknown_9b3)
        lastDelockTime() = Application::s_application->device->timer->getTime();
    target = 0;
    unknown_9b4 = false;
    unknown_9b3 = false;
    Lock::getInstance()->setTarget(0, true);
    targetReleased() = true;
}

void Player::lockTarget(LevelObject *object, bool notify)
{
    target = object;
    if (notify) {
        object->notifyTargeted(true, this);
        unknown_9b4 = true;
        unknown_9b3 = false;
    } else {
        unknown_9b3 = true;
    }
    Lock::getInstance()->setTarget(object, unknown_9b4);
}

void Player::leaveCombat()
{
    delockTarget();
    aimingTimer = 0;
    Character::leaveCombat();
}

bool Player::isInSnipingHUD() const
{
    return CHudManager::getInstance()->isInSniperHud() || CHudManager::getInstance()->isInCameraHud();
}

Character *Player::getTargetInSniperScope()
{
    if (isInSnipingHUD() && (getWeapon()->getWeaponType() == 26 || getWeapon()->getWeaponType() == 31))
        return getWeapon()->getTargetPointedByWeapon(this);
    return 0;
}

void Player::Stop()
{
    unknown_ba4 = false;
    unknown638() = 0;
    setClimbing(false);
    isHurdling = false;
    if (!isCovered())
        Character::Stop();
    if (vehicle)
        vehicle->Stop();
    b2Vec2 velocity = {0.0f, 0.0f};
    body->SetLinearVelocity(velocity);
    body->SetAngularVelocity(0.0f);
    closestGameObject = 0;
    lowerWeapon(true);
}

void Player::setVehicle(Vehicle *newVehicle)
{
    Character::setVehicle(newVehicle);
    if (!newVehicle)
        return;
    if (lastUsedVehicle != newVehicle) {
        vehicle->setSpawnType(19);
        CHudManager::getInstance()->radio->setStation(newVehicle->radioStation);
        SoundManager::getInstance()->changeRadioStation(newVehicle->radioStation, true);
    }
    setLastUsedVehicle(newVehicle);
}

void Player::setLastUsedVehicle(Vehicle *newVehicle)
{
    if (lastUsedVehicle)
        lastUsedVehicle->cleanupSounds();
    if (newVehicle)
        newVehicle->initEngineSounds();
    lastUsedVehicle = newVehicle;
}

void Player::justStoleCar(Vehicle *stolen)
{
    if (!stolen)
        return;
    AchievementManager::getInstance()->recordAllCar(stolen->getcarAchievementID());
    if (!stolen->getHasBeenStolen() && !(stolen->driveFlags & 0x10000))
        AchievementManager::getInstance()->recordCarStolen(stolen->getcarAchievementID());
    stolen->setHasBeenStolen();
}

LevelObject *Player::parkRentedVehicle(SpawnPoint *place, int metatype, const GameString &)
{
    if (!place)
        return 0;
    rentedVehicle = place->spawnAtPlace(metatype);
    return rentedVehicle;
}

SpawnPoint *Player::initClosestRentCarSpawnPoint()
{
    SpawnPoint *place = gSpawnMgr.GetClosestFreeSpawnPoint(GetPosition(), 2, 1, true);
    safehouseCarPlace = gSpawnMgr.GetClosestSafehouseSpawnCar(GetPosition());
    return place;
}

SpawnPoint *Player::initClosestRentBoatSpawnPoint()
{
    SpawnPoint *place = gSpawnMgr.GetClosestFreeSpawnPoint(GetPosition(), 2, 2, true);
    safehouseBoatPlace = gSpawnMgr.GetClosestSafehouseSpawnBoat(GetPosition());
    return place;
}

SpawnPoint *Player::initClosestRentAirSpawnPoint()
{
    SpawnPoint *place = gSpawnMgr.GetClosestFreeSpawnPoint(GetPosition(), 2, 4, true);
    safehouseAirPlace = gSpawnMgr.GetClosestSafehouseSpawnAir(GetPosition());
    return place;
}

void Player::resetLastRentMetatype()
{
    lastRentMetatype = -1;
}

Vehicle *Player::getVehicle() const
{
    if (ScriptManager::getInstance()->isInCinematic() && !unknown_b9c
        && !ScriptManager::getInstance()->areBlockingCommandsSkipped())
        return 0;
    return vehicle;
}

int Player::getProperty(int property) const
{
    return Character::getProperty(property);
}

void Player::setProperty(int property, int value)
{
    Character::setProperty(property, value);
}

int Player::getNextWeaponType(int from)
{
    return WeaponManager::getInstance()->nextWeaponIndex(*this, *weaponInfos, 1, from);
}

int Player::getPrevWeaponType(int from)
{
    return WeaponManager::getInstance()->nextWeaponIndex(*this, *weaponInfos, -1, from);
}

void Player::setNextWeapon(int from)
{
    int type = getNextWeaponType(from);
    if (type != -1)
        setWeapon(type);
    else if (!getWeapon())
        setWeapon(1);
}

void Player::addWeapon(int type, bool equip)
{
    WeaponManager::getInstance()->addWeapon(*weaponInfos, type, false);
    if (equip)
        setWeapon(type);
}

void Player::removeWeapon(int type)
{
    Weapon *current = getWeapon();
    if (current == WeaponManager::getInstance()->removeWeapon(type, *weaponInfos))
        setNextWeapon(type);
}

void Player::switchToBestSafeWeapon()
{
    if (switchWeaponLocked)
        return;
    int type = WeaponManager::getInstance()->getBestUsableSafeWeapon(this);
    setWeapon(type);
    if (!isLockedToTarget()) {
        aimingTimer = 0;
        weaponAimed() = false;
    }
}

bool Player::hasGun() const
{
    return WeaponManager::getInstance()->hasUnlockedGun(*weaponInfos);
}

void Player::equipBestWeapon()
{
    setWeapon(WeaponManager::getInstance()->getBestUnlockedWeapon(*weaponInfos));
}

void Player::equipBestMeleeWeapon()
{
    setWeapon(WeaponManager::getInstance()->getBestUnlockedMeleeWeapon(*weaponInfos));
}

void Player::setGrenade()
{
    if (getWeapon())
        getWeapon()->stopShootSound(GetPosition(), this);
    Weapon *grenade = WeaponManager::getInstance()->getWeaponOfClass(s_player, 4);
    if (grenade) {
        equipWeapon(grenade, true, false);
        grenade->initializeGlobalConeVars();
        grenade->reloadProjectile(weaponInfos);
        weaponAimed() = false;
    }
}

void Player::restoreWeapon()
{
    if (savedWeapon == -1)
        return;
    if (WeaponManager::getInstance()->hasWeapon(savedWeapon, *weaponInfos)) {
        setWeapon(savedWeapon);
        savedWeapon = -1;
    }
}

void Player::removeWeapon()
{
    if (savedWeapon == -1)
        savedWeapon = getWeapon()->getWeaponType();
    setWeapon(1);
    g_throwGrenadeEnded = true;
}

void Player::lockSwitchWeapon()
{
    switchWeaponLocked = true;
}

void Player::unlockSwitchWeapon()
{
    switchWeaponLocked = false;
}

void Player::setClosestShop(Shop *shop)
{
    if (closestShop && closestShop != shop)
        closestShop->trigger(false);
    closestShop = shop;
}

void Player::setClosestGameObject(GameObject *object)
{
    closestGameObject = object;
}

void Player::richAsCroesus(bool enabled)
{
    isRichAsCroesus = enabled;
}

void Player::addCash(int amount, int)
{
    if (isRichAsCroesus && amount <= 0)
        return;
    decode();
    cash += amount;
    encode();
    CHudManager::getInstance()->setCash(amount);
    g_trakingCash = cash;
    Tracking::getInstance()->sampleAndSave();
}

void Player::setCash(int amount)
{
    if (isRichAsCroesus && cash >= amount)
        return;
    decode();
    cash = amount;
    encode();
    g_trakingCash = cash;
    Tracking::getInstance()->sampleAndSave();
}

int Player::getCash()
{
    decode();
    return cash;
}

int Player::getReputation()
{
    decode();
    return reputation;
}

// Keeps multiplied copies of the values that memory editors look for.
void Player::encode()
{
    int keys[7] = {13, 17, 19, 29, 31, 57, 97};
    int key = keys[lrand48() % 7];
    codeKey = key;
    encodedCash = cash * key;
    encodedReputation = reputation * key;
    encodedNitros = nitros * key;
}

void Player::decode()
{
    int realCash = encodedCash / codeKey;
    int realReputation = encodedReputation / codeKey;
    int realNitros = encodedNitros / codeKey;
    if (cash != realCash)
        cash = realCash;
    if (reputation != realReputation)
        reputation = realReputation;
    if (nitros != realNitros)
        nitros = realNitros;
}

void Player::addHealth(int amount, bool unknown)
{
    CHudManager::getInstance()->pokeHealthBar(true);
    Character::addHealth(amount, unknown);
}

int Player::damageAbsorbtion(int damage)
{
    CHudManager::getInstance()->pokeAbsorbtionBar(false);
    return Character::damageAbsorbtion(damage);
}

void Player::setAbsorbtion(int amount)
{
    CHudManager::getInstance()->absorbtionGauge->setBarWidthScale(1.0f);
    CHudManager::getInstance()->pokeAbsorbtionBar(true);
    shield = amount;
    maxShield = amount;
    triggerShieldParticles();
}

void Player::setArmor(int amount)
{
    CHudManager::getInstance()->armorGauge->setBarWidthScale(1.2f);
    CHudManager::getInstance()->pokeArmorBar(true);
    armor = amount;
    maxArmor = amount;
}

int Player::damageArmor(int damage)
{
    CHudManager::getInstance()->pokeArmorBar(false);
    return Character::damageArmor(damage);
}

void Player::addPhotoTarget(LevelObject *object)
{
    photoTargets.push_back(object);
}

void Player::clearPhotoTargets()
{
    photoTargets.clear();
}

void Player::onTargetDie()
{
    removeSubAnimation(0);
    drawWeapon();
    setAimingTimer();
}

void Player::pollForCover()
{
    Character::pollForCover();
    if (s_coverTutoPopped)
        return;
    if (!(StoryManager::getInstance()->unknown_00 & 1))
        return;
    b2Fixture *fixture = coverFixture();
    if (!fixture)
        return;
    LevelObject *object = fixture->userData->cover->object;
    if (object && object->info->isVehicle)
        return;
    s_coverTutoPopped = true;
}

void Player::clearGotoVehicle()
{
    vehicleFlags &= ~GOTO_VEHICLE;
    vehicleDoor = -1;
    stateFlags &= ~0x400000000ULL;
    hasDestination(false);
    if (!isInsideVehicle())
        move(0.0f, 0.0f);
}

void Player::clearGotoCover()
{
    vehicleFlags &= ~GOTO_COVER;
    hasDestination(false);
    if (!isInsideVehicle())
        move(0.0f, 0.0f);
}

void Player::clearDestination()
{
    setFollowPath(0, false, false, false, 0, 0);
    Character::aiSetDestination(0);
    hasDestination(false);
}

void Player::clearGoto()
{
    vehicleFlags = 0;
    clearGotoVehicle();
    clearGotoCover();
    clearDestination();
}

void Player::toggleInCover()
{
    if (vehicleFlags & GOTO_VEHICLE)
        clearGotoVehicle();
    if ((vehicleFlags & GOTO_COVER) || isCovered())
        clearGotoCover();
    else
        vehicleFlags |= GOTO_COVER;
}

bool Player::takeCover(bool unknown)
{
    if (unknown)
        setCollisionMask(0xfffb);
    return Character::takeCover(unknown);
}

void Player::leaveCover(bool unknown)
{
    if (unknown)
        setCollisionMask(0xffff);
    Character::leaveCover(unknown);
}

bool Player::isCovered() const
{
    return Character::isCovered();
}

bool Player::inCoverRange() const
{
    b2Fixture *fixture = coverFixture();
    return fixture && fixture->userData->cover->userCount == 0;
}

bool Player::showConsumableSelector()
{
    return !isInsideVehicle();
}

void Player::storePosition()
{
    storedPosition = GetPosition();
    storedTriangle = *reinterpret_cast<const int *>(GetTriUID());
    glf::Console::Println("storePosition: (% f, % f, % f)\n", storedPosition.X, storedPosition.Y, storedPosition.Z);
    hasStoredPosition = true;
}

void Player::startEnterVehicle(Vehicle *vehicle, int door)
{
    Character::startEnterVehicle(vehicle, door);
}

void Player::endEnterVehicle(Vehicle *vehicle, int door)
{
    Character::endEnterVehicle(vehicle, door);
    justStoleCar(vehicle);
}

void Player::startExitVehicle(Vehicle *vehicle)
{
    Character::startExitVehicle(vehicle);
    SideMissionManager::stop(true);
}

void Player::endExitVehicle()
{
    Character::endExitVehicle();
}

void Player::startEjectVehicle(Vehicle *vehicle)
{
    Character::startEjectVehicle(vehicle);
    SideMissionManager::stop(true);
}

void Player::endEjectVehicle()
{
    Character::endEjectVehicle();
}

void Player::startThrownOutVehicle(Vehicle *vehicle)
{
    Character::startThrownOutVehicle(vehicle);
    SideMissionManager::stop(true);
}

void Player::endThrownOutVehicle()
{
    Character::endThrownOutVehicle();
}

void Player::startThrowOutOfVehicle(Vehicle *vehicle, int door)
{
    Character::startThrowOutOfVehicle(vehicle, door);
}

void Player::endThrowOutOfVehicle(Vehicle *vehicle, int door)
{
    Character::endThrowOutOfVehicle(vehicle, door);
}

void Player::onVehicleDespawn()
{
}

void Player::initializeEnterVehicle(bool unknown)
{
    isGotoVehicle = true;
    Character::initializeEnterVehicle(unknown);
    if (isCurrentPlayer()) {
        leaveCombat();
        removeWeapon();
    }
}

void Player::finalizeExitVehicle(bool unknown)
{
    Character::finalizeExitVehicle(unknown);
    if (!isCurrentPlayer())
        return;
    Application::s_application->controlManager->exitVehicle(!ScriptManager::getInstance()->isInCinematic(), unknown);
    HudOwnerWidget *widget = CHudManager::getInstance()->unknown_c8;
    if (widget)
        widget->owner = this;
    CHudManager::getInstance()->lockWeaponSelector(false);
    clearDestination();
}

void Player::moveToVehicle(Vehicle *vehicle, bool driving)
{
    if (driving)
        stateFlags |= STATE_DRIVING;
    else
        stateFlags &= ~STATE_DRIVING;
    Character::moveToVehicle(vehicle, driving);
}

void Player::moveOutOfVehicle()
{
    if (!vehicle)
        return;
    if (isCurrentPlayer() && CameraManager::getInstance()->unknown_1c
        && CameraManager::getInstance()->isTarget(vehicle))
        CameraManager::getInstance()->enterMode(0, this, 0.0f, 0);
    Character::moveOutOfVehicle();
    SideMissionManager::stop(true);
}

void Player::triggerExitVehicle(bool unknown1, bool unknown2)
{
    CameraManager::getInstance()->updateUpVector(0.0f);
    Character::triggerExitVehicle(unknown1, unknown2);
}

void Player::triggerInteraction()
{
    if (interaction->script < 0)
        return;
    Script *script = ScriptManager::getInstance()->getScript(interaction->script, Script::TypeDefault);
    script->run();
    script->update(0);
    CHudManager::getInstance()->notNearInteraction();
    interaction->object->showHighlight(-1);
    GameObjectManager::sGom.SetInteraction(interaction->object, -1, -1, -1, -1, -1.0f);
}

void Player::rushTarget()
{
    if (isCurrentPlayer() && target->info->isVehicle && coverFixture()
        && target == coverFixture()->userData->cover->object) {
        setTurnTowardPoint(target->GetPosition());
        SetPosition(getCoverDestination());
    } else {
        Character::rushTarget();
    }
}

const PlayerCustoms *Player::getCustoms() const
{
    return &customs;
}

void Player::triggerLvlupAnimations()
{
    lvlupAnimation = 1;
}

bool Player::hasNewLvlupAnimation() const
{
    return lvlupAnimation != 0;
}

void Player::nextLvlupAnimation()
{
    ++lvlupAnimation;
    if (lvlupAnimation == 3)
        lvlupAnimation = 0;
}

void Player::showLevelUpAnim() const
{
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->setlevelUp("Level Up");
}

void Player::showUnlockedItemAnim() const
{
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->setUnlockedItemInfo(level, true, -1, -1);
}

void Player::showCurrentLvlupAnimation()
{
    switch (lvlupAnimation) {
    case 1:
        showLevelUpAnim();
        nextLvlupAnimation();
        break;
    case 2:
        if (MenuMgr::getInstance()->unknown_e1) {
            showUnlockedItemAnim();
            nextLvlupAnimation();
            MenuMgr::getInstance()->unknown_e1 = false;
        }
        break;
    }
}

void Player::setLevel(int newLevel, bool save)
{
    Character::setLevel(newLevel);
    if (save) {
        g_trakingRespectLevel = level + 1;
        Tracking::getInstance()->sampleAndSave();
    }
    AchievementManager::getInstance()->recordReputationLevel(level);
}

void Player::LoadReputation(int amount)
{
    decode();
    reputation = amount;
    encode();
    if (level > 0) {
        setLevel(StoryManager::getInstance()->getLevel(amount), true);
        unknown_bb0 = false;
        previousLevel() = level;
        oldLevelProgress = getNewLevelProgress();
    }
}

// Percentage of the current level that is complete; the last level is 24.
int Player::getNewLevelProgress()
{
    StoryManager *story = StoryManager::getInstance();
    bool complete = previousLevel() != -1 && previousLevel() == 24;
    int current = story->getLevel(reputation);
    complete |= current == 24;
    if (complete) {
        setNewLevelProgress(100);
    } else {
        int start = story->getReputation(current);
        int end = story->getReputation(current + 1);
        int progress = 0;
        if (start != end)
            progress = (int)((reputation - start) * 100.0f / (end - start));
        setNewLevelProgress(progress);
    }
    return newLevelProgress;
}

void Player::setNewLevelProgress(int progress)
{
    newLevelProgress = progress;
}

void Player::setOldLevelProgress(int progress)
{
    oldLevelProgress = progress;
}

int Player::getOldLevelProgress() const
{
    return oldLevelProgress;
}

bool Player::hasRoomForFollower(int type) const
{
    if (maxFollowers[type] > followers[type].size())
        return true;
    if (maxFollowers[type] > 0 && followerCount < maxTotalFollowers) {
        for (int i = type + 1; i < 3; ++i) {
            if (maxFollowers[i] > followers[i].size())
                return true;
        }
    }
    return false;
}

void Player::setBusted(bool value)
{
    if (unknown_c0d) {
        busted = false;
        return;
    }
    if (value)
        delockTarget();
    busted = value;
}

void Player::attackHeld()
{
    if (getWeapon()->isGrenade()) {
        grenadeHeld();
        return;
    }
    if (!canMelee(0)) {
        if (getWeapon()->isMelee()) {
            if (unknown_554)
                toggleInCover();
        } else {
            useWeapon();
        }
    }
    isAttackHeld = true;
}

void Player::attackReleased()
{
    if (getWeapon()->isGrenade()) {
        grenadeReleased();
        return;
    }
    stopShooting();
    isAttackHeld = false;
}

void Player::grenadeAbort()
{
    g_throwGrenadeInterupt = true;
    g_throwGrenadeStarted = false;
    g_throwGrenadeEnded = true;
    grenadeReleased();
    CHudManager::getInstance()->toggleAttackButton(true);
}

bool Player::isInInputs() const
{
    return const_cast<Player *>(this)->inInputs();
}

void Player::isInInputs(bool value)
{
    inInputs() = value;
}

void Player::meleeZoom()
{
    CameraManager::getInstance()->zoom(75.0f, 0.0f);
    meleeZoomed() = true;
}

void Player::resetMeleeZoom()
{
    if (!meleeZoomed())
        return;
    CameraManager::getInstance()->resetZoom(0.3f);
    meleeZoomed() = false;
}

void Player::resetConsumables()
{
    consumables[0]->setAmount(0);
    consumables[1]->setAmount(0);
    consumables[2]->setAmount(0);
    consumables[3]->setAmount(0);
    nitros = 0;
}

void Player::useNitros()
{
    decode();
    if (nitros <= 0 || !hasState(STATE_IN_VEHICLE) || !hasState(STATE_DRIVING))
        return;
    if (getVehicle()->isUsingNitros)
        return;
    getVehicle()->useNitros();
    decode();
    --nitros;
    encode();
}

void Player::useCurrentConsumable()
{
    if (!consumables[currentConsumable]->isEmpty())
        consumables[currentConsumable]->use();
}

int Player::getNextConsumableType(int type)
{
    if (type == -1)
        type = currentConsumable;
    return type >= ConsumableType::LAST ? 0 : type + 1;
}

int Player::getPrevConsumableType(int type)
{
    if (type == -1)
        type = currentConsumable;
    return type <= 0 ? ConsumableType::LAST : type - 1;
}

void Player::setConsumable(ConsumableType::Enum type)
{
    currentConsumable = type;
    CHudManager::getInstance()->setHUDConsumable(type);
}

void Player::switchConsumable(int direction, bool)
{
    if (direction > 0)
        currentConsumable = getNextConsumableType(-1);
    else
        currentConsumable = getPrevConsumableType(-1);
    setConsumable((ConsumableType::Enum)currentConsumable);
}

void Player::setLastKillTime()
{
    unsigned int now = Application::s_application->device->timer->getRealTime();
    if (now - lastKillTime > killStreakDelay) {
        lastKillTime = now;
        if (killStreak != 1)
            killStreak = 1;
    } else {
        lastKillTime = now;
        ++killStreak;
    }
}

int Player::getTotalTimedKillStreak(bool keep)
{
    if (!keep) {
        unsigned int now = Application::s_application->device->timer->getRealTime();
        if (now - lastKillTime > killStreakDelay && killStreak > 0)
            killStreak = 0;
    }
    return killStreak;
}

void Player::resetTimedKillStreak()
{
    killStreak = 0;
    lastKillTime = 0;
}

void Player::moveTo(LevelObject *object)
{
    Character::moveTo(object);
    Application::s_isNeedResetKey = true;
    clearGoto();
    for (int i = 0; i < 3; ++i) {
        for (int j = 0; j < followers[i].size(); ++j) {
            if (followers[i][j]->getHealth() > 0
                && (!object->info->isVehicle || static_cast<Vehicle *>(object)->getFreeSeat(-1) != -1))
                followers[i][j]->moveTo(object);
        }
    }
    if (isCurrentPlayer())
        gSpawnMgr.IgnoreIgnoreSpawnRadius(0.25f);
}

void Player::updateControlsLock()
{
    bool locked = Application::s_application->controlManager->isLocked();
    if (!CameraManager::getInstance()->unknown_36 && !s_teleportGateOpen
        && (isInsideVehicle() || unknown_554 || isInInputs())) {
        if (locked)
            Application::s_application->controlManager->unlock();
    } else if (!locked) {
        Application::s_application->controlManager->lock();
        areControlsUnlocked = false;
    }
}

void Player::updateState()
{
    Character::updateState();
    if (!unknown_554 || isCovered())
        return;
    if (!getProperty(13)
        && (unknown_a07 || Application::getTime() < unknown_9cc + 300 || isInSnipingHUD()
            || Application::s_application->controlManager->isInTransition()
            || CameraManager::getInstance()->unknown_36))
        return;
    if (isInSnipingHUD()) {
        unknown_9f4 = GetPosition() + CameraManager::getInstance()->unknown_1c->getDirection();
        Application::s_application->controlManager->exitSniping(true, false);
    }
    vehicleFlags |= 64;
}

// Law enforcement and similar metatypes have an entry in this list; its
// meaning is inferred from the mayhem points.
static inline bool isSpecialVictim(const LevelObject *object)
{
    const ObjectInfo &info = GameObjectManager::sGom.infos[object->metatype];
    if (info.unknown_24.empty() || info.unknown_24[0] < 0)
        return false;
    return true;
}

void Player::onObjectAttacked(LevelObject *object)
{
    if (!WantedLevelManager::expandedInstance()->isAffected(*object))
        return;
    if (!object->isHuman())
        return;
    const ObjectInfo &info = GameObjectManager::sGom.infos[object->metatype];
    if (!info.unknown_24.empty() && info.unknown_24[0] >= 0)
        WantedLevelManager::getInstance()->incrementMayhemPoints(7);
    else
        WantedLevelManager::getInstance()->incrementMayhemPoints(5);
}

void Player::onObjectAimed(LevelObject *object)
{
    if (!WantedLevelManager::expandedInstance()->isAffected(*object))
        return;
    if (!object->isHuman()) {
        if (!object->info->isVehicle)
            return;
        Vehicle *target = static_cast<Vehicle *>(object);
        for (int i = 0; i < target->getSeatCount(); ++i) {
            if (target->getSeatOccupant(i))
                onObjectAimed(target->getSeatOccupant(i));
        }
    } else if (isSpecialVictim(object)) {
        WantedLevelManager::getInstance()->incrementMayhemPoints(1);
    } else {
        WantedLevelManager::getInstance()->incrementMayhemPoints(0);
    }
}

void Player::onVehicleImpact(LevelObject *object)
{
    if (!WantedLevelManager::expandedInstance()->isAffected(*object))
        return;
    if (!object->isHuman()) {
        if (!object->info->isVehicle)
            return;
        Vehicle *target = static_cast<Vehicle *>(object);
        for (int i = 0; i < target->getSeatCount(); ++i) {
            if (target->getSeatOccupant(i))
                onVehicleImpact(target->getSeatOccupant(i));
        }
    } else if (isSpecialVictim(object)) {
        WantedLevelManager::getInstance()->incrementMayhemPoints(8);
    } else {
        WantedLevelManager::getInstance()->incrementMayhemPoints(6);
    }
}

void Player::onObjectKilled(LevelObject *object, int reward)
{
    if (WantedLevelManager::expandedInstance()->isAffected(*object)) {
        if (object->isHuman()) {
            if (isSpecialVictim(object))
                WantedLevelManager::getInstance()->incrementMayhemPoints(12);
            else
                WantedLevelManager::getInstance()->incrementMayhemPoints(11);
        } else if (object->info->isVehicle) {
            if (isSpecialVictim(object))
                WantedLevelManager::getInstance()->incrementMayhemPoints(3);
            else
                WantedLevelManager::getInstance()->incrementMayhemPoints(2);
            Vehicle *target = static_cast<Vehicle *>(object);
            for (int i = 0; i < target->getSeatCount(); ++i) {
                if (target->getSeatOccupant(i))
                    onObjectKilled(target->getSeatOccupant(i), target->getSeatOccupant(i)->unknown_678);
            }
        }
    }
    setReputation(getReputation() + reward);
}

static inline bool isVehicleType5(int metatype)
{
    if (GameObjectManager::sGom.infos[metatype].type == 5)
        return true;
    if (metatype == 5)
        return true;
    return false;
}

static inline bool isVehicleType4(int metatype)
{
    return GameObjectManager::sGom.infos[metatype].type == 4;
}

void Player::onHijacking(Character *driver)
{
    if (WantedLevelManager::expandedInstance()->isAffected(*driver)) {
        const ObjectInfo &info = GameObjectManager::sGom.infos[driver->metatype];
        if (!info.unknown_24.empty() && info.unknown_24[0] >= 0)
            WantedLevelManager::getInstance()->incrementMayhemPoints(10);
        else
            WantedLevelManager::getInstance()->incrementMayhemPoints(9);
    }
    if (isVehicleType5(driver->getVehicle()->metatype))
        playSFX(31);
    else if (isVehicleType4(driver->getVehicle()->metatype) && driver->getVehicle()->metatype != 36)
        playSFX(32);
    else
        playSFX(30);
}

void Player::subCash(int amount)
{
    if (isRichAsCroesus && amount >= 0)
        return;
    decode();
    amount = amount < cash ? amount : cash;
    cash -= amount;
    encode();
    g_trakingCash = cash;
    Tracking::getInstance()->sampleAndSave();
    AchievementManager::getInstance()->recordCashSpent(amount);
    CHudManager::getInstance()->setCash(-amount);
}

void Player::addDistanceTravelled(float distance, int type)
{
    switch (type) {
    case 3:
        distanceByBoat += distance;
        if (distanceByBoat > 99999) {
            distanceByBoat = 0;
            AchievementManager::getInstance()->recordDistanceByBoat();
        }
        break;
    case 2:
        distanceByChopper += distance;
        if (distanceByChopper > 99999) {
            distanceByChopper = 0;
            AchievementManager::getInstance()->recordDistanceByChopper();
        }
        break;
    case 1:
        distanceByCar += distance;
        if (distanceByCar > 99999) {
            distanceByCar = 0;
            AchievementManager::getInstance()->recordDistanceByCarBike();
        }
        break;
    case 0:
        distanceOnFoot += distance;
        if (distanceOnFoot > 99999) {
            distanceOnFoot = 0;
            AchievementManager::getInstance()->recordDistanceOnFoot();
        }
        break;
    }
}

static inline int minimum(int a, int b)
{
    if (a > b)
        return b;
    return a;
}

void Player::addCurrentDriftDistance(float distance)
{
    driftDistance += distance;
    if (driftDistance > 4000) {
        char text[256];
        int meters = driftDistance / 100;
        int reward = minimum(meters * 16 / 100, 100);
        sprintf(text, Application::s_application->stringManager->getString(12824), meters, reward);
        static int s_lastReward;
        int lastReward = s_lastReward;
        s_lastReward = reward;
        if (reward != lastReward && MenuMgr::getInstance()->textLayout)
            MenuMgr::getInstance()->textLayout->setReputationGainTextShort(text);
    }
}

void Player::driftFinished()
{
    int meters = driftDistance / 100;
    if (meters > 40) {
        AchievementManager::getInstance()->recordDrift(meters);
        int reward = minimum(meters * 16 / 100, 100);
        setReputation(reward + getReputation());
        char text[256];
        sprintf(text, Application::s_application->stringManager->getString(12824), meters, reward);
        if (MenuMgr::getInstance()->textLayout)
            MenuMgr::getInstance()->textLayout->setReputationGainTextShort(text);
    }
    driftDistance = 0;
}

void Player::addCurrentJumpDistance(float distance)
{
    jumpDistance += distance;
    if (jumpDistance > 1500) {
        char text[256];
        int meters = jumpDistance / 100;
        int reward = meters * 66 / 100;
        sprintf(text, Application::s_application->stringManager->getString(12827), meters, reward);
        static int s_lastReward;
        int lastReward = s_lastReward;
        s_lastReward = reward;
        if (reward != lastReward && MenuMgr::getInstance()->textLayout)
            MenuMgr::getInstance()->textLayout->setReputationGainTextShort(text);
    }
}

void Player::jumpFinished()
{
    int meters = jumpDistance / 100;
    if (meters > 15) {
        AchievementManager::getInstance()->recordJump(meters);
        int reward = meters * 66 / 100;
        int bonus = 0;
        if (JumpParentMarker::s_isInSlowMotion && !g_isJumpCompleted[JumpParentMarker::s_running])
            bonus = 100;
        reward += bonus;
        setReputation(getReputation() + reward);
        char text[256];
        sprintf(text, Application::s_application->stringManager->getString(12827), meters, reward);
        if (MenuMgr::getInstance()->textLayout)
            MenuMgr::getInstance()->textLayout->setReputationGainTextShort(text);
    }
    jumpDistance = 0;
}

bool Player::showWeaponSelector()
{
    if (!isInsideVehicle())
        return WeaponManager::getInstance()->showWeaponSelector(*weaponInfos);
    if (getVehicle()->turretWeapon)
        return true;
    if (getWeapon() && WeaponManager::getInstance()->isWeaponUsable(*this, getWeapon()))
        return true;
    if (!WeaponManager::getInstance()->hasUsableWeapon(this))
        return false;
    setNextWeapon(1);
    return getWeapon() && WeaponManager::getInstance()->isWeaponUsable(*this, getWeapon());
}

void Player::initializeExitVehicle(bool unknown)
{
    getVehicle()->resetMaxSpeeds();
    getVehicle()->clearWithNitro();
    Character::initializeExitVehicle(unknown);
    if (!isCurrentPlayer())
        return;
    WeaponManager::getInstance()->clearAltVehicleWeapon(*weaponInfos);
    leaveCombat();
    removeWeapon();
    Application::s_application->controlManager->exitVehicle(!ScriptManager::getInstance()->isInCinematic(), unknown);
    if (vehicle) {
        vehicle->unknown_7d9 = false;
        vehicle->stopDriving();
    }
    EnvZoneMgr::Get()->StartAmbientSound();
    SoundManager::getInstance()->stopRadio();
}

void Player::notifyDespawned(LevelObject *object)
{
    if (object == Lock::getInstance()->getTarget())
        Lock::getInstance()->setTarget(0, true);
    if (object == getTarget()) {
        target = 0;
        delockTarget();
    }
    if (object == getLastUsedVehicle())
        setLastUsedVehicle(0);
    if (object == getRentedVehicle())
        rentedVehicle = 0;
    if (rentedCar == object)
        rentedCar = 0;
    if (rentedBoat == object)
        rentedBoat = 0;
    if (rentedAircraft == object)
        rentedAircraft = 0;
    if (object && object->isHuman() && static_cast<Player *>(object)->getFollowTarget() == s_player)
        static_cast<Character *>(object)->setFollowTarget(0);
    Character::notifyDespawned(object);
}

void Player::toggleFollowersVisibility(bool visible)
{
    for (int i = 0; i < 3; ++i) {
        for (int j = 0; j < followers[i].size(); ++j) {
            if (visible) {
                followers[i][j]->show(false);
                followers[i][j]->switchFrameActions(0);
            } else {
                followers[i][j]->hide(false);
                followers[i][j]->switchFrameActions(2);
            }
            followers[i][j]->updateVisibility();
        }
    }
}

void Player::updateFollowers()
{
    maxFollowers[0] = 0;
    maxFollowers[1] = 0;
    maxFollowers[2] = 0;
    maxTotalFollowers = 0;
    std::vector<int, GameAllocator<int> > types = StoryManager::getInstance()->getFollowers(
        StoryManager::getInstance()->getLevel(s_player->getReputation()));
    for (int i = 0; i < types.size(); ++i)
        ++maxFollowers[types[i]];
    for (int i = 0; i < 3; ++i)
        maxTotalFollowers += maxFollowers[i];
    for (int i = 0; i < 3; ++i) {
        while (followers[i].size() > maxFollowers[i])
            followers[i].back()->setFollowTarget(0);
    }
}

void Player::notifyFollowersToAttack(LevelObject *object)
{
    for (int i = 0; i < 3; ++i) {
        for (int j = 0; j < followers[i].size(); ++j) {
            followers[i][j]->setAttacked(object, true);
            if (!object)
                followers[i][j]->target = object;
            else if (!object->isHuman())
                followers[i][j]->target = object;
            else if (static_cast<Character *>(object)->isTargetable() && followers[i][j]->canDetect(object))
                followers[i][j]->target = object;
            followers[i][j]->setProperty(146, 1);
        }
    }
}

void Player::printFollowers()
{
    glf::Console::Println("Debug followers:\n");
    int current = getReputation();
    int currentLevel = StoryManager::getInstance()->getLevel(current);
    glf::Console::Println("\tReputation: %i\n", current);
    glf::Console::Println("\tLevel: %i\n", currentLevel + 1);
    glf::Console::Println("\t[maxNoobs: %i maxMids: %i maxElites: %i]\n", maxFollowers[0], maxFollowers[1],
                          maxFollowers[2]);
    glf::Console::Println("\t[noobs   : %i mids   : %i elites   : %i]\n", followers[0].size(), followers[1].size(),
                          followers[2].size());
    glf::Console::Println("\tFollowers:\n");
    for (int i = 0; i < 3; ++i) {
        for (int j = 0; j < followers[i].size(); ++j) {
            if (!followers[i][j])
                continue;
            switch (i) {
            case 0:
                glf::Console::Println("\t\t");
                break;
            case 1:
                glf::Console::Println("\t\t");
                break;
            case 2:
                glf::Console::Println("\t\t");
                break;
            }
        }
    }
}

void Player::grenadeReleased()
{
    if (!unknown_554 && !isInsideVehicle() && isInMeleeRange(0)) {
        isAttackHeld = false;
        isGrenadeHeld = false;
        return;
    }
    Weapon *grenade = WeaponManager::getInstance()->getWeaponOfClass(s_player, 4);
    bool canThrow = grenade && grenade->projectile && g_throwGrenadeStarted && !g_throwGrenadeInterupt;
    if (canThrow) {
        grenadeRange() = CHudManager::getInstance()->getThrowBarPercent() * grenade->getRange();
        useGrenade();
        setAimingTimer();
        CHudManager::getInstance()->pokeThrowBar(false);
        grenade->playShootSound(this);
        g_throwGrenadeStarted = false;
    } else {
        g_throwGrenadeStarted = false;
        g_throwGrenadeEnded = true;
    }
    isGrenadeHeld = false;
}

void Player::grenadeHeld()
{
    if (g_throwGrenadeInterupt)
        return;
    if (!unknown_554 && !isInsideVehicle() && isInMeleeRange(0)) {
        isAttackHeld = true;
        return;
    }
    Weapon *grenade = WeaponManager::getInstance()->getWeaponOfClass(s_player, 4);
    bool canThrow = grenade && grenade->projectile && g_throwGrenadeStarted;
    if (canThrow) {
        if (grenade->getWeaponType() == 28) {
            unsigned int held = Application::getTime() - g_throwTimer;
            if (held > grenade->getProjectileFuseTime()) {
                grenadeRange() = 0.0f;
                grenade->shoot(this);
                g_throwGrenadeStarted = false;
                setWeapon(getWeapon()->getWeaponType());
            } else if (held > grenade->getProjectileFuseTime() / 2) {
                CHudManager::getInstance()->pokeThrowBar(true);
            } else {
                CHudManager::getInstance()->pokeThrowBar(false);
            }
        } else {
            CHudManager::getInstance()->pokeThrowBar(false);
        }
        setAimingTimer();
    } else {
        g_throwGrenadeStarted = false;
        g_throwGrenadeEnded = true;
    }
    isGrenadeHeld = true;
}

void Player::attackPressed()
{
    if (getWeapon()->isGrenade()) {
        grenadePressed();
        return;
    }
    getWeapon()->checkSound(this);
    if (isSprinting) {
        stopSprinting();
        CHudManager::getInstance()->hideSprint(true);
    }
    if (canMelee(0)) {
        if (!getWeapon()->isMelee() && !getWeapon()->clip) {
            if (getWeapon()->hasAmmo(weaponInfos))
                getWeapon()->reload(weaponInfos);
            else
                setWeapon(1);
        }
        if (!unknown_9b4) {
            unknown_964 = getAttackableTarget();
            if (unknown_964 && canSeeTarget(unknown_964))
                lockTarget(unknown_964, false);
        }
        meleeAttack();
    } else if (!getWeapon()->isMelee() && !getWeapon()->clip && !getWeapon()->hasAmmo(weaponInfos)) {
        switchToBestSafeWeapon();
    }
}

void Player::resetRentedVehicle()
{
    Player *player = s_player;
    if (player->rentedCar)
        GameObjectManager::sGom.despawn(player->rentedCar);
    if (player->rentedBoat)
        GameObjectManager::sGom.despawn(player->rentedBoat);
    if (player->rentedAircraft)
        GameObjectManager::sGom.despawn(player->rentedAircraft);
    if (Application::s_application->shopItemManager->GetRentedCar())
        Application::s_application->shopItemManager->GetRentedCar()->giveTo(player);
    if (Application::s_application->shopItemManager->GetRentedBoat())
        Application::s_application->shopItemManager->GetRentedBoat()->giveTo(player);
    if (Application::s_application->shopItemManager->GetRentedAir())
        Application::s_application->shopItemManager->GetRentedAir()->giveTo(player);
    player->rentedVehicle = 0;
    player->rentedCar = 0;
    player->lastRentMetatype = -1;
    player->unknown_ce4 = -1;
    player->unknown_ce8 = -1;
    player->rentedBoat = 0;
    player->rentedAircraft = 0;
    player->setLastUsedVehicle(0);
}

void Player::miniReset()
{
    unknown_77d = false;
    isFallenDown = false;
    unknown_77e = false;
    getAIController()->reset();
    if (!isInsideVehicle()) {
        setAnimation(79, 1.0f, 125, 0, true);
        resetMass();
        resetCollisions();
        getBody()->fixtures->shape->SetZMax(1.85f);
        getBody()->height = 1.85f;
        reinterpret_cast<int &>(unknown_888[0]) = 0;
        reinterpret_cast<int &>(unknown_888[4]) = 0;
    }
    unknown_61f[2] = true;
    unknown_61f[3] = true;
}

class SoundScope {
public:
    explicit SoundScope(SoundManager *manager) : manager(manager) { manager->unknown_13c = true; }
    ~SoundScope() { manager->unknown_13c = false; }

private:
    SoundManager *manager;
};

static inline vox::EmitterHandle playInterfaceSound(SoundManager *manager, const char *name)
{
    if (!SoundManager::isSuspended()) {
        SoundScope scope(manager);
        return manager->playEx(name, 0, false, 1.0f, 0.0f, true, 1.0f, 0);
    }
    return vox::EmitterHandle();
}

void Player::updateBloodlust(int elapsed)
{
    if (bloodlustTimer > 0) {
        CameraManager::getInstance()->addFov(elapsed, 75, 1.0f);
        if ((!animator.isCurrentMainAnimation(119) || mainAnimation.clip.unknown_02) && (stateFlags & 1)) {
            setIsSprinting(true);
            areControlsUnlocked = true;
        }
        bloodlustTimer -= elapsed;
        if (bloodlustTimer <= 1000 && !bloodlustEnding) {
            if (MenuMgr::getInstance()->underlay)
                MenuMgr::getInstance()->underlay->exitBloodlust(false);
            bloodlustEnding = true;
        }
        if (bloodlustTimer <= 0) {
            bloodlustTimer = 0;
            stopSprinting();
            unknown_528 = 1.0f;
        } else {
            unknown_528 = 1.4f;
        }
    } else if (!hasState(STATE_IN_VEHICLE) || !hasState(STATE_DRIVING)) {
        CameraManager::getInstance()->subFov(elapsed, 50, 1.0f);
    }
}

int Player::applyDamage(int damage, int type, LevelObject *attacker, int unknown)
{
    if (attacker && attacker->isHuman() && !static_cast<Character *>(attacker)->isPlayer()
        && FactionsManager::getInstance()->isFriendly(faction, static_cast<Player *>(attacker)->faction))
        return 0;
    if (isCurrentPlayer()) {
        if (g_throwGrenadeStarted) {
            g_throwGrenadeInterupt = true;
            g_throwGrenadeStarted = false;
            g_throwGrenadeEnded = true;
            s_player->grenadeReleased();
            CHudManager::getInstance()->toggleAttackButton(true);
            s_player->setWeapon(getWeapon()->getWeaponType());
        }
        if (CHudManager::getInstance()->isInSniperHud()) {
            if (type == 0)
                Explosion::s_cameraShakeTimer = 500.0f;
            else
                Application::s_application->controlManager->exitSniping(!ScriptManager::getInstance()->isInCinematic(),
                                                                        false);
        }
        if (type == 0)
            AchievementManager::getInstance()->recordBulletHit();
    }
    notifyAttacked(attacker);
    CHudManager::getInstance()->pokeHealthBar(false);
    return Character::applyDamage(damage, type, attacker, unknown);
}

// An object kind whose own class is not known here.
class ThreateningObject : public LevelObject {
public:
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual int getThreat(); // name inferred
};

void Player::restorePosition()
{
    if (!hasStoredPosition)
        return;
    glf::Console::Println("restorePosition: (% f, % f, % f)\n", storedPosition.X, storedPosition.Y, storedPosition.Z);
    if (isInsideVehicle()) {
        getVehicle()->SetPosition(storedPosition.plus(Vector3(0.0f, 0.0f, 500.0f)));
        getVehicle()->physicAttributes->Init(getVehicle()->GetPosition(),
                                             getVehicle()->getBoundingBox().getHeight());
        getVehicle()->physicAttributes->ResetPlaneGrounds();
    } else {
        SetPosition(storedPosition);
        physicAttributes->Init(GetPosition(), getBoundingBox().getHeight());
        physicAttributes->ResetPlaneGrounds();
    }
    hasStoredPosition = false;
}

void Player::setReputation(int amount)
{
    if (level < 0)
        return;
    decode();
    reputation = amount;
    encode();
    int newLevel = StoryManager::getInstance()->getLevel(amount);
    int oldLevel = level;
    if (newLevel != oldLevel) {
        int gained = newLevel - oldLevel;
        if (gained > 0) {
            if (oldLevel + 1 != StoryManager::getInstance()->getMaximumLevel())
                triggerLvlupAnimations();
            unknown_bb0 = true;
            for (int i = 0; i < StoryManager::getInstance()->getMaximumLevel(); ++i)
                StoryManager::getInstance()->LockAllShopItemWithLevel(i);
            StoryManager::getInstance()->LockAllSafeHouses();
            for (int i = 0; i < gained; ++i) {
                glot::TrackingManager::GetInstance()->trackLevelUp(level + 2 + i);
                StoryManager::getInstance()->TrackItemUnlockForLevel(level + 2 + i);
                s_player->skills().LevelUp();
                StoryManager::getInstance()->UnlockAllShopItemWithLevel(i, false);
                StoryManager::getInstance()->UnlockAllSafeHousesWithLevel(i);
            }
            for (int i = 1; i <= gained; ++i) {
                if ((level + i) % 5 == 4)
                    s_player->skills().LevelUp();
            }
            setHealth(getMaxHealth());
            StoryManager::getInstance()->UnlockAllShopItemWithLevel(newLevel, true);
            StoryManager::getInstance()->UnlockAllSafeHousesWithLevel(newLevel);
            updateFollowers();
            setLevel(newLevel, true);
            if (!StoryManager::getInstance()->isInMission()) {
                SaveGame save;
                save.SampleAndSave(SaveGame::GetDefaultFilename());
            }
            AchievementManager::getInstance()->recordReputationLevel(level);
        }
    }
    if (gDebugPlayerReputation)
        glf::Console::Println("Player's reputation: %i\n", reputation);
}

void Player::ForceLevelUp(int levels)
{
    if (levels <= 0)
        return;
    if (level + levels > StoryManager::getInstance()->getMaximumLevel())
        levels = StoryManager::getInstance()->getMaximumLevel();
    if (level + 1 != StoryManager::getInstance()->getMaximumLevel())
        triggerLvlupAnimations();
    unknown_bb0 = true;
    int newReputation = StoryManager::getInstance()->getReputation(level + levels);
    StoryManager::getInstance()->LockAllShopItem();
    StoryManager::getInstance()->LockAllSafeHouses();
    for (int i = 0; i < levels; ++i) {
        glot::TrackingManager::GetInstance()->trackLevelUp(level + 2 + i);
        s_player->skills().LevelUp();
    }
    for (int i = 0; i <= level + levels; ++i) {
        StoryManager::getInstance()->UnlockAllShopItemWithLevel(i, true);
        StoryManager::getInstance()->UnlockAllSafeHousesWithLevel(i);
    }
    StoryManager::getInstance()->TrackItemUnlockForLevel(level + levels);
    for (int i = 1; i <= levels; ++i) {
        if ((level + i) % 5 == 4)
            s_player->skills().LevelUp();
    }
    s_player->setHealth(s_player->getMaxHealth());
    int newLevel = StoryManager::getInstance()->getLevel(newReputation);
    decode();
    reputation = newReputation;
    encode();
    setLevel(newLevel, true);
    updateFollowers();
    if (!StoryManager::getInstance()->isInMission()) {
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
    }
    AchievementManager::getInstance()->recordReputationLevel(level);
}

void Player::switchWeapon(int direction, bool playSound)
{
    bool locked = switchWeaponLocked;
    if (locked)
        return;
    int currentType = getWeapon()->getWeaponType();
    int next = WeaponManager::getInstance()->nextWeapon(*this, *weaponInfos, direction);
    if (next < 0)
        return;
    if (playSound && currentType != next)
        SoundManager::getInstance()->playInterfaceSound("menu_list", locked, 0.0f);
    setWeapon(next);
    if (!isLockedToTarget()) {
        aimingTimer = 0;
        weaponAimed() = false;
    }
}

void Player::removeFollower(Character *follower)
{
    for (int i = 0; i < 3; ++i) {
        for (unsigned int j = 0; j < followers[i].size(); ++j) {
            if (followers[i][j] == follower) {
                followers[i].erase(followers[i].start + j);
                --followerCount;
                break;
            }
        }
    }
}

void Player::debug()
{
    Character::debug();
    if (gDebugTestRay) {
        Vector3 hit(0.0f, 0.0f, 0.0f);
        Vector3 normal(0.0f, 0.0f, 0.0f);
        if (!TestRay(GetPosition().plus(Vector3(0.0f, 0.0f, 50.0f)), GetFront().plus(Vector3(0.0f, 0.0f, -1.0f)) * 2000.0f,
                     true, true, false, true, &hit, &normal, 0, 0)) {
            GS3DStuff::draw3DLineBuffered(GetPosition().plus(Vector3(0.0f, 0.0f, 50.0f)), hit,
                                          glitch::video::SColor(255, 255, 255, 255));
            GS3DStuff::draw3DLineBuffered(hit, hit.plus(normal * 300.0f), glitch::video::SColor(255, 255, 255, 255));
        } else {
            GS3DStuff::draw3DLineBuffered(GetPosition().plus(Vector3(0.0f, 0.0f, 50.0f)),
                                          GetPosition().plus(Vector3(0.0f, 0.0f, 50.0f)).plus(GetFront() * 2000.0f),
                                          glitch::video::SColor(255, 255, 255, 255));
        }
    }
}

void Player::Load(const Structs::Player &data, glitch::collada::CColladaFactory *)
{
    defaultBehavior = BehaviorManager::getInstance()->getBehavior(data.behavior);
    reinterpret_cast<int &>(unknown_8c0[0]) = data.unknown_88;
    const_cast<GameString &>(reinterpret_cast<const GameString &>(data.unknown_00[40])).clear();
    Character::Load(data, 0);
    reinterpret_cast<glitch::scene::ISceneNode *&>(unknown_a44[24]) = sceneNode.get()->getSceneNodeFromUID("l_h_weapon-node").get();
    reinterpret_cast<glitch::scene::ISceneNode *&>(unknown_a44[28]) = sceneNode.get()->getSceneNodeFromUID("r_h_weapon-node").get();
    reinterpret_cast<int &>(unknown_674[0]) = data.unknown_80;
    reinterpret_cast<int &>(unknown_074[0x3b0]) = data.animationSet;
    animations = AnimationManager::getInstance()->getAnimationSet(reinterpret_cast<int &>(unknown_074[0x3b0]));
    reinterpret_cast<float &>(unknown_a24[8]) = data.unknown_8c;
    reinterpret_cast<float &>(unknown_a24[16]) = data.unknown_84;
    reinterpret_cast<float &>(unknown_a24[20]) = data.unknown_90;
    switchContext(eContext(0), false);
    reinterpret_cast<int &>(unknown_8f0[12]) = data.unknown_94;
    init();
    nameStringId = data.nameStringId;
    removeCollisions(false);
    initSunOcclusion();
}

bool Player::canDetect(LevelObject *object)
{
    Character *character = static_cast<Character *>(object);
    if (isCurrentPlayer()) {
        if (object == getVehicle())
            return false;
        if (object->isHuman()) {
            if (object->isActor() && FactionsManager::getInstance()->isFriendly(faction, character->faction))
                return false;
            if (this == character->followTarget)
                return false;
            if (character->isInsideVehicle() && !character->getVehicle()->isVisibleOnScreen())
                return false;
            if (!object->isVisibleOnScreen())
                return false;
            if ((!target || object == target) && character->attackTimer && character->getWeapon()->isMelee()
                && this == character->target)
                return true;
        }
        Vector3 position;
        if (!isInsideVehicle() && object->info->isVehicle && (object->objectFlags & 0x2000))
            position = getCoverDestination();
        else
            position = object->GetPosition();
        if (GetPosition().getDistanceFromSQ(position) > getWeaponRange(0) * getWeaponRange(0))
            return false;
        if (object == getTarget() && CHudManager::getInstance()->screen->isInsideScreenOuterZone(object))
            return true;
        if (CHudManager::getInstance()->screen->isInsideScreenInnerZone(object))
            return true;
        return canMelee(object);
    }
    if (followTarget) {
        if (followTarget->isHuman()) {
            if (object == static_cast<Character *>(followTarget)->getTarget())
                return true;
            if (followTarget == character->getTarget())
                return true;
        }
        Vector3 offset = GetPosition() - object->GetPosition();
        if (getWeaponRange(0) * getWeaponRange(0) * 2 < offset.getLengthSQ())
            return false;
    }
    return Character::canDetect(object);
}

void Player::triggerEnterVehicle(bool unknown1, Vehicle *vehicle, bool unknown2)
{
    isNeedClearGoto = true;
    if (vehicleFlags & GOTO_VEHICLE) {
        clearGotoVehicle();
        isNeedClearGoto = false;
        isGotoVehicle = false;
        return;
    }
    if (unknown2 && vehicleToEnter
        && !(vehicleToEnter->getOccupant(0) && vehicleToEnter->getOccupant(0)->unknown_61c[0]
             && FactionsManager::getInstance()->isFriendly(faction, vehicleToEnter->getOccupant(0)->faction)))
        stateFlags |= STATE_DRIVING;
    stateFlags |= 0x100000ULL;
    Character::triggerEnterVehicle(unknown1, vehicle, unknown2);
}

float Player::getThreatFactor(LevelObject *object)
{
    if (object->isHuman()) {
        Player *other = static_cast<Player *>(object);
        bool friendly = FactionsManager::getInstance()->isFriendly(faction, other->faction);
        float factor = 1.0f;
        if (object == getTarget() && !friendly && !other->animator.isCurrentMainAnimation(-1)
            && !other->animator.isCurrentMainAnimation(65) && !other->isKnockedOut())
            factor = 1.5f;
        if (other->isInsideVehicle())
            factor *= 0.5f;
        if (other->faction == 2)
            return 2.0f;
        if (this == other->getTarget())
            factor *= 1.8f;
        if (other->animator.isCurrentMainAnimation(-1) || other->animator.isCurrentMainAnimation(65))
            factor *= 0.1f;
        if (other->isKnockedOut())
            factor *= 0.0f;
        if (other->faction == 1 || friendly)
            factor *= 0.0f;
        else
            factor *= 1.5f;
        return factor - FactionsManager::getInstance()->getReputationLevel(faction, other->faction);
    }
    float threat = 1.0f;
    if (object->info->flags & 8)
        threat = static_cast<ThreateningObject *>(object)->getThreat() * 0.01f;
    else if (object->info->isVehicle)
        threat = 0.0f;
    return threat;
}

void Player::resetBloodlustTimer()
{
    if (bloodlustTimer < 1000) {
        bloodlustEnding = false;
        if (MenuMgr::getInstance()->underlay)
            MenuMgr::getInstance()->underlay->enterBloodlust(bloodlustTimer / 10, false);
    }
    bloodlustTimer = 5000;
    playInterfaceSound(SoundManager::expandedInstance(), "sfx_potion_of_ancestors_rage");
}
