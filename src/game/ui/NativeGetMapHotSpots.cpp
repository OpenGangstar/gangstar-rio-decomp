// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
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
    virtual ~ASObject();
    virtual void is(int) const;
    virtual void toString();
    virtual void toNumber();
    virtual void toBool();
    virtual void _typeof();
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

class Character;
class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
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

class Vehicle;

// Only a few slots are used below.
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
    virtual glitch::core::vector3d<float> getPosition() const;
    virtual const glitch::core::quaternion &getRotation() const;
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
