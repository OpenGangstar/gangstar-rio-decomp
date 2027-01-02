// Declarations for the files of CharacterTab, the debugger's page about one character. The layouts are partial;
// the names of members without a retail symbol come from the labels that the tab gives them, or from their use.
#ifndef GAME_UI_CHARACTERTAB_H
#define GAME_UI_CHARACTERTAB_H

extern "C" int sprintf(char *destination, const char *format, ...);
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);
void CustomFree(void *memory, int type);
void operator delete(void *memory) throw();

int exchangeAndAdd(int *value, int change); // unnamed in retail

template<class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
    void destroy(T *object) { object->~T(); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace std {

template<class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template<class T> struct char_traits;

template<> struct char_traits<char> {
    static unsigned int length(const char *text) { return __builtin_strlen(text); }
    static void assign(char &target, const char &value) { target = value; }
    static char *copy(char *target, const char *source, unsigned int count)
    {
        return static_cast<char *>(__builtin_memcpy(target, source, count));
    }
};

void __throw_length_error(const char *message) __attribute__((noreturn));

template<class T> struct less;

template<class T> struct less<T *> {
    bool operator()(T *first, T *second) const { return first < second; }
};

// The parts of the reference-counted libstdc++ string that the tab uses. They keep the original division into
// small functions, on which GCC's choice of the calls to inline depends.
template<class C, class Traits, class Allocator> class basic_string {
public:
    typedef unsigned int size_type;

private:
    struct _Rep_base {
        size_type _M_length;
        size_type _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        static const size_type _S_max_size = 0x3ffffffc;
        static const C _S_terminal;
        static size_type _S_empty_rep_storage[];

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_type length)
        {
            _M_set_sharable();
            this->_M_length = length;
            Traits::assign(_M_refdata()[length], C());
        }
        C *_M_refdata() throw() { return reinterpret_cast<C *>(this + 1); }
        static _Rep *_S_create(size_type capacity, size_type oldCapacity, const Allocator &allocator);
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw();
        C *_M_clone(const Allocator &allocator, size_type extra = 0);
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *data, const Allocator &allocator) : Allocator(allocator), _M_p(data) {}

        C *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Allocator()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    basic_string &operator=(const C *text);
    basic_string &operator=(const basic_string &other) { return this->assign(other); }
    basic_string &assign(const basic_string &other);
    int compare(const C *text) const;
    const C *c_str() const { return _M_data(); }
    size_type size() const { return _M_rep()->_M_length; }
    size_type max_size() const { return _Rep::_S_max_size; }
    size_type capacity() const { return _M_rep()->_M_capacity; }
    Allocator get_allocator() const { return _M_dataplus; }

    void reserve(size_type count = 0);
    basic_string &operator+=(const C *other) { return this->append(other); }
    basic_string &append(const C *other) { return this->append(other, Traits::length(other)); }
    basic_string &append(const C *other, size_type count);

private:
    C *_M_data() const { return _M_dataplus._M_p; }
    C *_M_data(C *data) { return _M_dataplus._M_p = data; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    void _M_check_length(size_type removed, size_type added, const char *message) const
    {
        if (this->max_size() - (this->size() - removed) < added)
            __throw_length_error(message);
    }
    bool _M_disjunct(const C *other) const
    {
        return less<const C *>()(other, _M_data()) || less<const C *>()(_M_data() + this->size(), other);
    }
    static void _M_copy(C *target, const C *source, size_type count)
    {
        if (count != 1)
            Traits::copy(target, source, count);
        else
            Traits::assign(*target, *source);
    }

    _Alloc_hider _M_dataplus;
};

template<class C, class Traits, class Allocator>
C *basic_string<C, Traits, Allocator>::_Rep::_M_clone(const Allocator &allocator, size_type extra)
{
    const size_type requested = this->_M_length + extra;
    _Rep *const copy = _Rep::_S_create(requested, this->_M_capacity, allocator);
    if (this->_M_length)
        _M_copy(copy->_M_refdata(), _M_refdata(), this->_M_length);
    copy->_M_set_length_and_sharable(this->_M_length);
    return copy->_M_refdata();
}

template<class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::reserve(size_type count)
{
    if (count != this->capacity() || _M_rep()->_M_is_shared()) {
        if (count < this->size())
            count = this->size();
        const Allocator allocator = get_allocator();
        C *const copy = _M_rep()->_M_clone(allocator, count - this->size());
        _M_rep()->_M_dispose(allocator);
        _M_data(copy);
    }
}

template<class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator> &basic_string<C, Traits, Allocator>::append(const C *other, size_type count)
{
    if (count) {
        _M_check_length(size_type(0), count, "basic_string::append");
        const size_type length = count + this->size();
        if (length > this->capacity() || _M_rep()->_M_is_shared()) {
            if (_M_disjunct(other)) {
                this->reserve(length);
            } else {
                const size_type offset = other - _M_data();
                this->reserve(length);
                other = _M_data() + offset;
            }
        }
        _M_copy(_M_data() + this->size(), other, count);
        _M_rep()->_M_set_length_and_sharable(length);
    }
    return *this;
}

typedef basic_string<char, char_traits<char>, allocator<char> > string;

inline bool operator==(const string &first, const char *second)
{
    return first.compare(second) == 0;
}

// The parts of std::vector that this class uses.
template<class T, class Allocator> class VectorBase {
public:
    VectorBase() : impl() {}
    ~VectorBase() { deallocateStorage(impl.start, impl.endOfStorage - impl.start); }

protected:
    void deallocateStorage(T *memory, unsigned int count)
    {
        if (memory)
            implementation().deallocate(memory, count);
    }
    Allocator &implementation() { return impl; }

    struct Impl : public Allocator {
        Impl() : start(0), finish(0), endOfStorage(0) {}

        T *start;
        T *finish;
        T *endOfStorage;
    } impl;
};

template<class T, class Allocator> class vector : protected VectorBase<T, Allocator> {
public:
    vector() {}
    void resize(unsigned int count, T value);
    ~vector() { destroy(this->impl.start, this->impl.finish, this->implementation()); }
    unsigned int size() const { return this->impl.finish - this->impl.start; }
    T &operator[](unsigned int index) { return this->impl.start[index]; }

private:
    static void destroy(T *first, T *last, Allocator &allocator)
    {
        for (; first != last; ++first)
            allocator.destroy(&*first);
    }
};

}

namespace glitch {

class IDevice;

namespace memory {

enum E_MEMORY_HINT { EMH_DEFAULT };

}

namespace core {

template<class T, memory::E_MEMORY_HINT Hint> class SAllocator {
};

}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::E_MEMORY_HINT(0)> > GlitchString;
namespace std {

// Retail calls these instances, which other files define.
template<> void string::_Rep::_M_dispose(const allocator<char> &allocator);
template<> void GameString::_Rep::_M_dispose(const GameAllocator<char> &allocator);

}

namespace glf {

namespace debugger {

class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

protected:
    // A node of the tree that groups the tweaks.
    struct Group {
        unsigned char unknown_00[28];
        Group *parent;
    };

    void RegisterVariable(const char *name, int &value);
    void PushGroup(const char *name);
    void AddColumn();
    void popGroup() { currentGroup = currentGroup->parent; } // name inferred

    unsigned char unknown_04[56];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};

}

}

namespace glitch {

namespace debugger {

class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(IDevice *device) : device(device) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, std::string &value);
    void setRangeDesc(const char *name, const char *range, const char *description);

    IDevice *device;
};

}

}

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

