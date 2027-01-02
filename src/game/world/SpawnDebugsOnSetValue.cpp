// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// SpawnDebugs::onSetValue, which runs the buttons of the debug menu that spawns objects. It is kept apart from SpawnDebugs.cpp because
// the class there marks its destructor "used". Layouts are partial; names of fields, accessors and local helpers are inferred.
typedef __SIZE_TYPE__ size_t;

void CustomFree(void *memory, int hint);

namespace std {
template <class T> struct char_traits;
template <class T> class allocator;
template <class T, class Traits, class Allocator> class basic_string {
public:
    int compare(const T *text) const;

private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) == 0;
}
}

template <class T> class GameAllocator {};

namespace std {
template <class T, class Allocator = GameAllocator<T> > class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        if (first)
            CustomFree(first, 0);
    }
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }
    const T &operator[](size_t index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace glf {
namespace debugger {
class Tweakable {
public:
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

private:
    int unknown_04[20];
};
}
}

namespace glitch {
class IDevice;

namespace os {
class Randomizer {
public:
    static int rand();
};
}

namespace core {
template <class T> struct vector3d {
    vector3d operator+(const vector3d &other) const;
    vector3d operator*(T factor) const;

    T X, Y, Z;
};
}

namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);
};
}
}

typedef glitch::core::vector3d<float> vector3df;

struct TriangleUID {
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    // "used" is a stand-in for the callers in other files of the game: it makes GCC expand the operator late.
    // Without it the block order of the search differs.
    __attribute__((used)) bool operator==(const TriangleUID &other) const
    {
        return room == other.room && mesh == other.mesh && triangle == other.triangle;
    }

    union {
        unsigned int value;
        struct {
            unsigned short unknown : 1;
            unsigned short triangle : 15;
            unsigned short mesh : 3;
            unsigned short room : 13;
        };
    };
};

class Behavior;

class BehaviorManager {
public:
    static const Behavior *SHUTDOWN;
};

class AIController {
public:
    void setBehavior(const Behavior *behavior);
};

// The names of the fields are inferred.
struct Metatype {
    unsigned char unknown_00[24];
    unsigned long long flags; // bit 1: the object has an AI controller
    bool needsDriver;
};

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
class LevelObject;
class Rtti;
class Vehicle;
class Weapon;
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

    // The name is inferred.
    void setDespawnable(bool enabled)
    {
        if (enabled)
            flags |= 0x80;
        else
            flags &= ~0x80;
    }

    bool hasAIController() const { return metatype->flags & 2; }
    bool needsDriver() const { return metatype->needsDriver; }

    int unknown_04;
    unsigned int flags;
    unsigned char unknown_0c[64];
    const Metatype *metatype;
};

class Vehicle;
class NPC;

class Player : public LevelObject {
public:
    static Player *s_player;
};

class Character : public LevelObject {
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
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool);
    virtual void leaveCover(bool);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int);
    virtual int damageAbsorbtion(int);
    virtual void notifyAttacked(LevelObject *);
    virtual void addHealth(int, bool);
    virtual AIController *getAIController() const;
};

class GameObjectManager {
public:
    static GameObjectManager sGom;
    Character *spawnNPCInVehicle(Vehicle *vehicle, int metatype, NPC *npc);
};

class PhysicAttributes {
public:
    static TriangleUID GetTriangleFromPos(const vector3df &position, float &height);
};

struct SpawnPointInfo {
    unsigned char unknown_00[36];
    TriangleUID triangle;
    int unknown_28;
};

class SpawnPoint {
public:
    static LevelObject *spawn(int metatype);
};

class SpawnZone {
public:
    int ComputeLaneCount(TriangleUID triangle);
    vector3df GetMovingCarPos(const SpawnPointInfo &info, int lane);
    int Spawn(const SpawnPointInfo &info, const vector3df &position, int lane, int laneCount, bool cop);

    unsigned char unknown_00[136];
    int kind;
    int unknown_8c;
    unsigned char unknown_90[48];
    std::vector<SpawnPointInfo> points;
};

class SpawnMgr {
public:
    void GetVisibleSpawnZones(std::vector<SpawnZone *> &zones);
};

extern SpawnMgr gSpawnMgr;

