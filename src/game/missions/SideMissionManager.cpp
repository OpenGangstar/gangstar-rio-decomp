// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp src/game/missions/SideMissionManager.cpp, adapted to
// Rio: the timer goes to InGameTextLayout and the mission GPS is hidden and restored.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

extern "C" long lrand48();
void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define SIDE_MISSION_MANAGER_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/SideMissions/SideMissionManager.cpp"

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    long long unknown_00[5];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle playInterfaceSound(const char *name, int unknown); // unnamed in retail
};

class Character;
class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
class quaternion;
template <class T> class aabbox3d;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void slot_104();
    virtual void stopEngine();

    unsigned char unknown_04[76];
    int metatype;
};

class BoundingBox;
class Rtti;
class Vector3;
class Vehicle;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
}

class Player {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual LevelObject *getVehicle();

    void addCash(int amount, int duration);

    static Player *s_player;
};

class InGameTextLayout {
public:
    void setTimer(bool visible, int minutes, int seconds, int hundredths);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[4];
    InGameTextLayout *textLayout;
};

class ScriptManager {
public:
    static bool s_isInMenu;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    void recordMissionCash(int amount);

private:
    unsigned char unknown_00[4]; // the full size is unknown
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void toggleRadioCB(bool enabled);
};

class GPS {
public:
    void clean();
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void hideMissionGPS(bool hide);
    void showMissionGPS(bool show);

    void clearPath()
    {
        gps->clean();
        pathEnd = pathBegin;
    }

private:
    GPS *gps;
    unsigned char unknown_04[64];
    void *pathBegin; // names inferred from the clear operation
    void *pathEnd;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *mission;
};

class StateBase {
public:
    virtual ~StateBase();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    void _pushState(StateBase *state);

    template<class T> T *pushState()
    {
        T *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) T();
        _pushState(state);
        return state;
    }
};

class GSSideMissionMenu : public StateBase {
public:
    GSSideMissionMenu();
    virtual ~GSSideMissionMenu();

private:
    unsigned char unknown_04[8];
};

class SideMission {
public:
    void stop(bool success);
    bool inProgress();
    void init();
    void start();
    void update(int elapsed);
    int getReward();
    bool finished();
    int getTimer();
    void notifyDespawned(LevelObject *object);
};

class AmbulanceSideMission : public SideMission {
public:
    AmbulanceSideMission();
    ~AmbulanceSideMission();

private:
    unsigned char storage[56];
};

class DeliverySideMission : public SideMission {
public:
    DeliverySideMission();
    ~DeliverySideMission();

private:
    unsigned char storage[56];
};

class TaxiSideMission : public SideMission {
public:
    TaxiSideMission();
    ~TaxiSideMission();

private:
    unsigned char storage[44];
};

class SideMissionManager {
public:
    static void init();
    static void clean();
    static void initMission();
    static bool isMissionAvailable();
    static void stop(bool success);
    static void start();
    static void confirm();
    static bool isInSideMission();
    static void update(unsigned int elapsed);
    static void debug();
    static void draw();
    static void setNextMissionTimer();
    static void notifyDespawned(LevelObject *object);

    static AmbulanceSideMission *s_ambulanceSideMission;
    static DeliverySideMission *s_deliverySideMission;
    static TaxiSideMission *s_taxiSideMission;
    static SideMission *s_currentMission;
    static int s_step;
    static int s_nextMissionTimer;
};

void SideMissionManager::confirm()
{
    s_step = 4;
}

void SideMissionManager::debug()
{
}

void SideMissionManager::setNextMissionTimer()
{
    s_nextMissionTimer = 2000 + lrand48() % 1000;
}

void SideMissionManager::init()
{
    s_ambulanceSideMission = new (SIDE_MISSION_MANAGER_FILE, 27, 1) AmbulanceSideMission();
    s_deliverySideMission = new (SIDE_MISSION_MANAGER_FILE, 28, 1) DeliverySideMission();
    s_taxiSideMission = new (SIDE_MISSION_MANAGER_FILE, 29, 1) TaxiSideMission();
    s_currentMission = 0;
    s_step = 0;
}

