#ifndef GAME_SCRIPTING_SCRIPTCOMMANDS_H
#define GAME_SCRIPTING_SCRIPTCOMMANDS_H

// Script commands: every command couples IScriptCommand with the data record
// that its script stream supplies. Record names and method names come from
// retail symbols. Members of the game classes below are partial views: only
// what the commands use is named, and unknown_<offset> marks the rest. Record
// members are numbered from the start of the record, as in Data.cpp. Types of
// arguments come from mangled names; return types are inferred from use.

typedef unsigned int size_t;

extern "C" int puts(const char *text);
extern "C" size_t strlen(const char *text);
extern "C" int strcmp(const char *left, const char *right);
extern "C" char *strstr(const char *text, const char *pattern);
extern "C" long lrand48();
extern "C" int sprintf(char *buffer, const char *format, ...);

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void CustomFree(void *pointer, int type);

inline void *operator new(size_t size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

inline void *operator new(size_t, void *place)
{
    return place;
}

class AIController;
class AchievementManager;
class AnimationManager;
class Application;
class Behavior;
class BehaviorManager;
class Box2DUserInfo;
class CControlManager;
class CHudManager;
class CameraManager;
class CameraTarget;
class Character;
class Checkpoint;
class CinematicLayout;
class CustomItem;
class DataStream;
class DayTime;
class EngineCar;
class FactionsManager;
class GPSManager;
class GS3DStuff;
class GameObjectManager;
class GhettoBlaster;
class IMissionCondition;
class InGameTextLayout;
class Item;
class LevelObject;
class MenuMgr;
class Mission;
class MissionConditionBeQuick;
class MissionConditionDriveWell;
class MissionConditionSneakFrom;
class MissionConditionStayBetween;
class MissionConditionStayWithin;
class NPC;
class Path;
class Player;
class PlayerCustoms;
class Projectile;
class Prop;
class Race;
class RandomEncounterManager;
class SaveGame;
class Script;
class ScriptManager;
class Shop;
class ShopItemManager;
class SoundManager;
class SpawnMgr;
class StateMachine;
class StoryManager;
class StringManager;
class TouchScreenBase;
class TrainCar;
class TrainManager;
class TriangleUID;
class Vehicle;
class WantedLevelManager;
class Weapon;
class WeaponInfos;
class WeaponManager;
class b2Fixture;

class IStreamBase;
class IScriptCommand;

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
};

namespace glitch { namespace core {

template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator+(const vector3d &other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    vector3d crossProduct(const vector3d &p) const
    {
        return vector3d(Y * p.Z - Z * p.Y, Z * p.X - X * p.Z, X * p.Y - Y * p.X);
    }
    T getLength() const { return __builtin_sqrtf(getLengthSQ()); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};

class quaternion {
public:
    // Rotates a vector.
    vector3d<float> operator*(const vector3d<float> &v) const
    {
        vector3d<float> axis(X, Y, Z);
        vector3d<float> uv = axis.crossProduct(v);
        vector3d<float> uuv = axis.crossProduct(uv);
        uv *= 2.0f * W;
        uuv *= 2.0f;
        vector3d<float> result = v + uv;
        result += uuv;
        return result;
    }

    float X, Y, Z, W;
};

} }

typedef glitch::core::vector3d<float> vec3;

namespace __gnu_cxx { int __exchange_and_add(volatile int *value, int amount); void __atomic_add(volatile int *value, int amount); }

namespace std {

template <class C> struct char_traits;

// The library's reference-counted string: one pointer to the characters, with
// length, capacity and reference count stored in front of them.
template <class C, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        C *_M_refdata() { return reinterpret_cast<C *>(this + 1); }
        C *_M_refcopy()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                __gnu_cxx::__atomic_add(&references, 1);
            return _M_refdata();
        }
        C *_M_grab(const Allocator &allocator)
        {
            return references >= 0 ? _M_refcopy() : _M_clone(allocator);
        }
        C *_M_clone(const Allocator &allocator, size_t extra = 0);
        void _M_dispose(const Allocator &allocator);
    };

    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Allocator()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other) : _M_dataplus(other._M_rep()->_M_grab(Allocator()), Allocator()) {}
    ~basic_string() { _M_rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const basic_string &other)
    {
        if (_M_rep() != other._M_rep()) {
            const Allocator allocator;
            C *text = other._M_rep()->_M_grab(allocator);
            _M_rep()->_M_dispose(allocator);
            _M_dataplus._M_p = text;
        }
        return *this;
    }

    void swap(basic_string &other)
    {
        if (_M_rep()->references < 0)
            _M_rep()->references = 0;
        if (other._M_rep()->references < 0)
            other._M_rep()->references = 0;
        C *text = _M_dataplus._M_p;
        _M_dataplus._M_p = other._M_dataplus._M_p;
        other._M_dataplus._M_p = text;
    }

    int compare(const C *text) const;
    const C *c_str() const { return _M_dataplus._M_p; }
    size_t size() const { return reinterpret_cast<const _Rep *>(_M_dataplus._M_p)[-1].length; }
    bool empty() const { return size() == 0; }

private:
    _Rep *_M_rep() const { return reinterpret_cast<_Rep *>(_M_dataplus._M_p) - 1; }

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}

        C *_M_p;
    };

    mutable _Alloc_hider _M_dataplus;
};

template <class C, class T, class A>
inline bool operator==(const basic_string<C, T, A> &left, const C *right) { return left.compare(right) == 0; }
template <class C, class T, class A>
inline bool operator!=(const basic_string<C, T, A> &left, const C *right) { return left.compare(right) != 0; }

template <class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    size_t size() const;
    void clear() { finish = start; }
    T &operator[](size_t index) { return start[index]; }

    T *start;
    T *finish;
    T *endOfStorage;
};

}

namespace std {

struct _List_node_base {
    void unhook(); // Unnamed in retail.

    _List_node_base *next;
    _List_node_base *previous;
};

template <class T> struct _List_node : _List_node_base {
    T value;
};

template <class T> class list {
public:
    void remove(T value)
    {
        iterator first(head.next);
        iterator last(&head);
        while (first != last) {
            iterator next = first;
            ++next;
            if (*first == value) {
                first.node->unhook();
                CustomFree(first.node, 0);
            }
            first = next;
        }
    }

    struct iterator {
        explicit iterator(_List_node_base *position) : node(position) {}
        T &operator*() const { return static_cast<_List_node<T> *>(node)->value; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    _List_node_base head;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

void GlitchFree(void *pointer);

namespace glitch {

namespace memory { enum E_MEMORY_HINT { EMH_UNKNOWN }; }
namespace core { template <class T, memory::E_MEMORY_HINT hint> class SAllocator {}; }

}

// The engine's own strings use the library's code with another allocator.
typedef glitch::core::SAllocator<char, glitch::memory::EMH_UNKNOWN> GlitchAllocator;
typedef std::basic_string<char, std::char_traits<char>, GlitchAllocator> GlitchString;

namespace std {

template <> inline void GlitchString::_Rep::_M_dispose(const GlitchAllocator &)
{
    if (__builtin_expect(this != &_S_empty_rep(), false))
        if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
            GlitchFree(this);
}

}


namespace glf {

class Rtti;

} namespace glf { namespace Console {

void Println(const char *format, ...);

} }

namespace vox {

// Layout known only from the inlined constructor.
class Handle {
public:
    explicit Handle(long long handleID) : id(handleID), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~Handle();
    bool operator==(const Handle &other) const;

    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public Handle {
public:
    EmitterHandle() : Handle(-1) {}
    EmitterHandle(const EmitterHandle &other);
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);
};

enum EmitterExternState { EMITTER_STATE_UNKNOWN, EMITTER_STATE_ENDED = 4 };

}

namespace Data { class AnimationSet; }
namespace Structs { class GameObjectBasic; class Vehicle; class SpecialLevel; class Player; }
namespace glitch {

namespace scene { class ISceneNode; class ITimelineController; }
namespace video { class IVideoDriver; }
namespace collada { class CColladaFactory; }

}

typedef std::vector<LevelObject *, GameAllocator<LevelObject *> > LevelObjectList;

// What an object is: one bit for each class that it belongs to.
struct TypeInfo {
    enum Flag { CHARACTER = 2, USABLE = 8 };
    enum Kind { KIND_BOAT = 7, KIND_NPC = 10, KIND_DOOR = 15, KIND_SHOP = 21, KIND_UNKNOWN_22 = 22 };

    bool hasFlag(int flag) const { return (flags & flag) != 0; }

    unsigned char unknown_00[0x10];
    int kind;
    unsigned long long flags;
    bool vehicle;
    unsigned char unknown_21[0x17];
};

extern bool gIsStreamingEnabled;

static const float DEGREES_TO_RADIANS = 0.017453292f;

class CustomItem {
public:
    virtual void unnamedSlot0();
    virtual void buy(Player *owner, bool unknown);
    virtual void unbuy(Player *owner);

    unsigned char unknown_04[0x48];
    int locked;
};

class LevelObjectOwner {};

namespace Data { class AnimationSet { int unknown_00; }; }

// Provisional name: the part of a character that retail resets through an
// unnamed function.
struct Animator {
    struct Controller {
        unsigned char unknown_00[0xc];
        int unknown_0c;
    };
    struct Node {
        unsigned char unknown_00[0xa4];
        Controller *controller;
    };
    struct Track {
        unsigned char unknown_00[0x20];
        Node *node;
        unsigned char unknown_24[0x16];
        bool unknown_3a;
    };

    bool active;
    unsigned char unknown_01[2];
    bool unknown_03;
    bool unknown_04;
    bool unknown_05;
    unsigned char unknown_06[2];
    int unknown_08;
    int unknown_0c;
    float unknown_10;
    unsigned char unknown_14[0x44];
    Track *track;
    bool unknown_5c;
};

struct VehicleDoor {
    unsigned char unknown_00[0x14];
    int seat;
    unsigned char unknown_18[0x14];
};

class Wheel {
public:
    unsigned char unknown_00[0x3c];
    float bounce;
};

class GPS {
public:
    void clean();
};

struct RadioDisplay {
    unsigned char unknown_00[0xc0];
    unsigned int flags;
};

// Names provisional: only the clock behind the application's device is known.
class Timer {
public:
    virtual void unnamedSlot0();
    virtual void unnamedSlot1();
    virtual void unnamedSlot2();
    virtual void unnamedSlot3();
    virtual unsigned int getTime();
};

struct Device {
    unsigned char unknown_00[0x1c];
    Timer *timer;
};

// Provisional name: the object that moves a character.
class PhysicsBody {
public:
    virtual void unnamedSlot0();
    virtual void unnamedSlot1();
    virtual void unnamedSlot2();
    virtual void unnamedSlot3();
    virtual void unnamedSlot4();
    virtual void unnamedSlot5();
    virtual void unnamedSlot6();
    virtual void unnamedSlot7();
    virtual void unnamedSlot8();
    virtual void unnamedSlot9();
    virtual void unnamedSlot10();
    virtual void unnamedSlot11();
    virtual void unnamedSlot12();
    virtual void unnamedSlot13();
    virtual void unnamedSlot14();
    virtual void unnamedSlot15();
    virtual void unnamedSlot16();
    virtual void unnamedSlot17();
    virtual void unnamedSlot18();
    virtual void unnamedSlot19();
    virtual void unnamedSlot20();
    virtual void unnamedSlot21();
    virtual void unnamedSlot22();
    virtual void unnamedSlot23();
    virtual void unnamedSlot24();
    virtual void unnamedSlot25();
    virtual void unnamedSlot26();
    virtual void unnamedSlot27();
    virtual void unnamedSlot28();
    virtual void unnamedSlot29();
    virtual void unnamedSlot30();
    virtual void unnamedSlot31();
    virtual void unnamedSlot32();
    virtual void unnamedSlot33();
    virtual void unnamedSlot34();
    virtual void unnamedSlot35();
    virtual void unnamedSlot36();
    virtual void unnamedSlot37();
    virtual void unnamedSlot38();
    virtual void unnamedSlot39();
    virtual void unnamedSlot40();
    virtual const vec3 &getVelocity() const;
    virtual void setVelocity(const vec3 &velocity);
};

struct TriangleUID {
    TriangleUID() : id(-1) {}

    int id;
};

class PhysicAttributes {
public:
    void Init(const vec3 &position, float height);
    static vec3 GetRandomDestination(unsigned short area, TriangleUID &triangle, const vec3 &position, float unknown_0, float unknown_1, bool unknown_2);
};

struct BoundingBox {
    vec3 minimum;
    vec3 maximum;
};

class Gauge {
public:
    void setPercentage(float percentage);
};

class TrainCar;

// Provisional layout: this part of a character starts 4 bytes before its
// animation set.
class CharacterAnimator {
public:
    bool isCurrentAnimation(int animation, bool main) const;
    bool isAnimationEnded(bool main) const;

private:
    int unknown_00;
};

struct EscapeTarget {
    LevelObject *object;
    int distance;
};

extern bool g_Loading;

class JumpParentMarker {
public:
    static bool s_isInSlowMotion;
};

class Explosion {
public:
    static void drawExplosion(int, vec3 const&, vec3, bool);
};

class StateBase {};

class GSWeaponShopMenu : public StateBase {
public:
    GSWeaponShopMenu();
    void askForClosing();
    void setShop(bool unknown, const GameString &name);
};

class GSCashShopMenu : public StateBase {
public:
    void askForClosing();
};

class GSCarRentalMenu : public StateBase {
public:
    GSCarRentalMenu();
    void askForClosing();
    void setShop(bool unknown, const GameString &name);

    unsigned char unknown_00[0x28];
};

class GSCustomShopMenu : public StateBase {
public:
    GSCustomShopMenu();
    void askForClosing();
    void setShop(bool unknown, const GameString &name);

    unsigned char unknown_00[0x58];
};

class GSInGameMenu : public StateBase {
public:
    GSInGameMenu();
    void askForClosing();

    unsigned char unknown_00[0xb0];
};

namespace glf {

class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

template <class Derived, class Base> Derived *DynamicCast(Base *object);
int AndroidSetClearFrames(int frames);

}

extern bool gScriptAddTabOnEnable;

void checkVehicleForQuickFix();

extern bool g_showNothingUntilFirstCinematicHasLoaded;

class AnimationManager {
public:
    enum Clip { CLIP_UNKNOWN };
    AnimationManager();
    int getAnimation(Data::AnimationSet const&, int) const;
    const Data::AnimationSet &getAnimationSet(int) const;
    void init();
    static bool isSubAnimation(int);
    void switchAnimations(Character const&, Data::AnimationSet&, Data::AnimationSet const&) const;
    static AnimationManager *s_animMgr;
    static AnimationManager *instance()
    {
        if (!s_animMgr) {
            s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager();
            s_animMgr->init();
        }
        return s_animMgr;
    }

    unsigned char unknown_000[0x48];
    int unknown_48;
};

class LevelObject {
public:
    enum { FLAG_TARGETABLE = 0x4, FLAG_UNKNOWN_80 = 0x80, FLAG_RELEASED = 0x800, FLAG_INDESTRUCTIBLE = 0x8000, FLAG_DOORS_LOCKED = 0x20000, FLAG_RELEASE_WHEN_DEAD = 0x80000, FLAG_UNKNOWN_100000 = 0x100000 };
    enum { ID_ENGINE_CAR = 214, ID_GHETTO_BLASTER = 266 };
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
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
    virtual vec3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vec3 GetRight() const;
    virtual vec3 GetFront() const;
    virtual void SetPosition(vec3 const&);
    virtual void SetRotation(vec3 const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vec3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual bool playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    GlitchString getIdString() const;
    bool hasHighlight() const;
    bool isActor() const;
    bool isEnabled() const;
    void setHighlightVisible(bool);
    void showHighlight(int);
    bool isCharacter() const { return type->hasFlag(TypeInfo::CHARACTER); }
    bool isTargetableFlag() const { return (flags & FLAG_TARGETABLE) != 0; }
    bool isIndestructible() const { return (flags & FLAG_INDESTRUCTIBLE) != 0; }
    void setFlag(unsigned int flag, bool enable) { if (enable) flags |= flag; else flags &= ~flag; }

    unsigned char unknown_004[0x4];
    unsigned int flags;
    unsigned char unknown_00c[0x8];
    LevelObject *next;
    unsigned char unknown_018[0x14];
    PhysicAttributes *physics;
    GameString name;
    unsigned char unknown_034[0x7];
    signed char highlight;
    unsigned char unknown_03f[0xd];
    const TypeInfo *type;
    int id;
};

class Character : public LevelObject {
public:
    virtual ~Character();
    virtual void Load(Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*);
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
    virtual void setVehicle(Vehicle*);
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
    virtual void notifyAttacked(LevelObject*);
    virtual void addHealth(int, bool);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float, float);
    virtual bool isTargetable();
    virtual bool canDetect(LevelObject*);
    virtual float getThreatFactor(LevelObject*);
    virtual void openVehicleDoor(Vehicle*);
    virtual void closeVehicleDoor(Vehicle*);
    virtual void forceVehicleDoor(Vehicle*, int);
    virtual void startEnterVehicle(Vehicle*, int);
    virtual void endEnterVehicle(Vehicle*, int);
    virtual void startExitVehicle(Vehicle*);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle*);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle*);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle*, int);
    virtual void endThrowOutOfVehicle(Vehicle*, int);
    virtual void startPushOutOfVehicle(Vehicle*, int);
    virtual void endPushOutOfVehicle(Vehicle*, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle*, bool);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool, Vehicle*, bool);
    virtual void triggerExitVehicle(bool, bool);
    virtual void initializeEnterVehicle(bool);
    virtual void finalizeEnterVehicle(bool);
    virtual void initializeExitVehicle(bool);
    virtual void finalizeExitVehicle(bool);
    virtual void restoreWeapon();
    virtual void removeWeapon();
    virtual void setBusted(bool);
    void aiSetDestination(LevelObject*);
    void aiSetVehicle(LevelObject*);
    void allowCatchup();
    void attachProp(Prop const*);
    void bumpManeuver();
    bool canDetectTarget(Character*);
    bool canSeeTarget(LevelObject*);
    void checkDestination();
    void clearFollowPath();
    void copStop();
    void correctCrash();
    bool currentWaypoint(vec3&);
    void cutoffManeuver();
    void detachProp();
    void drawWeapon();
    void drive();
    void equipWeapon(Weapon*, bool, bool);
    void flee(bool);
    vec3 getCoverDestination() const;
    int getNameStrID() const;
    bool getNextWaypoint(vec3&);
    int getPreviousWeapon() const;
    bool hasDestination() const;
    bool hasNextWaypoint() const;
    bool hasReachedDestination() const;
    void initCatchUp(LevelObject*, int, int, int);
    bool isCurrentPlayer() const;
    bool isPlayer() const;
    bool isStopped() const;
    void lowerWeapon(bool);
    void meleeAttack();
    void meleeHit();
    void meleeKick();
    void meleeReset();
    bool nextWaypoint(vec3&);
    static bool onAnimationEnd(Character*, AnimationManager::Clip);
    void overtakeManeuver();
    void parkVehicle(vec3 const&, bool);
    void pauseFollowPath();
    void pitManeuver();
    void relinquishCombatToken();
    void reloadWeapon();
    void removeCollisions(bool);
    void removeRandomAnimation();
    void reparentToWorld(bool);
    void requestCombatToken();
    void resetAnimationToMonitor();
    void resetCollisions();
    void resetMass();
    void resetTurning(bool);
    void resumeFollowPath();
    void setAction(int, int);
    void setAimingTimer();
    bool setAnimation(int, float, int, bool (*)(Character*, AnimationManager::Clip), bool);
    void setAnimationToMonitor(int, bool);
    void setAssignedVehicleDoor(int, Vehicle*);
    void setAttacked(LevelObject*, bool);
    void setClimbing(bool);
    void setDestination(vec3 const&, int, bool, bool, bool);
    void setDestination(int);
    void setDriveRecklessly(bool);
    void setFollowPath(Path const*, bool, bool, bool, int, int);
    void setFollowTarget(LevelObject*);
    void setGuard(float, bool);
    void setHealth(int);
    void setMass(float);
    float setMoveAnimation(float, bool);
    void setNameStrID(int);
    void setNextAnimation(int, float, int, bool (*)(Character*, AnimationManager::Clip));
    void setPreviousWeapon(int);
    void setRandomAnimation(int, int);
    void setRandomDestination();
    void setTurnTowardPoint(vec3 const&);
    void shoot(Weapon*);
    bool shout(int);
    void slowToStop(bool);
    void steerTowardDeepWater();
    void stopForObject();
    void stopShooting();
    void triggerBigWaterSplash();
    void triggerBloodExplosion();
    void triggerBloodPuddle();
    void triggerFire();
    void triggerMiniBloodExplosion();
    void updateSubAnimation();
    void useGrenade();
    static const unsigned long long STATE_DYING = 0x1000;
    static const unsigned long long STATE_DEAD = 0x2000;
    static const unsigned long long STATE_MOVEMENT = 0x780000;
    static const unsigned long long STATE_IN_VEHICLE = 0x100;
    static const unsigned long long STATE_DRIVING = 0x800000;
    bool hasState(unsigned long long flag) const { return (state & flag) == flag; }
    bool isInVehicle() const { return currentVehicle && hasState(STATE_IN_VEHICLE); }
    void resetClimb()
    {
        climbInterpolated = true;
        unknown_640.X = 0.0f;
        unknown_640.Z = 0.0f;
        unknown_640.Y = 0.0f;
        unknown_64c = 0.0f;
        unknown_650 = 1;
        unknown_654 = true;
        unknown_658 = 5000.0f;
    }
    bool isFollowingPath() const { return unknown_914 != 0; }
    CharacterAnimator *getAnimator() { return reinterpret_cast<CharacterAnimator *>(&animations) - 1; }