class quaternion {
public:
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}

    float X, Y, Z, W;
};

}

namespace scene {

// Only the slots that the tab calls have names.
class ISceneNode {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void setScale(const core::vector3d<float> &scale);
    virtual void slot_9c();
    virtual void setRotation(const core::quaternion &rotation);
};

}

namespace collada {

class CModularSkinnedMeshSceneNode {
public:
    int getCategoryCount() const;
    int getCategoryId(const char *name) const;
    const char *getCategoryName(int category) const;
    int getCategoryModuleCount(int category) const;
    int getCurrentModuleId(int category) const;
    const char *getModuleName(int category, int module) const;
};

}

}

typedef glitch::core::vector3d<float> Vector3;

// Retail calls this instance.
namespace std {

template<> unsigned int vector<Vector3, GameAllocator<Vector3> >::size() const;

}

namespace Data {

class AnimationSet {
    int id;
};

}

class Behavior;
class Application {
public:
    unsigned char unknown_00000[96956];
    glitch::IDevice *device;

    static Application *s_application;
};

struct Body {
    unsigned char unknown_00[136];
    float mass;
};

class Character;
class Vehicle;

class BehaviorManager {
public:
    static const Behavior *PLAYER;
    static const Behavior *DIE;
    static const Behavior *SHUTDOWN;
    static const Behavior *CHARACTER;
};

