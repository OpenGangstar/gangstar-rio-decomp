#ifndef GANGSTAR_RIO_PLAYER_H
#define GANGSTAR_RIO_PLAYER_H

#include "../world/GameObjectType.h"

typedef __SIZE_TYPE__ size_t;

// Partial reconstruction. Offsets come from the retail functions that access
// them; names not present in retail symbols are inferred from those functions.
// LevelObject and Character repeat Character.h, with the Vehicle, LevelObject
// and physics members that Player needs added.

class BoundingBox;

extern "C" void *memmove(void *destination, const void *source, unsigned int size);
extern "C" float sqrtf(float value);
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *get() const { return px; }
    intrusive_ptr &operator=(const intrusive_ptr &other);
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    T *px;
};

}

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }
    bool drop() const { return __sync_sub_and_fetch(&references, 1) == 0; }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator+(const vector3d<T> &other) const;
    // Same operation where the retail build expanded it. Name inferred.
    vector3d<T> plus(const vector3d<T> &other) const
    {
        vector3d<T> result(*this);
        result.X += other.X;
        result.Y += other.Y;
        result.Z += other.Z;
        return result;
    }
#ifdef VECTOR_MATH_OUT_OF_LINE
    vector3d<T> operator-(const vector3d<T> &other) const;
#else
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
#endif
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    T getDistanceFromSQ(const vector3d<T> &other) const;
    T getLength() const;
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T dotProduct(const vector3d<T> &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
#ifdef VECTOR_MATH_OUT_OF_LINE
    vector3d<T> &normalize();
#else
    vector3d<T> &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (length == 0)
            return *this;
        length = T(1) / sqrtf(length);
        X *= length;
        Y *= length;
        Z *= length;
        return *this;
    }
#endif

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis);
    vector3d<float> operator*(const vector3d<float> &vector) const;

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class CMatrix4 {
public:
    CMatrix4(const CMatrix4<T> &other);
    T &operator[](unsigned int index)
    {
        definitelyIdentity = false;
        return M[index];
    }

    T M[16];
    bool definitelyIdentity;
};

}

namespace collada {
class CColladaFactory;
class CModularSkinnedMeshSceneNode;
}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

namespace scene {

class ISceneNodeAnimator;

// Virtual functions in the order of the retail vtable.
class ISceneNode : public virtual IReferenceCounted {
public:
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    virtual void serializeAttributes(io::IAttributes *out, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *in, io::SAttributeReadWriteOptions *options);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode(const void *pass);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void *pass) = 0;
    virtual void renderCompile(void *pass);
    virtual void getRenderTree(class SRenderTree *tree);
    virtual int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setNameString(const void *name); // overload of setName taking a string
    virtual const BoundingBox &getBoundingBox() const = 0;
    virtual const BoundingBox &getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *pass, BoundingBox &box) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *pass) const;
    virtual void getCullingData(class ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual const char *getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimators();
    virtual void *getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::vector3d<float> &getScale() const;
    virtual void setScale(const core::vector3d<float> &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(const core::vector3d<float> &position);
};

}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
class GameObjectBasic {
public:
    unsigned char unknown_00[76];
    int unknown_4c;
};
}

namespace Data {
struct AnimationSet {
    AnimationSet &operator=(const AnimationSet &other);

    int unknown_00;
};
}

typedef glitch::core::vector3d<float> Vector3;

void CustomFree(void *memory, int hint);

template <class T>
class GameAllocator;

namespace std {

template <class T>
struct char_traits;

template <class T, class Traits, class Allocator>
class basic_string;

template <class T, class Allocator>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    bool empty() const { return start == finish; }
    T &operator[](unsigned int index) { return start[index]; }
    const T &operator[](unsigned int index) const { return start[index]; }
    T &back() { return finish[-1]; }
    void clear() { finish = start; }
    T *erase(T *position)
    {
        if (finish != position + 1)
            memmove(position, position + 1, (finish - (position + 1)) * sizeof(T));
        --finish;
        return position;
    }
    void push_back(const T &value);

    T *start;
    T *finish;
    T *endOfStorage;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Behavior;
class BoundingBox {
public:
    float getHeight() const { return maximum.Z - minimum.Z; }

    glitch::core::vector3d<float> minimum;
    glitch::core::vector3d<float> maximum;
};

class DataStream;
class LevelObject;
class Path;
class PhysicAttributes;
class Player;
class Prop;
class Rtti;
class SpecValues;
class TrainCar;
class Transformation;
class Vehicle;
class Weapon;
class WeaponInfos;
class b2Segment;

struct b2Vec2 {
    float x;
    float y;
};

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct CoverInfo {
    LevelObject *object;
    int unknown_04;
    int unknown_08;
    int userCount; // name inferred
};

struct FixtureOwner {
    unsigned char unknown_00[164];
    CoverInfo *cover;
};

class b2Fixture {
public:
    unsigned char unknown_00[32];
    FixtureOwner *userData;
    class b2CircleShape *shape;
    unsigned char unknown_28[0x3a - 0x28];
    bool isSensor;
};

// What a body belongs to.
struct Box2DUserInfo {
    Box2DUserInfo(LevelObject *owner, float minimum, float maximum)
        : object(owner), minimumHeight(minimum), maximumHeight(maximum), unknown_0c(0), unknown_10(0)
    {
    }
    ~Box2DUserInfo() { object = reinterpret_cast<LevelObject *>(-1); }

    LevelObject *object;
    float minimumHeight;
    float maximumHeight;
    int unknown_0c;
    int unknown_10;
};

class b2Body {
public:
    void SetLinearVelocity(const b2Vec2 &velocity)
    {
        if (m_type == 0)
            return;
        m_linearVelocity = velocity;
    }
    void SetAngularVelocity(float velocity)
    {
        if (m_type == 0)
            return;
        m_angularVelocity = velocity;
    }

    b2Fixture *CreateFixture(const struct b2FixtureDef *definition);
    void ResetMassData();
    void SetMassData(const struct b2MassData *data);