    unsigned char unknown_054[0x1c];
    Data::AnimationSet animations;
    unsigned char unknown_074[0x3bc];
    PhysicsBody *body;
    unsigned char unknown_434[0x4a];
    bool unknown_47e;
    unsigned char unknown_47f[0x27];
    bool unknown_4a6;
    unsigned char unknown_4a7[0x79];
    bool unknown_520;
    bool unknown_521;
    unsigned char unknown_522[0x32];
    Animator animator;
    unsigned char unknown_5b4[0x4c];
    int behaviorScript;
    unsigned char unknown_604[0x18];
    bool unknown_61c;
    unsigned char unknown_61d[0x1];
    bool unknown_61e;
    unsigned char unknown_61f[0x1];
    bool unknown_620;
    bool hijackable;
    bool throwable;
    bool unknown_623;
    bool unknown_624;
    unsigned char unknown_625[0x13];
    int climbType;
    bool climbing;
    vec3 unknown_640;
    float unknown_64c;
    int unknown_650;
    bool unknown_654;
    float unknown_658;
    bool climbInterpolated;
    float climbSpeed;
    float climbHeight;
    bool unknown_668;
    unsigned char unknown_669[0x7];
    int unknown_670;
    unsigned char unknown_674[0x8];
    int level;
    int unknown_680;
    int specialLevel; // name inferred
    unsigned char unknown_688[0x20];
    bool unknown_6a8;
    unsigned char unknown_6a9[0x7];
    bool unknown_6b0;
    unsigned char unknown_6b1[0x4f];
    WeaponInfos *weaponInfos;
    int door;
    int seat;
    unsigned char unknown_70c[0x64];
    int unknown_770;
    bool unknown_774;
    int unknown_778;
    bool unknown_77c;
    bool unknown_77d;
    bool unknown_77e;
    unsigned char unknown_77f[0xb5];
    LevelObject *unknown_834;
    LevelObject *destinationObject;
    unsigned char unknown_83c[0x4];
    Vehicle *unknown_840;
    unsigned char unknown_844[0xc];
    LevelObject *followTarget;
    unsigned char unknown_854[0x8];
    vec3 destination;
    unsigned char unknown_868[0x1c];
    Vehicle *currentVehicle;
    unsigned char unknown_888[0x30];
    unsigned long long state;
    unsigned char unknown_8c0[0x10];
    int faction;
    unsigned char unknown_8d4[0xe];
    bool unknown_8e2;
    bool unknown_8e3;
    unsigned int stunTime;
    unsigned char unknown_8e8[0xc];
    bool canFight;
    bool canFightPlayer;
    bool canCombatMove;
    bool canUseVehiclesInCombat;
    bool canUseCoversInCombat;
    bool canGetOut;
    unsigned char unknown_8fa[0x8];
    bool unknown_902;
    bool unknown_903;
    int projectileMetatype;
    unsigned char unknown_908[0xc];
    const Path *unknown_914;
    const Path *unknown_918;
    bool unknown_91c;
    unsigned char unknown_91d[0x7];
    int followPathIndex;
    unsigned char unknown_928[0x8];
    LevelObject *unknown_930;
    float unknown_934;
    float detectionRadius;
    unsigned char unknown_93c[0x4];
    float unknown_940;
    unsigned char unknown_944[0x1c];
    LevelObject *target;
    unsigned char unknown_964[0x18];
    bool unknown_97c;
    unsigned char unknown_97d[0x43];
    int unknown_9c0;
    unsigned char unknown_9c4[0x48];
    int weaponIndex;
    unsigned char unknown_a10[0x48];
    int minimumRange;
};

class NPC : public Character {
public:
    void tagForKill(bool, bool);
};

// One of the abilities of the player.
class Skill {
public:
    virtual void encode();
    virtual void increase(); // the names of these two are inferred
    virtual void decrease();

    void levelUp()
    {
        if (level < 15) {
            ++level;
            encode();
            increase();
        }
    }
    void levelDown()
    {
        if (level > 0) {
            --level;
            encode();
            decrease();
        }
    }

private:
    int level;
};

class Skills {
public:
    void ResetSkills();
    void LevelUp();
    Skill *GetSkill(const GameString &name) const;

private:
    unsigned char unknown_00[4];
};

class Player : public Character {
public:
    enum eContext { CONTEXT_ANY = -1 };
    virtual void Load(Structs::Player const&, glitch::collada::CColladaFactory*);
    virtual void toggleInCover();
    virtual bool inCoverRange() const;
    void addCash(int, int);
    void addWeapon(int, bool);
    void clearGoto();
    void equipBestMeleeWeapon();
    void equipBestWeapon();
    PlayerCustoms *getCustoms() const;
    int getReputation();
    Character *getTargetInSniperScope();
    void isInInputs(bool);
    void MoveTo(int);
    void restorePosition();
    void storePosition();
    void subCash(int);
    static void switchPlayer(Player*);
    static Player *s_player;
    static Player *s_defaultPlayer;

    void setCash(int cash);
    void setLevel(int level, bool silent);
    void setNewLevelProgress(int progress);
    void setOldLevelProgress(int progress);

    unsigned char unknown_a5c[0xb4];
    Skills skills;
    unsigned char unknown_b14[0x5a];
    bool watchDetection;
    bool detected;
    unsigned char unknown_b70[0x1c];
    int unknown_b8c;
};

class Script : public LevelObjectOwner {
public:
    enum eType { TYPE_MISSION };
    enum eState { STATE_UNKNOWN_0, STATE_UNKNOWN_1, STATE_FINISHED };
    LevelObject *findObject(GameString const&) const;
    LevelObject *findObject(int) const;
    void lock();
    void playScript(int);
    void rewind(int, bool);
    void run();
    void setState(Script::eState, Player::eContext);
    void update(int);
    inline Character *findCharacter(const GameString &name) const;
    inline Vehicle *findVehicle(const GameString &name) const;
    inline Character *targetCharacter() const;
    inline bool isTargetPlayer() const;

    unsigned char unknown_000[0xc];
    int playCount;
    unsigned char unknown_010[0x8];
    LevelObject *target;
    int state;
    int position;
    unsigned char unknown_024[0x4];
    bool unknown_28;
};

class ScriptManager {
public:
    enum State { STATE_NONE, STATE_UNKNOWN_1, STATE_UNKNOWN_2, STATE_STOPPING };
    ScriptManager();
    ~ScriptManager();
    bool areBlockingCommandsSkipped() const;
    bool canSkipDialog() const;
    void cleanCinematic();
    static void endCinematicCallback(glitch::scene::ITimelineController*, void*);
    void fadeIn(int);
    void fadeOut(int);
    static LevelObject *findObject(GameString const&);
    void freezeRunningScripts(Script const*, Player::eContext, int);
    float getCinematicCurrentTime() const;
    float getCinematicDuration() const;
    IScriptCommand *getCurrentDialog() const;
    static ScriptManager *getInstance();
    const int *getInterruptConditionList(int, int&) const;
    const Prop *getProp(int) const;
    Script *getScript(int, Script::eType) const;
    int getVehicleReturnStringID(Vehicle*) const;
    void haveToSkipVarWait(bool);
    bool haveToSkipVarWait();
    void hideLoading();
    bool isFading() const;
    bool isInBdaeCinematic() const;
    bool isInCinematic() const;
    void lockWantedLevel(int, int, bool);
    void message(int);
    void pauseRunningScripts(Script const*);
    void playCinematic(char const*, char const*, GameString const&);
    void resetVariableString();
    void resumeRunningScripts();
    void returnedToVehicle(Vehicle&);
    void returnToVehicle(Vehicle&);
    void setCanSkipDialog(bool);
    void setCurrentDialog(IScriptCommand*);
    void setLockedVehicle(Vehicle*);
    void setSaveOnScriptEnd(Script const*);
    void setState(ScriptManager::State);
    void setVariableString(int, char const*);
    void showLoading();
    void skipCinematic();
    void unlockFrozenScripts();
    void updateFading(int);
    void WaitForStreaming(bool);
    static bool debugOn;
    static bool s_useSnipingTransition;
    static int s_fadeTime;
    static int s_fadeIntensity;

    unsigned char unknown_000[0x4];
    int objectiveText;
    unsigned char unknown_008[0x4];
    int state;
    unsigned char unknown_010[0x4];
    Script *missionScript;
    bool unknown_18;
    unsigned char unknown_019[0xf];
    int unknown_28;
    unsigned char unknown_02c[0x57c];
    bool playingCinematic;
    int variables[1];
};

class Vehicle : public LevelObject {
public:
    virtual ~Vehicle();
    virtual void UpdateCarSounds();
    virtual void menuCleanup();
    virtual void crush(Vehicle*);
    virtual void Load(Structs::Vehicle const&);
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual void spinWheels(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo*);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual void GetTireGrip() const;
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual void shouldOverrideCharacterTurn() const;
    virtual void shouldOverrideCharacterLean() const;
    virtual void getTurnIntensity() const;
    virtual void turningRight() const;
    virtual void GetBraking();
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void _cleanupSounds(bool);
    virtual void unnamedSlot32();
    virtual void loadExplosion(char const*);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void unnamedSlot37();
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual void getTrails() const;
    virtual void getTireSmoke() const;
    virtual void setCollisionParams(vec3, vec3, int, Vehicle*);
    virtual void mustProcessCollision() const;
    virtual void collision(float);
    virtual const char *getImpactSound(float, int, Vehicle*) const;
    virtual void unnamedSlot46();
    virtual void getMaxSpeed() const;
    virtual bool isDoorClear(int, Character const*, b2Fixture**, bool) const;
    virtual bool isAnyDoorClear(Character const*);
    virtual void removeGlow();
    void addHealth(int, bool);
    void brake(float);
    void closeAllDoors();
    Wheel *getWheel(int);
    bool hasAWheelDown() const;
    void immobilize();
    bool isAirborne() const;
    bool isCompletelyGrounded() const;
    bool isOnWater() const;
    void mobilize();
    void setTargetSpeed(float, bool);
    void swapSeats(int, int, bool);
    void tagForKill(bool, bool);
    static const unsigned int CONTROL_SPEED_SET = 0x20000000;
    static bool s_radioOn;
    Character *getDriver() const { return passengerCount > 0 ? passengers[0] : 0; }
    int getSeat(int door) const { return door >= 0 && door < doorCount ? doors[door].seat : -1; }
    int getWheelCount() const { return wheelCount; }

