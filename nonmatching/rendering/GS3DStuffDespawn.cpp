// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::checkForDespawn, after gangstar-mv-decomp and gangstar-wch-decomp, src/game/rendering/GS3DStuff.cpp.
// The class views are partial; unknown slots follow the retail vtables. Rio keeps rented vehicles near their parking
// place and never disables objects of the list s_loH.
// NONMATCHING: the size is right (1664 bytes), 335 of 416 words differ, mostly because blocks stand elsewhere. The
// attribute "used" on isDespawnable delays its expansion and brings the code closer to retail than -fno-early-inlining
// did. Round 8: isBike tests the category before the metatype, which gave the missing 4 bytes.
// What is left: at the test of isVehicle after the test for a living character both ways have 50 %, and GCC continues
// with the rarer of the two blocks (-fdump-rtl-bbro: 412 for the vehicle, 495 for the centre). Retail continues with the
// centre for people, the list s_loH and the call of disable, so there the vehicle's part must be the more frequent one.
// The vehicle's part then moves away, and the stack slots of some positions follow. In retail two compares, with
// stealVehicle and lastUsedVehicle, also have the member first; GCC orders them by SSA version, not by the source.
// Proved by trial: the test is a function of its own, inlined, so that checkForDespawn has one return; the first test
// is one condition with ||; the offset of a police officer is a named local; the limit stands on the left of the
// compare with the distance.
// Tried: -O2 and -O3, the vehicle's part as a further function, the driver tests written out, nested and joined
// conditions, goto, "used" on every other helper, the choice of the centre inverted, and an early return at the start
// or in checkForDespawn, the limit and the last conditions written as separate returns, helpers for the first tests,
// explicit instances of the vector members, and the parameter as a reference (swaps the wrong compares).
// Round 9 (6 attempts, about 220 scripted forms): the first difference is the target of the branch to isActor, a
// consequence of the block order. GCC takes the centre for people after the test only if its frequency is less than nine
// tenths of the vehicle's (450 and 412 here). A goto that skips the test for a living character without a combined
// condition gives retail's order there (1624 bytes), but it makes the rented vehicles too frequent. Testing the distance
// in one condition with the police gives 450 and 487, but adds 8 bytes to the frame, so retail has the named offset.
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
    static bool isCar(int metatype) { return sGom.types[metatype].category == 4; }
    static bool isBike(int metatype) { return sGom.types[metatype].category == 5 || metatype == 5; }
    static bool isBoat(int metatype) { return sGom.types[metatype].category == 6; }
    static bool isHelicopter(int metatype) { return sGom.types[metatype].category == 7; }
    // Whether objects of this metatype share the police force's knowledge.
    static bool isCop(int metatype)
    {
        const Type &type = sGom.types[metatype];
        return type.groups != type.groupsEnd && *type.groups >= 0;
    }

    static GameObjectManager sGom;

private:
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

// Whether an object is so far away from the player that it can go. The name is inferred.
__attribute__((used)) static inline bool isDespawnable(LevelObject *object)
{
    if (((object->objectFlags & 0x80) && !object->isActor()) || (object->objectFlags & 0x810)) {
        Player *player = Player::s_player;
        const bool cop = GameObjectManager::isCop(object->metatype);
        if (object->type->kind == OBJECT_KIND_CHARACTER && !object->isDead()) {
            const Character *character = static_cast<const Character *>(object);
            if (character->vehicle && character->hasFlag(0x100))
                return false;
            if (cop && WantedLevelManager::getInstance()->level > 0
                && (character->unknown_6dd || (character->unknown_670 & 0x10))) {
                const vector3df offset = player->getPosition() - object->getPosition();
                if (offset.getLength() < 15000.0f)
                    return false;
            }
        } else if (object->type->isVehicle && !static_cast<Vehicle *>(object)->isExploded()) {
            const Vehicle *vehicle = static_cast<const Vehicle *>(object);
            player = Player::s_player;
            if (object == player->getRentedCar() || object == player->getRentedBoat() || object == player->getRentedAir()) {
                const int distance =
                    static_cast<int>(player->getPosition().getDistanceFromSQ(object->getPosition()));
                int limit;
                if ((GameObjectManager::isCar(object->metatype) || GameObjectManager::isBike(object->metatype))
                    && player->safehouseCarPlace)
                    limit = static_cast<int>(player->safehouseCarPlace->GetOuterRadiusSQSpawn());
                else if (GameObjectManager::isBoat(object->metatype) && player->safehouseCarPlace)
                    limit = static_cast<int>(player->safehouseBoatPlace->GetOuterRadiusSQSpawn());
                else if ((GameObjectManager::isAirplane(object->metatype)
                          || GameObjectManager::isHelicopter(object->metatype))
                         && player->safehouseAirPlace)
                    limit = static_cast<int>(player->safehouseAirPlace->GetOuterRadiusSQSpawn());
                else
                    limit = 0;
                if (limit > distance)
                    return false;
            }
            if (vehicle->getDriver()) {
                if (vehicle->getDriver()->isActor() && !(vehicle->getDriver()->objectFlags & 0x800))
                    return false;
                if (vehicle->getDriver()->hasEitherFlag() && vehicle->getDriver()->unknown_68())
                    return false;
            }
            const vector3df playerPosition = Player::s_player->getPosition();
            const float distance = object->getPosition().getDistanceFromSQ(playerPosition);
            if (vehicle->unknown_e8 && distance > 0 && distance < 100000000.0f)
                return false;

            const vector3df offset = player->getPosition() - object->getPosition();
            if (cop && vehicle->getDriver() && offset.getLength() < 15000.0f)
                return false;
            if (object == player->getMoveTarget() || object == player->stealVehicle || object == player->lastUsedVehicle)
                return false;
            if (vehicle->attached && vehicle->attached->isEnabled()) {
                if ((vehicle->attached->getPosition() - object->getPosition()).getLength() < 15000.0f)
                    return false;
            }
        }

        const vector3df &center =
            object->type->isVehicle ? gSpawnMgr.GetOuterSpawnCenterCar() : gSpawnMgr.GetOuterSpawnCenterCiv();
        const float limit = object->type->isVehicle ? 36000000.0f : 9000000.0f;
        bool unlisted = true;
        for (int i = 0; i < s_loH.size(); ++i) {
            if (object == s_loH[i])
                unlisted = false;
        }
        return (object->objectFlags & 0x1000) || (limit <= object->getPosition().getDistanceFromSQ(center) && unlisted)
            || object->type->kind == OBJECT_KIND_ALWAYS_DISABLED;
    }
    return false;
}

// Disables an object that is too far away from the player. Returns the object that the caller has to go on from.
LevelObject *GS3DStuff::checkForDespawn(LevelObject *object)
{
    if (isDespawnable(object))
        object = gom->disable(object, false);
    return object;
}
