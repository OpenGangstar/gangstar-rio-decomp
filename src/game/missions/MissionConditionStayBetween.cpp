// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/missions/MissionConditionStayBetween.cpp
// and its gangstar-wch original; layouts and logic follow the Rio bytes.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

#include "../hud/Gauge.h"


void operator delete(void *) throw();
void CustomFree(void *memory, int pool);

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLength() const { return __builtin_sqrtf(X * X + Y * Y + Z * Z); }

    T X, Y, Z;
};
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
namespace collada {
class CColladaFactory;
}
}

typedef glitch::core::vector3d<float> Vector3;

struct Rtti {
    enum { CHARACTER = 2 };

    unsigned char unknown_00[0x18];
    unsigned long long kinds; // +0x18
    bool isVehicle;           // +0x20
};

class IEvent;
class EventManager;

class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
class quaternion;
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
    virtual Vector3 GetPosition() const; // +0x6c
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
    virtual bool isDead() const; // +0x98

    void showHighlight(int duration);

    unsigned char unknown_04[0x20];
    glitch::scene::ISceneNode *sceneNode; // +0x24
    unsigned char unknown_28[0x24];
    const Rtti *rtti; // +0x4c
};

class BoundingBox;
class Character;
class Vehicle;
namespace Structs {
class GameObjectBasic;
}

class Character : public LevelObject {
public:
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
    virtual LevelObject *getVehicle() const; // +0x140

    unsigned char unknown_050[0x910];
    LevelObject *lastAttacker; // +0x960
};

class Vehicle : public LevelObject {
public:
    Character *getDriver() const { return seatCount > 0 ? *seats : 0; }

    unsigned char unknown_050[0x780];
    int seatCount; // +0x7d0
    unsigned char unknown_7d4[8];
    Character **seats; // +0x7dc
};

class Player : public Character {
public:
    static Player *s_player;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void showSpyGauge(bool show);
    bool useSpyBGInSpyGauge();
    static void displayOnMinimap(LevelObject *object, bool display, bool blink);

    unsigned char unknown_00[0xe0];
    Gauge *spyGauge; // +0xe0
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent *event, const EventManager *manager) = 0;
};

class EventManager {
public:
    static EventManager *getInstance();
    void attach(int type, IEventReceiver *receiver);
    void detach(int type, IEventReceiver *receiver);
};

// The part of the standard list that the destructor below inlines.
struct ListNodeBase {
    ListNodeBase *next;
    ListNodeBase *previous;

    void unhook(); // unnamed in retail
};

struct TrackingSpotNode : ListNodeBase {
    LevelObject *object;
};

class TrackingSpotList {
public:
    void remove(LevelObject *object)
    {
        Iterator first = begin();
        Iterator last = end();
        while (first != last) {
            Iterator next = first;
            ++next;
            if (*first == object)
                erase(first);
            first = next;
        }
    }

private:
    struct Iterator {
        explicit Iterator(ListNodeBase *node) : node(node) {}
        LevelObject *&operator*() const { return static_cast<TrackingSpotNode *>(node)->object; }
        Iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const Iterator &other) const { return node != other.node; }

        ListNodeBase *node;
    };

    Iterator begin() { return Iterator(head.next); }
    Iterator end() { return Iterator(&head); }

    void erase(Iterator position)
    {
        position.node->unhook();
        CustomFree(position.node, 0);
    }

    ListNodeBase head;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void RemoveTrackingSpot(LevelObject *object) { trackingSpots.remove(object); }

private:
    unsigned char unknown_00[0xfc];
    TrackingSpotList trackingSpots; // +0xfc
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

class MissionConditionStayBetween : public IMissionCondition, public IEventReceiver {
public:
    MissionConditionStayBetween(LevelObject *target, float maximum, float minimum);
    virtual ~MissionConditionStayBetween();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;
    virtual void onEvent(const IEvent *event, const EventManager *manager);

private:
    enum {
        CAUSE_TOO_FAR = 0x30de,
        CAUSE_SPOTTED = 0x30df
    };

    LevelObject *target;
    float maximum;
    float minimum;
    int failCause;
    bool eventReceived;
};

MissionConditionStayBetween::MissionConditionStayBetween(LevelObject *target, float maximum, float minimum)
    : target(target), maximum(maximum), minimum(minimum), failCause(-1), eventReceived(false)
{
    CHudManager::getInstance()->useSpyBGInSpyGauge();
    CHudManager::getInstance()->showSpyGauge(true);
    EventManager::getInstance()->attach(16, this);
    this->target->showHighlight(0);
    CHudManager::displayOnMinimap(this->target, true, true);
    MenuMgr::getInstance()->AddTrackingSpot(this->target);
}

MissionConditionStayBetween::~MissionConditionStayBetween()
{
    CHudManager::getInstance()->showSpyGauge(false);
    EventManager::getInstance()->detach(16, this);
    CHudManager::displayOnMinimap(target, false, true);
    MenuMgr::getInstance()->RemoveTrackingSpot(target);
    target->showHighlight(-1);
}

bool MissionConditionStayBetween::evaluate(int)
{
    if (!target->sceneNode)
        return true;
    if (target->isDead() || eventReceived) {
        failCause = CAUSE_SPOTTED;
        return false;
    }

    Player *player = Player::s_player;
    LevelObject *source = player;
    if (player->getVehicle())
        source = player->getVehicle();

    const Vector3 sourcePosition = source->GetPosition();
    const Vector3 targetPosition = target->GetPosition();
    const float distance = (sourcePosition - targetPosition).getLength();
    if (distance > maximum) {
        failCause = CAUSE_TOO_FAR;
        return false;
    }
    if (distance < minimum) {
        failCause = CAUSE_SPOTTED;
        return false;
    }

    LevelObject *attacker;
    if (target->rtti->kinds & Rtti::CHARACTER)
        attacker = static_cast<Character *>(target)->lastAttacker;
    else if (target->rtti->isVehicle && static_cast<Vehicle *>(target)->getDriver())
        attacker = static_cast<Vehicle *>(target)->getDriver()->lastAttacker;
    else
        attacker = 0;
    if (Player::s_player == attacker
        || (Player::s_player->getVehicle() && Player::s_player->getVehicle() == attacker)) {
        failCause = CAUSE_SPOTTED;
        return false;
    }

    CHudManager::getInstance()->spyGauge->setPercentage((distance - minimum) / (maximum - minimum));
    return true;
}

void MissionConditionStayBetween::draw()
{
}

void MissionConditionStayBetween::onEvent(const IEvent *, const EventManager *)
{
}

int MissionConditionStayBetween::cause() const
{
    return failCause;
}