    int m_type; // 0 is a static body
    unsigned char unknown_04[48];
    b2Vec2 localCenter;
    unsigned char unknown_3c[24];
    b2Vec2 m_linearVelocity;
    float m_angularVelocity;
    unsigned char unknown_60[24];
    b2Fixture *fixtures;
    unsigned char unknown_7c[12];
    float mass;
    float invMass;
    float I;
    unsigned char unknown_94[16];
    struct Box2DUserInfo *userInfo;
    unsigned char unknown_a8[4];
    float height; // name inferred
};

class PhysicAttributes {
public:
    PhysicAttributes(int count, b2Body *body, bool unknown);
    ~PhysicAttributes();
    void Init(const Vector3 &position, float height);
    void ResetPlaneGrounds();

    static class b2World *s_world;

    int collisionGroup; // Name inferred.
    b2Body *body;
    float groundHeight; // Uncertain name.
    unsigned char unknown_0c[148];
};

// Allocator with an explicit source location, as the retail build used it.
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

class Character;

class AnimationManager {
public:
    struct Clip {
        bool loop; // Uncertain name.
        bool unknown_01;
        bool unknown_02;
        int priority;
        int fallback; // Uncertain name.
        int id;
        int blend;
        float speed;
        int action; // Index within the character's animation set.
        bool (*callback)(class Character *character, Clip clip);

        void setNext(int newAction, int newId, int newFallback, float newSpeed, int newBlend,
                     bool (*newCallback)(class Character *character, Clip clip))
        {
            unknown_01 = false;
            action = newAction;
            id = newId;
            fallback = newFallback;
            speed = newSpeed;
            unknown_02 = false;
            blend = newBlend;
            callback = newCallback;
        }
    };

    struct Descriptor {
        int unknown_00;
        int fallback;
        int unknown_08;
        bool loop;
        int priority;
    };

    static AnimationManager *getInstance()
    {
        if (!s_animMgr) {
            s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager;
            s_animMgr->init();
        }
        return s_animMgr;
    }
    static const Descriptor *getAnimationDescriptor(int animation);
    static bool isFullAnimation(int animation);
    static bool isMainAnimation(int animation);
    static bool isSubAnimation(int animation);
    static bool canBeInterrupted(int action, int animation, Data::AnimationSet &set);

    AnimationManager();
    void init();
    int getAnimation(const Data::AnimationSet &set, int action) const;
    void getCombatAnimList(Character &owner, const Weapon &weapon) const;
    const Data::AnimationSet &getAnimationSet(int id) const;
    void switchAnimations(const Character &owner, Data::AnimationSet &destination, const Data::AnimationSet &source) const;
    void switchAnimation(Data::AnimationSet &destination, int action, const Data::AnimationSet &source, int variant) const;

    static AnimationManager *s_animMgr;

private:
    unsigned char unknown_00[76];
};

class CharacterAnimator {
public:
    // What a clip is played on. The order of the members follows Player's constructor.
    struct AnimationInfo {
        AnimationInfo() : unknown_04(0), node(0), unknown_1c(0), unknown_20(0), unknown_24(-1) {}
        virtual ~AnimationInfo();

        int unknown_04;
        int unknown_08;
        glitch::scene::ISceneNode *node;
        int unknown_10;
        int unknown_14;
        int unknown_18;
        int unknown_1c;
        int unknown_20;
        int unknown_24;
    };

    CharacterAnimator();
    ~CharacterAnimator();
    bool updateAnimation(int elapsed);
    bool isCurrentMainAnimation(int animation) const;
    bool setAnimationClip(const AnimationManager::Clip &clip, int transition);
};

class CharacterTab {
public:
    CharacterTab(class Character *owner, const char *name, const char *unknown);
    virtual ~CharacterTab();

private:
    unsigned char unknown_04[476];
};

class AIController {
public:
    AIController(LevelObject *owner);
    void setBehavior(const Behavior *behavior);
    void reset();

private:
    unsigned char unknown_00[392];
};

class ObjectInfo {
public:
    unsigned char unknown_00[16];
    int type;
    int unknown_14;
    unsigned long long flags;
    bool isVehicle;
    std::vector<int, GameAllocator<int> > unknown_24;
    unsigned char unknown_30[8];
};

// The first two bases of LevelObject have no symbols of their own here; only
// the virtual functions visible in the vtables are known.
class LevelObjectPrimaryBase {
public:
    virtual const Rtti *GetRtti() const = 0;
};

class LevelObjectNotifier {
public:
    virtual void notify(int event, LevelObject *source) = 0;
};

class LevelObject : public LevelObjectPrimaryBase, public LevelObjectNotifier {
public:
    class AttachedParticleSystem {
    public:
        AttachedParticleSystem() : system(0), unknown_04(0), unknown_08(-1), unknown_0c(true) {}
        void drop();
        void grab(int pool);
        void fade(float amount);

        glitch::scene::ISceneNode *system;
        int unknown_04;
        int unknown_08;
        bool unknown_0c;
    };

    LevelObject(bool unknown);
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int pool, void ***nodes, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int pool, glitch::scene::ISceneNode *node, int unknown, void **data);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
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
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3 &position);
    virtual void SetRotation(const Vector3 &rotation);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, class Character *source);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char lod);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    bool isActor() const;
    bool isEnabled() const;
    bool hasInfoFlag(unsigned long long flag) const { return (info->flags & flag) != 0; }
    bool isHuman() const { return hasInfoFlag(2); }
    void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    void switchFrameActions(int unknown);
    void showHighlight(int unknown);
    void initSunOcclusion();
    bool isVisibleOnScreen();
    bool TestRay(const Vector3 &start, Vector3 direction, bool unknown1, bool unknown2, bool unknown3,
                 bool unknown4, Vector3 *hit, Vector3 *normal, b2Fixture **fixture, int *unknown5);
    void setTypeFlag(int flag);
    void setMetatype(int metatype);
    static void startParticlesFX(AttachedParticleSystem &system, bool unknown1, bool unknown2);
    static void stopParticlesFX(AttachedParticleSystem &system);
    void updateParticles();

    unsigned int objectFlags;
    unsigned char unknown_00c[24];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknown_028[4];
    PhysicAttributes *physicAttributes;
    unsigned char unknown_030[28];
    const ObjectInfo *info;
    int metatype;
    unsigned char lod;
    unsigned char unknown_055[7];
    AttachedParticleSystem **particlesBegin;
    AttachedParticleSystem **particlesEnd;
    AttachedParticleSystem **particlesCapacity;
    unsigned char unknown_068[4];
};