bool SideMissionManager::isInSideMission()
{
    return s_currentMission && s_currentMission->inProgress();
}

void SideMissionManager::notifyDespawned(LevelObject *object)
{
    if (s_currentMission)
        s_currentMission->notifyDespawned(object);
}

void SideMissionManager::draw()
{
    if (!s_currentMission)
        return;
    if (StoryManager::getInstance()->mission->getState() == 5)
        return;
    if (isInSideMission()) {
        const int timer = s_currentMission->getTimer();
        if (MenuMgr::getInstance()->textLayout) {
            if (timer >= 0 && !ScriptManager::s_isInMenu)
                MenuMgr::getInstance()->textLayout->setTimer(true, timer / 60000, (timer / 1000) % 60,
                                                             (timer % 1000) / 10);
            else
                MenuMgr::getInstance()->textLayout->setTimer(false, 0, 0, 0);
        }
    }
}

bool SideMissionManager::isMissionAvailable()
{
    if (isInSideMission())
        return false;
    if (StoryManager::getInstance()->mission->getState() == 5)
        return false;
    return s_nextMissionTimer <= 0;
}

void SideMissionManager::initMission()
{
    LevelObject *vehicle = Player::s_player->getVehicle();
    if (vehicle) {
        switch (vehicle->metatype) {
        case 11:
            s_currentMission = s_ambulanceSideMission;
            break;
        case 404:
            s_currentMission = s_deliverySideMission;
            break;
        case 496:
            s_currentMission = s_taxiSideMission;
            break;
        }
    }
}

void SideMissionManager::stop(bool success)
{
    if (isInSideMission()) {
        if (s_currentMission) {
            s_currentMission->stop(success);
            s_currentMission = 0;
        }
        if (MenuMgr::getInstance()->textLayout)
            MenuMgr::getInstance()->textLayout->setTimer(false, 0, 0, 0);
        CHudManager::getInstance()->toggleRadioCB(false);
        GPSManager::getInstance()->clearPath();
        GPSManager::getInstance()->showMissionGPS(false);
        s_step = 0;
    }
}

void SideMissionManager::start()
{
    if (isMissionAvailable() && s_step == 2) {
        CHudManager::getInstance()->toggleRadioCB(false);
        LevelObject *vehicle = Player::s_player->getVehicle();
        if (vehicle)
            vehicle->stopEngine();
        StateMachine::getInstance()->pushState<GSSideMissionMenu>();
        GPSManager::getInstance()->hideMissionGPS(false);
    }
}

void SideMissionManager::clean()
{
    delete s_ambulanceSideMission;
    s_ambulanceSideMission = 0;
    delete s_deliverySideMission;
    s_deliverySideMission = 0;
    delete s_taxiSideMission;
    s_taxiSideMission = 0;
    s_currentMission = 0;
}

void SideMissionManager::update(unsigned int elapsed)
{
    switch (s_step) {
    case 0:
        initMission();
        if (s_currentMission) {
            setNextMissionTimer();
            s_step = 1;
        }
        break;
    case 1:
        s_nextMissionTimer -= elapsed;
        if (isMissionAvailable()) {
            SoundManager::getInstance()->playInterfaceSound("car_cb", 0);
            CHudManager::getInstance()->toggleRadioCB(true);
            s_currentMission->init();
            s_step = 2;
        }
        // Falls through, as in retail.
    case 2:
        initMission();
        if (s_currentMission)
            s_currentMission->init();
        break;
    case 3:
        s_step = 4;
        break;
    case 4:
        s_currentMission->start();
        s_step = 5;
        break;
    case 5:
        s_currentMission->update(elapsed);
        if (!isInSideMission())
            s_step = 6;
        break;
    case 6: {
        const int reward = s_currentMission->getReward();
        Player::s_player->addCash(reward, 3000);
        AchievementManager::getInstance()->recordMissionCash(reward);
        if (s_currentMission->finished()) {
            s_step = 0;
            stop(false);
        } else {
            setNextMissionTimer();
            s_step = 3;
        }
        break;
    }
    }
    draw();
}
