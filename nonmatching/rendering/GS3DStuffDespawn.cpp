// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::checkForDespawn, after gangstar-mv-decomp and gangstar-wch-decomp, src/game/rendering/GS3DStuff.cpp.
// The class views are partial; unknown slots follow the retail vtables. Rio keeps rented vehicles near their parking
// place and never disables objects of the list s_loH.
// NONMATCHING: 397 of 416 instructions have retail's shape and order, but the size is 1668 bytes against 1664. 52 words
// differ. The draft has no branch hint.
// Round 10 (6 attempts, 246 scripted forms) solved the order of the blocks: the test for a working vehicle and isBike
// are small functions with early returns. The early returns make the way to the centre for people rarer than the
// vehicle's part, so GCC continues with it, as retail does.
// Round 11 (6 attempts, 215 scripted forms): the value "hidden" joins both ways of the first test again, so GCC holds
// the call of isActor for rarer and moves it back, as retail does. The tests for the driver and for a police officer
// in a chase are small functions, for the same reason.
// Left before round 16: (1) the second test of the driver at +0x538 stands further back in retail, so its frequency is
// lower
// there; (2) the first type index of the parking test is computed with mla in retail and with shifts here; (3) stack
// slots of the positions; (4) the operands of the compares with stealVehicle and lastUsedVehicle and of the limit are
// swapped (GCC orders them by SSA version).
// Round 12 (3 attempts, 124 scripted forms) did not improve it: the story test of the driver, the range of the parking
// place, the whole parking test and the test for a rented vehicle as functions, other forms of getDriver, early and
// late
// expansion. Swapping the operands of the compares with stealVehicle and lastUsedVehicle has no effect.
// Round 13 (6 attempts, 258 scripted forms) did not improve the number of equal words. Explicit instances of the vector
// members that retail keeps do not change the code. The stack slots show that the test is no function of its own: GCC
// gives slots by declaration number, an inlined body numbers its named locals first, and retail has plain source order.
// With the test written directly in checkForDespawn, "return object" for an object that stays and a named offset also
// for the attached object, the size, all stack slots and the operands of the compares in (4) and of the limit are
// retail's. That form has 326 different words, because the block of the last distance test stands too early and the
// object of the compares is loaded to r0 instead of r3, so the draft kept the form with a function of its own until
// round 16.
// In the form before round 16, the test was a function of its own, inlined, so that checkForDespawn has one return; the
// offset of a
// police officer is a named local. The attribute "used" on isDespawnable delays its expansion; without it the code is
// further from retail.
// Tried: -O2, "used" on every helper, getDriver, isActor tests, the rented vehicles, the centre, the limit and the list
// as functions with and without early returns, goto, nested and joined conditions, explicit vector instances.
// Round 16 (6 attempts, 268 scripted forms): the test now stands directly in checkForDespawn. The cause of the early
// last
// block and of r0 was the type in the compares with stealVehicle and lastUsedVehicle. "object == player->stealVehicle"
// in
// front of "return object" lets GCC return the loaded pointer itself; with "vehicle == ..." it returns object. All
// stack
// slots now match.
// Round 17 (6 attempts, 282 scripted forms) gives 97 words. The dump of the block reordering shows the cause: the branch
// on isActor() of the driver had no prediction (50 percent, both ways a frequency of 156), and then GCC goes on with the
// next block. Retail goes on with the other way, so the branch was less likely there. A hint stood for that until
// round 18.
// What was left then: (1) the block of the hint stood at the end, in retail behind the chase (+0x538); (2) the index of
// isHelicopter uses mla in retail, as in code that GCC holds for cold (frequency below 10; here 21); (3) the operands of
// two pointer compares and of the distance limit are exchanged.
// The flag -fno-early-inlining gives the place of (1) and the mla of (2), but breaks other blocks. So some helpers, such
// as getDriver(), were probably expanded late in retail: a call in the block behind a test gives 29 percent. No effect:
// "used" on these helpers, other forms of getDriver(), named values and functions for both tests of the driver.
// Round 18 (7 runs, about 190 scripted forms) gives 52 words and solves (1) without the hint. "used" alone has no effect
// on a helper whose body is not larger than a call. getPassenger(index) tests both ends of the range. The first test
// falls away for index 0, but it makes the body large enough, so GCC expands the function after it has estimated the
// branches. The call in the block behind isActor() then gives that block 29 percent. Only the tests inside
// isDriverNeeded() use it: the first test there and the one of the chase must be expanded early.
// Left: (2) and (3) above, and the order of the block at +0x650. The estimate for the block of (2) is 21, and it must be
// below 10. "used" on larger forms of isHelicopter() makes (3) right in one form and lowers the estimate to 12, but then
// it stays a call, because GCC does not expand a rare call that lets the file grow. The same forms of isCar(), isBike()
// and isBoat(), the parameter LevelObject *, members of sGom, a function for both kinds of aircraft, and explicit or
// extern templates for the two arrays do not help.
// Round 19 (6 attempts, about 115 scripted forms) did not improve it. The two differences in the blocks have one cause.
// GCC takes mla for the index of isHelicopter if its block has a frequency below 10; here it has 21, half of the block
// before it (42). The replay of the block order says that the block at +0x650 comes into retail's place if the block of
// the boat has a frequency of at most 20; here it has 24. Both hold if isBoat() and isHelicopter() are expanded after
// the early inliner. With both as late calls the frequency is 9 and GCC takes the mla, and isBoat() as a late call alone
// puts +0x650 in place. But then they stay calls, and retail has both expanded. No form was found that expands them late.
// Tried: the category tests as functions marked "used" with an object or a number and a category, shared by two, three
// or four of the tests; explicit vector instances for single helpers; the rented test and the aircraft as functions.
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
    // The name is inferred. "used" stands for other callers in retail's file, which delay the expansion. It is fitted:
    // see round 18 above.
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
    static bool isCar(int metatype) { return sGom.types[metatype].category == 4; }
    static bool isBike(int metatype)
    {
        if (sGom.types[metatype].category == 5)
            return true;
        return metatype == 5;
    }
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
    const bool cop = GameObjectManager::isCop(object->metatype);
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
    const float limit = object->type->isVehicle ? 36000000.0f : 9000000.0f;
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