class Vehicle : public LevelObject {
public:
    virtual void UpdateCarSounds();
    virtual void menuCleanup();
    virtual void crush(Vehicle *other);
    virtual void Load(const class VehicleData &data);
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int sound);
    virtual void spinWheels(float speed);
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(class Box2DUserInfo *info);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual float GetTireGrip() const;
    virtual void setTransparent(bool transparent, float alpha);
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual bool turningRight() const;
    virtual bool GetBraking();
    virtual void _processAccel(int elapsed);
    virtual void _processBrake(int elapsed);
    virtual void _processReverse(int elapsed);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int elapsed);
    virtual void _setFire(int unknown);
    virtual void _cleanupSounds(bool unknown);
    virtual void unknown_184() = 0;
    virtual void loadExplosion(const char *name);
    virtual bool isStopped() const;
    virtual void explode(bool unknown1, bool unknown2);
    virtual void postExplosion();
    virtual void unknown_198() = 0;
    virtual void UpdateCarTireTrails(int unknown1, int unknown2);
    virtual void PostLoad(bool unknown);
    virtual void *getTrails() const;
    virtual void *getTireSmoke() const;
    virtual void setCollisionParams(Vector3 unknown1, Vector3 unknown2, int unknown3, Vehicle *other);
    virtual bool mustProcessCollision() const;
    virtual void collision(float unknown);
    virtual const char *getImpactSound(float unknown1, int unknown2, Vehicle *other) const;
    virtual void unknown_1bc() = 0;
    virtual float getMaxSpeed() const;

    void accelerate(float amount);
    void brake(float amount);
    Character *getDoorUser(int door) const;
    bool isDoorUsable(const Character *user, int door) const;
    void grabDoor(Character *user, int door);
    glitch::scene::ISceneNode *getDoorDummy(int door) const;
    void mobilize();
    void setTargetSpeed(float speed, bool unknown);
    void driveRecklessly()
    {
        setTargetSpeed(maxTargetSpeed, false);
        driveFlags |= 0x1000;
    }
    void clearChase();

    static bool s_radioOn;

    unsigned char unknown_06c[136];
    float maxTargetSpeed;
    unsigned char unknown_0f8[620];
    Weapon *turretWeapon;
    unsigned char unknown_368[380];
    Character *taggedBy;
    unsigned char unknown_4e8[8];
    int radioStation;           // 0x4f0
    bool unknown_4f4;
    unsigned char unknown_4f5[7];
    bool isUsingNitros;         // 0x4fc
    unsigned char unknown_4fd[27];
    int driveFlags;             // 0x518
    unsigned char unknown_51c[0x70c - 0x51c];
    bool unknown_70c;
    unsigned char unknown_70d[0x7d0 - 0x70d];
    int seatCount;              // 0x7d0
    unsigned char unknown_7d4[5];
    bool unknown_7d9;
    unsigned char unknown_7da[2];
    Character **seats;          // 0x7dc

    int getSeatCount() const { return seatCount; }
    Character *getOccupant(int seat) const { return seat < seatCount ? seats[seat] : 0; }
    Character *getSeatOccupant(int seat) const;
    int getFreeSeat(int preferred) const;
    void resetMaxSpeeds();
    void clearWithNitro();

    void cleanupSounds();
    void initEngineSounds();
    int getcarAchievementID();
    bool getHasBeenStolen();
    void setHasBeenStolen();
    void useNitros();
};

class Character : public LevelObject {
public:
    enum eChaseDrivingAction {
        CHASE_NONE = 0,
        CHASE_7 = 7 // set when a bump manoeuvre loses its target
    };

    // Bits of the 64-bit state word at 0x8b8.
    static const unsigned long long STATE_IDLE = 0x1ULL; // uncertain name
    static const unsigned long long STATE_BOATING = 0x4ULL; // uncertain name
    static const unsigned long long STATE_CATCHUP = 0x80ULL;
    static const unsigned long long STATE_IN_VEHICLE = 0x100ULL;
    static const unsigned long long STATE_HIDDEN = 0x400ULL;
    static const unsigned long long STATE_DYING = 0x1000ULL; // uncertain name
    static const unsigned long long STATE_DEAD = 0x2000ULL; // uncertain name
    static const unsigned long long STATE_DRIVING = 0x800000ULL; // uncertain name
    static const unsigned long long STATE_20000000 = 0x20000000ULL;
    static const unsigned long long STATE_40000000 = 0x40000000ULL;
    static const unsigned long long STATE_ENTERING_VEHICLE = 0x80000000ULL;
    static const unsigned long long STATE_EXITING_VEHICLE = 0x100000000ULL;
    static const unsigned long long STATE_EJECTED = 0x200000000ULL;
    static const unsigned long long STATE_THROWN_OUT = 0x400000000ULL;

    // Sprint stamina, updated from the game clock.
    class SprintManagement {
    public:
        float getCurrentStamina(bool sprinting);
        void Update(bool &sprinting, Character *owner);

        int unknown_00;
        int unknown_04;
        int unknown_08;
        int unknown_0c;
        float unknown_10;
        float unknown_14;
        bool exhausted;
    };

    struct SkinMeshLod {
        int unknown_00;
        glitch::scene::ISceneNode *node;
    };

    struct AnimationSlot {
        AnimationManager::Clip clip;
        int unknown_20;
        int unknown_24;
    };

    typedef bool (*AnimationCallback)(Character *character, AnimationManager::Clip clip);

