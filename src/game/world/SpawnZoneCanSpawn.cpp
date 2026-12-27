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

// Only the called positions of the virtual table are known.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual void unknownSlot44();
    virtual void unknownSlot48();
    virtual void unknownSlot4c();
    virtual void unknownSlot50();
    virtual void unknownSlot54();
    virtual void unknownSlot58();
    virtual void unknownSlot5c();
    virtual void unknownSlot60();
    virtual void unknownSlot64();
    virtual void unknownSlot68();
    virtual vector3df getPosition() const;
    virtual void unknownSlot70();
    virtual void unknownSlot74();
    virtual vector3df getForward() const;
    virtual void unknownSlot7c();
    virtual void unknownSlot80();
    virtual void unknownSlot84();
    virtual void unknownSlot88();
    virtual void unknownSlot8c();
    virtual void unknownSlot90();
    virtual void unknownSlot94();
    virtual void unknownSlot98();
    virtual void unknownSlot9c();
    virtual float getSpeed() const;
    virtual void unknownSlota4();
    virtual void unknownSlota8();
    virtual void unknownSlotac();
    virtual void unknownSlotb0();
    virtual void unknownSlotb4();
    virtual void unknownSlotb8();
    virtual void unknownSlotbc();
    virtual void unknownSlotc0();
    virtual void unknownSlotc4();
    virtual void unknownSlotc8();
    virtual void unknownSlotcc();
    virtual void unknownSlotd0();
    virtual void unknownSlotd4();
    virtual void unknownSlotd8();
    virtual void unknownSlotdc();
    virtual void unknownSlote0();
    virtual void unknownSlote4();
    virtual void unknownSlote8();
    virtual void unknownSlotec();
    virtual void unknownSlotf0();
    virtual void unknownSlotf4();
    virtual void unknownSlotf8();
    virtual void unknownSlotfc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
    virtual Vehicle *getVehicle() const;

    unsigned char unknown_04[32];
    void *sceneNode;
    unsigned char unknown_28[40];
    int metatype;
    unsigned char unknown_54[52];
};

class Player : public LevelObject {
public:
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
    const vector3df targetFront = target->getForward().normalize();
    const vector3df front = GetFront(info).normalize();
    if (gSpawnMgr.chasedVehicle && gSpawnMgr.chasedVehicle->sceneNode) {
        if (gSpawnMgr.chasedVehicle->getForward().normalize().dotProduct(front) > -0.9756293f)
            return false;
    }
    const vector3df &relativeSpeed = front * initialSpeed - targetFront * target->getSpeed();
    const vector3df offset = position - target->getPosition();
    const bool closing = offset.dotProduct(relativeSpeed) <= 0.0f;
    if (player->getVehicle())
        return closing;

    vector3df direction = position - target->getPosition();
    direction.Z = 0.0f;
    direction.normalize();
    vector3df forward = target->getForward();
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
