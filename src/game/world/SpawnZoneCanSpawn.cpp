// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// SpawnZone::canSpawn at 0x4c3f88. The explicit instance of getDistanceFrom keeps an offline copy, so that its calls are
// expanded late; this decides the operand order of the two distance comparisons.
// Adapted from the Miami Vindication function in SpawnPoint.cpp; Rio gets the position and the
// lane from the caller and adds the tests at the end. Partial layouts; members without a retail accessor have inferred
// names.
extern "C" int abs(int value) throw();

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d operator-(const vector3d &other) const;
    vector3d operator*(T factor) const;
    vector3d &normalize();
    T getLength() const;
    // The name is inferred.
    T getDistanceFrom(const vector3d &other) const
    {
        return (vector3d(*this) -= other).getLength();
    }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

namespace SpawnType {
enum Enum { TYPE_0 }; // the name of the enumerator is inferred
}

struct Rtti;
class Vehicle;

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
}

namespace collada {
class CColladaFactory;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObjectBasic;
}

class Character;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
    virtual void SetPosition(const vector3df &);
    virtual void SetRotation(const vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    unsigned char unknown_04[32];
    void *sceneNode;
    unsigned char unknown_28[40];
    int metatype;
    unsigned char unknown_54[52];
};

class Player : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;
    static Player *s_player;
};

class Vehicle : public LevelObject {
public:
    static float getSpawnInitialSpeed(int lane, int laneCount, int speed);
};

struct SpawnPointInfo {
    int unknown_00;
    vector3df position;
    float rotation[4];
    LevelObject *owner;
};

struct SpawnInfo {
    bool isInRange(const vector3df &position) const;

    float getMinDistance() const { return minDistance; }
    float getMaxDistance() const { return maxDistance; }

    int unknown_00;
    SpawnType::Enum type;
    int unknown_08;
    float minDistance;
    float maxDistance;
    unsigned char unknown_14[8];
    vector3df innerCenter;
    vector3df outerCenter;
};

class SpawnMgr {
public:
    bool IsForceRespawn();

    unsigned char unknown_00[144];
    Vehicle *chasedVehicle;
};

extern SpawnMgr gSpawnMgr;

class SpawnPoint : public LevelObject {
public:
    bool hasCloseNeighbors(const vector3df &position, SpawnType::Enum type, const LevelObject *ignored) const;

    int kind;
    unsigned int subkind;
    SpawnInfo *spawnInfo;
};

class SpawnZone : public SpawnPoint {
public:
    bool canSpawn(const SpawnPointInfo &info, const vector3df &position, int lane, int laneCount) const;
    vector3df GetFront(const SpawnPointInfo &info) const;
};

template float glitch::core::vector3d<float>::getDistanceFrom(const vector3df &) const;
// Inferred: an inline test, because retail reads the spawn information once here and again after it, and places the
// two differences behind the other local values.
inline bool SpawnInfo::isInRange(const vector3df &position) const
{
    const vector3df levelled(position.X, position.Y, innerCenter.Z);
    if (abs(static_cast<int>(innerCenter.Z - position.Z)) >= 3000.0f)
        return false;
    const float innerDistance = innerCenter.getDistanceFrom(levelled);
    const float outerDistance = outerCenter.getDistanceFrom(levelled);
    if (maxDistance < outerDistance)
        return false;
    if (minDistance > innerDistance && !gSpawnMgr.IsForceRespawn())
        return false;
    return true;
}

// Tests the heights, the distances to the centers and, for moving cars, whether the new car would close in on the
// player.
bool SpawnZone::canSpawn(const SpawnPointInfo &info, const vector3df &position, int lane, int laneCount) const
{
    if (info.owner) {
        if (info.owner->metatype == 437)
            return false;
        switch (info.owner->metatype) {
        case 423:
        case 425:
            return false;
        }
    }
    if (!spawnInfo->isInRange(position))
        return false;
    if (hasCloseNeighbors(position, spawnInfo->type, 0))
        return false;
    if (kind != 1 || subkind > 1)
        return true;

    const float initialSpeed = Vehicle::getSpawnInitialSpeed(lane, laneCount, 120);
    Player *const player = Player::s_player;
    LevelObject *target = player;
    if (player->getVehicle())
        target = player->getVehicle();
    const vector3df targetFront = target->GetFront().normalize();
    const vector3df front = GetFront(info).normalize();
    if (gSpawnMgr.chasedVehicle && gSpawnMgr.chasedVehicle->sceneNode) {
        if (gSpawnMgr.chasedVehicle->GetFront().normalize().dotProduct(front) > -0.9756293f)
            return false;
    }
    const vector3df &relativeSpeed = front * initialSpeed - targetFront * target->getSpeed();
    const vector3df offset = position - target->GetPosition();
    const bool closing = offset.dotProduct(relativeSpeed) <= 0.0f;
    if (player->getVehicle())
        return closing;

    vector3df direction = position - target->GetPosition();
    direction.Z = 0.0f;
    direction.normalize();
    vector3df forward = target->GetFront();
    forward.Z = 0.0f;
    forward.normalize();
    if (!(abs(static_cast<int>(forward.dotProduct(direction))) < 0.7f))
        return closing;

    vector3df opposite = GetFront(info);
    opposite.Y = -opposite.Y;
    opposite.Z = 0.0f;
    opposite.normalize();
    return opposite.dotProduct(direction) > 0.0f;
}
