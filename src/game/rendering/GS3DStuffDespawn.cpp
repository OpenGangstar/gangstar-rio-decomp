// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::checkForDespawn, after gangstar-mv-decomp and gangstar-wch-decomp, src/game/rendering/GS3DStuff.cpp.
// The class views are partial; unknown slots follow the retail vtables. Rio keeps rented vehicles near their parking
// place and never disables objects of the list s_loH.
//
// What the exact code depends on. The names and the split into small functions are inferred; "used" and the repeated null
// tests are fitted, and stand for a larger unit whose other callers delay the expansions in the same way.
// - GCC estimates the branches between two rounds of inlining. A call that is still there makes its block rare
//   (29 percent), and a block with a frequency below 10 computes a table index with mla instead of shifts.
// - getType() and getPassenger() are expanded in the second round. Their bodies are slightly larger than a call, so the
//   first round leaves them. Both have a constant argument in every call (&sGom, the index 0), so GCC makes a copy for
//   it if one caller is hot. Nothing else needs the copy, so the unit does not grow when GCC expands it, and GCC then
//   expands rare calls too. Without the hot caller in isCop() the calls for boats and helicopters would stay calls.
// - A null test in front of getType() in isCop() and isOfCategory() stands between the branch and the call. So the
//   branch in front keeps its own estimate. The tests themselves disappear later.
// - GCC puts the operand with the lower SSA number first in a compare. Values of inlined functions get higher numbers
//   than those of this function: hence isExploded() for the compares with stealVehicle and lastUsedVehicle (+0x32c,
//   +0x338), and getDespawnDistanceSQ() for the compare at +0x49c.
// - "object == player->stealVehicle" in front of "return object" would let GCC return the loaded pointer, so the
//   compares use the vehicle.
namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d &other) const;
    T getLength() const;
    T getDistanceFromSQ(const vector3d &other) const;

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

namespace std {
template <class T>
class vector {
public:
    unsigned int size() const { return last - first; }
    bool empty() const { return first == last; }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

// The kinds of objects that this file tells apart; the names are inferred.
enum ObjectCategory { CATEGORY_CAR = 4, CATEGORY_BIKE = 5, CATEGORY_BOAT = 6, CATEGORY_HELICOPTER = 7 };
enum ObjectKind { OBJECT_KIND_CHARACTER = 10, OBJECT_KIND_ALWAYS_DISABLED = 20 };

struct ObjectType {
    unsigned char unknown_00[16];
    int kind;
    unsigned char unknown_14[12];
    bool isVehicle;
};

class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual bool unknown_68() const;
    virtual vector3df getPosition() const;
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual bool isDead() const;
    bool isActor() const;
    bool isEnabled() const;

    unsigned char unknownData_04[4];
    unsigned int objectFlags;
    unsigned char unknownData_0c[64];
    ObjectType *type;
    int metatype;
};

class Vehicle;

class Character : public LevelObject {
public:
    bool hasEitherFlag() const { return hasFlag(0x80000000ULL) || hasFlag(0x100000000ULL); }
    bool hasFlag(unsigned long long flag) const { return (flags & flag) == flag; }

    unsigned char unknownData_54[1564];
    unsigned int unknown_670;
    unsigned char unknown_674[105];
    bool unknown_6dd;
    unsigned char unknown_6de[146];
    Vehicle *stealVehicle;
    unsigned char unknown_774[200];
    Vehicle *moveTarget;
    unsigned char unknown_840[68];
    LevelObject *vehicle;
    unsigned char unknown_888[48];
    unsigned long long flags;
};

class SpawnPoint {
public:
    float GetOuterRadiusSQSpawn() const;
};

class Player : public Character {
public:
    LevelObject *getRentedCar() const { return reinterpret_cast<LevelObject *>(rentedCar); }
    LevelObject *getRentedBoat() const { return reinterpret_cast<LevelObject *>(rentedBoat); }
    LevelObject *getRentedAir() const { return reinterpret_cast<LevelObject *>(rentedAir); }
    LevelObject *getMoveTarget() const { return reinterpret_cast<LevelObject *>(moveTarget); }
    static Player *s_player;

    unsigned char unknown_8c0[716];
    Vehicle *lastUsedVehicle;
    unsigned char unknown_b90[348];
    SpawnPoint *safehouseCarPlace;
    SpawnPoint *safehouseBoatPlace;
    SpawnPoint *safehouseAirPlace;
    unsigned char unknown_cf8[4];
    LevelObject *rentedCar;
    LevelObject *rentedBoat;
    LevelObject *rentedAir;
};

class Vehicle : public LevelObject {
public:
    Character *getDriver() const { return passengerCount > 0 ? passengers[0] : 0; }
    // The name is inferred, and "used" is fitted: see above.
    __attribute__((used)) Character *getPassenger(int index) const
    {
        return index >= 0 && index < passengerCount ? passengers[index] : 0;
    }

    unsigned char unknownData_54[148];
    bool unknown_e8;
    unsigned char unknown_e9[1019];
    LevelObject *attached;
    unsigned char unknown_4e8[133];
    bool isExploded() const { return exploded; }
    bool exploded;
    unsigned char unknown_56e[610];
    int passengerCount;
    unsigned char unknown_7d4[8];
    Character **passengers;
};

class GameObjectManager {
public:
    LevelObject *disable(LevelObject *object, bool unknown);
    static bool isAirplane(int metatype);
    static bool isCar(int metatype) { return sGom.types[metatype].category == CATEGORY_CAR; }
    static bool isBike(int metatype)
    {
        if (sGom.types[metatype].category == CATEGORY_BIKE)
            return true;
        return metatype == 5;
    }
    // Whether objects of this metatype share the police force's knowledge.
    static bool isCop(const LevelObject *object)
    {
        if (!object)
            return false;
        const Type &type = *sGom.getType(object);
        return type.groups != type.groupsEnd && *type.groups >= 0;
    }