class AIController {
public:
    const Behavior *getBehavior() const;
    void setBehavior(const Behavior *behavior);
};

class AnimationManager {
public:
    struct Clip {
        int unknown_00;
    };

    AnimationManager();
    static AnimationManager *getInstance()
    {
        if (!s_animMgr) {
            s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager();
            s_animMgr->init();
        }
        return s_animMgr;
    }
    void init();
    int getAnimation(const Data::AnimationSet &set, int action) const;
    int getAnimationID(const Data::AnimationSet &set, int animation) const;

    static AnimationManager *s_animMgr;

private:
    unsigned char unknown_00[76];
};

class CharacterAnimator {
public:
    void setMainAnimationClips(int first, int second);
    void setMainAnimationScale(float first, float second);
    void setMainAnimationFrame(float first, float second);
    void setMainAnimationWeights(float first, float second);

private:
    bool usesAnimationMotion;
    friend class CharacterTab;
};

class WeaponInfos;

class Weapon {
public:
    int getWeaponType() const;
    int getAmmoType() const;
    int getClipSize() const;

    unsigned char unknown_00[80];
    int id;
    unsigned char unknown_54[144];
    int damage;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }
    Weapon *getWeaponInList(int weapon, WeaponInfos &weapons);
    bool areAmmoUnlimited(WeaponInfos &weapons) const;
    void addAmmo(int type, int count, WeaponInfos &weapons);
    void lockAllWeapons(WeaponInfos &weapons);
    void unlockAllWeapons(WeaponInfos &weapons);
    void toggleFullList(WeaponInfos &weapons);
    void unlimitedAmmo(WeaponInfos &weapons, bool unlimited);

private:
    unsigned char unknown_00[108];
};

class TriangleUID {
public:
    TriangleUID(const TriangleUID &other);

private:
    int value;
};

struct CharacterDefinition {
    unsigned char unknown_00[32];
    bool isVehicle;
};

class LevelObject {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual Vector3 GetPosition() const;
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void SetPosition(const Vector3 &position);

    GlitchString getIdString() const;
    bool isActor() const;
    void setMetatype(int metatype);
    void updateShaderTechnique(bool unknown_1);
};

class Path : public LevelObject {
public:
    Path(bool unknown_1);
    void addWaypoint(Vector3 position);
    const std::vector<Vector3, GameAllocator<Vector3> > &getWaypoints() const { return waypoints; }

private:
    unsigned char unknown_04[160];
    std::vector<Vector3, GameAllocator<Vector3> > waypoints;
    unsigned char unknown_b0[12];
};

class Transformation : public LevelObject {
public:
    Transformation(bool unknown_1);

private:
    unsigned char unknown_04[132];
};

class Character : public LevelObject {
public:
    enum State { FOLLOWING = 0x1000000, IN_VEHICLE = 0x100 }; // both names are guesses

    virtual void slot_080();
    virtual void slot_084();
    virtual void moveTo(LevelObject *object);
    virtual const Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual void slot_0a4();
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void slot_0fc();
    virtual void removeFromDebugger();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void setWeapon(int weapon);
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual Vehicle *getVehicle() const;
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual void slot_164();
    virtual void slot_168();
    virtual void slot_16c();
    virtual void slot_170();
    virtual void slot_174();
    virtual void slot_178();
    virtual AIController *getAIController() const;
    virtual void slot_180();
    virtual void slot_184();
    virtual void slot_188();
    virtual void slot_18c();
    virtual void slot_190();
    virtual void slot_194();
    virtual void slot_198();
    virtual void slot_19c();
    virtual void slot_1a0();
    virtual void slot_1a4();
    virtual void slot_1a8();
    virtual void slot_1ac();
    virtual void slot_1b0();
    virtual void slot_1b4();
    virtual void slot_1b8();
    virtual void slot_1bc();
    virtual void slot_1c0();
    virtual void slot_1c4();
    virtual void slot_1c8();
    virtual void slot_1cc();
    virtual void slot_1d0();
    virtual void slot_1d4();
    virtual void slot_1d8();
    virtual void slot_1dc();
    virtual void moveOutOfVehicle();
    virtual void slot_1e4();
    virtual void triggerExitVehicle(bool eject, bool unknown_2);
    virtual void slot_1ec();