    unsigned char unknown_054[0xa8];
    unsigned char contactFlags;
    float unknown_100;
    unsigned char unknown_104[0xb4];
    float targetSpeed;
    unsigned char unknown_1bc[0x120];
    int wheelCount;
    unsigned char unknown_2e0[0x238];
    unsigned int controlFlags;
    unsigned char unknown_51c[0x275];
    bool unknown_791;
    unsigned char unknown_792[0x3];
    bool unknown_795;
    unsigned char unknown_796[0x3a];
    int passengerCount;
    int doorCount;
    unsigned char unknown_7d8[0x4];
    Character **passengers;
    unsigned char unknown_7e0[0x8];
    VehicleDoor *doors;
};

class Weapon : public LevelObject {
public:
    int getAmmoType() const;
    int getClipSize() const;
    int getWeaponType() const;
    bool isGrenade() const;
    bool isMelee() const;
    bool isUseableInMelee() const;
    bool isVehicleMounted() const;
    void reload(WeaponInfos*);
    bool reloadProjectile(WeaponInfos*);
    bool shoot(Character*);

    unsigned char unknown_054[0x48];
    int clip;
    unsigned char unknown_0a0[0x60];
    void *unknown_100; // a pointer, judging by how retail orders the test
};

class ShopItemManager {
public:
    enum BodyPart { BODY_PART_UNKNOWN_0, BODY_PART_UNKNOWN_1, BODY_PART_UNKNOWN_2, BODY_PART_UNKNOWN_3 };
    BodyPart getBodyPart(GameString const&);
};

class AIController {
public:
    const Behavior *getBehavior() const;
    void setBehavior(Behavior const*);
};

class AchievementManager {
public:
    int getDestroyedDestructiblesCount();
    void recordEndChapter(int);
    static AchievementManager *getInstance() { static AchievementManager s_achievementManager; return &s_achievementManager; }
};

class Application {
public:
    int getPowerAConnected();
    void SetDrawAll(bool);
    static Application *s_application;

    unsigned char unknown_000[0x17abc];
    Device *device;
    unsigned char unknown_17ac0[0x14];
    TouchScreenBase *touchScreen;
    unsigned char unknown_17ad8[0x10];
    StringManager *strings;
    ShopItemManager *shopItems;
    unsigned char unknown_17af0[0x4];
    CControlManager *controlManager;
};

class BehaviorManager {
public:
    Behavior *getBehavior(int) const;
    static BehaviorManager *getInstance();
    static const Behavior *DIE;
};

class CControlManager {
public:
    void exitSniping(bool, bool);
    bool isInTransition();
    void lock();
    void unlock();
};

class CHudManager {
public:
    void activateScreen();
    void blink(int);
    void deactivateScreen();
    static void displayOnMinimap(LevelObject*, bool, bool);
    static CHudManager *getInstance();
    void hide();
    void lock();
    void show();
    void showSpyGauge(bool);
    void toggleSnipingScope(bool);
    void unlock();
    void useDriveBadBGInSpyGauge();

    unsigned char unknown_000[0xa4];
    RadioDisplay *radioDisplay;
    unsigned char unknown_0a8[0x38];
    Gauge *spyGauge;
};

class CameraManager {
public:
    void enterMode(int, LevelObject*, float, int);
    static CameraManager *getInstance();

    unsigned char unknown_000[0x28];
    CameraTarget *target;
};

class CinematicLayout {
public:
    void setDialog(int);
    void setName(int);
};

class Stream {
public:
    virtual void streamKeyFunction();
    virtual ~Stream() {}
};

class ResStream : public Stream {
public:
    ResStream(const char *file, int mode);
    virtual ~ResStream();

private:
    char buffer[1024];
    int unknown_404[7];
};

class DataStream : public Stream {
public:
    enum endian { ENDIAN_UNKNOWN };
    DataStream(Stream &stream, endian order);
    virtual void dataStreamKeyFunction();
    virtual ~DataStream() {}
    void Skip(int count);

private:
    Stream *stream;
    int order;
    int unknown_0c;
};

namespace Structs {

// What a level gives the player at its start.
class SpecialLevel {
public:
    // The vector of this header does not release its memory.
    struct SkillLevels : std::vector<int, GameAllocator<int> > {
        ~SkillLevels()
        {
            if (start)
                CustomFree(start, 0);
        }
    };

    void Read(DataStream &stream);

    int level;
    int cash;
    GameString safeHouse;
    GameString secondSafeHouse;
    SkillLevels skillLevels; // health, strength, driving, shooting
};

}

class DayTime {
public:
    static DayTime *Get();
    int getHour() const;
    int getMinute() const;
    void SetCinematicLightZone(GameString, int);
    void setTime(int, int);
    void Sleep();

    unsigned char unknown_000[0x34];
    bool stopped;
};

class EngineCar : public LevelObject {
public:
    void AppendCar(TrainCar*, bool);
    void resetPosition();
    void SetPath(Path*);
    void SetPositionByIndex(unsigned int);
    void SetSpeed(float);
};

class FactionsManager {
public:
    FactionsManager();
    static FactionsManager *getInstance();
    int getReputationLevel(int, int);
    void init();
    void lowerReputation(int, int);
    void setReputationLevel(int, int, int);
    static FactionsManager *s_factionsManager;
    static bool s_factionStatus[];
    static FactionsManager *instance()
    {
        if (!s_factionsManager) {
            s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54, 1) FactionsManager();
            s_factionsManager->init();
        }
        return s_factionsManager;
    }
    void setStatus(int faction, bool status) { s_factionStatus[faction] = status; }
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void setMissionDestination(vec3 const&);
    void unsetMissionDestination(vec3 const&);
    void clear() { gps->clean(); route.clear(); }

    GPS *gps;
    unsigned char unknown_004[0x40];
    std::vector<vec3, GameAllocator<vec3> > route;
};

class GS3DStuff {
public:
    static int GetCurrentLocation();
    static bool IsAllStreamingDone();
    static bool isStreaming();
    static void streamingInit();
    static void SwitchLocation(int);
    static float s_dt;
};

class GameObjectManager {
public:
    LevelObject *CreateGameObjectFromMetatype(int);
    LevelObject *disable(LevelObject*, bool);
    void enable(LevelObject*);
    const char *GetAlias(LevelObject const*) const;
    LevelObject *GetFirst(int) const;
    LevelObject *GetGameObjectByName(char const*, bool) const;
    bool HasAlias(LevelObject const*) const;
    static bool isAirplane(int);
    bool isBeingPurged(LevelObject const*) const;
    static bool isJetpack(int);
    void MakeAlias(char const*, LevelObject*);
    void RemoveAlias(LevelObject const*);
    LevelObject *removeFromGame(LevelObject*);
    void RequestOwnership(LevelObject*, LevelObjectOwner*);
    void SetInteraction(LevelObject*, int, int, int, int, float);
    LevelObject *SpawnGameObject(int);
    Character *spawnNPCInVehicle(Vehicle*, int, NPC*);
    void testGameObjects(int, bool (*)(LevelObject*), void (*)(LevelObject*));
    static GameObjectManager sGom;

    unsigned char unknown_000[0x10];
    TypeInfo *types;
};

class GhettoBlaster : public LevelObject {
public:
    void lockTune(char const*);
    void unlockTune();
};

class IMissionCondition {
public:

    const void *dispatch;
};

class InGameTextLayout {
public:
    void closeTutorial();
    void setInGameTextDialog(int);
    void setInGameTextSpeaker(int);
    void setRaceTimer(char const*);
    void setWarning(int);
    void setXtraMissionComplete(int, int, int);
    void showTutorial(int, int, int);
};

class Item {
public:
    static void place(int, vec3);
    static void removeAllPlacedItems();
};

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
    void AddTrackingSpot(LevelObject*);
    void EnterShopMenu(bool);
    static MenuMgr *getInstance();
    void ReleaseTrackingSpot(LevelObject*);

    unsigned char unknown_000[0x4];
    InGameTextLayout *textLayout;
    CinematicLayout *cinematicLayout;
    unsigned char unknown_00c[0xc1];
    bool useFakePosition;
    vec3 fakePosition;
    unsigned char unknown_0dc[0x1];
    bool hudHidden;
    unsigned char unknown_0de[0x2];
    bool unknown_e0;
    unsigned char unknown_0e1[0x1b];
    std::list<LevelObject *> trackingSpots;
};

class Mission {
public:
    enum eState { STATE_FAILED = 7 };
    int getLastObjectiveText() const;
    int getState() const;
    void idle();
    const void *mission(int) const;
    void registerCondition(IMissionCondition*);
    void removeCondition(IMissionCondition*);
    void setFailureCause(int);
    void setState(Mission::eState);

    unsigned char unknown_000[0x14];
    int unknown_14;
};

class MissionConditionBeQuick : public IMissionCondition {
public:
    MissionConditionBeQuick(int, int);

    unsigned char unknown_004[0x4];
    int unknown_08;
};

class MissionConditionDriveWell : public IMissionCondition {
public:
    MissionConditionDriveWell(Vehicle*, int*, int);

    unsigned char unknown_004[0x2c];
    int unknown_30;
};

class MissionConditionSneakFrom : public IMissionCondition {
public:
    MissionConditionSneakFrom(Character*, bool, bool);

    unsigned char unknown_004[0x8];
    int unknown_0c;
};

class MissionConditionStayBetween : public IMissionCondition {
public:
    MissionConditionStayBetween(LevelObject*, float, float);

    unsigned char unknown_004[0x14];
    int unknown_18;
};

class MissionConditionStayWithin : public IMissionCondition {
public:
    MissionConditionStayWithin(LevelObject*, int, int, int, bool, int);

    unsigned char unknown_004[0x24];
    int unknown_28;
};

class PlayerCustoms {
public:
    void Equip(CustomItem*);
    CustomItem *GetCustomItem(int) const;
    CustomItem *GetCustomItem(GameString const&) const;
    void UnEquipCustonList(ShopItemManager::BodyPart);

    unsigned char unknown_000[0x34];
    Player *owner;
};

class Race {
public:
    void addOpponent(Character*, Path const*, float);
    bool evaluate();
    void go();
    bool isPlayerWinner() const;
    void ready();
    void reset();
    void setPlayerPath(Path const*);
};

class RandomEncounterManager {
public:
    RandomEncounterManager();
    void Start();
    ~RandomEncounterManager();
    static RandomEncounterManager *getInstance() { static RandomEncounterManager s_randomEncounterManager; return &s_randomEncounterManager; }
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    void MiniSaveErase();
    bool MiniSaveExists() const;
    bool MiniSaveLoad();
    void MiniSaveSave(Script*, Mission*);

    int unknown_00;
    int unknown_04;
};

class Shop {
public:
    bool triggered() const;
    void unlock();
};

class SoundManager {
public:
    static SoundManager *getInstance();
    bool isSoundPlaying(vox::EmitterHandle&);
    vox::EmitterHandle playEx(char const*, vec3 const*, bool, float, float, bool, float, void (*)(vox::EmitterHandle&, void*, vox::EmitterExternState));
    void playPriorityAudio(char const*, bool);
    void playRadio(int);
    void resetEmitterHandle(vox::EmitterHandle&);
    void stop(char const*, float);
    void stop(vox::EmitterHandle&, float);
    void stopAllSfx();
    void stopRadio();
    static bool isSuspended();

    unsigned char unknown_000[0x13c];
    bool unknown_13c;
};

class SpawnMgr {
public:
    void EnableSpawns(bool);
    static SpawnMgr *Get();
    void Pause(bool);
    void SetChasedVehicle(Vehicle*);
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
    void _pushState(StateBase *state);
    static bool s_isInMainMenu;
    template <class T> T *pushState()
    {
        T *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) T();
        _pushState(state);
        return state;
    }
};

class StoryManager {
public:
    void addEscapeTarget(LevelObject*, int);
    void addHitTarget(std::vector<LevelObject*, GameAllocator<LevelObject*> >&, LevelObject*);
    void addProtectTarget(LevelObject*, int);
    void clearFailConditions();
    void clearProtectList();
    void clearEscapeList();
    const std::vector<EscapeTarget, GameAllocator<EscapeTarget> > &getEscapeList() const;
    static StoryManager *getInstance();
    int getLevel(int) const;
    int getNumHitTargets(std::vector<LevelObject*, GameAllocator<LevelObject*> >&) const;
    bool isMissionSkipping();
    void missionFail();
    void missionObjective(int, bool);
    void missionResumeFadeOut();
    void missionSkip();
    void missionSkipFadeOut();
    void missionStart(int, int, bool);
    void missionStop(bool);
    void removeEscapeTarget(LevelObject const*);
    void removeHitTarget(std::vector<LevelObject*, GameAllocator<LevelObject*> >&, LevelObject*);
    void removeProtectTarget(LevelObject*);
    void setFailureStringID(int);
    void updateHitList(std::vector<LevelObject*, GameAllocator<LevelObject*> >&, bool, bool);
    void LockAllShopItem();
    void UnequipAllShopItem();
    void ThrowOutAllShopItem();
    void UnlockAllShopItemWithLevel(int level, bool silent);
    void UnlockAllSafeHousesWithLevel(int level) const;
    void LockSafeHouse(const char *name) const;
    void UnlockSafeHouse(const char *name) const;
    static int s_raceTimer;
    static int s_raceTimeSeconds;

    unsigned int flags;
    Mission *mission;
    Race *race;
};

class StringManager {
public:
    const char *getString(int) const;
};

class TouchScreenBase {
public:
    void enable();
};

class TrainManager {
public:
    void createAllTrains();
    void destroyAllTrains();
    static TrainManager *getInstance();
};

class WantedLevelManager {
public:
    WantedLevelManager();
    void forceWantedLevel(int);
    static WantedLevelManager *getInstance();
    void lock(int);
    void resetWantedLevel();
    void resetWantedLevelRange();
    void restoreWantedLevel();
    void setWantedLevelRange(int, int);
    void storeWantedLevel();
    void unlock();
    static WantedLevelManager *sWlm;
    // The body of getInstance(), which retail expanded in some callers only.
    static WantedLevelManager *instance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }

    unsigned char unknown_000[0x4];
    int level;
    unsigned char unknown_008[0x64];
    bool enabledForActors;
    unsigned char unknown_06d[0xf];
    int unknown_7c;
};

class WeaponManager {
public:
    int getAmmo(int, WeaponInfos&);
    Weapon *getCurrentlyEquippedWeapon(int);
    static WeaponManager *getInstance();
    int getWeaponClass(int);
    Weapon *getWeaponInList(int, WeaponInfos&);
    Weapon *getWeaponOfClass(Character*, int) const;
    void lockAllWeapons(WeaponInfos&);
    void lockWeapon(int, WeaponInfos&);
    void setAmmo(int, int, WeaponInfos&);
    void unlimitedAmmo(WeaponInfos&, bool);
};

extern SpawnMgr gSpawnMgr;

class Checkpoint : public LevelObject {
public:
    virtual void unnamedSlot65();
    virtual void unnamedSlot66();

    unsigned char unknown_54[0x34];
    int unknown_88;
    int minimumWantedLevel;
    int maximumWantedLevel;
    bool unknown_94;
    bool unknown_95;
    bool unknown_96;
};

