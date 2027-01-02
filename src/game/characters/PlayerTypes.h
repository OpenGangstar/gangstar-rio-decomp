#ifndef RIO_CHARACTERS_PLAYERTYPES_H
#define RIO_CHARACTERS_PLAYERTYPES_H

// Partial declarations of the classes that the source files of Player use.

#include "Player.h"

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

struct b2Transform;
struct b2RayCastInput;
struct b2RayCastOutput;

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.x = 0.0f;
        position.y = 0.0f;
        angle = 0.0f;
        linearVelocity.x = 0.0f;
        linearVelocity.y = 0.0f;
        angularVelocity = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        awake = true;
        fixedRotation = false;
        bullet = false;
        type = 0;
        active = true;
        inertiaScale = 1.0f;
        zMin = 0.0f;
        zMax = 0.0f;
    }

    int type;
    b2Vec2 position;
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool awake;
    bool fixedRotation;
    bool bullet;
    bool active;
    void *userData;
    float inertiaScale;
    float zMin; // Names inferred.
    float zMax;
};

class b2Shape {
public:
    enum Type {
        CIRCLE = 0,
        POLYGON = 1
    };

    virtual ~b2Shape() {}
    virtual void *Clone(void *allocator) const = 0;
    virtual int GetType() const = 0; // Uncertain name.
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const = 0;
    virtual bool RayCast(b2RayCastOutput *output, const b2RayCastInput &input, const b2Transform &transform) const = 0;

    int type;
    float radius;
};

class b2CircleShape : public b2Shape {
public:
    b2CircleShape()
    {
        type = CIRCLE;
        radius = 0.0f;
        center.x = 0.0f;
        center.y = 0.0f;
    }
    virtual void *Clone(void *allocator) const;
    virtual int GetType() const; // Uncertain name.
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;
    virtual bool RayCast(b2RayCastOutput *output, const b2RayCastInput &input, const b2Transform &transform) const;
    void SetZMax(float height);

    b2Vec2 center;
    float zMin; // Names inferred.
    float zMax;
};

struct b2FixtureDef {
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 1;
        filter.maskBits = 0xffff;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef() {}

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2Filter filter;
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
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
    void resetWantedLevel();

    static WantedLevelManager *sWlm;

    int unknown_00;
    int wantedLevel;

private:
    unsigned char unknown_08[120];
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

    // The ranges and the names of the last three members come from their use for parked vehicles.
    unsigned char unknown_00[72];
    GameString rentedAirName;
    GameString rentedBoatName;
    GameString rentedCarName;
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
    void show();
    void hide();
    int getWeaponType() const;
    bool isGrenade() const;
    bool isMelee() const;
    Character *getTargetPointedByWeapon(Character *owner);
    void stopShootSound(Vector3 position, Character *owner);
    void initializeGlobalConeVars();
    bool reloadProjectile(WeaponInfos *infos);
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
    bool shoot(Character *owner);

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
    bool hasGrenade(Character *owner);
    WeaponInfos *grabWeaponInfos();
    void initCarryingList(WeaponInfos &infos);
    void unlimitedAmmo(WeaponInfos &infos, bool enabled);
    int nextWeaponIndex(Character &owner, WeaponInfos &infos, int direction, int from);
    Weapon *addWeapon(WeaponInfos &infos, int type, bool unknown);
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
            flags &= ~1;
        else
            flags |= 1;
    }

    unsigned char unknown_00[192];
    int flags; // Name inferred; bit 0 is set while the radio is off.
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
    vox::EmitterHandle play(const char *name, const Vector3 &position, bool unknown1, bool unknown2, float fade); // unnamed in retail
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

    unsigned char unknown_00[106];
    bool isAttackPressed; // name inferred
};

struct HudOwnerWidget {
    unsigned char unknown_00[132];
    LevelObject *owner;
};

