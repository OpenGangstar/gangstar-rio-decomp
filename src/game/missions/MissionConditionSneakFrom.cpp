// FLAGS: -fno-strict-aliasing
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
class Character;

void CustomFree(void *memory, int hint);

class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

class LevelObject {
public:
    void showHighlight(int highlight);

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

    int unknown_04;
    unsigned int flags;
};

class BoundingBox;
class Vector3;
class Vehicle;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace video {
class IVideoDriver;
}
}

class Character : public LevelObject {
public:
    bool canDetectTarget(Character *target);
    bool canSeeTarget(LevelObject *target);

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
    virtual LevelObject *getVehicle() const;

    unsigned char unknown_00c[2388];
    LevelObject *target;  // name inferred
};

class Player : public Character {
public:
    static Player *s_player;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject *object, bool display, bool important);
};

namespace std {
struct _List_node_base {
    void unhook();

    _List_node_base *_M_next;
    _List_node_base *_M_prev;
};
}

struct TrackingSpotNode : std::_List_node_base {
    LevelObject *object;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void RemoveTrackingSpot(LevelObject *object)
    {
        std::_List_node_base *node = trackingSpots._M_next;
        std::_List_node_base *end = &trackingSpots;
        while (node != end) {
            std::_List_node_base *current = node;
            node = node->_M_next;
            if (static_cast<TrackingSpotNode *>(current)->object == object) {
                current->unhook();
                CustomFree(current, 0);
            }
        }
    }

private:
    unsigned char unknown_00[252];
    std::_List_node_base trackingSpots;
};

class MissionCondition {
public:
    virtual ~MissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

// Member names are inferred from their use.
class MissionConditionSneakFrom : public MissionCondition {
public:
    MissionConditionSneakFrom(Character *character, bool keepHighlight, bool checkSight);
    virtual ~MissionConditionSneakFrom();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    Character *character;
    int alertTime;
    bool detected;
    bool checkSight;
};

void MissionConditionSneakFrom::draw()
{
}

MissionConditionSneakFrom::MissionConditionSneakFrom(Character *character, bool keepHighlight, bool checkSight)
    : character(character), alertTime(0), detected(false), checkSight(checkSight)
{
    this->character->showHighlight(2);
    this->character->flags |= 0x20;
    CHudManager::displayOnMinimap(this->character, true, true);
    MenuMgr::getInstance()->AddTrackingSpot(this->character);
    if (!keepHighlight)
        this->character->showHighlight(-1);
}

MissionConditionSneakFrom::~MissionConditionSneakFrom()
{
    CHudManager::displayOnMinimap(character, false, true);
    character->flags &= ~0x20;
    MenuMgr::getInstance()->RemoveTrackingSpot(character);
    character->showHighlight(-1);
}

bool MissionConditionSneakFrom::evaluate(int elapsed)
{
    if (!character || character->isDead())
        return false;

    if (detected) {
        alertTime -= elapsed;
    } else {
        LevelObject *target = character->target;
        if (Player::s_player == target
            || (target && Player::s_player->getVehicle() == target)
            || (checkSight && character->canDetectTarget(Player::s_player)
                && character->canSeeTarget(Player::s_player))) {
            detected = true;
            alertTime = 2000;
        }
    }

    return !detected || alertTime > 0;
}

int MissionConditionSneakFrom::cause() const
{
    return 12511;
}