    static float s_lambertPower;

    static void updateShader();
    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);

    glitch::collada::CModularSkinnedMeshSceneNode *GetModularSkinMesh();
    bool isCurrentPlayer() const;
    bool isPlayer() const;
    bool isInTurret() const;
    int getPreviousWeapon() const;
    void setPreviousWeapon(int weapon);
    void setSkinModule(const char *category, const char *module);
    TriangleUID teleportToNearestTriangle(unsigned short type);
    void aiSetDestination(LevelObject *object);
    void setOnFire();
    void flee(bool unknown_1);
    void setGuard(float radius, bool unknown_2);
    void setFollowPath(const Path *path, bool loop, bool reverse, bool combat, int unknown_5, int waitTime);
    void clearFollowPath();
    void setFollowTarget(LevelObject *object);
    void setAnimation(int action, float speed, int transition, bool (*onEnd)(Character *, AnimationManager::Clip),
                      bool unknown_5);
    void setNextAnimation(int action, float speed, int transition,
                          bool (*onEnd)(Character *, AnimationManager::Clip));
    void animationPlayerStart();
    void animationPlayerClear();
    void animationPlayerAdd(int animation);
    void setHealth(int health);
    void elevate(float speed);
    void setMass(float mass);
    void rotate(float angle, bool unknown_2);
    void debugState();
    void debugWeaponClear();
    void resetCollisions();
    void removeCollisions(bool unknown_1);

    bool canDespawn() const { return (flags & CAN_DESPAWN) != 0; }
    void setCanDespawn(bool on)
    {
        if (on)
            flags |= CAN_DESPAWN;
        else
            flags &= ~CAN_DESPAWN;
    }
    bool hasState(unsigned long long state) const { return (states & state) == state; }

    enum Flag { CAN_DESPAWN = 1 << 7, RELEASED = 1 << 11 };

    unsigned char unknown_004[4];
    unsigned int flags;
    unsigned char unknown_00c[24];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknown_028[36];
    const CharacterDefinition *definition;
    unsigned char unknown_050[28];
    CharacterAnimator animator;
    Data::AnimationSet animationSet;
    unsigned char unknown_074[20];
    float mass;
    unsigned char unknown_08c[1176];
    float animationScale;
    float movementScale;
    int animationTransition;
    unsigned char unknown_530[220];
    int armorAbsorption;
    unsigned char unknown_610[12];
    bool designatedDriver;
    unsigned char unknown_61d[1];
    bool isScared;
    unsigned char unknown_61f[2];
    bool isHijackable;
    bool isThrowableOutOfVehicle;
    unsigned char unknown_623[133];
    bool cannotLoseTarget;
    unsigned char unknown_6a9[7];
    bool pollForCover;
    unsigned char unknown_6b1[3];
    int moveInCover;
    unsigned char unknown_6b8[20];
    bool hasGravity;
    unsigned char unknown_6cd[18];
    bool stealthed;
    unsigned char unknown_6e0[32];
    WeaponInfos *weapons;
    unsigned char unknown_704[4];
    int seat;
    unsigned char unknown_70c[36];
    bool debug;
    bool debugAnimation;
    unsigned char unknown_732[1];
    bool printAnimators;
    bool debugTarget;
    bool printTargets;
    bool debugNotifyAttacked;
    bool debugAI;
    bool debugCover;
    bool debugDamage;
    bool debugWeapon;
    bool debugBurst;
    bool debugSweetSpot;
    bool debugPath;
    bool debugTriangles;
    bool debugGuard;
    bool debugPathFinding;
    bool debugUnderVehicle;
    bool debugSound;
    unsigned char unknown_743[1];
    float rangeFactor;
    float cameraFactor;
    float angleFactor;
    float threatFactor;
    bool debugProperties;
    bool printBehaviorState;
    unsigned char unknown_756[31];
    bool isFallingDown;
    unsigned char unknown_776[6];
    bool isFallingDown2;
    bool isGettingUp;
    unsigned char unknown_77e[262];
    void *vehicle;
    unsigned char unknown_888[28];
    int maxArmor;
    unsigned char unknown_8a8[16];
    unsigned long long states;
    unsigned char unknown_8c0[31];
    bool isKnockOut;
    bool canFlinch;
    unsigned char unknown_8e1[19];
    bool canFight;
    bool canFightPlayer;
    bool canCombatMove;
    bool canUseVehiclesInCombat;
    bool canUseCoversInCombat;
    bool canGetOutOfVehicle;
    bool canBeArrested;
    unsigned char unknown_8fb[7];
    bool forceScripted;
    bool isWaitingForABeating;
    unsigned char unknown_904[16];
    const Path *path;
    const Path *previousPath;
    bool loopPath;
    bool reversePath;
    bool combatPath;
    unsigned char unknown_91f[21];
    float guardZoneRadius;
    float guardDetectionRadius;
    float guardProximityRadius;
    float guardDetectionAngle;
    unsigned char unknown_944[4];
    bool stayWithinZone;
    unsigned char unknown_949[19];
    bool attackPlayerOnSight;
    unsigned char unknown_95d[3];
    LevelObject *target;
    unsigned char unknown_964[77];
    bool invulnerable;
    unsigned char unknown_9b2[90];
    int weapon;
    int minBurstLength;
    int maxBurstLength;
    int minBurstWait;
    int maxBurstWait;
    unsigned char unknown_a20[8];
    float firingRate;
    unsigned char unknown_a2c[4];
    float weaponSpread;
    unsigned char unknown_a34[8];
    float minSweetSpot;
    float maxSweetSpot;
    unsigned char unknown_a44[172];
    bool isBusted;
    unsigned char unknown_af1[31];
};