class Item;

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void hideSprint(bool hidden);
    float getThrowBarPercent() const;
    void pokeThrowBar(bool unknown);
    void activateScreen();
    bool isInDriveHud() const;
    bool isInFlyHud() const;
    bool isInSniperHud() const;
    bool isInCameraHud() const;
    void pokeHealthBar(bool unknown);
    void pokeAbsorbtionBar(bool unknown);
    void pokeArmorBar(bool unknown);
    void setCash(int amount);
    void showCash(bool shown);
    void lockWeaponSelector(bool locked);
    void toggleAttackButton(bool enabled);
    void setHUDWeapon(Weapon *weapon);
    void setHUDConsumable(ConsumableType::Enum type);

    void notNearInteraction();
    void showGetup();
    void hideGetup();
    void showSprint();
    void nearCar();
    void notNearCar();
    void nearShop();
    void notNearShop();
    bool isNearShop() const;
    void nearSwappableWeapon(Item *item);
    void notNearSwappableWeapon();
    bool isNearSwappableWeapon() const;
    void nearItem();
    void notNearItem();
    bool isNearItem() const;
    void nearInteraction();
    bool isNearInteraction() const;
    void setInteractionIcon(int icon);
    void nearCover(bool inCover);
    void notNearCover();
    void toggleDrivingButtons(bool enabled);
    void toggleCarButton(bool enabled);
    void toggleVehicleBar(bool enabled);
    void toggleHealthBar(bool enabled);
    void toggleConsumableSelector(bool enabled);
    void toggleNitroButton(bool enabled);
    void toggleNitroIndicatorButton(bool enabled);
    void toggleGrenadeButton(bool enabled);
    void toggleThrowBar(bool enabled);
    void toggleWeaponSelector(bool enabled);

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
    Vector3 getLookAt() const;
    const Vector3 &getPosition() const;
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

    void Add(LevelObject *object, int unknown);
    LevelObject *Remove(LevelObject *object);
    LevelObject *despawn(LevelObject *object);
    ObjectListHead *getObjectList(int type);
    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
    static bool isAirplane(int metatype);
    // The two kinds of vehicles that can carry nitros; names inferred.
    bool isCar(int metatype) const { return infos[metatype].type == 4; }
    bool isMotorcycle(int metatype) const { return infos[metatype].type == 5 || metatype == 5; }

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    ObjectInfo *infos;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    void freezeRunningScripts(const Script *except, Player::eContext context, int mission);
    void unlockFrozenScripts();
    Script *getScript(int id, Script::eType type) const;
    bool areBlockingCommandsSkipped() const;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    class Mission *getMission() const { return mission; }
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
    class Mission *mission;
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
    void resetToPlayer();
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
    int getPowerAConnected();

    unsigned char unknown_00000[0x17abc];
    Device *device;                  // 0x17abc
    unsigned char unknown_17ac0[0x17ae8 - 0x17ac0];
    StringManager *stringManager;    // 0x17ae8
    ShopItemManager *shopItemManager; // 0x17aec
    int unknown_17af0;
    CControlManager *controlManager; // 0x17af4
    unsigned char unknown_17af8[0x17b50 - 0x17af8];
    int frameTime;                   // 0x17b50, name inferred
};

class InGameTextLayout {
public:
    void showTutorial(int title, int text, int unknown);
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

class Shop : public LevelObject {
public:
    void trigger(bool enabled);

    unsigned char unknown_06c[28];
    int radius; // 0x88, name inferred
};

class SpawnPoint : public LevelObject {
public:
    float GetOuterRadiusSQSpawn() const;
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
    static char *GetDefaultFilename();
    bool SampleAndSave(const char *filename);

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
    Behavior *getBehavior(int id) const;

    static const Behavior *CHARACTER;
    static const Behavior *PLAYER;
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
    static bool isInGame();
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
    bool sampleAndSave();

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
    void recordWantedLevel(int level);
    void recordTimeInCover(int minutes);
    void recordTimeSprinting(int minutes);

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

extern float gAutoDestinationCancelDot;
extern unsigned int gAutoDestinationCancelTimer;
extern bool gAutoDestinationCancelDebug;
extern int gLastWantedLevelTime;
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

#endif