// The names of the values follow the debug menu.
class SpawnDebugs : public glitch::debugger::CTweakable {
public:
    void activateSpawnType(int type);
    virtual ~SpawnDebugs() {}
    virtual void onSetValue(const std::string &name);

private:
    static void spawnCarAhead();

    glitch::IDevice *device;
    int other;
    int npc;
    int cop;
    int moto;
    int boat;
    int helicopter;
    int airplane;
    int car;
    int item;
    int gameObject;
    int activeType;
    bool shutdown;
    bool addOther;
    bool addNpc;
    bool addVehicle;
    bool addItem;
    bool addGameObject;
    bool canDespawnOther;
    bool canDespawnNpc;
    bool canDespawnVehicle;
    bool canDespawnItem;
    bool canDespawnGameObject;
    bool spawnNpcInVehicle;
    bool activeSpawn;
};

// Spawns a car on the spawn point 5 m ahead of the player. The name is inferred.
inline void SpawnDebugs::spawnCarAhead()
{
    float height = 0.0f;
    const vector3df position = Player::s_player->GetPosition();
    const vector3df front = Player::s_player->GetFront();
    const vector3df offset = front * 500.0f;
    const vector3df target = position + offset;
    const TriangleUID triangle = PhysicAttributes::GetTriangleFromPos(target, height);
    std::vector<SpawnZone *> zones;
    gSpawnMgr.GetVisibleSpawnZones(zones);
    bool spawned = false;
    for (size_t i = 0; i < zones.size(); ++i) {
        SpawnZone *zone = zones[i];
        const bool road = zone->kind == 1 && zone->unknown_8c == 1; // The name is inferred.
        if (road) {
            const int pointCount = zone->points.size();
            for (int j = 0; j != pointCount; ++j) {
                const SpawnPointInfo &info = zone->points[j];
                if (triangle == info.triangle) {
                    const int laneCount = zone->ComputeLaneCount(info.triangle);
                    const int lane = glitch::os::Randomizer::rand() % laneCount + 1;
                    zone->Spawn(info, zone->GetMovingCarPos(info, lane), lane, laneCount, false);
                    spawned = true;
                    break;
                }
            }
            if (spawned)
                break;
        }
    }
}

void SpawnDebugs::onSetValue(const std::string &name)
{
    bool addTab = false;
    bool canDespawn = true;
    LevelObject *object = 0;
    if (name == "Spawn NPC") {
        object = SpawnPoint::spawn(npc);
        addTab = addNpc;
        canDespawn = canDespawnNpc;
    }
    if (name == "Spawn cop") {
        object = SpawnPoint::spawn(cop);
        addTab = addNpc;
        canDespawn = canDespawnNpc;
    } else if (name == "Spawn Moto") {
        object = SpawnPoint::spawn(moto);
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Boat") {
        object = SpawnPoint::spawn(boat);
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Helicopter") {
        object = SpawnPoint::spawn(helicopter);
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Airplane") {
        object = SpawnPoint::spawn(airplane);
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Car") {
        if (!activeSpawn)
            object = SpawnPoint::spawn(car);
        else
            spawnCarAhead();
        addTab = addVehicle;
        canDespawn = canDespawnVehicle;
    } else if (name == "Spawn Item") {
        object = SpawnPoint::spawn(item);
        addTab = addItem;
        canDespawn = canDespawnItem;
    } else if (name == "Spawn GO") {
        object = SpawnPoint::spawn(gameObject);
        addTab = addGameObject;
        canDespawn = canDespawnGameObject;
    } else if (name == "Spawn Other") {
        object = SpawnPoint::spawn(other);
        addTab = addOther;
        canDespawn = canDespawnOther;
    } else if (name == "spawnType") {
        activateSpawnType(activeType);
    }
    if (object) {
        object->setDespawnable(canDespawn);
        if (object->needsDriver() && spawnNpcInVehicle) {
            Character *driver
                = GameObjectManager::sGom.spawnNPCInVehicle(reinterpret_cast<Vehicle *>(object), -1, 0);
            driver->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
            driver->setDespawnable(canDespawn);
            if (addTab)
                driver->addToDebugger();
        }
        if (addTab)
            object->addToDebugger();
        if (shutdown && object->hasAIController())
            static_cast<Character *>(object)->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
    }
}
