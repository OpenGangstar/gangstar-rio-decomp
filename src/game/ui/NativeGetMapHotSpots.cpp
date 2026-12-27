// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

// Partial layout of a 20-byte string that keeps short text inline.
class StringI {
public:
    StringI(const char *text);
    ~StringI()
    {
        if (isOnHeap())
            free_internal(value.heap.text, value.heap.capacity);
    }

private:
    bool isOnHeap() const { return value.local.length == -1; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    } value;
    int hash;
};

class RefCounted {
public:
    void addRef() const;
};

class ASObject : public RefCounted {
public:
    ASObject(Player *player);
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[56];
};

class ASArray : public ASObject {
public:
    ASArray(Player *player);
    void push(const ASValue &value);

private:
    unsigned char unknown_3c[36];
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(int from) : type(NUMBER), flags(0)
    {
        const double number = from;
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    ASValue(float from) : type(NUMBER), flags(0)
    {
        const double number = from;
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(ASObject *object_) : type(OBJECT), flags(0)
    {
        value.object = object_;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }
    Player *getPlayer() const;

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

namespace glitch {
namespace core {

template <class T>
struct vector2d {
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    T X, Y;
};

template <class T>
struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};

struct quaternion {
    void toEulerDegree(vector3d<float> &euler) const;
    float X, Y, Z, W;
};

}
}

struct MapIcons {
    // The names follow the members that the map receives.
    enum Enum {
        BADGE = 30,
        CAR_RENTAL = 31,
        RENTED_VEHICLE = 32,
        OBJECTIVE = 33,
        SNEAK_POINT = 34,
        RACE = 35,
        MAIN_MISSION = 36,
        REPAIR_SHOP = 37,
        TARGET = 38,
        WEAPON_SHOP = 40,
        SIDE_MISSION = 41,
        CLOTHING_SHOP = 43,
        SAFEHOUSE = 44,
        REPEAT_MISSION = 59
    };
};

gameswf::ASArray *GetTrackingData(MapIcons::Enum icon);

class Map {
public:
    glitch::core::vector2d<int> getWorldPointInMapCoords(const glitch::core::vector2d<int> &point);
    static Map *s_map;
};

// Only the slots used below are known.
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
    virtual void unknown_68();
    virtual glitch::core::vector3d<float> getPosition() const;
    virtual const glitch::core::quaternion &getRotation() const;
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual LevelObject *getVehicle() const;
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xcd];
    bool usesFixedPosition;
    glitch::core::vector2d<float> fixedPosition;
    unsigned char unknown_d8[4];
    bool unknown_dc;
};

extern glitch::core::vector2d<int> g_gpsDestination;

// Fills the object that the map menu passes with the points it can show, one array for each icon.
void NativeGetMapHotSpots(const gameswf::FunctionCall &call)
{
    gameswf::ASObject *result = call.arg(0).toObject();
    gameswf::ASArray *players = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    gameswf::ASArray *player = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    glitch::core::vector2d<int> position;
    if (!MenuMgr::getInstance()->usesFixedPosition) {
        position = glitch::core::vector2d<int>(static_cast<int>(Player::s_player->getPosition().X),
                                               static_cast<int>(Player::s_player->getPosition().Y));
    } else {
        glitch::core::vector2d<float> fixed = MenuMgr::getInstance()->fixedPosition;
        position.X = static_cast<int>(fixed.X);
        position.Y = static_cast<int>(fixed.Y);
    }
    glitch::core::vector2d<int> mapPosition = Map::s_map->getWorldPointInMapCoords(position);
    player->push(gameswf::ASValue((mapPosition.X)));
    player->push(gameswf::ASValue((mapPosition.Y)));
    glitch::core::vector3d<float> euler;
    LevelObject *vehicle = Player::s_player->getVehicle();
    const glitch::core::quaternion &rotation = vehicle ? vehicle->getRotation() : Player::s_player->getRotation();
    rotation.toEulerDegree(euler);
    player->push(gameswf::ASValue((-180.0f - euler.Z)));
    players->push(gameswf::ASValue(player));
    result->setMember("player", gameswf::ASValue(players));
    result->setMember("main_mission", gameswf::ASValue(GetTrackingData(MapIcons::MAIN_MISSION)));
    result->setMember("side_mission", gameswf::ASValue(GetTrackingData(MapIcons::SIDE_MISSION)));
    result->setMember("repeat_mission", gameswf::ASValue(GetTrackingData(MapIcons::REPEAT_MISSION)));
    result->setMember("race", gameswf::ASValue(GetTrackingData(MapIcons::RACE)));
    if (!MenuMgr::getInstance()->unknown_dc) {
        result->setMember("objective", gameswf::ASValue(GetTrackingData(MapIcons::OBJECTIVE)));
        result->setMember("target", gameswf::ASValue(GetTrackingData(MapIcons::TARGET)));
        gameswf::ASArray *destination = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
        destination->push(gameswf::ASValue((g_gpsDestination.X)));
        destination->push(gameswf::ASValue((g_gpsDestination.Y)));
        result->setMember("gps_destination", gameswf::ASValue(destination));
    }
    result->setMember("safehouse", gameswf::ASValue(GetTrackingData(MapIcons::SAFEHOUSE)));
    result->setMember("badge", gameswf::ASValue(GetTrackingData(MapIcons::BADGE)));
    result->setMember("repair_shop", gameswf::ASValue(GetTrackingData(MapIcons::REPAIR_SHOP)));
    result->setMember("car_rental", gameswf::ASValue(GetTrackingData(MapIcons::CAR_RENTAL)));
    result->setMember("weapon_shop", gameswf::ASValue(GetTrackingData(MapIcons::WEAPON_SHOP)));
    result->setMember("clothing_shop", gameswf::ASValue(GetTrackingData(MapIcons::CLOTHING_SHOP)));
    result->setMember("sneak_point", gameswf::ASValue(GetTrackingData(MapIcons::SNEAK_POINT)));
    result->setMember("rented_vehicle", gameswf::ASValue(GetTrackingData(MapIcons::RENTED_VEHICLE)));
}
