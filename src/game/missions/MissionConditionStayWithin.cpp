// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/missions/MissionConditionStayWithin.cpp.
// The condition fails when the player strays too far from the target for too
// long. Class views are partial; unknown slots follow the retail vtables.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// LevelObject also holds slots that retail adds in the derived classes.
void operator delete(void *memory);
void CustomFree(void *memory, int flags);

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T getDistanceFromSQ(const vector3d &other) const;

    T X, Y, Z;
};
}
}

struct LevelObjectType {
    enum { KIND_VEHICLE = 11 };
    enum { FLAG_CHARACTER = 2 };

    unsigned char unknown_00[16];
    int kind;
    int unknown_14;
    unsigned long long flags;
};

struct LevelObjectState {
    enum { FLAGS_HIGHLIGHTED = 24 };

    unsigned char unknown_00[248];
    unsigned int flags;
};

class Character;
class LevelObject;
class Vehicle;
namespace Structs {
class GameObjectBasic;
}
namespace glf {
class Rtti;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
template <class T> class aabbox3d;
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
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float amount);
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
    // Only characters have this slot.
    virtual LevelObject *getVehicle() const;

    void showHighlight(int duration);
    bool isHighlighted() const
    {
        return state && (state->flags & LevelObjectState::FLAGS_HIGHLIGHTED) == LevelObjectState::FLAGS_HIGHLIGHTED;
    }
    bool isCharacter() const { return type->flags & LevelObjectType::FLAG_CHARACTER; }
    bool hasPosition() const { return type->kind == LevelObjectType::KIND_VEHICLE || sceneNode != 0; }

    unsigned char unknownData_04[32];
    void *sceneNode;
    LevelObjectState *state;
    unsigned char unknownData_2c[32];
    LevelObjectType *type;
};

class Player : public LevelObject {
public:
    enum { FLAG_IN_VEHICLE = 256 };

    static Player *s_player;

    bool hasFlags(unsigned long long mask) const { return (flags & mask) == mask; }
    bool isInAVehicle() const { return vehicle && hasFlags(FLAG_IN_VEHICLE); }

    unsigned char unknownData_50[2100];
    LevelObject *vehicle;
    unsigned char unknown_888[48];
    unsigned long long flags;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject *object, bool display, bool blink);
};

class InGameTextLayout {
public:
    void setTimer(bool visible, int minutes, int seconds, int hundredths);
    void setWarning(int message);
};

struct TrackingSpotLink {
    void unhook(); // not named in retail

    TrackingSpotLink *next;
    TrackingSpotLink *previous;
};

struct TrackingSpot : TrackingSpotLink {
    LevelObject *object;
};

class TrackingSpotList {
public:
    void remove(LevelObject *object)
    {
        TrackingSpotLink *link = end.next;
        for (TrackingSpotLink *last = &end; link != last;) {
            TrackingSpotLink *next = link->next;
            if (static_cast<TrackingSpot *>(link)->object == object) {
                link->unhook();
                CustomFree(link, 0);
            }
            link = next;
        }
    }

private:
    TrackingSpotLink end;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void removeTrackingSpot(LevelObject *object) { trackingSpots.remove(object); }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[244];
    TrackingSpotList trackingSpots;
};

class ScriptManager {
public:
    static void setFailureScriptID(int script);

    static bool s_isInMenu;
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

class Mission {
public:
    void removeCondition(IMissionCondition *condition);
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *mission;
};

class MissionConditionStayWithin : public IMissionCondition {
public:
    MissionConditionStayWithin(LevelObject *target, int distance, int message, int failureScript, bool showsTimer,
                               int failureCause);
    virtual ~MissionConditionStayWithin();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    static MissionConditionStayWithin *s_shortestTimerCondition;

    LevelObject *target;
    int distanceSquared;
    int timer;
    int timerLimit;
    int message;
    int failureScript;
    int failureCause;
    int warning;
    int shownTime;
    bool showsTimer;
    bool timerVisible;
};

MissionConditionStayWithin::MissionConditionStayWithin(LevelObject *target, int distance, int message,
                                                       int failureScript, bool showsTimer, int failureCause)
    : target(target), distanceSquared(0), timer(10000), timerLimit(10000), failureScript(failureScript),
      failureCause(failureCause), warning(-1), shownTime(-1), showsTimer(showsTimer), timerVisible(false)
{
    target->showHighlight(1);
    if (this->target->type->kind != LevelObjectType::KIND_VEHICLE) {
        CHudManager::displayOnMinimap(this->target, true, true);
        MenuMgr::getInstance()->AddTrackingSpot(this->target);
    }
    int radius = distance / 100;
    this->message = message;
    distanceSquared = radius * radius;
    s_shortestTimerCondition = 0;
}

MissionConditionStayWithin::~MissionConditionStayWithin()
{
    CHudManager::displayOnMinimap(target, false, true);
    MenuMgr::getInstance()->removeTrackingSpot(target);
    target->showHighlight(-1);
    if (target->isCharacter()) {
        LevelObject *character = target;
        if (character->getVehicle())
            character->getVehicle()->showHighlight(-1);
    }
    if (MenuMgr::getInstance()->inGameText) {
        MenuMgr::getInstance()->inGameText->setTimer(false, 0, 0, 0);
        MenuMgr::getInstance()->inGameText->setWarning(-1);
    }
    s_shortestTimerCondition = 0;
}

bool MissionConditionStayWithin::evaluate(int elapsed)
{
    if (target->isCharacter()) {
        if (target->isDead()) {
            StoryManager::getInstance()->mission->removeCondition(this);
            return true;
        }
    }

    int distance = -1;
    if (target->hasPosition()) {
        if (Player::s_player->isInAVehicle())
            distance = static_cast<int>(
                Player::s_player->getVehicle()->GetPosition().getDistanceFromSQ(target->GetPosition()) / 10000.0f);
        else
            distance = static_cast<int>(
                Player::s_player->GetPosition().getDistanceFromSQ(target->GetPosition()) / 10000.0f);
    }

    if (distance > distanceSquared) {
        timer -= elapsed;
        warning = message;
    } else {
        timer = timerLimit;
        warning = -1;
    }

    if (timer != timerLimit && !ScriptManager::s_isInMenu) {
        if (timer < 0)
            timer = 0;
        if (showsTimer) {
            timerVisible = true;
            shownTime = timer;
        }
    } else if (showsTimer) {
        timerVisible = false;
    }
    if (timer <= 0)
        ScriptManager::setFailureScriptID(failureScript);
    if (s_shortestTimerCondition) {
        if (s_shortestTimerCondition->timer > timer)
            s_shortestTimerCondition = this;
    } else {
        s_shortestTimerCondition = this;
    }
    return timer > 0;
}

void MissionConditionStayWithin::draw()
{
    if (this == s_shortestTimerCondition && MenuMgr::getInstance()->inGameText) {
        if (timerVisible)
            MenuMgr::getInstance()->inGameText->setTimer(true, timer / 60000, timer / 1000 % 60, timer % 1000 / 10);
        else
            MenuMgr::getInstance()->inGameText->setTimer(false, 0, 0, 0);
        MenuMgr::getInstance()->inGameText->setWarning(warning);
    }
    if (!target->isCharacter())
        return;
    LevelObject *character = target;
    if (character->getVehicle()) {
        if (target->isHighlighted()) {
            target->showHighlight(-1);
            character->getVehicle()->showHighlight(1);
        }
    } else if (!target->isHighlighted()) {
        target->showHighlight(1);
    }
}

int MissionConditionStayWithin::cause() const
{
    return failureCause;
}
