// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/missions/TaxiSideMission.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;

// Reference-counted libstdc++ string; only the parts used here.
template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        void _M_dispose(const Allocator &allocator);
    };

public:
    basic_string() : data(reinterpret_cast<C *>(_Rep::_S_empty_rep_storage) + sizeof(_Rep)) {}
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }

private:
    C *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
}

using glitch::core::vector3d;

class TriangleUID {
public:
    TriangleUID() : id(-1) {}
    TriangleUID(const TriangleUID &other) : id(other.id) {}

private:
    int id;
};

class Vehicle {
public:
    void mobilize();
    void immobilize();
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
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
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
    virtual vector3d<float> getPosition() const;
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
    virtual void hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual void getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual Vehicle *getVehicle();

    int unknown_04;
    unsigned int flags;
};

class Checkpoint : public LevelObject {
};

class Character;

class AnimationManager {
public:
    struct Clip {
        int unknown_00[8];
    };
};

class AIController;
class Weapon;

class Character : public LevelObject {
public:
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
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float x, float y);
    virtual bool isTargetable();
    virtual bool canDetect(LevelObject *object);
    virtual float getThreatFactor(LevelObject *object);
    virtual void openVehicleDoor(Vehicle *car);
    virtual void closeVehicleDoor(Vehicle *car);
    virtual void forceVehicleDoor(Vehicle *target, int door);
    virtual void startEnterVehicle(Vehicle *vehicle, int door);
    virtual void endEnterVehicle(Vehicle *vehicle, int door);
    virtual void startExitVehicle(Vehicle *vehicle);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle *vehicle);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle *vehicle);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void endThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void startPushOutOfVehicle(Vehicle *car, int);
    virtual void endPushOutOfVehicle(Vehicle *, int);
    virtual void onVehicleDespawn();
    virtual void setVehicle(Vehicle *vehicle, bool unknown_2);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool unknown1, Vehicle *vehicle, bool unknown2);
    virtual void triggerExitVehicle(bool unknown1, bool unknown2);

    void setAnimation(int animation, float speed, int unknown_3,
                      bool (*onEnd)(Character *, AnimationManager::Clip), bool unknown_5);
    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
    bool hasStateFlags(unsigned long long mask) const { return (stateFlags & mask) == mask; }

    unsigned char unknown_00c[1788];
    int aiState;
    unsigned char unknown_70c[428];
    unsigned long long stateFlags;
};

class NPC : public Character {
};

class Player : public Character {
public:
    static Player *s_player;
};

class SideMission {
public:
    SideMission() : unknown_04(0), level(0), unknown_0c(0), timer(0.0f), unknown_14(0), npc(0), active(false), state(0)
    {
    }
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
    bool fadeIn(int duration);
    bool fadeOut(int duration);
    void addNPC(int type, int model, vector3d<float> position, TriangleUID triangle);

    static void getRange(float &minimum, float &maximum, int level, int range1, int range2, int range3, int range4);
    static Checkpoint *addCheckpoint(int type, vector3d<float> origin, float minimum, float maximum,
                                     unsigned short unknown_5, TriangleUID &triangle);
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint *checkpoint);
    static void removeCheckpoint(Checkpoint *&checkpoint);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);

protected:
    int unknown_04;
    int level;
    int unknown_0c;
    float timer;
    int unknown_14;
    NPC *npc;
    bool active;
    int state;
    GameString unknown_24;
};

class TaxiSideMission : public SideMission {
public:
    TaxiSideMission();
    ~TaxiSideMission();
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
};

TaxiSideMission::TaxiSideMission()
{
    init();
    checkpoint = 0;
    active = false;
}

TaxiSideMission::~TaxiSideMission()
{
}

void TaxiSideMission::begin(vector3d<float> origin, int newLevel, int &time, float &money)
{
    active = true;
    level = newLevel;
    float minimum, maximum;
    getRange(minimum, maximum, newLevel, 300, 400, 600, 700);
    TriangleUID triangle;
    checkpoint = addCheckpoint(133, origin, minimum, maximum, 1, triangle);
    addNPC(-1, -1, checkpoint->getPosition(), triangle);
    time = -9999;
    money = 0.0f;
    state = 0;
}

bool TaxiSideMission::pickUp(vector3d<float> position, int &time, float &money, int)
{
    switch (state) {
    case 0:
        npc->setAnimation(221, 1.0f, 125, Character::onAnimationEnd, false);
        if (isInCheckpointRange(position, checkpoint)) {
            active = false;
            if (fadeOut(300)) {
                npc->aiState = 3;
                npc->setVehicle(Player::s_player->getVehicle(), false);
                removeCheckpoint(checkpoint);

                float minimum, maximum;
                getRange(minimum, maximum, level, 300, 400, 600, 700);
                TriangleUID triangle;
                checkpoint = addCheckpoint(100, position, minimum, maximum, 1, triangle);
                int travelTime = calculateTime(position, checkpoint->getPosition(), 120, level);
                float reward = calculateMoney(position, checkpoint->getPosition(), 100, level);
                time = travelTime;
                money += reward;
                state = 1;
            }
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

bool TaxiSideMission::dropOff(vector3d<float> position, int)
{
    switch (state) {
    case 0:
        if (checkpoint && isInCheckpointRange(position, checkpoint)) {
            Player::s_player->getVehicle()->immobilize();
            removeCheckpoint(checkpoint);
            state = 1;
        }
        break;
    case 1:
        npc->triggerExitVehicle(true, false);
        npc->flags |= 128;
        state = 2;
        break;
    case 2:
        if (!npc->hasStateFlags(256) || npc->aiState <= 0) {
            npc->setProperty(120, 0);
            Player::s_player->getVehicle()->mobilize();
            state = 0;
            return true;
        }
        break;
    }
    return false;
}

void TaxiSideMission::end()
{
}

void TaxiSideMission::clean()
{
    removeCheckpoint(checkpoint);
    if (npc) {
        if (npc->hasStateFlags(256) && npc->aiState > 0)
            npc->triggerExitVehicle(true, false);
        npc->flags |= 128;
        npc->setProperty(120, 0);
    }
}

int TaxiSideMission::getMoneyReward()
{
    return 3000;
}

int TaxiSideMission::getGoalMessage()
{
    return 12773;
}

int TaxiSideMission::getStartMessage()
{
    return 12772;
}

int TaxiSideMission::getEndMessage()
{
    return 12785;
}

int TaxiSideMission::getObj1Message()
{
    return 12774;
}

int TaxiSideMission::getObj2Message()
{
    return 12775;
}