// Names provisional: classes seen only through one member each.
class Door : public LevelObject {
public:
    unsigned char unknown_54[0x90];
    bool unknown_e4;
};

class Projectile : public LevelObject {
public:
    void explode(bool, bool);
};

class Path : public LevelObject {};

template <> GSWeaponShopMenu *StateMachine::pushState<GSWeaponShopMenu>();

class Tank : public LevelObject {
public:
    virtual void unnamedSlot65();
    virtual void unnamedSlot66();
    virtual void unnamedSlot67();
    virtual void unnamedSlot68();
    virtual void unnamedSlot69();
    virtual void unnamedSlot70();
    virtual void unnamedSlot71();
    virtual void unnamedSlot72();
    virtual void unnamedSlot73();
    virtual void unnamedSlot74();
    virtual void unnamedSlot75();
    virtual void unnamedSlot76();
    virtual void unnamedSlot77();
    virtual void unnamedSlot78();
    virtual void unnamedSlot79(bool enable);
};

class UsableObject : public LevelObject {
public:
    virtual void unnamedSlot65();
    virtual void unnamedSlot66();
    virtual void unnamedSlot67();
    virtual void unnamedSlot68();
    virtual void addHealth(int amount, bool unknown);
    virtual void unnamedSlot70();
    virtual void unnamedSlot71();
    virtual void unnamedSlot72();
    virtual void unnamedSlot73();
    virtual void unnamedSlot74();
    virtual void use(int unknown);
    virtual void unnamedSlot76();
    virtual void unnamedSlot77();
    virtual void unnamedSlot78();
    virtual void unnamedSlot79();
    virtual void unnamedSlot80();
    virtual void tagForKill(bool tag, bool tracked);
};

class CameraTargetBase {
public:
    virtual ~CameraTargetBase();

    unsigned char unknown_04[0x44];
};

class CameraTarget : public CameraTargetBase, public LevelObject {
public:
    unsigned char unknown_9c[0x34];
    bool unknown_d0;
};

// The character meant by a script's object: itself, or a vehicle's driver.
inline Character *characterOf(LevelObject *object)
{
    if (object->isCharacter())
        return static_cast<Character *>(object);
    if (object->type->vehicle)
        return static_cast<Vehicle *>(object)->getDriver();
    return 0;
}


inline Character *Script::findCharacter(const GameString &name) const { return static_cast<Character *>(findObject(name)); }
inline Vehicle *Script::findVehicle(const GameString &name) const { return static_cast<Vehicle *>(findObject(name)); }
inline Character *Script::targetCharacter() const { return static_cast<Character *>(target); }

class IScriptCommand {
public:
    explicit IScriptCommand(Script *owner) : script(owner) {}

    virtual void setup();
    virtual void skip();
    virtual void skipInGame();
    virtual bool update(int elapsed);
    virtual void exit();
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    virtual int getType() const = 0;
    virtual void readData(IStreamBase *stream) = 0;
    virtual const char *getName() const = 0;
    virtual void print(int indent, bool verbose) const;

protected:
    Script *script;
};

inline bool Script::isTargetPlayer() const { return Player::s_player == target; }

namespace Data {

// Command records, filled by their generated readers (see Data.cpp).

class ActorAttack {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    int mode;
    GameString actorName;
    GameString targetName;
};

class ActorDie {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool silent;
    bool instant;
    GameString actorName;
};

class ActorFollow {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
    GameString targetName;
};

class ActorFollowPath {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorFollowTarget {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorMove {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorStartHurdle {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorUpdateHurdle {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorStartClimb {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorExitClimb {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorDrive {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorStartDriving {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class ActorStopDriving {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class ActorSetHijackable {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool hijackable;
    GameString actorName;
};

class ActorSetThrowable {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
    bool throwable;
};

class ActorGetIn {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
    bool unknown_0c;
    GameString actorName;
    bool unknown_14;
    GameString vehicleName;
};

class ActorGetOut {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
    GameString actorName;
    bool unknown_10;
};

class ActorDriveBad {
public:
    ActorDriveBad() : unknown_0c(0) {}
    virtual void finalize();
    virtual void read(IStreamBase *stream);
    virtual ~ActorDriveBad() { delete[] unknown_0c; }

    int type;
    unsigned int unknown_08;
    int *unknown_0c;
};

class ActorDriveRecklessly {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
    GameString actorName;
};

class ActorDriveTo {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString targetName;
    GameString actorName;
};

class ActorFlee {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
    GameString actorName;
};

class ActorSail {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorSteerTowardDeepWater {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorAllowCatchup {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorDriveWell {
public:
    ActorDriveWell() : unknown_0c(0) {}
    virtual void finalize();
    virtual void read(IStreamBase *stream);
    virtual ~ActorDriveWell() { delete[] unknown_0c; }

    int type;
    unsigned int unknown_08;
    int *unknown_0c;
};

class ActorApproachIntersection {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    GameString actorName;
};

class ActorCorrectCrash {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorStopForObject {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorOvertakeManeuver {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorPitManeuver {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorCutoffManeuver {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorBumpManeuver {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorCopStop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorWalkTo {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString targetName;
    GameString actorName;
};

class ActorRunTo {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString targetName;
    GameString actorName;
};

class ActorSetAnim {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int animation;
    int random;
    float speed;
    GameString actorName;
};

class ActorSetAnim2 {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int firstAnimation;
    int animation;
    GameString actorName;
};

class ActorSetMood {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int animationSet;
    GameString actorName;
};

class ActorSetWeapon {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
    GameString actorName;
    int weapon;
};

class ActorShutdown {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorSpyTarget {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int minimum;
    int maximum;
    GameString targetName;
};

class ActorStayWithin {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int minimum;
    int maximum;
    bool unknown_10;
    int unknown_14;
    int unknown_18;
    GameString actorName;
};

class ActorArrestTarget {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorSetBusted {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool busted;
    GameString actorName;
};

class ActorInteractWithVehicle {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int action;
    GameString actorName;
    GameString vehicleName;
};

class ActorWaitAndSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int property;
    GameString actorName;
    int value;
    int delay;
};

class ActorWaitCurrentAnimAndSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int property;
    bool subAnimation;
    GameString actorName;
    int value;
};

class ActorDown {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorStunned {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorRaiseWeapon {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorLowerWeapon {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorMeleeReset {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorMeleeHit {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorMeleeKick {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorMeleeAttack {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorShoot {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorStopShooting {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorReload {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorReloadWeapon {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorEquipWeapon {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorEquipMeleeWeapon {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorUnequipWeapon {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorCombat {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorRun {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorWalk {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorStop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorMoveCovered {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    float angle;
    float speed;
};

class ActorFaceTarget {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool aimOnly;
    GameString actorName;
};

class ActorAimTarget {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorSearchForWanted {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorGuard {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorWaitGetIn {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
    GameString vehicleName;
};

class ActorWaitGetOut {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorWaitStop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ActorTakeCover {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
};

class ActorLeaveCover {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
};

class ActorSneakFrom {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    bool unknown_09;
    GameString actorName;
};

class ActorCanFight {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool canFight;
    bool canFightPlayer;
    GameString actorName;
};

class ActorCanCombatMove {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
    GameString actorName;
};

class ActorCanUseVehiclesInCombat {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
    GameString actorName;
};

class ActorCanUseCoversInCombat {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
    GameString actorName;
};

class ActorCanGetOut {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
    GameString actorName;
};

class ActorSetScriptedBehavior {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    int scriptID;
    GameString actorName;
    bool unknown_14;
};

class ActorActivateScriptedBehaviorScript {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
    bool unknown_0c;
};

class ActorSetPath {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    bool unknown_09;
    GameString pathName;
    bool unknown_10;
    GameString actorName;
    int unknown_18;
};

class ActorSetPathDestination {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool pause;
};

class ActorSetGuard {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    float unknown_08;
    float unknown_0c;
    bool unknown_10;
    GameString actorName;
};

class ActorSetDetectionRadius {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    float radius;
    GameString actorName;
};

class ActorTurnToward {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
};

class ActorSetInTurret {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
    GameString turretName;
};

class ActorRequestToken {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class ActorRelinquishToken {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class ActorSetFaction {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int faction;
    GameString actorName;
};

class ActorSetMoveAnimation {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool loop;
    float speed;
    GameString actorName;
};

class ActorGetInCover {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool inCover;
    GameString actorName;
};

class ActorSetMinimumRange {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int range;
    GameString actorName;
};

class VehicleDestroy {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    bool unknown_09;
    GameString vehicleName;
};

class VehicleEnableRadio {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
};

class VehicleSetSpeed {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int speed;
    GameString vehicleName;
};

class VehicleChasePlayer {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString driverName;
    GameString vehicleName;
};

class VehicleSetLock {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool locked;
    GameString vehicleName;
};

class VehicleBounce {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int frontBounce;
    int rearBounce;
    GameString vehicleName;
};

class VehicleLockDoors {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString vehicleName;
};

class VehicleUnlockDoors {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString vehicleName;
};

class CamDefault {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int blendTime;
};

class CamSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString cameraName;
    bool unknown_0c;
    GameString targetName;
    int blendTime;
};

class CamToggleSniperScope {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
};

class ControlsSetLock {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool locked;
};

class CineStart {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool useSnipingTransition;
};

class CineStop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class CinePlay {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
};

class CineEnd {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
};

class CineFadeIn {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int duration;
};

class CineFadeOut {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int duration;
};

class CineExplosion {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class Dialog {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int listenAnimation;
    int listenDelay;
    GameString soundName;
    GameString speakerName;
    int animation;
    int animationDelay;
    int text;
    int duration;
};

class GameSave {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class IngameTextSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int text;
};

class IngameTextSetVar {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int text;
    int variable;
};

class HudHighlight {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int element;
};

class ItemPlace {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
    int item;
};

class ItemRemoveAll {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class FactionStatus {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool status;
    int faction;
};

class MissionStart {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int mission;
    bool unknown_0c;
    bool unknown_0d;
};

class MissionStop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
};

class MissionReward {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int cash;
    int reputation;
    GameString sound;
};

class MissionObjective {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int objective;
};

class MissionChapterEndAchievement {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int chapterID;
};

class MissionStoreID {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int missionID;
};

class ObjectAlias {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString alias;
    GameString objectName;
};

class ObjectCatchUp {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    GameString objectName;
    GameString targetName;
};

class ObjectDisable {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectEnable {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
    bool unknown_14;
    bool unknown_15;
};

class ObjectSetTargetable {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
    bool targetable;
};

class ObjectSetIndestructible {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool indestructible;
    GameString objectName;
};

class ObjectFindClosestByName {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString alias;
    GameString referenceName;
    GameString lookupName;
};

class ObjectFindClosestCheckpoint {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString alias;
    GameString referenceName;
    GameString lookupName;
};

class ObjectRemoveAlias {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectFindRandom {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString unknown_08;
    int unknown_0c;
    GameString unknown_10;
    int unknown_14;
};

class ObjectMoveTo {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString targetName;
    GameString objectName;
};

class ObjectRelease {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectReleaseWhenDead {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectSetBehavior {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int behavior;
    GameString objectName;
};

class ObjectSetInteraction {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    GameString objectName;
    int unknown_1c;
};

class ObjectSetProperty {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int property;
    GameString objectName;
    int value;
};

class ObjectSpawnFromList {
public:
    ObjectSpawnFromList() : metatypes(0) {}
    virtual void finalize();
    virtual void read(IStreamBase *stream);
    virtual ~ObjectSpawnFromList() ;

    int type;
    GameString placeName;
    unsigned int metatypeCount;
    int *metatypes;
    GameString alias;
};

class ObjectStop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectSetRandomDestination {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectSetNearestWaterEdgeDestination {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectToEscape {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool highlight;
    int distance;
    GameString objectName;
};

class ObjectToProtect {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int distance;
    bool protect;
    GameString objectName;
};

class ObjectEnableCollisions {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectDisableCollisions {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectApplyDamage {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int amount;
    int damageType;
    GameString objectName;
};

class ObjectUse {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectGiveHealth {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    int amount;
    GameString objectName;
};

class ObjectHighlight {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int highlight;
    GameString objectName;
};

class ObjectSetPath {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool loop;
    GameString pathName;
    GameString objectName;
};

class ObjectPlaySFX {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int sound;
    GameString objectName;
};

class ObjectPlaySFXWithWeaponCondition {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    int unknown_0c;
    int unknown_10;
    GameString objectName;
    int weaponType;
};

class ObjectPlayVFX {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int effect;
    GameString objectName;
};

class ObjectPlayParticleFX {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int effect;
    GameString objectName;
};

class ObjectPlayProjectileExplosionSound {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class ObjectSetVisible {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
    bool visible;
};

class ObjectAssign {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
    int unknown_0c;
};

class ObjectSetImmobilized {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool immobilized;
    GameString objectName;
};

class PlayerSetName {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int name;
};

class PlayerSwitch {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString playerName;
};

class PlayerGiveCash {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int cash;
};

class PlayerWaitForTargetInSniperSight {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool highlight;
    GameString targetName;
};

class PlayerStorePosition {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class PlayerRestorePosition {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class PlayerSetLevel {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int level;
};

class PlayerEquip {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int item;
};

class PlayerUnequip {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int item;
};

class PlayerBuy {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int item;
};

class PlayerUnbuy {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int item;
};

class PlayerLock {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int item;
};

class PlayerUnlock {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int item;
};

class PlayerRecordFakePosition {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class PlayerSetInInputs {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
};

class PlayerSetUnlimitedAmmo {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
};

class PropAttach {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int prop;
    GameString actorName;
};

class PropShoot {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class PropThrow {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class PropStopShoot {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString actorName;
};

class ScriptAssign {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
    GameString role;
};

class ScriptLock {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int scriptID;
};

class ScriptPlay {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int scriptID;
};

class ScriptPlayRandom {
public:
    ScriptPlayRandom() : scriptIDs(0) {}
    virtual void finalize();
    virtual void read(IStreamBase *stream);
    virtual ~ScriptPlayRandom() { delete[] scriptIDs; }