    Character(bool);
    virtual const Rtti *GetRtti() const;
    virtual void enable();
    virtual void disable();
    virtual ~Character();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual Vector3 GetPosition() const;
    virtual void SetPosition(const Vector3 &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox & getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual bool playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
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
    virtual void setVehicle(Vehicle *);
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
    virtual void notifyAttacked(LevelObject *);
    virtual void addHealth(int, bool);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float, float);
    virtual bool isTargetable();
    virtual bool canDetect(LevelObject *);
    virtual float getThreatFactor(LevelObject *);
    virtual void openVehicleDoor(Vehicle *);
    virtual void closeVehicleDoor(Vehicle *);
    virtual void forceVehicleDoor(Vehicle *, int);
    virtual void startEnterVehicle(Vehicle *, int);
    virtual void endEnterVehicle(Vehicle *, int);
    virtual void startExitVehicle(Vehicle *);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle *);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle *);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle *, int);
    virtual void endThrowOutOfVehicle(Vehicle *, int);
    virtual void startPushOutOfVehicle(Vehicle *, int);
    virtual void endPushOutOfVehicle(Vehicle *, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle *, bool);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool, Vehicle *, bool);
    virtual void triggerExitVehicle(bool, bool);
    virtual void initializeEnterVehicle(bool);
    virtual void finalizeEnterVehicle(bool);
    virtual void initializeExitVehicle(bool);
    virtual void finalizeExitVehicle(bool);
    virtual void restoreWeapon();
    virtual void removeWeapon();
    virtual void setBusted(bool);

    bool isDriving() const;
    unsigned int getDebugColor() const;
    glitch::collada::CModularSkinnedMeshSceneNode *GetModularSkinMesh();
    void Dress(glitch::scene::ISceneNode *);
    void setSkinModule(const char *, const char *);
    int getSkinCategoryCount();
    int getSkinModuleCount(const char *);
    int getAnimationDataBaseID();
    static void onAnimationStart(Character *, AnimationManager::Clip *);
    static void onAnimationInterupt(Character *);
    static void onMonitoredAnimationInterupt(Character *);
    static void onAnimationTransitionEnd(Character *);
    static bool onAnimationEnd(Character *, AnimationManager::Clip);
    static Character *New(bool);
    static Character *NewAndLoad(DataStream &, bool);
    static Character *NewAndLoad(const Structs::GameObjectBasic &, bool);
    void setAnimationToMonitor(int, bool);
    void resetAnimationToMonitor();
    bool isMonitoredAnimation(int) const;
    bool hasMonitoredAnimation() const;
    bool hasUninterruptibleMonitoredAnimation() const;
    bool isInMeleeRange(LevelObject *) const;
    bool wantToMeleeHit() const;
    bool isAtWaterLevel() const;
    bool isInWater() const;
    bool isInDeepWater() const;
    void setFollowPath(const Path *, bool, bool, bool, int, int);
    void pauseFollowPath();
    void resumeFollowPath();
    void clearFollowPath();
    bool nextWaypoint(Vector3 &);
    bool hasNextWaypoint() const;
    bool getNextWaypoint(Vector3 &);
    bool lastWaypoint(Vector3 &);
    bool currentWaypoint(Vector3 &);
    void debugFollowPath();
    void overtakeManeuver();
    void cutoffManeuver();
    void bumpManeuver();
    void pitManeuver();
    void copStop();
    void setDriveRecklessly(bool);
    bool isPlayer() const;
    bool isCurrentPlayer() const;
    void filterSpeed(int);
    void fireUpdate();
    bool isBehindCover() const;
    bool isGoingBehindCover() const;
    Vector3 getCoverDestination() const;
    Vector3 getCoverFacing() const;
    void updateCoverFacing();
    void updateCoverMovementDirection(float);
    int getCoverPoint(b2Fixture *, float &, b2Vec2 &, b2Segment &, bool, bool);
    bool canMoveInCover(bool) const;
    void elevate(float);
    void setBlastVelocity(const b2Vec2 &);
    void setBlastZVelocity(float);
    static void loadAnimationFiles();
    void bindAnimation(CharacterAnimator::AnimationInfo &, glitch::scene::ISceneNode *, bool);
    void updateSceneNode();
    void initPhysic();
    void setMass(float);
    void resetMass();
    void updateMass();
    void cleanPhysic();
    void loadAnimationSet(int);
    void goToIdle();
    void ready(float);
    void finalizeDeath();
    void removeCollisions(bool);
    void resetCollisions();
    void collisionWithVehicle(Vehicle *, Vector3);
    void collisionWithTrainCar(TrainCar *, Vector3);
    bool isTargetInRange(float, float);
    void setTurnTowardPoint(const Vector3 &);
    void turnToward(Vector3);
    void setTurnDirection(Vector3);
    void startTurn(float);
    bool turnToward(Vector3, float);
    void resetTurning(bool);
    bool isFacingTarget(LevelObject *) const;
    void followWall(const Vector3 &);
    void roundCorner(const Vector3 &);
    void setDestination(const Vector3 &, int, bool, bool, bool);
    void checkDestination();
    void parkVehicle(const Vector3 &, bool);
    void teleport(glitch::scene::ISceneNode *, bool);
    void reparentNodeAndInheritOrientation(glitch::scene::ISceneNode *);
    void reparentToWorld(bool);
    bool isKnockedOut() const;
    void loadParticles();
    void freeParticles();
    void triggerBloodSplash(const Vector3 &, const Vector3 &);
    void triggerBloodPuddle();
    void triggerFire();
    void triggerVoodooParticles();
    void triggerShieldParticles();
    void stopShieldParticles();
    void triggerHandParticles();
    void triggerBigWaterSplash();
    void triggerSmallWaterSplash(float);
    void triggerBloodExplosion();
    void triggerMiniBloodExplosion();
    void stopAllParticles(bool);
    void setDestination(int);
    void aiSetDestination(LevelObject *);
    void setDestinationFromAIDestination();
    void drive();
    void slowToStop(bool);
    void stopForObject();
    void correctCrash();
    void sail();
    void steerTowardDeepWater();
    void allowCatchup();
    bool isAnimationValid(int) const;
    void setAction(int, int);
    void setAnimationSet(int, int, float, float);
    bool setAnimation(int, float, int, AnimationCallback, bool);
    void setNextAnimation(int, float, int, AnimationCallback);
    bool removeMainAnimation(int);
    bool removeSubAnimation(int);
    void computeAim();
    void applyAim();
    void updateAim();
    void aim(float, float);
    void lean(float, float);
    void jetpackLean(float, float, float);
    void attachWeaponToHand(glitch::scene::ISceneNode *, glitch::scene::ISceneNode *);
    void equipWeapon(Weapon *, bool, bool);
    void drawWeapon();
    void lowerWeapon(bool);
    int calculateBurstLength() const;
    int calculateBurstWait() const;
    bool canBurst() const;
    void resetBurst();
    void stopShooting();
    bool canAttack() const;
    void useWeapon();
    void useGrenade();
    bool isReadyToShoot() const;
    void shoot(Weapon *);
    int getAimAnimation() const;
    int getShootAnimation() const;
    bool hasAttacked(unsigned int);
    void reloadWeapon();
    void reloadWeaponImmediately();
    bool isWeaponClipFull() const;
    int getCoverIdleAnim() const;
    glitch::core::quaternion calculateRotation(float, float);
    float calculateScale(float);
    float setMoveAnimation(float, bool);
    void rotate(float, bool);
    void updateSubAnimation();
    bool canRotate(float, float, float);
    bool isLockedToTarget() const;
    void moveCovered(float, float);
    int getOverTimeDamage(int, int, bool);
    void setAttacked(LevelObject *, bool);
    static bool onMeleeHitAnimationEnd(Character *, AnimationManager::Clip);
    static bool onMeleeKickAnimationEnd(Character *, AnimationManager::Clip);
    static bool onMeleeHitReturnAnimationEnd(Character *, AnimationManager::Clip);
    static bool onMeleeFlinchReturnAnimationEnd(Character *, AnimationManager::Clip);
    static bool onMeleeKickedAnimationEnd(Character *, AnimationManager::Clip);
    void AOEDamage();
    void meleeHit();
    void meleeKick();
    void meleeKicked();
    void fallDown();
    bool isFallDown();
    void knockOut();
    void meleeFlinch(Character *);
    void meleeReset();
    void meleeAttack();
    void setRandomDestination();
    void teleportShapeToVehicle();
    void aiSetVehicle(LevelObject *);
    void setTaggedVehicle(Vehicle *);
    void attachProp(const Prop *);
    void detachProp();
    bool isUnderVehicle() const;
    bool isStopped() const;
    void setGuard(float, bool);
    void setGuardZone(Vector3, glitch::core::quaternion);
    void setGuardZone(Vector3, Vector3);
    Transformation *getGuardZone();
    bool canSeeTarget(LevelObject *);
    bool canDetectTarget(Character *);
    Vector3 getGuardZoneCenter() const;
    LevelObject *getAttackableTarget();
    int getPreviousWeapon() const;
    void setPreviousWeapon(int);
    int getWeaponRange(LevelObject *) const;
    float getMinSweetSpotWeaponRange(LevelObject *) const;
    float getMaxSweetSpotWeaponRange(LevelObject *) const;
    bool canMelee(LevelObject *) const;
    void setOnFire();
    void stopSprinting();
    void startSprinting();
    float getCurrentStamina();
    void setIsSprinting(bool);
    bool canClimb(float);
    void hurdle(float, float, Vector3);
    void setClimbing(bool);
    void climb(float, Vector3);
    bool shout(int);
    void onVehicleBumped();
    void onBumped(Character *, Vector3);
    void onCombat();
    void onAttacked();
    int getNameStrID() const;
    void setNameStrID(int);
    void teleportToNearestTriangle(unsigned short);
    void shutDown(bool);
    void flee(bool);
    Vehicle *getClosestVehicleFrom(bool) const;
    void setInSeat();
    void removeRandomAnimation();
    void updateRandomAnimations();
    void setRandomAnimation(int, int);
    void updateShader();
    void updateSpecValues(SpecValues &);
    void setCollisionMask(int);
    void debugWeaponAdd(Vector3, Vector3, LevelObject *);
    void debugWeaponDraw();
    void debugWeaponClear();
    void debugSweetSpot();
    void debugGuard();
    void debugPathFinding();
    void debugState();
    void setFollowTarget(LevelObject *);
    bool isCombatTimerExpired() const;
    bool isInTurret() const;
    bool hasCombatToken() const;
    void setCombatToken(Character *, unsigned int);
    void resetCombatToken();
    void requestCombatToken();
    void relinquishCombatToken();
    static bool onAnimationPlayerEnd(Character *, AnimationManager::Clip);
    void animationPlayerAdd(int);
    void animationPlayerClear();
    void animationPlayerStart();
    void animationPlayerMelee();
    bool heardGunshot(LevelObject *);
    void setScared(LevelObject *);
    void setAimingTimer();
    void setReloadingTimer();
    bool isAggressive() const;
    void initCatchUp(LevelObject *, int, int, int);
    float updateCatchUp(float);
    void setAssignedVehicleDoor(int, Vehicle *);
    bool hasAssignedVehicleDoor(Vehicle *) const;
    bool hasReachedDestination() const;
    eChaseDrivingAction getDrivingManeuver() const;
    void setDrivingManeuver(eChaseDrivingAction);
    void clearDrivingManeuver();
    bool isCurrentMainAnimationSkippable() const;
    void setCoverState(bool);
    bool hasDestination() const;
    void hasDestination(bool);
    void setTargetLastKnowPosition(Vector3);
    Vector3 getTargetLastKnowPosition() const;
    void setHasTargetLastKnowPosition(bool);
    bool hasTargetLastKnowPosition() const;
    void setLevel(int);
    void turnIntoZombie(Character *);
    void setHealth(int);

    static Rtti sRtti;
    static float s_lambertPower;
    static bool s_hasCopsTargetLastKnowPosition;
    static Vector3 s_copsTargetLastKnowPosition;
    static bool b_isFireOn;
    static bool b_isBloodOn;
    static Character *s_shooter;

    LevelObject *getTarget() const { return target; }
    LevelObject *getFollowTarget() const { return followTarget; }
    bool isInsideVehicle() const { return vehicle && hasState(STATE_IN_VEHICLE); }
    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }

    CharacterAnimator animator;
    Data::AnimationSet animations;
    unsigned char unknown_074[0x42c - 0x74];
    CharacterAnimator::AnimationInfo animationInfo;
    AnimationSlot pendingAnimation;
    AnimationSlot mainAnimation;
    AnimationSlot subAnimation;
    AnimationSlot nextMainAnimation;
    AnimationSlot nextSubAnimation;
    unsigned char unknown_51c[5];
    bool unknown_521;
    unsigned char unknown_522[2];
    float animationSpeed;
    float unknown_528;
    unsigned char unknown_52c[40];
    bool unknown_554;
    unsigned char unknown_555[1];
    bool coverFacingLeft;
    bool unknown_557;
    bool coverMovingLeft;
    unsigned char unknown_559[3];
    int coverCameraState;
    unsigned char unknown_560[8];
    Vector3 coverDestination;
    Vector3 coverNormal;
    unsigned char unknown_580[48];
    bool unknown_5b0;
    unsigned char unknown_5b1[3];
    unsigned char sunOcclusion[1];
    unsigned char unknown_5b5[27];
    SprintManagement sprint;
    bool isMeleeing;
    unsigned char unknown_5ed[3];
    int meleeCombo;
    int meleeAnimation;
    unsigned char unknown_5f8[20];
    int armorAbsorption;
    unsigned char unknown_610[8];
    float speed;
    unsigned char unknown_61c[2];
    bool isFleeing;
    unsigned char unknown_61f[4];
    bool isHurdling;
    bool isClimbing;
    unsigned char unknown_625[11];
    bool hasCustomMass;
    unsigned char unknown_631[3];
    float mass;
    unsigned char unknown_638[56];
    int vehicleFlags;
    unsigned char unknown_674[4];
    int unknown_678;
    int level;
    unsigned char unknown_680[8];
    bool knowsTargetLastPosition;
    unsigned char unknown_689[3];
    Vector3 targetLastKnownPosition;
    LevelObject *catchUpTarget;
    float catchUpFactor;
    int unknown_6a0;
    int unknown_6a4;
    unsigned char unknown_6a8[4];
    float vehiclePitch;
    unsigned char unknown_6b0[8];
    int coverState;
    unsigned char unknown_6bc[4];
    b2Vec2 blastVelocity;
    float blastZVelocity;
    unsigned char unknown_6cc[12];
    eChaseDrivingAction drivingManeuver;
    bool isShutDown;
    unsigned char unknown_6dd[14];
    bool unknown_6eb;
    int previousWeapon;
    unsigned char unknown_6f0[8];
    LevelObject *attacker;
    unsigned char unknown_6fc[4];
    WeaponInfos *weaponInfos;
    int vehicleDoor;
    int unknown_708;
    std::vector<Vector3, GameAllocator<Vector3> > debugWeaponStarts;
    std::vector<Vector3, GameAllocator<Vector3> > debugWeaponEnds;
    std::vector<Vector3, GameAllocator<Vector3> > debugWeaponTargets;
    unsigned char unknown_730[1];
    bool unknown_731;
    unsigned char unknown_732[50];
    int monitoredAnimation;
    bool monitoredUninterruptible;
    bool monitoredFinished;
    unsigned char unknown_76a[2];
    LevelObject *unknown_76c;
    Vehicle *vehicleToEnter;
    unsigned char unknown_774[4];
    int unknown_778;
    bool isFallenDown;
    bool unknown_77d;
    bool unknown_77e;
    unsigned char unknown_77f[5];
    AttachedParticleSystem bloodSplashParticles;
    unsigned char unknown_794[16];
    AttachedParticleSystem fireParticles;
    unsigned char unknown_7b4[96];
    AttachedParticleSystem shieldParticles;
    AttachedParticleSystem secondShieldParticles;
    unsigned char unknown_834[8];
    LevelObject *aiVehicle;
    unsigned char unknown_840[4];
    Vehicle *taggedVehicle;
    AIController *aiController;
    const Behavior *defaultBehavior;
    LevelObject *followTarget;
    b2Filter collisionFilter;
    unsigned char unknown_85a[2];
    Vector3 driveDestination;
    int destinationRadius;
    unsigned char unknown_86c[20];
    b2Body *body;
    Vehicle *vehicle;
    unsigned char unknown_888[12];
    int maxHealth;
    int unknown_898;
    int health;
    int armor;
    int maxArmor;
    int shield;
    int maxShield;
    unsigned char unknown_8b0[8];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[16];
    int faction;
    unsigned char unknown_8d4[11];
    bool knockedOut;
    unsigned char unknown_8e0[12];
    int nameStringId;
    unsigned char unknown_8f0[16];
    bool unknown_900;
    unsigned char unknown_901[19];
    const Path *path;
    const Path *pausedPath;
    bool loopPath;
    bool unknown_91d;
    bool unknown_91e;
    bool reversePath;
    int unknown_920;
    int waypoint;
    int unknown_928;
    unsigned char unknown_92c[4];
    Transformation *guardZone;
    unsigned char unknown_934[44];
    LevelObject *target;
    LevelObject *unknown_964;
    int spawnType;
    Vector3 turnDirection;
    float turnIntensity;
    bool isTurning;
    unsigned char unknown_97d[1];
    bool isSprinting;
    unsigned char unknown_97f[37];
    Vector3 turnTowardPoint;
    bool hasTurnTowardPoint;
    unsigned char unknown_9b1[2];
    bool unknown_9b3;
    bool unknown_9b4;
    unsigned char unknown_9b5[11];
    unsigned int aimingTimer;
    unsigned int attackTimer;
    unsigned char unknown_9c8[4];
    unsigned int unknown_9cc;
    unsigned char unknown_9d0[4];
    unsigned int reloadingTimer;
    int unknown_9d8;
    int unknown_9dc;
    int unknown_9e0;
    unsigned char unknown_9e4[8];
    unsigned int shoutTimer;
    unsigned int attackedShoutTimer;
    Vector3 unknown_9f4;
    unsigned char unknown_a00[7];
    bool unknown_a07;
    unsigned char unknown_a08[4];
    int lastUsedWeapon;
    int minBurstLength;
    int maxBurstLength;
    int minBurstWait;
    int maxBurstWait;
    int burstCount;
    unsigned char unknown_a24[24];
    float minSweetSpot;
    float maxSweetSpot;
    unsigned char unknown_a44[32];
    bool isOnFire;
    unsigned char unknown_a65[7];
    unsigned int fireStartTime;
    unsigned char unknown_a70[48];
    int randomAnimation;
    unsigned char unknown_aa4[8];
    bool isAttackHeld;
    bool isGrenadeHeld;
    bool areControlsUnlocked;
    unsigned char unknown_aaf[5];
    CharacterTab *debugTab;
    bool readyToShoot;
    unsigned char unknown_ab9[3];
    Character *combatToken;
    unsigned int combatTokenId;
    std::vector<Character *, GameAllocator<Character *> > tokenHolders;
    Character *combatTokenOwner;
    std::vector<int, GameAllocator<int> > playerAnimations;
    unsigned char unknown_ae0[16];
    bool busted;
    unsigned char unknown_af1[3];
    bool destinationSet;
    bool unknown_af5;
    unsigned char unknown_af6[6];
    Vector3 destination;
    unsigned char unknown_b08[4];
};