    static GameObjectManager sGom;

    struct Type {
        unsigned char unknown_00[16];
        int category;
        unsigned char unknown_14[16];
        int *groups;
        int *groupsEnd;
        int *groupsLimit;
        unsigned char unknown_30[8];
    };

    unsigned char unknown_00[16];
    Type *types;

    // The name is inferred. "used" and the second test are fitted: see above.
    __attribute__((used)) const Type *getType(const LevelObject *object) const
    {
        if (!object)
            return 0;
        return &types[object ? object->metatype : 0];
    }
};

class SpawnMgr {
public:
    const vector3df &GetOuterSpawnCenterCar();
    const vector3df &GetOuterSpawnCenterCiv();
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();

    int unknown_00;
    int level;
};

extern SpawnMgr gSpawnMgr;
extern std::vector<LevelObject *> s_loH;

class GS3DStuff {
public:
    LevelObject *checkForDespawn(LevelObject *object);

    static GameObjectManager *gom;
};

// Whether an object is of a category of the object manager.
static inline bool isOfCategory(const LevelObject *object, int category)
{
    if (!object)
        return false;
    if (GameObjectManager::sGom.getType(object)->category == category)
        return true;
    return false;
}

static inline bool isExploded(const LevelObject *object)
{
    return static_cast<const Vehicle *>(object)->isExploded();
}

// The squared distance from which objects are disabled.
static inline float getDespawnDistanceSQ(const LevelObject *object)
{
    return object->type->isVehicle ? 36000000.0f : 9000000.0f;
}

// Whether the driver keeps a vehicle in the world. The name is inferred.
static inline bool isDriverNeeded(const Vehicle *vehicle)
{
    if (vehicle->getDriver()) {
        if (vehicle->getPassenger(0)->isActor() && !(vehicle->getPassenger(0)->objectFlags & 0x800))
            return true;
        if (vehicle->getPassenger(0)->hasEitherFlag() && vehicle->getPassenger(0)->unknown_68())
            return true;
    }
    return false;
}

// Disables an object that is too far away from the player. Returns the object that the caller has to go on from.
LevelObject *GS3DStuff::checkForDespawn(LevelObject *object)
{
    const bool hidden = (object->objectFlags & 0x80) && !object->isActor();
    if (!(hidden || (object->objectFlags & 0x810)))
        return object;
    Player *player = Player::s_player;
    const bool cop = GameObjectManager::isCop(object);
    if (object->type->kind == OBJECT_KIND_CHARACTER && !object->isDead()) {
        const Character *character = static_cast<const Character *>(object);
        if (character->vehicle && character->hasFlag(0x100))
            return object;
        if (cop && WantedLevelManager::getInstance()->level > 0
            && (character->unknown_6dd || (character->unknown_670 & 0x10))) {
            const vector3df offset = player->getPosition() - object->getPosition();
            if (offset.getLength() < 15000.0f)
                return object;
        }
    } else if (object->type->isVehicle && !isExploded(object)) {
        const Vehicle *vehicle = static_cast<const Vehicle *>(object);
        player = Player::s_player;
        if (object == player->getRentedCar() || object == player->getRentedBoat() || object == player->getRentedAir()) {
            const int distance =
                static_cast<int>(player->getPosition().getDistanceFromSQ(object->getPosition()));
            int limit;
            if ((GameObjectManager::isCar(object->metatype) || GameObjectManager::isBike(object->metatype))
                && player->safehouseCarPlace)
                limit = static_cast<int>(player->safehouseCarPlace->GetOuterRadiusSQSpawn());
            else if (GameObjectManager::sGom.getType(object)->category == CATEGORY_BOAT && player->safehouseCarPlace)
                limit = static_cast<int>(player->safehouseBoatPlace->GetOuterRadiusSQSpawn());
            else if ((GameObjectManager::isAirplane(object->metatype) || isOfCategory(object, CATEGORY_HELICOPTER))
                     && player->safehouseAirPlace)
                limit = static_cast<int>(player->safehouseAirPlace->GetOuterRadiusSQSpawn());
            else
                limit = 0;
            if (distance < limit)
                return object;
        }
        if (isDriverNeeded(vehicle))
            return object;
        const vector3df playerPosition = Player::s_player->getPosition();
        const float distance = object->getPosition().getDistanceFromSQ(playerPosition);
        if (vehicle->unknown_e8 && distance > 0 && distance < 100000000.0f)
            return object;

        const vector3df offset = player->getPosition() - object->getPosition();
        if (cop && vehicle->getDriver() && offset.getLength() < 15000.0f)
            return object;
        if (object == player->getMoveTarget() || vehicle == player->stealVehicle || vehicle == player->lastUsedVehicle)
            return object;
        if (vehicle->attached && vehicle->attached->isEnabled()) {
            const vector3df attachedOffset = vehicle->attached->getPosition() - object->getPosition();
            if (attachedOffset.getLength() < 15000.0f)
                return object;
        }
    }

    const vector3df &center =
        object->type->isVehicle ? gSpawnMgr.GetOuterSpawnCenterCar() : gSpawnMgr.GetOuterSpawnCenterCiv();
    const float limit = getDespawnDistanceSQ(object);
    bool unlisted = true;
    for (int i = 0; i < s_loH.size(); ++i) {
        if (object == s_loH[i])
            unlisted = false;
    }
    if ((object->objectFlags & 0x1000) || (object->getPosition().getDistanceFromSQ(center) >= limit && unlisted)
        || object->type->kind == OBJECT_KIND_ALWAYS_DISABLED)
        object = gom->disable(object, false);
    return object;
}