class Vehicle : public LevelObject {
public:
    void swapSeats(int first, int second, bool unknown_3);
    int getSeatCount() const { return seatCount; }

private:
    unsigned char unknown_004[1996];
    int seatCount;
};

class Skill {
public:
    virtual void ApplySkillParameters();

    int level;
};

class HealthSkill : public Skill {
public:
    void SetSprintDurationBonus(int level, int bonus);
    void SetHealthBonus(int level, int bonus);
};

class StrengthSkill : public Skill {
public:
    void SetBonusMeleeDamage(int level, int bonus);
    void SetNaturalArmorAbsorption(int level, int bonus);
};

class DrivingSkill : public Skill {
public:
    void SetAccelerationBonus(int level, int bonus);
};

class ShootingSkill : public Skill {
public:
    void SetBonusDamage(int level, int bonus);
    void SetAccuracyBonus(int level, int bonus);
};

class Skills {
public:
    Skill *GetSkill(const GameString &name) const;

private:
    unsigned char unknown_00[44];
};

class ConsumableItem {
public:
    bool addOne();
    bool subOne();
};

class Player : public Character {
public:
    void Respawn(int animation, bool unknown_2);
    int getReputation();
    void addWeapon(int weapon, bool unknown_2);
    void removeWeapon(int weapon);
    void setArmor(int armor);
    void setLevel(int level, bool unknown_2);
    void setReputation(int reputation);
    void addCash(int amount, int unknown_2);
    void subCash(int amount);
    void printFollowers();

    static Player *s_player;

    Skills skills;
    unsigned char unknown_b3c[24];
    ConsumableItem *medkits;
};

class Teleport : public LevelObject {
public:
    const char *getName() const { return name.c_str(); }

    static std::vector<Teleport *, GameAllocator<Teleport *> > s_teleports;

private:
    unsigned char unknown_04[44];
    GameString name;
};

class GameObjectManager {
public:
    void Add(LevelObject *object, int pool);
    LevelObject *Remove(LevelObject *object);
    void MakeAlias(const char *alias, LevelObject *object);
    void RemoveAlias(const LevelObject *object);
    LevelObject *disable(LevelObject *object, bool unknown_2);