    int type;
    unsigned int scriptCount;
    int *scriptIDs;
};

class ScriptRewindStop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class ScriptUnlock {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int scriptID;
};

class ScriptUnlockIfVar {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int comparison;
    int scriptID;
    int limit;
    int variable;
};

class StoryEnableWantedForActors {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
};

class StorySetWanted {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int level;
};

class StoryRaiseWanted {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int level;
};

class StoryDropWanted {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int level;
};

class StoryWaitWantedLevel {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool atLeast;
    int level;
};

class StoryLockWantedLevel {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool locked;
    int maximum;
    int minimum;
};

class StorySetWantedLevelRange {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int maximum;
    int minimum;
};

class StoryRemAllFail {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class StoryTimer {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int text;
    int duration;
};

class StoryWaitEscape {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class StoryWait {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int duration;
};

class StoryWaitBeaten {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString targetName1;
    GameString targetName2;
    GameString targetName3;
    GameString targetName4;
    GameString targetName5;
};

class StoryWaitCheckpoint {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString checkpointName;
    int checkpoint;
    int unknown_10;
    bool unknown_14;
    bool unknown_15;
};

class StoryWaitDetected {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class StoryWaitCheckpointVehicle {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString checkpointName;
    int leaveVehicleText;
    int enterVehicleText;
    GameString vehicleName;
    int wrongVehicleText;
};

class StoryWaitCondition {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
    GameString targetName1;
    GameString targetName10;
    GameString targetName2;
    GameString targetName3;
    GameString targetName4;
    GameString targetName5;
    GameString targetName6;
    GameString targetName7;
    GameString targetName8;
    GameString targetName9;
};

class StoryWaitKilled {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    GameString targetName1;
    GameString targetName10;
    GameString targetName2;
    GameString targetName3;
    GameString targetName4;
    GameString targetName5;
    GameString targetName6;
    GameString targetName7;
    GameString targetName8;
    GameString targetName9;
};

class StoryWaitLevel {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int level;
};

class StoryWaitObjectRelease {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString objectName;
};

class WaitForPlayerLanding {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class StoryWaitPhoto {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString targetName;
};

class StoryWaitScript {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int scriptID;
};

class StoryWaitStolen {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool highlight;
    GameString vehicleName;
};

class StoryFail {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int text;
};

class SystemPlayMusic {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int loop;
    GameString music;
};

class SystemStopMusic {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString music;
};

class SystemPlaySfx {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString sound;
};

class SystemPushMenu {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int menu;
};

class SystemOpenShop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString unknown_08;
};

class SystemCloseShop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class SystemStopSfx {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString sound;
};

class SystemRandom {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int maximum;
    int minimum;
    int property;
};

class SystemRepeatRandom {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int interval;
    int maximum;
    int minimum;
};

class SystemSpawnEnable {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
};

class SystemPreventSpawnInFrontOfVehicle {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool prevent;
    GameString vehicleName;
};

class SystemSwitchLocation {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int location;
};

class SystemWaitForStreaming {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool waitForStreaming;
};

class SystemDebug {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString message;
};

class SystemSkipCurrentMission {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class SystemActivateStreaming {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
};

class SystemActivateSpawn {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool enable;
};

class SystemOpenMenu {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString menuName;
};

class SystemCloseMenu {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString menuName;
};

class SystemSetLightZone {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
    GameString zoneName;
};

class SystemActivateHud {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool activate;
};

class RaceStart {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString pathName;
};

class RaceAddRival {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString vehicleName;
    GameString pathName;
    int speed;
};

class RaceWaitEnded {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class TimeSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int hour;
    int minute;
};

class TimeStop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool stop;
};

class TimeSleep {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class TimeWait {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int hour;
    int minute;
    bool nextDay;
};

class GhettoBlasterLockTune {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString tune;
    GameString blasterName;
};

class GhettoBlasterUnlockTune {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString blasterName;
};

class TrainDisableAll {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class TrainEnableAll {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class TrainSetSpeed {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int speed;
    GameString trainName;
};

class TrainSetPosition {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int position;
    GameString trainName;
};

class TutorialHide {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

class TutorialPop {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int second;
    int first;
};

class TutorialShow {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int text;
    int unknown_0c;
};

class VarInc {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int variable;
    int amount;
};

class VarSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int variable;
    int value;
};

class VarWait {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    bool unknown_08;
    int variable;
    int value;
};

class BehaviorDebug {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    GameString unknown_08;
    int phase;
};

class BehaviorMonitorAnimationForExit {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int animation;
    GameString actorName;
    bool unknown_10;
};

class BehaviorUpdateTriggers {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
    int unknown_08;
};

class Ber {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

}

template <class Record> class ScriptCommand : public IScriptCommand, public Record {
public:
    // Record() clears the members of every record without its own constructor.
    explicit ScriptCommand(Script *owner) : IScriptCommand(owner), Record() {}

    virtual int getType() const;
    virtual void readData(IStreamBase *stream);
};

// Retail calls these two constructors instead of expanding them: they are the
// largest ones, so the inliner's budget probably ran out.
template <> ScriptCommand<Data::StoryWaitCondition>::ScriptCommand(Script *owner);
template <> ScriptCommand<Data::StoryWaitKilled>::ScriptCommand(Script *owner);

// Declares what every command has besides its constructor: a factory and a name.
#define SCRIPT_COMMAND                              \
    static IScriptCommand *create(Script *owner);   \
    virtual const char *getName() const

namespace ScriptCommands {

class ActorAttack : public ScriptCommand<Data::ActorAttack> {
public:
    SCRIPT_COMMAND;
    explicit ActorAttack(Script *owner);
    virtual void setup();
    virtual void revert();

    int reputation;
};

class ActorDie : public ScriptCommand<Data::ActorDie> {
public:
    SCRIPT_COMMAND;
    explicit ActorDie(Script *owner);
    virtual void setup();
};

class ActorFollow : public ScriptCommand<Data::ActorFollow> {
public:
    SCRIPT_COMMAND;
    explicit ActorFollow(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ActorFollowPath : public ScriptCommand<Data::ActorFollowPath> {
public:
    SCRIPT_COMMAND;
    explicit ActorFollowPath(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual void revert();
};

class ActorFollowTarget : public ScriptCommand<Data::ActorFollowTarget> {
public:
    SCRIPT_COMMAND;
    explicit ActorFollowTarget(Script *owner);
    virtual void setup();
};

class ActorMove : public ScriptCommand<Data::ActorMove> {
public:
    SCRIPT_COMMAND;
    explicit ActorMove(Script *owner);
    virtual void setup();
};

class ActorStartHurdle : public ScriptCommand<Data::ActorStartHurdle> {
public:
    SCRIPT_COMMAND;
    explicit ActorStartHurdle(Script *owner);
    virtual void setup();
};

class ActorUpdateHurdle : public ScriptCommand<Data::ActorUpdateHurdle> {
public:
    SCRIPT_COMMAND;
    explicit ActorUpdateHurdle(Script *owner);
    virtual void setup();
};

class ActorStartClimb : public ScriptCommand<Data::ActorStartClimb> {
public:
    SCRIPT_COMMAND;
    explicit ActorStartClimb(Script *owner);
    virtual void setup();
};

class ActorExitClimb : public ScriptCommand<Data::ActorExitClimb> {
public:
    SCRIPT_COMMAND;
    explicit ActorExitClimb(Script *owner);
    virtual void setup();
};

class ActorDrive : public ScriptCommand<Data::ActorDrive> {
public:
    SCRIPT_COMMAND;
    explicit ActorDrive(Script *owner);
    virtual void setup();
};

class ActorStartDriving : public ScriptCommand<Data::ActorStartDriving> {
public:
    SCRIPT_COMMAND;
    explicit ActorStartDriving(Script *owner) : ScriptCommand<Data::ActorStartDriving>(owner) {}
    virtual void setup();
};

class ActorStopDriving : public ScriptCommand<Data::ActorStopDriving> {
public:
    SCRIPT_COMMAND;
    explicit ActorStopDriving(Script *owner) : ScriptCommand<Data::ActorStopDriving>(owner) {}
    virtual void setup();
};

class ActorSetHijackable : public ScriptCommand<Data::ActorSetHijackable> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetHijackable(Script *owner) : ScriptCommand<Data::ActorSetHijackable>(owner) {}
    virtual void setup();
    virtual void revert();
};

class ActorSetThrowable : public ScriptCommand<Data::ActorSetThrowable> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetThrowable(Script *owner) : ScriptCommand<Data::ActorSetThrowable>(owner) {}
    virtual void setup();
    virtual void revert();
};

class ActorGetIn : public ScriptCommand<Data::ActorGetIn> {
public:
    SCRIPT_COMMAND;
    explicit ActorGetIn(Script *owner);
    virtual void setup();
    virtual void skip();
};

class ActorGetOut : public ScriptCommand<Data::ActorGetOut> {
public:
    SCRIPT_COMMAND;
    explicit ActorGetOut(Script *owner);
    virtual void setup();
    virtual void skip();
};

class ActorDriveBad : public ScriptCommand<Data::ActorDriveBad> {
public:
    SCRIPT_COMMAND;
    explicit ActorDriveBad(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    // Retail calls this from the deleting destructor instead of expanding it there. Stand-in: "noinline" forces that here.
    virtual __attribute__((noinline)) ~ActorDriveBad() {}

    void addPenalty(float &time, float penalty)
    {
        if (penalty > 0.0f) {
            time += penalty;
            score -= penalty;
        }
    }
    void rewindScripts()
    {
        for (int i = 0; i < unknown_08; i++) {
            if (ScriptManager::getInstance()->getScript(unknown_0c[i], Script::TYPE_MISSION)->state == Script::STATE_FINISHED)
                ScriptManager::getInstance()->getScript(unknown_0c[i], Script::TYPE_MISSION)->rewind(-1, false);
        }
    }

    Vehicle *target;
    float score;
    int health;
    int destroyedCount;
    float speedTime;
    float airTime;
    float unknown_30;
    float wantedTime;
    int wantedLevel;
};

class ActorDriveRecklessly : public ScriptCommand<Data::ActorDriveRecklessly> {
public:
    SCRIPT_COMMAND;
    explicit ActorDriveRecklessly(Script *owner);
    virtual void setup();
};

class ActorDriveTo : public ScriptCommand<Data::ActorDriveTo> {
public:
    SCRIPT_COMMAND;
    explicit ActorDriveTo(Script *owner);
    virtual void setup();
    virtual void skip();
};

class ActorFlee : public ScriptCommand<Data::ActorFlee> {
public:
    SCRIPT_COMMAND;
    explicit ActorFlee(Script *owner);
    virtual void setup();
};

class ActorSail : public ScriptCommand<Data::ActorSail> {
public:
    SCRIPT_COMMAND;
    explicit ActorSail(Script *owner) : ScriptCommand<Data::ActorSail>(owner) {}
    virtual void setup();
};

class ActorSteerTowardDeepWater : public ScriptCommand<Data::ActorSteerTowardDeepWater> {
public:
    SCRIPT_COMMAND;
    explicit ActorSteerTowardDeepWater(Script *owner) : ScriptCommand<Data::ActorSteerTowardDeepWater>(owner) {}
    virtual void setup();
};

class ActorAllowCatchup : public ScriptCommand<Data::ActorAllowCatchup> {
public:
    SCRIPT_COMMAND;
    explicit ActorAllowCatchup(Script *owner);
    virtual void setup();
};

class ActorDriveWell : public ScriptCommand<Data::ActorDriveWell> {
public:
    SCRIPT_COMMAND;
    explicit ActorDriveWell(Script *owner);
    virtual void setup();
    virtual void revert();
    // Retail calls this from the deleting destructor instead of expanding it there. Stand-in: "noinline" forces that here.
    virtual __attribute__((noinline)) ~ActorDriveWell() {}
};

class ActorApproachIntersection : public ScriptCommand<Data::ActorApproachIntersection> {
public:
    SCRIPT_COMMAND;
    explicit ActorApproachIntersection(Script *owner);
    virtual void setup();
};

class ActorCorrectCrash : public ScriptCommand<Data::ActorCorrectCrash> {
public:
    SCRIPT_COMMAND;
    explicit ActorCorrectCrash(Script *owner);
    virtual void setup();
};

class ActorStopForObject : public ScriptCommand<Data::ActorStopForObject> {
public:
    SCRIPT_COMMAND;
    explicit ActorStopForObject(Script *owner);
    virtual void setup();
};

class ActorOvertakeManeuver : public ScriptCommand<Data::ActorOvertakeManeuver> {
public:
    SCRIPT_COMMAND;
    explicit ActorOvertakeManeuver(Script *owner) : ScriptCommand<Data::ActorOvertakeManeuver>(owner) {}
    virtual void setup();
};

class ActorPitManeuver : public ScriptCommand<Data::ActorPitManeuver> {
public:
    SCRIPT_COMMAND;
    explicit ActorPitManeuver(Script *owner);
    virtual void setup();
};

class ActorCutoffManeuver : public ScriptCommand<Data::ActorCutoffManeuver> {
public:
    SCRIPT_COMMAND;
    explicit ActorCutoffManeuver(Script *owner);
    virtual void setup();
};

class ActorBumpManeuver : public ScriptCommand<Data::ActorBumpManeuver> {
public:
    SCRIPT_COMMAND;
    explicit ActorBumpManeuver(Script *owner);
    virtual void setup();
};

class ActorCopStop : public ScriptCommand<Data::ActorCopStop> {
public:
    SCRIPT_COMMAND;
    explicit ActorCopStop(Script *owner);
    virtual void setup();
};

class ActorWalkTo : public ScriptCommand<Data::ActorWalkTo> {
public:
    SCRIPT_COMMAND;
    explicit ActorWalkTo(Script *owner);
    virtual void setup();
    virtual void skip();
};

class ActorRunTo : public ScriptCommand<Data::ActorRunTo> {
public:
    SCRIPT_COMMAND;
    explicit ActorRunTo(Script *owner);
    virtual void setup();
    virtual void skip();
};

class ActorSetAnim : public ScriptCommand<Data::ActorSetAnim> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetAnim(Script *owner);
    virtual void setup();
};

class ActorSetAnim2 : public ScriptCommand<Data::ActorSetAnim2> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetAnim2(Script *owner);
    virtual void setup();
    virtual void skip();
};

class ActorSetMood : public ScriptCommand<Data::ActorSetMood> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetMood(Script *owner);
    virtual void setup();
};

class ActorSetWeapon : public ScriptCommand<Data::ActorSetWeapon> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetWeapon(Script *owner);
    virtual void setup();
    virtual void skipInGame();
    virtual void revert();
    void removeWeapon(Character*, int);
    void restorePreviousWeapon(Character*, int);
    void setWeapon(Character*, int);

    int previousWeapon;
};

class ActorShutdown : public ScriptCommand<Data::ActorShutdown> {
public:
    SCRIPT_COMMAND;
    explicit ActorShutdown(Script *owner);
    virtual void setup();
};

class ActorSpyTarget : public ScriptCommand<Data::ActorSpyTarget> {
public:
    SCRIPT_COMMAND;
    explicit ActorSpyTarget(Script *owner);
    virtual void setup();
};

class ActorStayWithin : public ScriptCommand<Data::ActorStayWithin> {
public:
    SCRIPT_COMMAND;
    explicit ActorStayWithin(Script *owner);
    virtual void setup();
};

class ActorArrestTarget : public ScriptCommand<Data::ActorArrestTarget> {
public:
    SCRIPT_COMMAND;
    explicit ActorArrestTarget(Script *owner);
    virtual void setup();
};

class ActorSetBusted : public ScriptCommand<Data::ActorSetBusted> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetBusted(Script *owner);
    virtual void setup();
};

class ActorInteractWithVehicle : public ScriptCommand<Data::ActorInteractWithVehicle> {
public:
    SCRIPT_COMMAND;
    explicit ActorInteractWithVehicle(Script *owner) : ScriptCommand<Data::ActorInteractWithVehicle>(owner) {}
    virtual void setup();
};

class ActorWaitAndSet : public ScriptCommand<Data::ActorWaitAndSet> {
public:
    SCRIPT_COMMAND;
    explicit ActorWaitAndSet(Script *owner);
    virtual void setup();

