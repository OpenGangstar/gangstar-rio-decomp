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

// The names of unused virtual functions are left out.
class LevelObject {
public:
#define SLOT(offset) virtual void unknownSlot##offset();
    SLOT(000) SLOT(004) SLOT(008) SLOT(00c) SLOT(010) SLOT(014) SLOT(018) SLOT(01c) SLOT(020) SLOT(024) SLOT(028)
    SLOT(02c) SLOT(030) SLOT(034) SLOT(038) SLOT(03c) SLOT(040) SLOT(044) SLOT(048) SLOT(04c) SLOT(050) SLOT(054)
    SLOT(058) SLOT(05c) SLOT(060) SLOT(064) SLOT(068)
    virtual vector3df GetPosition() const;
    SLOT(070) SLOT(074)
    virtual vector3df GetFront() const;
    SLOT(07c) SLOT(080) SLOT(084) SLOT(088) SLOT(08c) SLOT(090) SLOT(094) SLOT(098) SLOT(09c) SLOT(0a0) SLOT(0a4)
    SLOT(0a8) SLOT(0ac) SLOT(0b0) SLOT(0b4) SLOT(0b8) SLOT(0bc) SLOT(0c0) SLOT(0c4) SLOT(0c8) SLOT(0cc) SLOT(0d0)
    SLOT(0d4) SLOT(0d8) SLOT(0dc) SLOT(0e0) SLOT(0e4) SLOT(0e8) SLOT(0ec) SLOT(0f0) SLOT(0f4) SLOT(0f8)
    virtual void unknownSlot0fc();
    SLOT(100) SLOT(104) SLOT(108) SLOT(10c) SLOT(110) SLOT(114) SLOT(118) SLOT(11c) SLOT(120) SLOT(124) SLOT(128)
    SLOT(12c) SLOT(130) SLOT(134) SLOT(138) SLOT(13c) SLOT(140) SLOT(144) SLOT(148) SLOT(14c) SLOT(150) SLOT(154)
    SLOT(158) SLOT(15c) SLOT(160) SLOT(164) SLOT(168) SLOT(16c) SLOT(170) SLOT(174) SLOT(178)
    virtual AIController *getAIController();
#undef SLOT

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

class Character : public LevelObject {};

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
                driver->unknownSlot0fc();
        }
        if (addTab)
            object->unknownSlot0fc();
        if (shutdown && object->hasAIController())
            object->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
    }
}