    struct ObjectDefinition {
        const char *name;
        unsigned char unknown_04[52];
    };

    unsigned char unknown_00[16];
    const ObjectDefinition *definitions;

    static GameObjectManager sGom;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    bool isActiveCamera(int mode) const;
    void enterMode(int mode, LevelObject *target, float time, int unknown_4);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void pokeHealthBar(bool unknown_1);
    void pokeArmorBar(bool unknown_1);
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    void forceWantedLevel(int level);
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int getReputation(int level) const;
    int getLevel(int reputation) const;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    static LevelObject *findObject(const GameString &name);
};

// The settings of the zone that the player is in.
struct EnvZone {
    struct Lighting {
        unsigned char unknown_00[8];
        bool unknown_08;
    };

    unsigned char unknown_00[228];
    const Lighting *lighting;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();

    int unknown_00;
    const EnvZone *zone;
};

class CharacterTab : public glitch::debugger::CTweakable {
public:
    CharacterTab(Character *character, const char *prefix, const char *suffix);
    // Defined in the class in retail, where the symbol is weak; CharacterTabDestructor.cpp holds the matching copy.
    virtual inline ~CharacterTab();
    virtual void onSetValue(const std::string &name);

private:
    // Indices of setProperty().
    enum Property {
        DRIVE_RECKLESS = 83,
        PERFORMING_PIT_MANEUVER,
        PERFORMING_OVERTAKE_MANEUVER,
        PERFORMING_CUTOFF_MANEUVER,
        PERFORMING_BUMP_MANEUVER,
        PERFORMING_LAY_BACK_MANEUVER,
        PERFORMING_COP_STOP,
        IS_SCRIPTED = 120,
        WANT_TO_ENTER_VEHICLE = 138,
        WANT_TO_EXIT_VEHICLE,
        WANT_TO_HIJACK_VEHICLE,
        WANT_TO_EJECT_FROM_VEHICLE,
        WANT_TO_CLOSE_VEHICLE_DOOR,
        WANT_TO_USE_DEADLY_FORCE = 145,
        WANT_TO_ATTACK,
        WANT_TO_TAKE_COVER,
        WANT_TO_COVER = 152,
        WANT_TO_RUN,
        WANT_TO_DRIVE = 155,
        WANT_TO_FOLLOW_TARGET = 159,
        WANT_TO_FLEE
    };

    // A module of the character's skin and the variant that the debugger selected.
    struct ModuleInfo {
        ModuleInfo() {} // leaves the module uninitialised, as in retail

        GameString category;
        int module;
    };
    typedef std::vector<ModuleInfo, GameAllocator<ModuleInfo> > ModuleInfos;

    static Path *path;

    ModuleInfos skinModules;
    Character *character;
    bool properties[168];
    bool unknown_110;
    bool unknown_111;
    bool unknown_112;
    bool loopPath;
    bool reversePath;
    bool combatPath;
    bool toggleCollisions;
    bool unlimitedAmmo;
    bool canDespawn;
    unsigned char unknown_119[3];
    float moveInCover;
    float x;
    float y;
    float z;
    float guardZoneRadius;
    float guardProximityRadius;
    float guardDetectionRadius;
    float guardDetectionAngle;
    float movementScale;
    float mass;
    float animationScale;
    float verticalGravity;
    unsigned char unknown_14c[8];
    float lean1;
    float lean2;
    float frame1;
    float frame2;
    float balance;
    int ai;
    int action;
    int nextAction;
    int animation;
    int animation1;
    int animation2;
    int weapon;
    int healthPercent;
    int armorPercent;
    int weaponAccuracy;
    int wantedLevel;
    int healthLevel;
    int strengthLevel;
    int drivingLevel;
    int shootingLevel;
    int sprintDuration;
    int healthCapacity;
    int strikingDamage;
    int damageAbsorption;
    int vehicleAcceleration;
    int firingDamage;
    int unknown_1bc;
    int reputationLevel;
    int teleporter;
    int cash;
    int animationTransition;
    int waitTimer;
    int damage;
    std::string button;
    std::string marker;
};

#endif
