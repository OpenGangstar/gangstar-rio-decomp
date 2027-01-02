// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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
class CTweakable {
public:
    virtual ~CTweakable();
    virtual const char *GetInstanceName() const;

private:
    int unknown_04[20];
};
}
}

typedef glitch::core::vector3d<float> vector3df;

// The offline copies that these instances keep make GCC expand the calls late, which gives the block order of retail.
template <class Flag> inline bool isTrue(Flag value)
{
    return value;
}
template bool isTrue<bool>(bool);

struct TriangleUID {
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    template <class Id> bool isSame(const Id &other) const
    {
        if (room != other.room)
            return false;
        return mesh == other.mesh && triangle == other.triangle;
    }

    union {
        unsigned int value;
        struct {
            unsigned int unknown : 1;
            unsigned int triangle : 15;
            unsigned int mesh : 3;
            unsigned int room : 13;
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
    template <class Flag> void setDespawnable(Flag enabled)
    {
        if (enabled)
            flags |= 0x80;
        else
            flags &= ~0x80;
    }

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
    virtual void onSetValue(const std::string &name);

private:
    template <class Point> static void spawnCarAhead();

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
template <class Point> inline void SpawnDebugs::spawnCarAhead()
{
    float height = 0.0f;
    const vector3df position = Player::s_player->GetPosition();
    const vector3df front = Player::s_player->GetFront();
    const vector3df offset = front * 500.0f;
    const vector3df target = position + offset;
    const TriangleUID triangle = PhysicAttributes::GetTriangleFromPos(target, height);
    std::vector<SpawnZone *> zones;
    gSpawnMgr.GetVisibleSpawnZones(zones);
    const size_t zoneCount = zones.size();
    for (size_t i = 0; i < zoneCount; ++i) {
        SpawnZone *zone = zones[i];
        if (zone->kind == 1 && __builtin_expect(zone->unknown_8c == 1, 1)) {
            const size_t pointCount = zone->points.size();
            for (size_t j = 0; j < pointCount; ++j) {
                const SpawnPointInfo &info = zone->points[j];
                if (triangle.isSame(info.triangle)) {
                    const int laneCount = zone->ComputeLaneCount(info.triangle);
                    const int lane = glitch::os::Randomizer::rand() % laneCount + 1;
                    zone->Spawn(info, zone->GetMovingCarPos(info, lane), lane, laneCount, false);
                    goto done;
                }
            }
        }
    }
done:;
}

template bool TriangleUID::isSame<TriangleUID>(const TriangleUID &) const;

// NONMATCHING: 1,492 bytes, the right size and block order; 126 words differ, the first at +0x4, all of them registers and
// spill slots that follow from the loops of spawnCarAhead(). Retail keeps the global offset table in r6 there and spills
// the start of the zone list. Tried: forms of isSame(), other places for the loop variables and the count, int counters,
// a flag or a return instead of goto, a named start position, explicit instances of the vectors' members and of
// spawnCarAhead(). All attempts for this function are used up.
// Round 12: a scratch copy against the original libstdc++ 4.4.3 headers gives 1,492 bytes and 151 different words.
// Round 13, three attempts: 25 and 36 forms of the loop counters and counts (signed, unsigned and with casts in the
// comparison; 1,492 to 1,500 bytes) and 48 forms of the conditions in the loops (1,424 to 1,508 bytes). None is better.
// The difference at +0x4 is only the register of `name` (sl in retail, r9 here). Retail spills the list start, the count
// and half of the triangle; here the start and the count get registers and the global offset table is spilled.
// Round 15, four attempts: 48 forms of the two tests on the zone and of isSame() (helpers expanded early and late, local
// bools), 36 single changes (extern template on the vectors' members, loop headers, hints), 48 forms with isTrue() around
// the tests, and 40 with a late comparison helper and hints. None has fewer words. The cause is the estimated frequency of
// the outer loop (1299) against the inner one (1105): a hint that one of the two tests holds makes GCC spill the list start
// and the count as in retail (1,500 bytes, 74 lines), but then it also spills the global offset table. Retail's estimate
// for the two tests lies between 28 % each and that.
// Round 16, three attempts. The only loop that could be missing is the one that destroys the elements of the zone list,
// which leaves no code for pointers: with it 151 words differ, as with the original library headers, because its estimate
// stays at a tenth of the entry. 48 combinations of estimates for the two tests (28, 50 and 97 %) with and without it give
// 1,488 to 1,500 bytes. A diagnosis with empty loops of one to four levels, before the tests, behind them or in
// spawnCarAhead(), gives 1,420 to 1,508 bytes, so a hotter block elsewhere is not the cause.
// Later round (worker w15, round 25), six attempts; the code now has 1,492 bytes and 119 different words (126 before).
// Cause of the difference at +0x4: retail keeps the global offset table in r6 through both loops and spills the start of the
// list, the count, `object`, `this`, the constant of the division and the lower half of the triangle. Then the loop counter gets
// r9, where the zero of the last comparison already is, and `name` gets sl. Two estimates decide this. With && in isSame() each
// of its tests counts 50 % instead of 61 %, so the last half is used less and is spilled instead of the table. The tests of the
// zone must pass more often than 28 % each: the hint on unknown_8c is fitted and stands for a form that is not known.
// With both, the set of spilled values is that of retail. Still different: the counter is in fp and the zone in r9, so `name`
// stays in r9, and the end of the outer loop is placed inside it. Without isTrue() around the test of `kind` the block order is
// also that of retail, but the counter goes to r0 (1,496 bytes). Tried with these: 49 loop headers, 30 forms of the zone test
// without a hint, 32 pairs of hints, and 36 helpers with one hint. A late helper with && and a hint puts `name` in sl as in
// retail, with 1,476 bytes; that form was found last and is the place to continue.
// Round 23 of w12, six attempts; the code now has 1,492 bytes and 114 different words (119 before), with an early return for the
// room in isSame() and without isTrue() around the test of `kind`. The outer loop is laid out as in retail.
// The IRA dump shows what is left. In retail the lower half of the triangle is in memory in the outer loop and has a register (r7)
// in the inner one only, and the two temporaries of the first comparison share sl with the mask of the last one.
// - Without isTrue() and with && alone in isSame(): 1,496 bytes and the whole block order of retail. In the inner loop a register for
//   the lower half is worth -10, so it stays in memory by a hair. With the early return it is worth 170, but it is coloured last.
// - 36 forms of isSame() on that base, expanded early and late: two or three early returns spill the global offset table instead.
// - With isTrue() and the early return for the room: 1,484 bytes, but here the lower half has its register in the inner loop only and
//   the temporaries share sl, as in retail. Left are r5 and r7 exchanged, r9 and fp exchanged, and the end of the outer loop
//   inside it. The estimate for the test of `kind` must lie between the two forms; this is the place to continue.
// - Retail compares counter with count, and here the count comes first. A late helper for size() stays a call, because the block is
//   cold. Signed counts give the same code.
// Round 24 of w12, six attempts; the code is unchanged, because no form has fewer different words at the right size.
// The 1,484-byte form lacks a `mov` and a branch. The `mov r5, r3` at +0x370 is the register allocator's move of the middle byte at
// the border of the loop. The branch belongs to the end of the outer loop, which retail places before its body. Both follow from
// the estimates, so no statement is missing.
// - With `zones.size()` and `zone->points.size()` in the two loop headers both compare the counter with the count, as in retail, and
//   the `mov` is there. The size() in the inner header is what turns the comparison in the outer loop.
// - With these headers, && alone in isSame() and the code's test of the zone: 1,496 bytes and retail's order of instructions in both
//   loops. Left are one word, because the lower half is loaded inside the inner loop (+0x430) and not before it, and registers: the
//   temporaries of the first comparison have r7 in place of sl, and the counter of the outer loop has ip in place of r9. This is
//   the place to continue.
// - 36 forms with `continue`: it does not change the estimates. 48 pairs of zone tests and forms of isSame() with the new headers:
//   with isTrue() around a test of the zone the hint has no effect. 50 pairs of loop headers.
// - Single forms: `return` in place of `goto` gives 1,504 bytes; isSame() expanded early with the new headers 1,488.
// Round 25 of w12, six attempts, all single forms; none has the right size, so none was searched. The code is unchanged.
// The extra load in the 1,496-byte form is the lower half of `triangle`, which has a stack slot in both. Retail loads it once in front
// of the inner loop (+0x3d8), ours loads it at each use (+0x430). So it is not a second read in the source: a register in the inner
// loop is worth -190 to the allocator here and must be worth more than 0. It depends on how often the third comparison is reached,
// against how often the inner loop is entered.
// - a `switch` on `kind` in place of the hint: the inner loop is entered too rarely and the global offset table is spilled (1,508).
// - isTrue() around the test of `kind`, size() in the outer header only and the early return for the room: 1,484 bytes, but `name` has
//   sl, the lower half has a register in the inner loop only and the temporaries share sl, all as in retail.
// - the two tests of the zone in a late helper with an early return: 1,476.
// - the inner loop as a function of one zone that returns whether it spawned: 1,500 expanded early, 1,496 with named counts and the
//   early return for the room; kept as a late helper it stays a call (1,220).
void SpawnDebugs::onSetValue(const std::string &name)
{
    LevelObject *object = 0;
    bool canDespawn = true;
    bool addTab = false;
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
        if (!isTrue(activeSpawn))
            object = SpawnPoint::spawn(car);
        else
            spawnCarAhead<SpawnPointInfo>();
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
        if (isTrue(object->metatype->needsDriver) && isTrue(spawnNpcInVehicle)) {
            Character *driver
                = GameObjectManager::sGom.spawnNPCInVehicle(reinterpret_cast<Vehicle *>(object), -1, 0);
            driver->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
            driver->setDespawnable(canDespawn);
            if (isTrue(addTab))
                driver->unknownSlot0fc();
        }
        if (isTrue(addTab))
            object->unknownSlot0fc();
        if (isTrue(shutdown) && object->metatype->flags & 2)
            object->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
    }
}