struct ConsumableType {
    enum Enum {
        FIRST = 0,
        LAST = 3
    };
};

class ConsumableItem {
public:
    virtual ~ConsumableItem();
    virtual void use();

    bool isEmpty();
    void setAmount(int amount);
};

class GameObject;
class SpawnPoint;
class Shop;
class Item;
class Script;

struct Interaction {
    LevelObject *object;
    int script;
    int icon; // name inferred
};

struct PlayerCustoms;

class Skills {
public:
    Skills();
    ~Skills();
    void LevelUp();

private:
    int unknown_00[11];
};

class PlayerCustoms {
public:
    PlayerCustoms(Player *player);
    ~PlayerCustoms();

    void SetPlayer(Player *player);

private:
    int unknown_00[14];
};

namespace Structs {
class Player;
}

class Player : public Character {
public:
    enum eContext {
        CONTEXT_NONE = -1,
        CONTEXT_DEFAULT = 0
    };

    Player(bool unknown);
    // Stand-in: "used" makes GCC keep this copy in every file that includes the header. Retail has one copy of it.
    __attribute__((used)) virtual const Rtti *GetRtti() const { return &sRtti; }
    virtual void enable();
    virtual void disable();
    virtual ~Player();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual void SetPosition(const Vector3 &position);
    virtual void moveTo(LevelObject *target);
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual void updateState();
    virtual void setVehicle(Vehicle *vehicle);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void leaveCombat();
    virtual void debug();
    virtual int damageArmor(int damage);
    virtual int damageAbsorbtion(int damage);
    virtual void addHealth(int amount, bool unknown);
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float x, float y);
    // Stand-in: "used" makes GCC keep this copy in every file that includes the header. Retail has one copy of it.
    __attribute__((used)) virtual bool isTargetable() { return true; }
    virtual bool canDetect(LevelObject *object);
    virtual float getThreatFactor(LevelObject *object);
    virtual void startEnterVehicle(Vehicle *vehicle, int door);
    virtual void endEnterVehicle(Vehicle *vehicle, int door);
    virtual void startExitVehicle(Vehicle *vehicle);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle *vehicle);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle *vehicle);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void endThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle *vehicle, bool driving);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool unknown1, Vehicle *vehicle, bool unknown2);
    virtual void triggerExitVehicle(bool unknown1, bool unknown2);
    virtual void initializeEnterVehicle(bool unknown);
    virtual void finalizeEnterVehicle(bool unknown);
    virtual void initializeExitVehicle(bool unknown);
    virtual void finalizeExitVehicle(bool unknown);
    virtual void restoreWeapon();
    virtual void removeWeapon();
    virtual void setBusted(bool value);
    virtual void Load(const Structs::Player &data, glitch::collada::CColladaFactory *factory);
    virtual void toggleInCover();
    virtual bool inCoverRange() const;

    static Player *New(bool unknown);
    static Player *NewAndLoad(const Structs::Player &data, bool unknown);
    static Player *NewAndLoad(DataStream &stream, bool unknown);
    static void DeletePlayer();

    void delockTarget();
    void updateLockTarget();
    void lockTarget(LevelObject *object, bool notify);
    Character *getTargetInSniperScope();
    void setLastUsedVehicle(Vehicle *vehicle);
    void justStoleCar(Vehicle *vehicle);
    LevelObject *parkRentedVehicle(SpawnPoint *place, int metatype, const GameString &name);
    void resetLastRentMetatype();
    SpawnPoint *initClosestRentCarSpawnPoint();
    SpawnPoint *initClosestRentBoatSpawnPoint();
    SpawnPoint *initClosestRentAirSpawnPoint();
    int getNextWeaponType(int from);
    int getPrevWeaponType(int from);
    void setNextWeapon(int from);
    void addWeapon(int type, bool equip);
    void removeWeapon(int type);
    void switchToBestSafeWeapon();
    void equipBestWeapon();
    void equipBestMeleeWeapon();
    void setGrenade();
    void setClosestShop(Shop *shop);
    void setClosestGameObject(GameObject *object);
    void richAsCroesus(bool enabled);
    void addCash(int amount, int unknown);
    void setCash(int amount);
    int getCash();
    int getReputation();
    void encode();
    void decode();
    int getNitros() // name inferred
    {
        decode();
        return nitros;
    }
    void setAbsorbtion(int amount);
    void setArmor(int amount);
    void addPhotoTarget(LevelObject *object);
    void clearPhotoTargets();
    void lockSwitchWeapon();
    void unlockSwitchWeapon();
    void onTargetDie();
    void clearGoto();
    void clearGotoVehicle();
    void clearGotoCover();
    void clearDestination();
    bool showConsumableSelector();
    void storePosition();
    const PlayerCustoms *getCustoms() const;
    void triggerLvlupAnimations();
    bool hasNewLvlupAnimation() const;
    void nextLvlupAnimation();
    void showLevelUpAnim() const;
    void showUnlockedItemAnim() const;
    void showCurrentLvlupAnimation();
    void setLevel(int level, bool save);
    void LoadReputation(int amount);
    int getNewLevelProgress();
    void setNewLevelProgress(int progress);
    void setOldLevelProgress(int progress);
    int getOldLevelProgress() const;
    void updateSafehouseVehicles();
    void updateHUD();
    void Respawn(int metatype, bool resetWeapons);
    static void switchPlayer(Player *player);
    void addFollower(Character *follower);
    void removeFollower(Character *follower);
    void ForceLevelUp(int levels);
    void switchWeapon(int direction, bool playSound);
    void switchContext(eContext context, bool unknown);
    Skills &skills() { return playerSkills; }
    bool hasRoomForFollower(int type) const;
    void attackHeld();
    void attackReleased();
    void grenadeHeld();
    void grenadeReleased();
    void grenadeAbort();
    bool isInInputs() const;
    void isInInputs(bool value);
    void meleeZoom();
    void resetMeleeZoom();
    void resetConsumables();
    void useNitros();
    void triggerInteraction();
    void updateControlsLock();
    void onObjectAttacked(LevelObject *object);
    void onObjectAimed(LevelObject *object);
    void onVehicleImpact(LevelObject *object);
    void onObjectKilled(LevelObject *object, int reward);
    void onHijacking(Character *driver);
    void subCash(int amount);
    void addDistanceTravelled(float distance, int type);
    void addCurrentDriftDistance(float distance);
    void driftFinished();
    void addCurrentJumpDistance(float distance);
    void jumpFinished();
    bool showWeaponSelector();
    void toggleFollowersVisibility(bool visible);
    void updateFollowers();
    void notifyFollowersToAttack(LevelObject *object);
    void printFollowers();
    void resetRentedVehicle();
    void miniReset();
    void resetBloodlustTimer();
    void updateBloodlust(int elapsed);
    void setReputation(int amount);
    void MoveTo(int metatype);
    void restorePosition();
    void attackPressed();
    void grenadePressed();
    bool isFacingTarget();
    void useCurrentConsumable();
    int getNextConsumableType(int type);
    int getPrevConsumableType(int type);
    void setConsumable(ConsumableType::Enum type);
    void switchConsumable(int direction, bool unknown);
    void setLastKillTime();
    int getTotalTimedKillStreak(bool keep);
    void resetTimedKillStreak();

    static const Rtti sRtti;
    static Player *s_player;
    static Player *s_defaultPlayer;
    static bool s_coverTutoPopped;
    static bool s_followerTutorial;

    // Bits of vehicleFlags that the player uses for its automatic destinations.
    static const int GOTO_VEHICLE = 2;
    static const int GOTO_COVER = 32;


    // Members that Character.h still keeps inside unknown ranges.
    bool &targetReleased() { return reinterpret_cast<bool &>(unknown_9b1[1]); }
    bool &weaponAimed() { return reinterpret_cast<bool &>(unknown_6dd[13]); }
    int &unknown638() { return reinterpret_cast<int &>(unknown_638[0]); }
    int &previousLevel() { return reinterpret_cast<int &>(unknown_680[0]); }
    int &lastDelockTime() { return reinterpret_cast<int &>(unknown_9e4[0]); }
    Vehicle *getLastUsedVehicle() const { return lastUsedVehicle; }
    LevelObject *getRentedVehicle() const { return rentedVehicle; }
    float &grenadeRange() { return reinterpret_cast<float &>(unknown_8e0[8]); }
    b2Fixture *coverFixture() const { return reinterpret_cast<b2Fixture *const &>(unknown_580[0x2c]); }

    bool &inInputs() { return areInputsInside; }
    bool &meleeZoomed() { return isMeleeZoomed; }

    bool areInputsInside;                     // 0xb0c
    bool unknown_b0d;
    bool isMeleeZoomed;                       // 0xb0e
    Skills playerSkills;                      // 0xb10
    int nitros;                               // 0xb3c
    int bloodlustTimer;                       // 0xb40
    bool bloodlustEnding;                     // 0xb44
    unsigned char unknown_b45[3];
    unsigned int lastKillTime;                // 0xb48
    unsigned int killStreakDelay;             // 0xb4c
    int killStreak;                           // 0xb50
    ConsumableItem *consumables[4];           // 0xb54
    int currentConsumable;                    // 0xb64
    bool unknown_b68[6];
    bool unknown_b6e;
    bool unknown_b6f;
    bool wantsLockToggle;                     // 0xb70, name inferred
    unsigned char unknown_b71[3];
    int codeKey;                              // 0xb74
    int encodedCash;                          // 0xb78
    int encodedReputation;                    // 0xb7c
    int encodedNitros;                        // 0xb80
    int unknown_b84;
    float unknown_b88;
    Vehicle *lastUsedVehicle;                 // 0xb8c
    Shop *closestShop;                        // 0xb90
    Item *swappableWeapon;                    // 0xb94, name inferred
    GameObject *closestGameObject;            // 0xb98
    bool unknown_b9c;
    bool unknown_b9d;
    float destinationMoveX;                   // 0xba0, name inferred
    bool unknown_ba4;
    unsigned int destinationCancelTime;       // 0xba8, name inferred
    int savedWeapon;                          // 0xbac
    bool unknown_bb0;
    PlayerCustoms customs;                    // 0xbb4
    int unknown_bec;
    unsigned int createTime;                  // 0xbf0
    unsigned char unknown_bf4[0xc08 - 0xbf4];
    float unknown_c08;
    bool isRichAsCroesus;                     // 0xc0c
    bool unknown_c0d;
    unsigned char unknown_c0e[2];
    int cash;                                 // 0xc10
    eContext currentContext;                  // 0xc14
    int reputation;                           // 0xc18
    boost::intrusive_ptr<glitch::scene::ISceneNode> contextNodes[1];    // 0xc1c
    CharacterAnimator::AnimationInfo contextAnimations[1];              // 0xc20
    int unknown_c48;
    int distanceOnFoot;                       // 0xc4c
    int distanceByCar;                        // 0xc50
    int distanceByChopper;                    // 0xc54
    int distanceByBoat;                       // 0xc58
    int driftDistance;                        // 0xc5c
    int jumpDistance;                         // 0xc60
    int timeInCover;                          // 0xc64
    int sprintTime;                           // 0xc68
    Vector3 previousPosition;                 // 0xc6c
    bool hasStoredPosition;                   // 0xc78
    unsigned char unknown_c79[3];
    Vector3 storedPosition;                   // 0xc7c
    int storedTriangle;                       // 0xc88
    std::vector<LevelObject *, GameAllocator<LevelObject *> > photoTargets; // 0xc8c
    std::vector<Character *, GameAllocator<Character *> > followers[3];     // 0xc98
    int maxFollowers[3];                      // 0xcbc
    int maxTotalFollowers;                    // 0xcc8
    int followerCount;                        // 0xccc
    Interaction *interaction;                 // 0xcd0
    int lvlupAnimation;                       // 0xcd4
    bool switchWeaponLocked;                  // 0xcd8
    int unknown_cdc;
    int lastRentMetatype;                     // 0xce0
    int unknown_ce4;
    int unknown_ce8;
    SpawnPoint *safehouseCarPlace;            // 0xcec
    SpawnPoint *safehouseBoatPlace;           // 0xcf0
    SpawnPoint *safehouseAirPlace;            // 0xcf4
    LevelObject *rentedVehicle;               // 0xcf8
    LevelObject *rentedCar;                   // 0xcfc
    LevelObject *rentedBoat;                  // 0xd00
    LevelObject *rentedAircraft;              // 0xd04
    int oldLevelProgress;                     // 0xd08
    int newLevelProgress;                     // 0xd0c
    static GameObjectType::Enum sType;
};

#endif