    int timer;
};

class ActorWaitCurrentAnimAndSet : public ScriptCommand<Data::ActorWaitCurrentAnimAndSet> {
public:
    SCRIPT_COMMAND;
    explicit ActorWaitCurrentAnimAndSet(Script *owner);
    virtual void setup();
};

class ActorDown : public ScriptCommand<Data::ActorDown> {
public:
    SCRIPT_COMMAND;
    explicit ActorDown(Script *owner) : ScriptCommand<Data::ActorDown>(owner) {}
    virtual void setup();
};

class ActorStunned : public ScriptCommand<Data::ActorStunned> {
public:
    SCRIPT_COMMAND;
    explicit ActorStunned(Script *owner);
    virtual void setup();
};

class ActorRaiseWeapon : public ScriptCommand<Data::ActorRaiseWeapon> {
public:
    SCRIPT_COMMAND;
    explicit ActorRaiseWeapon(Script *owner);
    virtual void setup();
};

class ActorLowerWeapon : public ScriptCommand<Data::ActorLowerWeapon> {
public:
    SCRIPT_COMMAND;
    explicit ActorLowerWeapon(Script *owner);
    virtual void setup();
};

class ActorMeleeReset : public ScriptCommand<Data::ActorMeleeReset> {
public:
    SCRIPT_COMMAND;
    explicit ActorMeleeReset(Script *owner) : ScriptCommand<Data::ActorMeleeReset>(owner) {}
    virtual void setup();
};

class ActorMeleeHit : public ScriptCommand<Data::ActorMeleeHit> {
public:
    SCRIPT_COMMAND;
    explicit ActorMeleeHit(Script *owner) : ScriptCommand<Data::ActorMeleeHit>(owner) {}
    virtual void setup();
};

class ActorMeleeKick : public ScriptCommand<Data::ActorMeleeKick> {
public:
    SCRIPT_COMMAND;
    explicit ActorMeleeKick(Script *owner) : ScriptCommand<Data::ActorMeleeKick>(owner) {}
    virtual void setup();
};

class ActorMeleeAttack : public ScriptCommand<Data::ActorMeleeAttack> {
public:
    SCRIPT_COMMAND;
    explicit ActorMeleeAttack(Script *owner);
    virtual void setup();
};

class ActorShoot : public ScriptCommand<Data::ActorShoot> {
public:
    SCRIPT_COMMAND;
    explicit ActorShoot(Script *owner);
    virtual void setup();
};

class ActorStopShooting : public ScriptCommand<Data::ActorStopShooting> {
public:
    SCRIPT_COMMAND;
    explicit ActorStopShooting(Script *owner);
    virtual void setup();
};

class ActorReload : public ScriptCommand<Data::ActorReload> {
public:
    SCRIPT_COMMAND;
    explicit ActorReload(Script *owner);
    virtual void setup();
};

class ActorReloadWeapon : public ScriptCommand<Data::ActorReloadWeapon> {
public:
    SCRIPT_COMMAND;
    explicit ActorReloadWeapon(Script *owner);
    virtual void setup();
};

class ActorEquipWeapon : public ScriptCommand<Data::ActorEquipWeapon> {
public:
    SCRIPT_COMMAND;
    explicit ActorEquipWeapon(Script *owner);
    virtual void setup();
};

class ActorEquipMeleeWeapon : public ScriptCommand<Data::ActorEquipMeleeWeapon> {
public:
    SCRIPT_COMMAND;
    explicit ActorEquipMeleeWeapon(Script *owner);
    virtual void setup();
};

class ActorUnequipWeapon : public ScriptCommand<Data::ActorUnequipWeapon> {
public:
    SCRIPT_COMMAND;
    explicit ActorUnequipWeapon(Script *owner);
    virtual void setup();
};

class ActorCombat : public ScriptCommand<Data::ActorCombat> {
public:
    SCRIPT_COMMAND;
    explicit ActorCombat(Script *owner);
    virtual void setup();
};

class ActorRun : public ScriptCommand<Data::ActorRun> {
public:
    SCRIPT_COMMAND;
    explicit ActorRun(Script *owner);
    virtual void setup();
};

class ActorWalk : public ScriptCommand<Data::ActorWalk> {
public:
    SCRIPT_COMMAND;
    explicit ActorWalk(Script *owner);
    virtual void setup();
};

class ActorStop : public ScriptCommand<Data::ActorStop> {
public:
    SCRIPT_COMMAND;
    explicit ActorStop(Script *owner);
    virtual void setup();
};

class ActorMoveCovered : public ScriptCommand<Data::ActorMoveCovered> {
public:
    SCRIPT_COMMAND;
    explicit ActorMoveCovered(Script *owner) : ScriptCommand<Data::ActorMoveCovered>(owner) {}
    virtual void setup();
};

class ActorFaceTarget : public ScriptCommand<Data::ActorFaceTarget> {
public:
    SCRIPT_COMMAND;
    explicit ActorFaceTarget(Script *owner) : ScriptCommand<Data::ActorFaceTarget>(owner) {}
    virtual void setup();
};

class ActorAimTarget : public ScriptCommand<Data::ActorAimTarget> {
public:
    SCRIPT_COMMAND;
    explicit ActorAimTarget(Script *owner) : ScriptCommand<Data::ActorAimTarget>(owner) {}
    virtual void setup();
};

class ActorSearchForWanted : public ScriptCommand<Data::ActorSearchForWanted> {
public:
    SCRIPT_COMMAND;
    explicit ActorSearchForWanted(Script *owner);
    virtual void setup();
};

class ActorGuard : public ScriptCommand<Data::ActorGuard> {
public:
    SCRIPT_COMMAND;
    explicit ActorGuard(Script *owner);
    virtual void setup();
};

class ActorWaitGetIn : public ScriptCommand<Data::ActorWaitGetIn> {
public:
    SCRIPT_COMMAND;
    explicit ActorWaitGetIn(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);

    bool waiting;
};

class ActorWaitGetOut : public ScriptCommand<Data::ActorWaitGetOut> {
public:
    SCRIPT_COMMAND;
    explicit ActorWaitGetOut(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);

    bool waiting;
};

class ActorWaitStop : public ScriptCommand<Data::ActorWaitStop> {
public:
    SCRIPT_COMMAND;
    explicit ActorWaitStop(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    static bool isStopped(Character*);

    bool waiting;
};

class ActorTakeCover : public ScriptCommand<Data::ActorTakeCover> {
public:
    SCRIPT_COMMAND;
    explicit ActorTakeCover(Script *owner) : ScriptCommand<Data::ActorTakeCover>(owner) {}
    virtual void setup();
};

class ActorLeaveCover : public ScriptCommand<Data::ActorLeaveCover> {
public:
    SCRIPT_COMMAND;
    explicit ActorLeaveCover(Script *owner) : ScriptCommand<Data::ActorLeaveCover>(owner) {}
    virtual void setup();
};

class ActorSneakFrom : public ScriptCommand<Data::ActorSneakFrom> {
public:
    SCRIPT_COMMAND;
    explicit ActorSneakFrom(Script *owner);
    virtual void setup();
    virtual void revert();

