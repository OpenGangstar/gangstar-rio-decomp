// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/missions/AmbulanceSideMission.cpp; the
// layout, constants and logic below follow Rio.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
namespace glitch { namespace core {
template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
} }

using glitch::core::vector3d;

void CustomFree(void *memory, int hint);

class GameAllocatorBase {};
template <class T> class GameAllocator : public GameAllocatorBase {
public:
    GameAllocator() {}
    ~GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep()._M_refdata()) {}
    ~basic_string() { ((_Rep *)data - 1)->_M_dispose(Allocator()); }

private:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *(_Rep *)_S_empty_rep_storage; }

        T *_M_refdata() { return (T *)(this + 1); }
        void _M_dispose(const Allocator &allocator);

        unsigned int length;
        unsigned int capacity;
        int references;
    };

    T *data;
};

// The element destructors are trivial here, so only the storage is released.
template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        if (first)
            CustomFree(first, 0);
    }

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace scene {
class ISceneNode;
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
    virtual vector3d<float> GetPosition() const;
};

class Checkpoint : public LevelObject {
};

typedef std::vector<Checkpoint *, GameAllocator<Checkpoint *> > CheckpointVector;

class Behavior;

class BehaviorManager {
public:
    static const Behavior *DIE;
};

class AIController {
public:
    void setBehavior(const Behavior *behavior);
};

class BoundingBox;
class Character;
class Vector3;
class Vehicle;
class Weapon;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
}
namespace video {
class IVideoDriver;
}
}

class Character : public LevelObject {
public:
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
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int damage);
    virtual int damageAbsorbtion(int damage);
    virtual void notifyAttacked(LevelObject *attacker);
    virtual void addHealth(int amount, bool unknown);
    virtual AIController *getAIController();  // name inferred

    void setHealth(int health);
};

class NPC : public Character {
};

class TriangleUID {
public:
    explicit TriangleUID(int id) : id(id) {}
    TriangleUID(const TriangleUID &other) : id(other.id) {}

private:
    int id;
};

class SideMission {
public:
    SideMission()
        : unknown_04(0), level(0), unknown_0c(0), timer(0.0f), unknown_14(0), npc(0), active(false), state(0)
    {
    }
    ~SideMission() {}
    // Every virtual is pure, so SideMission has no key function.
    virtual void begin(vector3d<float> origin, int newLevel, int &time, float &money) = 0;
    virtual bool pickUp(vector3d<float> position, int &time, float &money, int elapsed) = 0;
    virtual bool dropOff(vector3d<float> position, int elapsed) = 0;
    virtual void end() = 0;
    virtual void clean() = 0;
    virtual int getMoneyReward() = 0;
    virtual int getGoalMessage() = 0;
    virtual int getStartMessage() = 0;
    virtual int getEndMessage() = 0;
    virtual int getObj1Message() = 0;
    virtual int getObj2Message() = 0;

    void init();
    static void getRange(float &minDistance, float &maxDistance, int level, int range1, int range2, int range3,
                         int range4);
    void addNPC(int type, int model, vector3d<float> position, TriangleUID triangle);
    void removeNPC();
    static Checkpoint *addCheckpoint(int metatype, vector3d<float> origin, float minDistance, float maxDistance,
                                     unsigned short unknown, TriangleUID &triangle);
    static void removeCheckpoint(Checkpoint *&checkpoint);
    static Checkpoint *pickRandomCheckpoint(CheckpointVector &checkpoints);
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint *checkpoint);
    static void getCheckpoints(int type, CheckpointVector &checkpoints);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);
    bool fadeOut(int duration);
    bool fadeIn(int duration);

protected:
    int unknown_04;
    int level;
    int unknown_0c;
    float timer;
    int unknown_14;
    NPC *npc;
    bool active;
    int state;  // 0 while fading out, 1 while fading in
    GameString unknown_24;
};

class AmbulanceSideMission : public SideMission {
public:
    AmbulanceSideMission();
    ~AmbulanceSideMission();
    virtual void begin(vector3d<float> origin, int newLevel, int &time, float &money);
    virtual bool pickUp(vector3d<float> position, int &time, float &money, int elapsed);
    virtual bool dropOff(vector3d<float> position, int elapsed);
    virtual void end();
    virtual void clean();
    virtual int getMoneyReward();
    virtual int getGoalMessage();
    virtual int getStartMessage();
    virtual int getEndMessage();
    virtual int getObj1Message();
    virtual int getObj2Message();

private:
    Checkpoint *checkpoint;
    CheckpointVector hospitals;
};

AmbulanceSideMission::AmbulanceSideMission()
{
    init();
    checkpoint = 0;
    active = false;
    getCheckpoints(101, hospitals);
}

AmbulanceSideMission::~AmbulanceSideMission()
{
}

void AmbulanceSideMission::begin(vector3d<float> origin, int newLevel, int &time, float &money)
{
    level = newLevel;
    active = false;
    float minDistance;
    float maxDistance;
    getRange(minDistance, maxDistance, newLevel, 300, 400, 600, 700);
    TriangleUID triangle(-1);
    checkpoint = addCheckpoint(133, origin, minDistance, maxDistance, 1, triangle);
    addNPC(-1, -1, checkpoint->GetPosition(), triangle);
    npc->getAIController()->setBehavior(BehaviorManager::DIE);
    npc->setHealth(0);
    npc->die(0, 0);
    time = -9999;
    money = 0.0f;
    state = 0;
}

// Fades out at the patient, replaces the patient by a random hospital, and fades back in.
// Returns true when that is done.
bool AmbulanceSideMission::pickUp(vector3d<float> position, int &time, float &money, int)
{
    switch (state) {
    case 0:
        if (isInCheckpointRange(position, checkpoint) && fadeOut(300)) {
            removeNPC();
            removeCheckpoint(checkpoint);
            checkpoint = pickRandomCheckpoint(hospitals);
            int travelTime = calculateTime(position, checkpoint->GetPosition(), 100, level);
            float reward = calculateMoney(position, checkpoint->GetPosition(), 75, level);
            time = travelTime;
            money += reward;
            state = 1;
        }
        break;
    case 1:
        if (fadeIn(300)) {
            state = 0;
            return true;
        }
        break;
    }
    return false;
}

// Fades out and in again at the hospital. Returns true when that is done.
bool AmbulanceSideMission::dropOff(vector3d<float> position, int)
{
    if (checkpoint && isInCheckpointRange(position, checkpoint)) {
        if (state == 0) {
            if (fadeOut(300))
                state = 1;
        } else if (state == 1) {
            if (fadeIn(300)) {
                removeCheckpoint(checkpoint);
                state = 0;
                return true;
            }
        }
    }
    return false;
}

void AmbulanceSideMission::end()
{
}

void AmbulanceSideMission::clean()
{
    removeCheckpoint(checkpoint);
    if (npc)
        removeNPC();
}

int AmbulanceSideMission::getMoneyReward()
{
    return 2000;
}

int AmbulanceSideMission::getGoalMessage()
{
    return 12777;
}

int AmbulanceSideMission::getStartMessage()
{
    return 12776;
}

int AmbulanceSideMission::getEndMessage()
{
    return 12786;
}

int AmbulanceSideMission::getObj1Message()
{
    return 12778;
}

int AmbulanceSideMission::getObj2Message()
{
    return 12779;
}