    IMissionCondition *condition;
};

class ActorCanFight : public ScriptCommand<Data::ActorCanFight> {
public:
    SCRIPT_COMMAND;
    explicit ActorCanFight(Script *owner) : ScriptCommand<Data::ActorCanFight>(owner) {}
    virtual void setup();
};

class ActorCanCombatMove : public ScriptCommand<Data::ActorCanCombatMove> {
public:
    SCRIPT_COMMAND;
    explicit ActorCanCombatMove(Script *owner) : ScriptCommand<Data::ActorCanCombatMove>(owner) {}
    virtual void setup();
};

class ActorCanUseVehiclesInCombat : public ScriptCommand<Data::ActorCanUseVehiclesInCombat> {
public:
    SCRIPT_COMMAND;
    explicit ActorCanUseVehiclesInCombat(Script *owner) : ScriptCommand<Data::ActorCanUseVehiclesInCombat>(owner) {}
    virtual void setup();
};

class ActorCanUseCoversInCombat : public ScriptCommand<Data::ActorCanUseCoversInCombat> {
public:
    SCRIPT_COMMAND;
    explicit ActorCanUseCoversInCombat(Script *owner) : ScriptCommand<Data::ActorCanUseCoversInCombat>(owner) {}
    virtual void setup();
};

class ActorCanGetOut : public ScriptCommand<Data::ActorCanGetOut> {
public:
    SCRIPT_COMMAND;
    explicit ActorCanGetOut(Script *owner) : ScriptCommand<Data::ActorCanGetOut>(owner) {}
    virtual void setup();
};

class ActorSetScriptedBehavior : public ScriptCommand<Data::ActorSetScriptedBehavior> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetScriptedBehavior(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ActorActivateScriptedBehaviorScript : public ScriptCommand<Data::ActorActivateScriptedBehaviorScript> {
public:
    SCRIPT_COMMAND;
    explicit ActorActivateScriptedBehaviorScript(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ActorSetPath : public ScriptCommand<Data::ActorSetPath> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetPath(Script *owner) : ScriptCommand<Data::ActorSetPath>(owner) {}
    virtual void setup();
    virtual void skip();
    virtual void revert();
};

class ActorSetPathDestination : public ScriptCommand<Data::ActorSetPathDestination> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetPathDestination(Script *owner) : ScriptCommand<Data::ActorSetPathDestination>(owner) {}
    virtual void setup();
};

class ActorSetGuard : public ScriptCommand<Data::ActorSetGuard> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetGuard(Script *owner) : ScriptCommand<Data::ActorSetGuard>(owner) {}
    virtual void setup();
};

class ActorSetDetectionRadius : public ScriptCommand<Data::ActorSetDetectionRadius> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetDetectionRadius(Script *owner) : ScriptCommand<Data::ActorSetDetectionRadius>(owner) {}
    virtual void setup();
};

class ActorTurnToward : public ScriptCommand<Data::ActorTurnToward> {
public:
    SCRIPT_COMMAND;
    explicit ActorTurnToward(Script *owner) : ScriptCommand<Data::ActorTurnToward>(owner) {}
    virtual void setup();
};

class ActorSetInTurret : public ScriptCommand<Data::ActorSetInTurret> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetInTurret(Script *owner);
    virtual void setup();
};

class ActorRequestToken : public ScriptCommand<Data::ActorRequestToken> {
public:
    SCRIPT_COMMAND;
    explicit ActorRequestToken(Script *owner) : ScriptCommand<Data::ActorRequestToken>(owner) {}
    virtual void setup();
};

class ActorRelinquishToken : public ScriptCommand<Data::ActorRelinquishToken> {
public:
    SCRIPT_COMMAND;
    explicit ActorRelinquishToken(Script *owner) : ScriptCommand<Data::ActorRelinquishToken>(owner) {}
    virtual void setup();
};

class ActorSetFaction : public ScriptCommand<Data::ActorSetFaction> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetFaction(Script *owner) : ScriptCommand<Data::ActorSetFaction>(owner) {}
    virtual void setup();
};

class ActorSetMoveAnimation : public ScriptCommand<Data::ActorSetMoveAnimation> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetMoveAnimation(Script *owner) : ScriptCommand<Data::ActorSetMoveAnimation>(owner) {}
    virtual void setup();
};

class ActorGetInCover : public ScriptCommand<Data::ActorGetInCover> {
public:
    SCRIPT_COMMAND;
    explicit ActorGetInCover(Script *owner) : ScriptCommand<Data::ActorGetInCover>(owner) {}
    virtual void setup();
    virtual void revert();
};

class ActorSetMinimumRange : public ScriptCommand<Data::ActorSetMinimumRange> {
public:
    SCRIPT_COMMAND;
    explicit ActorSetMinimumRange(Script *owner) : ScriptCommand<Data::ActorSetMinimumRange>(owner) {}
    virtual void setup();
    virtual void revert();
};

class VehicleDestroy : public ScriptCommand<Data::VehicleDestroy> {
public:
    SCRIPT_COMMAND;
    explicit VehicleDestroy(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class VehicleEnableRadio : public ScriptCommand<Data::VehicleEnableRadio> {
public:
    SCRIPT_COMMAND;
    explicit VehicleEnableRadio(Script *owner);
    virtual void setup();
    virtual void revert();
};

class VehicleSetSpeed : public ScriptCommand<Data::VehicleSetSpeed> {
public:
    SCRIPT_COMMAND;
    explicit VehicleSetSpeed(Script *owner);
    virtual void setup();
};

class VehicleChasePlayer : public ScriptCommand<Data::VehicleChasePlayer> {
public:
    SCRIPT_COMMAND;
    explicit VehicleChasePlayer(Script *owner);
    virtual void setup();
    virtual void revert();
};

class VehicleSetLock : public ScriptCommand<Data::VehicleSetLock> {
public:
    SCRIPT_COMMAND;
    explicit VehicleSetLock(Script *owner);
    virtual void setup();
    virtual void revert();
};

class VehicleBounce : public ScriptCommand<Data::VehicleBounce> {
public:
    SCRIPT_COMMAND;
    explicit VehicleBounce(Script *owner);
    virtual void setup();
};

class VehicleLockDoors : public ScriptCommand<Data::VehicleLockDoors> {
public:
    SCRIPT_COMMAND;
    explicit VehicleLockDoors(Script *owner);
    virtual void setup();
    virtual void revert();
};

class VehicleUnlockDoors : public ScriptCommand<Data::VehicleUnlockDoors> {
public:
    SCRIPT_COMMAND;
    explicit VehicleUnlockDoors(Script *owner);
    virtual void setup();
};

class CamDefault : public ScriptCommand<Data::CamDefault> {
public:
    SCRIPT_COMMAND;
    explicit CamDefault(Script *owner);
    virtual void setup();
    virtual void skip();
};

class CamSet : public ScriptCommand<Data::CamSet> {
public:
    SCRIPT_COMMAND;
    explicit CamSet(Script *owner);
    virtual void setup();
    virtual void skip();
};

class CamToggleSniperScope : public ScriptCommand<Data::CamToggleSniperScope> {
public:
    SCRIPT_COMMAND;
    explicit CamToggleSniperScope(Script *owner);
    virtual void setup();
};

class ControlsSetLock : public ScriptCommand<Data::ControlsSetLock> {
public:
    SCRIPT_COMMAND;
    explicit ControlsSetLock(Script *owner) : ScriptCommand<Data::ControlsSetLock>(owner) {}
    virtual void setup();
};

class CineStart : public ScriptCommand<Data::CineStart> {
public:
    SCRIPT_COMMAND;
    explicit CineStart(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    bool canStartCinematic();
    static bool needCleanUp(LevelObject*);
    static void cleanUp(LevelObject*);
};

class CineStop : public ScriptCommand<Data::CineStop> {
public:
    SCRIPT_COMMAND;
    explicit CineStop(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    static bool needCleanUp(LevelObject*);
    static void cleanUp(LevelObject*);
};

class CinePlay : public ScriptCommand<Data::CinePlay> {
public:
    SCRIPT_COMMAND;
    explicit CinePlay(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void revert();
    void revertTime();

    bool timeStopped;
    bool fadingOut;
};

class CineEnd : public ScriptCommand<Data::CineEnd> {
public:
    SCRIPT_COMMAND;
    explicit CineEnd(Script *owner) : ScriptCommand<Data::CineEnd>(owner) {}
    virtual void setup();
    virtual bool update(int elapsed);
};

class CineFadeIn : public ScriptCommand<Data::CineFadeIn> {
public:
    SCRIPT_COMMAND;
    explicit CineFadeIn(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    void init();
};

class CineFadeOut : public ScriptCommand<Data::CineFadeOut> {
public:
    SCRIPT_COMMAND;
    explicit CineFadeOut(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    void init();
};

class CineExplosion : public ScriptCommand<Data::CineExplosion> {
public:
    SCRIPT_COMMAND;
    explicit CineExplosion(Script *owner);
    virtual void setup();
};

class Dialog : public ScriptCommand<Data::Dialog> {
public:
    SCRIPT_COMMAND;
    explicit Dialog(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void revert();
    static void endSoundCallback(vox::EmitterHandle&, void*, vox::EmitterExternState);
    void computeTextTime(int);
    void end();
    void setListenAnimation();
    void soundCompleted(vox::EmitterHandle&, int);

    int displayTime;
    int textTime;
    vox::EmitterHandle emitter;
    int soundTime;
    bool soundDone;
    bool listening;
};

class GameSave : public ScriptCommand<Data::GameSave> {
public:
    SCRIPT_COMMAND;
    explicit GameSave(Script *owner);
    virtual void setup();
};

class IngameTextSet : public ScriptCommand<Data::IngameTextSet> {
public:
    SCRIPT_COMMAND;
    explicit IngameTextSet(Script *owner);
    virtual void setup();
};

class IngameTextSetVar : public ScriptCommand<Data::IngameTextSetVar> {
public:
    SCRIPT_COMMAND;
    explicit IngameTextSetVar(Script *owner);
    virtual void setup();
    virtual void revert();
};

class HudHighlight : public ScriptCommand<Data::HudHighlight> {
public:
    SCRIPT_COMMAND;
    explicit HudHighlight(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class ItemPlace : public ScriptCommand<Data::ItemPlace> {
public:
    SCRIPT_COMMAND;
    explicit ItemPlace(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ItemRemoveAll : public ScriptCommand<Data::ItemRemoveAll> {
public:
    SCRIPT_COMMAND;
    explicit ItemRemoveAll(Script *owner);
    virtual void setup();
};

class FactionStatus : public ScriptCommand<Data::FactionStatus> {
public:
    SCRIPT_COMMAND;
    explicit FactionStatus(Script *owner);
    virtual void setup();
    virtual void revert();
};

class MissionStart : public ScriptCommand<Data::MissionStart> {
public:
    SCRIPT_COMMAND;
    explicit MissionStart(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void revert();
    int getMissionID();
};

class MissionStop : public ScriptCommand<Data::MissionStop> {
public:
    SCRIPT_COMMAND;
    explicit MissionStop(Script *owner);
    virtual void setup();
    virtual void skipInGame();
};

class MissionReward : public ScriptCommand<Data::MissionReward> {
public:
    SCRIPT_COMMAND;
    explicit MissionReward(Script *owner) : ScriptCommand<Data::MissionReward>(owner) {}
    virtual void setup();
};

class MissionObjective : public ScriptCommand<Data::MissionObjective> {
public:
    SCRIPT_COMMAND;
    explicit MissionObjective(Script *owner);
    virtual void setup();
};

class MissionChapterEndAchievement : public ScriptCommand<Data::MissionChapterEndAchievement> {
public:
    SCRIPT_COMMAND;
    explicit MissionChapterEndAchievement(Script *owner);
    virtual void setup();
    virtual void skipInGame();
    int getChapterID();
};

class MissionStoreID : public ScriptCommand<Data::MissionStoreID> {
public:
    SCRIPT_COMMAND;
    explicit MissionStoreID(Script *owner);
    virtual void setup();
    virtual void skip();
    int getMissionID();
};

class ObjectAlias : public ScriptCommand<Data::ObjectAlias> {
public:
    SCRIPT_COMMAND;
    explicit ObjectAlias(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ObjectCatchUp : public ScriptCommand<Data::ObjectCatchUp> {
public:
    SCRIPT_COMMAND;
    explicit ObjectCatchUp(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ObjectDisable : public ScriptCommand<Data::ObjectDisable> {
public:
    SCRIPT_COMMAND;
    explicit ObjectDisable(Script *owner);
    virtual void setup();
    virtual void revert();

    int objectID;
};

class ObjectEnable : public ScriptCommand<Data::ObjectEnable> {
public:
    SCRIPT_COMMAND;
    explicit ObjectEnable(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ObjectSetTargetable : public ScriptCommand<Data::ObjectSetTargetable> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetTargetable(Script *owner);
    virtual void setup();
    virtual void revert();

    bool wasTargetable;
};

class ObjectSetIndestructible : public ScriptCommand<Data::ObjectSetIndestructible> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetIndestructible(Script *owner);
    virtual void setup();
    virtual void revert();

    bool wasIndestructible;
};

class ObjectFindClosestByName : public ScriptCommand<Data::ObjectFindClosestByName> {
public:
    SCRIPT_COMMAND;
    explicit ObjectFindClosestByName(Script *owner);
    virtual void setup();
    static bool testFunc(LevelObject*);
    static void setClosest(LevelObject*);

    static GameString s_lookupName;
    static LevelObject *s_ref;
    static LevelObject *s_closest;
    static float s_distance;
};

class ObjectFindClosestCheckpoint : public ScriptCommand<Data::ObjectFindClosestCheckpoint> {
public:
    SCRIPT_COMMAND;
    explicit ObjectFindClosestCheckpoint(Script *owner);
    virtual void setup();
    static bool testFunc(LevelObject*);
    static void setClosest(LevelObject*);

    static GameString s_lookupName;
    static LevelObject *s_ref;
    static LevelObject *s_closest;
    static float s_distance;
};

class ObjectRemoveAlias : public ScriptCommand<Data::ObjectRemoveAlias> {
public:
    SCRIPT_COMMAND;
    explicit ObjectRemoveAlias(Script *owner) : ScriptCommand<Data::ObjectRemoveAlias>(owner) {}
    virtual void setup();
};

class ObjectFindRandom : public ScriptCommand<Data::ObjectFindRandom> {
public:
    SCRIPT_COMMAND;
    explicit ObjectFindRandom(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
};

class ObjectMoveTo : public ScriptCommand<Data::ObjectMoveTo> {
public:
    SCRIPT_COMMAND;
    explicit ObjectMoveTo(Script *owner);
    virtual void setup();
    virtual void skip();
};

class ObjectRelease : public ScriptCommand<Data::ObjectRelease> {
public:
    SCRIPT_COMMAND;
    explicit ObjectRelease(Script *owner);
    virtual void setup();
};

class ObjectReleaseWhenDead : public ScriptCommand<Data::ObjectReleaseWhenDead> {
public:
    SCRIPT_COMMAND;
    explicit ObjectReleaseWhenDead(Script *owner);
    virtual void setup();
};

class ObjectSetBehavior : public ScriptCommand<Data::ObjectSetBehavior> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetBehavior(Script *owner);
    virtual void setup();
    virtual void revert();

    const Behavior *previous;
};

class ObjectSetInteraction : public ScriptCommand<Data::ObjectSetInteraction> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetInteraction(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ObjectSetProperty : public ScriptCommand<Data::ObjectSetProperty> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetProperty(Script *owner);
    virtual void setup();
};

class ObjectSpawnFromList : public ScriptCommand<Data::ObjectSpawnFromList> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSpawnFromList(Script *owner);
    virtual void setup();
    virtual void revert();
    static LevelObject *spawn(int);

    LevelObject *spawned;
};

class ObjectStop : public ScriptCommand<Data::ObjectStop> {
public:
    SCRIPT_COMMAND;
    explicit ObjectStop(Script *owner);
    virtual void setup();
};

class ObjectSetRandomDestination : public ScriptCommand<Data::ObjectSetRandomDestination> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetRandomDestination(Script *owner);
    virtual void setup();
};

class ObjectSetNearestWaterEdgeDestination : public ScriptCommand<Data::ObjectSetNearestWaterEdgeDestination> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetNearestWaterEdgeDestination(Script *owner);
    virtual void setup();
};

class ObjectToEscape : public ScriptCommand<Data::ObjectToEscape> {
public:
    SCRIPT_COMMAND;
    explicit ObjectToEscape(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ObjectToProtect : public ScriptCommand<Data::ObjectToProtect> {
public:
    SCRIPT_COMMAND;
    explicit ObjectToProtect(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ObjectEnableCollisions : public ScriptCommand<Data::ObjectEnableCollisions> {
public:
    SCRIPT_COMMAND;
    explicit ObjectEnableCollisions(Script *owner);
    virtual void setup();
};

class ObjectDisableCollisions : public ScriptCommand<Data::ObjectDisableCollisions> {
public:
    SCRIPT_COMMAND;
    explicit ObjectDisableCollisions(Script *owner);
    virtual void setup();
};

class ObjectApplyDamage : public ScriptCommand<Data::ObjectApplyDamage> {
public:
    SCRIPT_COMMAND;
    explicit ObjectApplyDamage(Script *owner);
    virtual void setup();
};

class ObjectUse : public ScriptCommand<Data::ObjectUse> {
public:
    SCRIPT_COMMAND;
    explicit ObjectUse(Script *owner);
    virtual void setup();
};

class ObjectGiveHealth : public ScriptCommand<Data::ObjectGiveHealth> {
public:
    SCRIPT_COMMAND;
    explicit ObjectGiveHealth(Script *owner) : ScriptCommand<Data::ObjectGiveHealth>(owner) {}
    virtual void setup();
};

class ObjectHighlight : public ScriptCommand<Data::ObjectHighlight> {
public:
    SCRIPT_COMMAND;
    explicit ObjectHighlight(Script *owner) : ScriptCommand<Data::ObjectHighlight>(owner) {}
    virtual void setup();
    virtual void revert();
};

class ObjectSetPath : public ScriptCommand<Data::ObjectSetPath> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetPath(Script *owner) : ScriptCommand<Data::ObjectSetPath>(owner) {}
    virtual void setup();
};

class ObjectPlaySFX : public ScriptCommand<Data::ObjectPlaySFX> {
public:
    SCRIPT_COMMAND;
    explicit ObjectPlaySFX(Script *owner);
    virtual void setup();
};

class ObjectPlaySFXWithWeaponCondition : public ScriptCommand<Data::ObjectPlaySFXWithWeaponCondition> {
public:
    SCRIPT_COMMAND;
    explicit ObjectPlaySFXWithWeaponCondition(Script *owner);
    virtual void setup();
};

class ObjectPlayVFX : public ScriptCommand<Data::ObjectPlayVFX> {
public:
    SCRIPT_COMMAND;
    explicit ObjectPlayVFX(Script *owner);
    virtual void setup();
};

class ObjectPlayParticleFX : public ScriptCommand<Data::ObjectPlayParticleFX> {
public:
    SCRIPT_COMMAND;
    explicit ObjectPlayParticleFX(Script *owner) : ScriptCommand<Data::ObjectPlayParticleFX>(owner) {}
    virtual void setup();
};

class ObjectPlayProjectileExplosionSound : public ScriptCommand<Data::ObjectPlayProjectileExplosionSound> {
public:
    SCRIPT_COMMAND;
    explicit ObjectPlayProjectileExplosionSound(Script *owner) : ScriptCommand<Data::ObjectPlayProjectileExplosionSound>(owner) {}
    virtual void setup();
};

class ObjectSetVisible : public ScriptCommand<Data::ObjectSetVisible> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetVisible(Script *owner) : ScriptCommand<Data::ObjectSetVisible>(owner) {}
    virtual void setup();
};

class ObjectAssign : public ScriptCommand<Data::ObjectAssign> {
public:
    SCRIPT_COMMAND;
    explicit ObjectAssign(Script *owner) : ScriptCommand<Data::ObjectAssign>(owner) {}
    virtual void setup();
};

class ObjectSetImmobilized : public ScriptCommand<Data::ObjectSetImmobilized> {
public:
    SCRIPT_COMMAND;
    explicit ObjectSetImmobilized(Script *owner) : ScriptCommand<Data::ObjectSetImmobilized>(owner) {}
    virtual void setup();
};

class PlayerSetName : public ScriptCommand<Data::PlayerSetName> {
public:
    SCRIPT_COMMAND;
    explicit PlayerSetName(Script *owner);
    virtual void setup();
};

class PlayerSwitch : public ScriptCommand<Data::PlayerSwitch> {
public:
    SCRIPT_COMMAND;
    explicit PlayerSwitch(Script *owner);
    virtual void setup();
};

class PlayerGiveCash : public ScriptCommand<Data::PlayerGiveCash> {
public:
    SCRIPT_COMMAND;
    explicit PlayerGiveCash(Script *owner);
    virtual void setup();
};

class PlayerWaitForTargetInSniperSight : public ScriptCommand<Data::PlayerWaitForTargetInSniperSight> {
public:
    SCRIPT_COMMAND;
    explicit PlayerWaitForTargetInSniperSight(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();

    LevelObject *target;
};

class PlayerStorePosition : public ScriptCommand<Data::PlayerStorePosition> {
public:
    SCRIPT_COMMAND;
    explicit PlayerStorePosition(Script *owner);
    virtual void setup();
};

class PlayerRestorePosition : public ScriptCommand<Data::PlayerRestorePosition> {
public:
    SCRIPT_COMMAND;
    explicit PlayerRestorePosition(Script *owner);
    virtual void setup();
};

class PlayerSetLevel : public ScriptCommand<Data::PlayerSetLevel> {
public:
    SCRIPT_COMMAND;
    explicit PlayerSetLevel(Script *owner);
    virtual void setup();
};

class PlayerEquip : public ScriptCommand<Data::PlayerEquip> {
public:
    SCRIPT_COMMAND;
    explicit PlayerEquip(Script *owner);
    virtual void setup();
};

class PlayerUnequip : public ScriptCommand<Data::PlayerUnequip> {
public:
    SCRIPT_COMMAND;
    explicit PlayerUnequip(Script *owner);
    virtual void setup();
};

class PlayerBuy : public ScriptCommand<Data::PlayerBuy> {
public:
    SCRIPT_COMMAND;
    explicit PlayerBuy(Script *owner);
    virtual void setup();
};

class PlayerUnbuy : public ScriptCommand<Data::PlayerUnbuy> {
public:
    SCRIPT_COMMAND;
    explicit PlayerUnbuy(Script *owner);
    virtual void setup();
};

class PlayerLock : public ScriptCommand<Data::PlayerLock> {
public:
    SCRIPT_COMMAND;
    explicit PlayerLock(Script *owner);
    virtual void setup();
};

class PlayerUnlock : public ScriptCommand<Data::PlayerUnlock> {
public:
    SCRIPT_COMMAND;
    explicit PlayerUnlock(Script *owner);
    virtual void setup();
};

class PlayerRecordFakePosition : public ScriptCommand<Data::PlayerRecordFakePosition> {
public:
    SCRIPT_COMMAND;
    explicit PlayerRecordFakePosition(Script *owner);
    virtual void setup();
};

class PlayerSetInInputs : public ScriptCommand<Data::PlayerSetInInputs> {
public:
    SCRIPT_COMMAND;
    explicit PlayerSetInInputs(Script *owner) : ScriptCommand<Data::PlayerSetInInputs>(owner) {}
    virtual void setup();
};

class PlayerSetUnlimitedAmmo : public ScriptCommand<Data::PlayerSetUnlimitedAmmo> {
public:
    SCRIPT_COMMAND;
    explicit PlayerSetUnlimitedAmmo(Script *owner) : ScriptCommand<Data::PlayerSetUnlimitedAmmo>(owner) {}
    virtual void setup();
    virtual void revert();
};

class PropAttach : public ScriptCommand<Data::PropAttach> {
public:
    SCRIPT_COMMAND;
    explicit PropAttach(Script *owner);
    virtual void setup();
    virtual void revert();
};

class PropShoot : public ScriptCommand<Data::PropShoot> {
public:
    SCRIPT_COMMAND;
    explicit PropShoot(Script *owner) : ScriptCommand<Data::PropShoot>(owner) {}
    virtual void setup();
};

class PropThrow : public ScriptCommand<Data::PropThrow> {
public:
    SCRIPT_COMMAND;
    explicit PropThrow(Script *owner) : ScriptCommand<Data::PropThrow>(owner) {}
    virtual void setup();
};

class PropStopShoot : public ScriptCommand<Data::PropStopShoot> {
public:
    SCRIPT_COMMAND;
    explicit PropStopShoot(Script *owner) : ScriptCommand<Data::PropStopShoot>(owner) {}
    virtual void setup();
};

class ScriptAssign : public ScriptCommand<Data::ScriptAssign> {
public:
    SCRIPT_COMMAND;
    explicit ScriptAssign(Script *owner);
    virtual void setup();
};

class ScriptLock : public ScriptCommand<Data::ScriptLock> {
public:
    SCRIPT_COMMAND;
    explicit ScriptLock(Script *owner);
    virtual void setup();
    virtual void skipInGame();
};

class ScriptPlay : public ScriptCommand<Data::ScriptPlay> {
public:
    SCRIPT_COMMAND;
    explicit ScriptPlay(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual void revert();
};

class ScriptPlayRandom : public ScriptCommand<Data::ScriptPlayRandom> {
public:
    SCRIPT_COMMAND;
    explicit ScriptPlayRandom(Script *owner);
    virtual void setup();
    virtual void revert();
    // Retail calls this from the deleting destructor instead of expanding it there. Stand-in: "noinline" forces that here.
    virtual __attribute__((noinline)) ~ScriptPlayRandom() {}

    int played;
};

class ScriptRewindStop : public ScriptCommand<Data::ScriptRewindStop> {
public:
    SCRIPT_COMMAND;
    explicit ScriptRewindStop(Script *owner);
    virtual void setup();
};

class ScriptUnlock : public ScriptCommand<Data::ScriptUnlock> {
public:
    SCRIPT_COMMAND;
    explicit ScriptUnlock(Script *owner);
    virtual void setup();
    virtual void revert();
};

class ScriptUnlockIfVar : public ScriptCommand<Data::ScriptUnlockIfVar> {
public:
    SCRIPT_COMMAND;
    explicit ScriptUnlockIfVar(Script *owner);
    virtual void setup();
    virtual void revert();
};

class StoryEnableWantedForActors : public ScriptCommand<Data::StoryEnableWantedForActors> {
public:
    SCRIPT_COMMAND;
    explicit StoryEnableWantedForActors(Script *owner);
    virtual void setup();
    virtual void revert();
};

class StorySetWanted : public ScriptCommand<Data::StorySetWanted> {
public:
    SCRIPT_COMMAND;
    explicit StorySetWanted(Script *owner);
    virtual void setup();
};

class StoryRaiseWanted : public ScriptCommand<Data::StoryRaiseWanted> {
public:
    SCRIPT_COMMAND;
    explicit StoryRaiseWanted(Script *owner);
    virtual void setup();
};

class StoryDropWanted : public ScriptCommand<Data::StoryDropWanted> {
public:
    SCRIPT_COMMAND;
    explicit StoryDropWanted(Script *owner);
    virtual void setup();
};

class StoryWaitWantedLevel : public ScriptCommand<Data::StoryWaitWantedLevel> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitWantedLevel(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
};

class StoryLockWantedLevel : public ScriptCommand<Data::StoryLockWantedLevel> {
public:
    SCRIPT_COMMAND;
    explicit StoryLockWantedLevel(Script *owner);
    virtual void setup();
    virtual void revert();
};

class StorySetWantedLevelRange : public ScriptCommand<Data::StorySetWantedLevelRange> {
public:
    SCRIPT_COMMAND;
    explicit StorySetWantedLevelRange(Script *owner) : ScriptCommand<Data::StorySetWantedLevelRange>(owner) {}
    virtual void setup();
    virtual void revert();
};

class StoryRemAllFail : public ScriptCommand<Data::StoryRemAllFail> {
public:
    SCRIPT_COMMAND;
    explicit StoryRemAllFail(Script *owner);
    virtual void setup();
};

class StoryTimer : public ScriptCommand<Data::StoryTimer> {
public:
    SCRIPT_COMMAND;
    explicit StoryTimer(Script *owner);
    virtual void setup();

    int remaining;
};

class StoryWaitEscape : public ScriptCommand<Data::StoryWaitEscape> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitEscape(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    bool hasEscapedFrom(LevelObject const&, int) const;
    void clean();
};

class StoryWait : public ScriptCommand<Data::StoryWait> {
public:
    SCRIPT_COMMAND;
    explicit StoryWait(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);

    int remaining;
};

class StoryWaitBeaten : public ScriptCommand<Data::StoryWaitBeaten> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitBeaten(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
    void addTarget(char const*);
    void removeTarget(char const*);

    LevelObjectList targets;
};

class StoryWaitCheckpoint : public ScriptCommand<Data::StoryWaitCheckpoint> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitCheckpoint(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual void skipInGame();
    virtual bool update(int elapsed);
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    const char *getCheckpointName() const;
};

class StoryWaitDetected : public ScriptCommand<Data::StoryWaitDetected> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitDetected(Script *owner) : ScriptCommand<Data::StoryWaitDetected>(owner) {}
    virtual void setup();
    virtual void revert();
    virtual bool Update(float);
};

class StoryWaitCheckpointVehicle : public ScriptCommand<Data::StoryWaitCheckpointVehicle> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitCheckpointVehicle(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
};

class StoryWaitCondition : public ScriptCommand<Data::StoryWaitCondition> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitCondition(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
    void addTarget(char const*);
    void removeTarget(char const*);

    int targetCount;
    LevelObject * targets[10];
};

class StoryWaitKilled : public ScriptCommand<Data::StoryWaitKilled> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitKilled(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
    void addTarget(char const*, bool);
    void removeTarget(char const*);

    LevelObjectList targets;
    bool waiting;
};

class StoryWaitLevel : public ScriptCommand<Data::StoryWaitLevel> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitLevel(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    int getLevel() const;
};

class StoryWaitObjectRelease : public ScriptCommand<Data::StoryWaitObjectRelease> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitObjectRelease(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
};

class WaitForPlayerLanding : public ScriptCommand<Data::WaitForPlayerLanding> {
public:
    SCRIPT_COMMAND;
    explicit WaitForPlayerLanding(Script *owner);
    virtual bool update(int elapsed);
};

class StoryWaitPhoto : public ScriptCommand<Data::StoryWaitPhoto> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitPhoto(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
    void end();

    int unknown_14;
    int unknown_18;
    bool unknown_1c;
};

class StoryWaitScript : public ScriptCommand<Data::StoryWaitScript> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitScript(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);

    int playCount;
};

class StoryWaitStolen : public ScriptCommand<Data::StoryWaitStolen> {
public:
    SCRIPT_COMMAND;
    explicit StoryWaitStolen(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void revert();
};

class StoryFail : public ScriptCommand<Data::StoryFail> {
public:
    SCRIPT_COMMAND;
    explicit StoryFail(Script *owner) : ScriptCommand<Data::StoryFail>(owner) {}
    virtual void setup();
    virtual bool update(int elapsed);
};

class SystemPlayMusic : public ScriptCommand<Data::SystemPlayMusic> {
public:
    SCRIPT_COMMAND;
    explicit SystemPlayMusic(Script *owner);
    virtual bool update(int elapsed);
    virtual void revert();
};

class SystemStopMusic : public ScriptCommand<Data::SystemStopMusic> {
public:
    SCRIPT_COMMAND;
    explicit SystemStopMusic(Script *owner);
    virtual void skip();
    virtual bool update(int elapsed);
};

class SystemPlaySfx : public ScriptCommand<Data::SystemPlaySfx> {
public:
    SCRIPT_COMMAND;
    explicit SystemPlaySfx(Script *owner);
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void revert();
};

class SystemPushMenu : public ScriptCommand<Data::SystemPushMenu> {
public:
    SCRIPT_COMMAND;
    explicit SystemPushMenu(Script *owner);
    virtual void setup();
};

class SystemOpenShop : public ScriptCommand<Data::SystemOpenShop> {
public:
    SCRIPT_COMMAND;
    explicit SystemOpenShop(Script *owner);
    virtual void setup();
};

class SystemCloseShop : public ScriptCommand<Data::SystemCloseShop> {
public:
    SCRIPT_COMMAND;
    explicit SystemCloseShop(Script *owner);
    virtual void setup();
};

class SystemStopSfx : public ScriptCommand<Data::SystemStopSfx> {
public:
    SCRIPT_COMMAND;
    explicit SystemStopSfx(Script *owner);
    virtual void skip();
    virtual bool update(int elapsed);
};

class SystemRandom : public ScriptCommand<Data::SystemRandom> {
public:
    SCRIPT_COMMAND;
    explicit SystemRandom(Script *owner);
    virtual void setup();
};

class SystemRepeatRandom : public ScriptCommand<Data::SystemRepeatRandom> {
public:
    SCRIPT_COMMAND;
    explicit SystemRepeatRandom(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);

    int timer;
};

class SystemSpawnEnable : public ScriptCommand<Data::SystemSpawnEnable> {
public:
    SCRIPT_COMMAND;
    explicit SystemSpawnEnable(Script *owner);
    virtual void setup();
    virtual void skipInGame();
    virtual void revert();
};

class SystemPreventSpawnInFrontOfVehicle : public ScriptCommand<Data::SystemPreventSpawnInFrontOfVehicle> {
public:
    SCRIPT_COMMAND;
    explicit SystemPreventSpawnInFrontOfVehicle(Script *owner);
    virtual void setup();
    virtual void revert();
};

class SystemSwitchLocation : public ScriptCommand<Data::SystemSwitchLocation> {
public:
    SCRIPT_COMMAND;
    explicit SystemSwitchLocation(Script *owner);
    virtual void setup();
};

class SystemWaitForStreaming : public ScriptCommand<Data::SystemWaitForStreaming> {
public:
    SCRIPT_COMMAND;
    explicit SystemWaitForStreaming(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    static bool needCleanUp(LevelObject*);
    static void cleanUp(LevelObject*);

    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
    bool unknown_24;
};

class SystemDebug : public ScriptCommand<Data::SystemDebug> {
public:
    SCRIPT_COMMAND;
    explicit SystemDebug(Script *owner);
    virtual void setup();
};

class SystemSkipCurrentMission : public ScriptCommand<Data::SystemSkipCurrentMission> {
public:
    SCRIPT_COMMAND;
    explicit SystemSkipCurrentMission(Script *owner);
    virtual void setup();
};

class SystemActivateStreaming : public ScriptCommand<Data::SystemActivateStreaming> {
public:
    SCRIPT_COMMAND;
    explicit SystemActivateStreaming(Script *owner);
    virtual void setup();
};

class SystemActivateSpawn : public ScriptCommand<Data::SystemActivateSpawn> {
public:
    SCRIPT_COMMAND;
    explicit SystemActivateSpawn(Script *owner);
    virtual void setup();
};

class SystemOpenMenu : public ScriptCommand<Data::SystemOpenMenu> {
public:
    SCRIPT_COMMAND;
    explicit SystemOpenMenu(Script *owner);
    virtual void setup();
};

class SystemCloseMenu : public ScriptCommand<Data::SystemCloseMenu> {
public:
    SCRIPT_COMMAND;
    explicit SystemCloseMenu(Script *owner);
    virtual void setup();
};

class SystemSetLightZone : public ScriptCommand<Data::SystemSetLightZone> {
public:
    SCRIPT_COMMAND;
    explicit SystemSetLightZone(Script *owner);
    virtual void setup();
};

class SystemActivateHud : public ScriptCommand<Data::SystemActivateHud> {
public:
    SCRIPT_COMMAND;
    explicit SystemActivateHud(Script *owner);
    virtual void setup();
};

class RaceStart : public ScriptCommand<Data::RaceStart> {
public:
    SCRIPT_COMMAND;
    explicit RaceStart(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
};

class RaceAddRival : public ScriptCommand<Data::RaceAddRival> {
public:
    SCRIPT_COMMAND;
    explicit RaceAddRival(Script *owner);
    virtual void setup();
};

class RaceWaitEnded : public ScriptCommand<Data::RaceWaitEnded> {
public:
    SCRIPT_COMMAND;
    explicit RaceWaitEnded(Script *owner);
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class TimeSet : public ScriptCommand<Data::TimeSet> {
public:
    SCRIPT_COMMAND;
    explicit TimeSet(Script *owner);
    virtual void setup();
    virtual void skipInGame();
};

class TimeStop : public ScriptCommand<Data::TimeStop> {
public:
    SCRIPT_COMMAND;
    explicit TimeStop(Script *owner);
    virtual void setup();
};

class TimeSleep : public ScriptCommand<Data::TimeSleep> {
public:
    SCRIPT_COMMAND;
    explicit TimeSleep(Script *owner) : ScriptCommand<Data::TimeSleep>(owner) {}
    virtual void setup();
};

class TimeWait : public ScriptCommand<Data::TimeWait> {
public:
    SCRIPT_COMMAND;
    explicit TimeWait(Script *owner);
    virtual void setup();
    virtual void skipInGame();
    virtual bool update(int elapsed);

    bool started;
    int startHour;
};

class GhettoBlasterLockTune : public ScriptCommand<Data::GhettoBlasterLockTune> {
public:
    SCRIPT_COMMAND;
    explicit GhettoBlasterLockTune(Script *owner);
    virtual void setup();
    virtual void revert();
};

class GhettoBlasterUnlockTune : public ScriptCommand<Data::GhettoBlasterUnlockTune> {
public:
    SCRIPT_COMMAND;
    explicit GhettoBlasterUnlockTune(Script *owner);
    virtual void setup();
};

class TrainDisableAll : public ScriptCommand<Data::TrainDisableAll> {
public:
    SCRIPT_COMMAND;
    explicit TrainDisableAll(Script *owner);
    virtual void setup();
    virtual void revert();
};

class TrainEnableAll : public ScriptCommand<Data::TrainEnableAll> {
public:
    SCRIPT_COMMAND;
    explicit TrainEnableAll(Script *owner);
    virtual void setup();
};

class TrainSetSpeed : public ScriptCommand<Data::TrainSetSpeed> {
public:
    SCRIPT_COMMAND;
    explicit TrainSetSpeed(Script *owner);
    virtual void setup();
};

class TrainSetPosition : public ScriptCommand<Data::TrainSetPosition> {
public:
    SCRIPT_COMMAND;
    explicit TrainSetPosition(Script *owner);
    virtual void setup();
};

class TutorialHide : public ScriptCommand<Data::TutorialHide> {
public:
    SCRIPT_COMMAND;
    explicit TutorialHide(Script *owner);
    virtual void setup();
};

class TutorialPop : public ScriptCommand<Data::TutorialPop> {
public:
    SCRIPT_COMMAND;
    explicit TutorialPop(Script *owner);
    virtual void setup();
};

class TutorialShow : public ScriptCommand<Data::TutorialShow> {
public:
    SCRIPT_COMMAND;
    explicit TutorialShow(Script *owner);
    virtual void setup();
};

class VarInc : public ScriptCommand<Data::VarInc> {
public:
    SCRIPT_COMMAND;
    explicit VarInc(Script *owner);
    virtual void setup();
};

class VarSet : public ScriptCommand<Data::VarSet> {
public:
    SCRIPT_COMMAND;
    explicit VarSet(Script *owner);
    virtual void setup();
    virtual void skipInGame();
};

class VarWait : public ScriptCommand<Data::VarWait> {
public:
    SCRIPT_COMMAND;
    explicit VarWait(Script *owner);
    virtual void setup();
    virtual bool update(int elapsed);
    int getVariableId() const;
    void setVariableId();
};

class BehaviorDebug : public ScriptCommand<Data::BehaviorDebug> {
public:
    SCRIPT_COMMAND;
    explicit BehaviorDebug(Script *owner) : ScriptCommand<Data::BehaviorDebug>(owner) {}
    virtual void setup();
};

class BehaviorMonitorAnimationForExit : public ScriptCommand<Data::BehaviorMonitorAnimationForExit> {
public:
    SCRIPT_COMMAND;
    explicit BehaviorMonitorAnimationForExit(Script *owner) : ScriptCommand<Data::BehaviorMonitorAnimationForExit>(owner) {}
    virtual void setup();
};

class BehaviorUpdateTriggers : public ScriptCommand<Data::BehaviorUpdateTriggers> {
public:
    SCRIPT_COMMAND;
    explicit BehaviorUpdateTriggers(Script *owner) : ScriptCommand<Data::BehaviorUpdateTriggers>(owner) {}
    virtual void setup();
};

class Ber : public ScriptCommand<Data::Ber> {
public:
    SCRIPT_COMMAND;
    explicit Ber(Script *owner) : ScriptCommand<Data::Ber>(owner) {}
    virtual void setup();
};

// Advances a checkpoint: whether the player stands in it and, if it may be
// entered now, whether that completes it.
bool UpdateCheckpoint(Checkpoint *checkpoint, bool enter, int level, bool tracked);

}

#endif
