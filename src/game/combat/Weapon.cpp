// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=13
// The inlining limits are fitted, a stand-in for the size of the original file: without the first Weapon::reload has 316 bytes
// in place of 244.
// Adapted from gangstar-mv-decomp src/game/combat/Weapon.cpp (the class outline, the accessors and
// the shape of most functions). Rio keeps one projectile pointer, names its sounds by text and
// has more flags. Members named unknown have no known meaning. The names of the members without
// an accessor are inferred from their use.
// The scene node interface follows CustomBillboardSceneNode.cpp of this project.

#include "../world/GameObjectType.h"

extern "C" long lrand48();
extern "C" float sqrtf(float value);
extern "C" int memcmp(const void* left, const void* right, unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int pool);
void CustomFree(void* memory, int pool);
void operator delete(void* memory);
extern "C" void __assert2(const char* file, int line, const char* function, const char* condition);

inline void* operator new(unsigned int size, const char* file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

// Unnamed in the retail symbol table: adds to a counter and returns the old value.
int exchangeAndAdd(volatile int* value, int amount);
namespace __gnu_cxx {
int __exchange_and_add(volatile int* value, int amount);
}

template<class T> class GameAllocator {
};

namespace glf {
class Rtti;
}
struct b2Vec2 {
    float x;
    float y;
};

// Rio adds the vertical extent to the bounds of Box2D.
struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float bottom;
    float top;
};

class b2QueryCallback;

class b2World {
public:
    void QueryAABB(b2QueryCallback* callback, const b2AABB& bounds) const;
};

class LevelObject;

class b2Body {
public:
    LevelObject** getUserData() const { return userData; }

private:
    unsigned char unknown0[164];
    LevelObject** userData;  // +164
};

class b2Fixture {
public:
    b2Body* GetBody() const { return body; }

private:
    unsigned char unknown0[32];
    b2Body* body;  // +32
};
class DataStream;

namespace std {
template<class C> struct char_traits;

// The subset of the libstdc++ copy-on-write string that is used here.
template<class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : data(_Rep::empty().characters()) {}
    basic_string(const C* text, const Allocator& allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string& operator=(const basic_string& other)
    {
        if (rep() != other.rep()) {
            C* const copy = other.rep()->grab();
            rep()->release();
            data = copy;
        }
        return *this;
    }
    const C* c_str() const { return data; }
    bool empty() const { return rep()->length == 0; }
    unsigned int size() const { return rep()->length; }
    int compare(const basic_string& other) const
    {
        const unsigned int length = size();
        const unsigned int otherLength = other.size();
        const int result = memcmp(data, other.data, otherLength < length ? otherLength : length);
        return result ? result : static_cast<int>(length - otherLength);
    }

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep& empty() { return *reinterpret_cast<_Rep*>(&_S_empty_rep_storage); }
        C* characters() { return reinterpret_cast<C*>(this + 1); }
        C* _M_clone(const Allocator& allocator, unsigned int extra = 0);
        C* grab()
        {
            if (references < 0)
                return _M_clone(Allocator());
            if (__builtin_expect(this != &empty(), false))
                exchangeAndAdd(&references, 1);
            return characters();
        }
        void _M_dispose(const Allocator& allocator);
        void release()
        {
            if (__builtin_expect(&empty() != this, false) && __gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                CustomFree(this, 0);
        }
    };

    _Rep* rep() const { return &reinterpret_cast<_Rep*>(data)[-1]; }

    C* data;
};

template<class T, class Allocator>
class list {
    struct Node {
        Node* next;
        Node* previous;
        T value;
    };

public:
    class iterator {
    public:
        explicit iterator(Node* node) : node(node) {}
        T& operator*() const { return node->value; }
        bool operator==(const iterator& other) const { return node == other.node; }

    private:
        Node* node;
    };

    iterator begin() const { return iterator(head.next); }
    iterator end() const { return iterator(const_cast<Node*>(reinterpret_cast<const Node*>(&head))); }
    bool empty() const { return head.next == reinterpret_cast<const Node*>(&head); }

private:
    struct {
        Node* next;
        Node* previous;
    } head;
};
} // namespace std

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* get() const { return px; }
    T& operator*() const { return *px; }
    T* operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                            "px != 0");
        return px;
    }
    typedef T* intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T* px;
};
} // namespace boost

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template<class T, memory::E_MEMORY_HINT Hint> class SAllocator;
template<class T> class aabbox3d;
class quaternion;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;

template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d& normalize()
    {
        const T length = X * X + Y * Y + Z * Z;
        if (length != T(0)) {
            const T scale = T(1) / sqrtf(length);
            X *= scale;
            Y *= scale;
            Z *= scale;
        }
        return *this;
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }

    T X, Y, Z;
};

template<class T> class CMatrix4 {
public:
    const T& operator[](unsigned int index) const { return elements[index]; }

private:
    T elements[16];
    bool definitelyIdentityMatrix;
};
typedef vector3d<float> SceneVector;
} // namespace core

namespace video {
class IVideoDriver;
class SColor {
public:
    SColor(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
        : r(red), g(green), b(blue), a(alpha) {}

    unsigned char r, g, b, a;
} __attribute__((aligned(4)));
}

// The counter is a base class: retail adds its offset to the virtual base offset.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

private:
    mutable int referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter* object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted* object);

struct SEvent;

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out, SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(IAttributes* in, SAttributeReadWriteOptions* options);
    virtual ~IAttributeExchangingObject();
};

}

namespace scene {
class ICullingDataConsumer;
class ITriangleSelector;
class CSceneManager;
class SRenderTree;
class ISceneNode;
enum E_CULLING_TYPE { EAC_OFF = 0 };

class ITimelineController {
public:
    typedef void (*Callback)(ITimelineController* controller, void* data);

    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void setTime(int time);
    virtual void slot5();
    virtual void setClip(const char* name);
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void setLoop(bool loop);
    virtual void slot18();
    virtual void setSpeed(float speed);

    int getStart() const { return start; }
    int getEnd() const { return end; }
    void setCallback(Callback newCallback, void* data)
    {
        callbackData = data;
        callback = newCallback;
    }

private:
    int unknown4;
    Callback callback;   // +8
    void* callbackData;  // +12
    int start;           // +16
    int end;             // +20
};

class ISceneNodeAnimator {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual const boost::intrusive_ptr<ITimelineController>& getTimelineCtrl() const;
};

typedef std::list<boost::intrusive_ptr<ISceneNodeAnimator>,
                  core::SAllocator<boost::intrusive_ptr<ISceneNodeAnimator>, memory::EMH_DEFAULT> > AnimatorList;

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void* data);
    virtual void onRegisterSceneNodeCompile(const void* data);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void* data) = 0;
    virtual void renderCompile(void* data);
    virtual void getRenderTree(SRenderTree* tree);
    virtual unsigned int getRenderVertexCount(void* data) const;
    virtual const char* getName() const;
    virtual void setName(const char* name);
    virtual void setName(const core::SceneName& name);
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void* data, core::aabbox3d<float>& box) const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void* data) const;
    virtual void getCullingData(ICullingDataConsumer& consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimators();
    virtual void* getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::SceneVector& getScale() const;
    virtual void setScale(const core::SceneVector& scale);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion& rotation);
    virtual const core::SceneVector& getPosition() const;
    virtual void setPosition(const core::SceneVector& position);
    virtual void setAutomaticCulling(const void* data, E_CULLING_TYPE type);
    virtual E_CULLING_TYPE getAutomaticCulling(const void* data) const;
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector>& selector);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual ISceneNode* clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void resetTransform(bool recursive);
    virtual void setAsShadowCaster(bool caster);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager* manager);
    virtual void onVisibilityChange(bool visible);
    virtual void onChangedSceneManager();

    core::SceneVector getAbsolutePosition() const;

    const AnimatorList& getAnimators() const;
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromName(const char* name);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char* uid);
};

} // namespace scene
} // namespace glitch

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::scene::ISceneNode ISceneNode;
typedef boost::intrusive_ptr<ISceneNode> SceneNodePointer;
using glitch::scene::ITimelineController;

void dropAllInOne(const SceneNodePointer& node);
void WeaponAnimCallback(ITimelineController* controller, void* data);

namespace vox {
class EmitterHandle {
public:
    EmitterHandle() : id(-1), unknown16(0), unknown20(0), unknown24(0), unknown28(0), unknown32(0) {}
    EmitterHandle& operator=(const EmitterHandle& other);
    virtual ~EmitterHandle();

private:
    long long id;
    int unknown16;
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
};

class VoxEngine {
public:
    static VoxEngine& GetVoxEngine();
};

enum EmitterExternState {};
} // namespace vox

class SoundManager {
public:
    explicit SoundManager(vox::VoxEngine& engine);
    static SoundManager* getInstance();
    // Body of getInstance, which the retail build expanded only at the first call of a function.
    static SoundManager* expandedInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    static bool isSuspended();
    void stop(vox::EmitterHandle& emitter, float fadeTime);
    bool isSoundPlaying(vox::EmitterHandle& emitter);
    void setSourcePos(vox::EmitterHandle& emitter, const Vector3& position);
    void setInteractiveMusicState(vox::EmitterHandle& emitter, const char* state);

    static SoundManager* s_soundManager;

    vox::EmitterHandle playEx(const char* name, const Vector3* position, bool unknown1, float unknown2, float unknown3,
                              bool unknown4, float unknown5,
                              void (*callback)(vox::EmitterHandle&, void*, vox::EmitterExternState));
    vox::EmitterHandle play(const char* name, const Vector3& position)
    {
        if (isSuspended())
            return vox::EmitterHandle();
        StartingSound starting(this);
        return playEx(name, &position, false, 1.0f, 0.0f, true, 1.0f, 0);
    }

private:
    // Sets a flag of the manager while a sound starts.
    class StartingSound {
    public:
        explicit StartingSound(SoundManager* manager) : manager(manager) { manager->unknown316 = true; }
        ~StartingSound() { manager->unknown316 = false; }

    private:
        SoundManager* manager;
    };

    unsigned char unknown0[316];
    bool unknown316;
    unsigned char unknown317[27];
};

// This function has no name in the retail symbol table.
vox::EmitterHandle playSoundAt(SoundManager* manager, const char* name, const Vector3& position, int unknown);

class Character;
class LevelObject;
class WeaponInfos;

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager* getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }
    bool areAmmoUnlimited(WeaponInfos& infos) const;
    int getAmmo(int ammoType, WeaponInfos& infos);
};

class AchievementManager {
public:
    static AchievementManager* getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordWeapon(int type, bool locked);
};

class ITimer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual unsigned int getTime() const;
};

struct Device {
    unsigned char unknown0[28];
    ITimer* timer;  // +28
};

class Application {
public:
    Device* getDevice() const { return device; }
    static Application* s_application;

private:
    unsigned char unknown0[96956];
    Device* device;
};

class GS3DStuff {
public:
    static void draw3DLineBuffered(const Vector3& start, const Vector3& end, glitch::video::SColor color);
};

namespace Structs {
class Weapon;
}

class ILevelObject {
public:
    virtual const glf::Rtti* GetRtti() const;
};

class IEventTarget {
public:
    virtual void notify(int event, LevelObject* source) = 0;
};

class LevelObject : public ILevelObject, public IEventTarget {
public:
    LevelObject(bool unknown);
    virtual const glf::Rtti* GetRtti() const;
    virtual ISceneNode* grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual void* setupSceneNode(int, ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject* source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual float getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(Vector3 const&);
    virtual void SetRotation(Vector3 const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual ISceneNode* getSkinMesh();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void* getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    void TestRay(const Vector3& start, Vector3 end, bool unknown1, bool unknown2, bool unknown3, bool unknown4,
                 Vector3* hitPoint, Vector3* hitNormal, b2Fixture** hitFixture, int* unknown5);
    ISceneNode* getSceneNode() const { return sceneNode.get(); }

protected:
    enum { FLAG_VISIBLE = 2 };

    unsigned int objectFlags;    // +8
    unsigned char unknown12[24];
    SceneNodePointer sceneNode;  // +36
    unsigned char unknown40[40];
    int metatype;                // +80
    unsigned char unknown84[44];
};

class Vehicle : public LevelObject {
};

class Character : public LevelObject {
public:
    virtual void slot65(); virtual void slot66(); virtual void slot67(); virtual void slot68(); virtual void slot69();
    virtual void slot70(); virtual void slot71(); virtual void slot72(); virtual void slot73(); virtual void slot74();
    virtual void slot75(); virtual void slot76(); virtual void slot77(); virtual void slot78(); virtual void slot79();
    virtual Vehicle* getVehicle() const;

    virtual void slot81(); virtual void slot82(); virtual void slot83(); virtual void slot84(); virtual void slot85();
    virtual void slot86(); virtual void slot87(); virtual void slot88();
    virtual bool slot89();

    bool isCurrentPlayer() const;
    bool isInAVehicle() const { return unknown2180 && hasState(STATE_IN_VEHICLE); }
    WeaponInfos* getWeaponInfos() const { return weaponInfos; }
    vox::EmitterHandle& getShootEmitter() { return shootEmitter; }

private:
    enum { STATE_IN_VEHICLE = 256 };
    bool hasState(unsigned long long mask) const { return (states & mask) == mask; }

    unsigned char unknown128[1664];
    WeaponInfos* weaponInfos;     // +1792
    unsigned char unknown1796[384];
    void* unknown2180;
    unsigned char unknown2184[48];
    unsigned long long states;    // +2232
    unsigned char unknown2240[440];
    vox::EmitterHandle shootEmitter;  // +2680
};

class Player : public Character {
public:
    static Player* s_player;
};

class Projectile : public LevelObject {
public:
    void startFuseTimer();
    unsigned int getFuseTime() const { return fuseTime; }

private:
    unsigned char unknown128[20];
    unsigned int fuseTime;  // +148
};

enum EAABBQueryType {
    QUERY_AREA_DAMAGE = 2
};

class AABBQueryCallback {
public:
    AABBQueryCallback(EAABBQueryType type);

    unsigned char unknown0[8];
    LevelObject* source;  // +8
    int unknown12;
    float radius;         // +16
    int damage;           // +20
    unsigned char unknown24[8];
    float angle;          // +32
    Vector3 direction;    // +36
    unsigned char unknown48[104];
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

class CameraManager {
public:
    static CameraManager* getInstance();
    const Vector3& getPosition() const;
    Vector3 getLookAt() const;
};

class GameObjectManager {
public:
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    static GameObjectManager sGom;
};

extern int g_minCone;
extern int g_maxCone;

class Weapon : public LevelObject {
public:
    Weapon(bool unknown);
    static Weapon* New(bool unknown);
    static Weapon* NewAndLoad(const Structs::Weapon& data, bool unknown);
    void Load(const Structs::Weapon& data);
    virtual const glf::Rtti* GetRtti() const;
    virtual ~Weapon();
    virtual void Release();
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual void AOEDamage(LevelObject* source, Vector3 position, Vector3 direction, float radius, float angle, int damage);

    void update(int elapsed);
    void registerShot();
    void playVxnSound();
    bool isVxnPlaying();
    void stopVxnSound();
    void changeVxnState(const GameString& state);
    Vector3 getSecondWeaponPosition() const;
    Vector3 getSecondWeaponFront() const;
    Vector3 getWeaponShootStart() const;
    Vector3 getSecondWeaponShootStart() const;
    Vector3 getWeaponShootDirection() const;
    Vector3 getSecondWeaponShootDirection() const;
    void loadWeaponFlash(ISceneNode* parent, ITimelineController*& controller, SceneNodePointer flash);
    void drawMuzzleFlash(ITimelineController* controller, SceneNodePointer flash);
    void playStartShootSound(Vector3 position, Character* owner);
    void stopShootSound(Vector3 position, Character* owner);
    void playShootSound(Character* owner);
    void playReloadSound(Character* owner);
    void playDrySound(Character* owner);
    void startGrenadeTimer();
    unsigned int getProjectileFuseTime() const;
    void cleanShootSound();
    void shootFromCar(bool unknown, const Vector3& start, const Vector3& direction, Vector3& result);
    bool hasAmmo(WeaponInfos* infos) const;
    bool hasFullAmmo(WeaponInfos* infos) const;
    bool isClipFull(WeaponInfos* infos) const;
    void reload(WeaponInfos* infos);
    bool reloadProjectile(WeaponInfos* infos);
    Character* getTargetPointedByWeapon(Character* owner);
    static int getProjectileMetatypeFromAmmoType(int type);
    int getWeaponType() const;
    int getWeaponClass() const;
    int getAmmoType() const;
    int getClipSize() const;
    int getMaxAmmo() const;
    int getAngle() const;
    int getRange() const;
    float getCone() const;
    float getConeZoomRate() const;
    void initializeGlobalConeVars();
    int getDamage() const;
    int getShootfrequency() const;
    int getDryShootfrequency() const;
    bool isLocked() const;
    void setClipSize(int value);
    void setMaxAmmo(int value);
    bool isDouble() const;
    bool alternatesShots() const;
    bool isTwoHanded() const;
    bool isDoubleBase() const;
    int getDouble() const;
    bool isGun() const;
    static bool isGun(int type);
    bool isAutomatic() const;
    bool isProjectile() const;
    bool isMelee() const;
    int getMeleeSnapDistance() const;
    bool hasMeleeAOE() const;
    bool isGrenade() const;
    bool isVehicleMounted() const;
    bool isUseableInVehicle() const;
    bool isUseableInTurret() const;
    bool isUseableInMelee() const;
    bool isNotUseableByPlayer() const;
    bool isSafe() const;
    bool hasSpecialHUD() const;
    void lock();
    void unlock();
    void show();
    void hide();
    bool isReady(float multiplier);
    static const char* getTypeName(int type);
    const char* getTypeName() const;
    static const char* getClassName(int weaponClass);
    const char* getClassName() const;
    void checkSound(Character* owner);
    int getWeaponDeathAnimation(bool unknown) const;
    void startChainsawBloodParticles();
    void stopChainsawBloodParticles();
    void startChainsawSmokeParticles();
    void stopChainsawSmokeParticles();
    void cleanupWeapon();

private:
    enum {
        METATYPE_CHAINSAW = 80
    };

    enum {
        FLAG_LOCKED = 0x1,
        FLAG_AUTOMATIC = 0x2,
        FLAG_VEHICLE_MOUNTED = 0x4,
        FLAG_MELEE = 0x8,
        FLAG_TWO_HANDED = 0x10,
        FLAG_DOUBLE = 0x20,
        FLAG_USEABLE_IN_VEHICLE = 0x40,
        FLAG_USEABLE_IN_TURRET = 0x80,
        FLAG_USEABLE_IN_MELEE = 0x100,
        FLAG_ALTERNATES_SHOTS = 0x200,
        FLAG_NOT_USEABLE_BY_PLAYER = 0x800,
        FLAG_SAFE = 0x1000
    };

    static const glf::Rtti sRtti;

    static Vector3 getFrontOf(const ISceneNode* node)
    {
        const glitch::core::CMatrix4<float>& matrix = node->getAbsoluteTransformation();
        return -Vector3(matrix[4], matrix[5], matrix[6]);
    }

    int weaponType;                // +128
    int weaponClass;               // +132
    int clipSize;                  // +136
    int maxAmmo;                   // +140
    int bonusMaxAmmo;              // +144
    int unknown148;
    int angle;                     // +152
    int clip;                      // +156
    int range;                     // +160
    float cone;                    // +164
    float coneFactor;              // +168, from 0 to 1
    float minCone;                 // +172
    float maxCone;                 // +176
    float coneGrowth;              // +180
    float coneZoomRate;            // +184
    bool shotRegistered;           // +188
    int unknown192;
    int damage;                    // +196
    int shootFrequency;            // +200
    int dryShootFrequency;         // +204
    int ammoType;                  // +208
    unsigned int weaponFlags;      // +212
    int unknown216;
    int bonusDamage;               // +220
    int unknown224[2];
    int unknown232;
    int unknown236;
    int meleeSnapDistance;         // +240
    unsigned int lastShotTime;     // +244
    int unknown248;
    int unknown252;
    Projectile* projectile;        // +256
    int unknown260;
    GameString shootSound;         // +264
    GameString stopSound;          // +268
    GameString reloadSound;        // +272
    GameString npcReloadSound;     // +276
    GameString npcShootSound;      // +280
    GameString npcStopSound;       // +284
    vox::EmitterHandle vxnEmitter; // +288
    GameString vxnState;           // +328
    unsigned char loopsSound;      // +332
    unsigned char unknown333[11];
    bool shootSoundStopped;        // +344
    bool vxnPlaying;               // +345
    int unknown348;
    SceneNodePointer secondNode;        // +352
    int unknown356;
    SceneNodePointer flashNode;         // +360
    SceneNodePointer secondFlashNode;   // +364
    SceneNodePointer unknown368;
    SceneNodePointer shootStartNode;    // +372
    SceneNodePointer bloodNode;         // +376
    SceneNodePointer smokeNode;         // +380
    SceneNodePointer unknown384;
    SceneNodePointer unknown388;
    bool soundChecked;                  // +392
    int unknown396[5];
    static GameObjectType::Enum sType;
};

Weapon::Weapon(bool unknown)
    : LevelObject(unknown), bonusMaxAmmo(0), coneFactor(0.0f), shotRegistered(false), bonusDamage(0),
      unknown232(0), meleeSnapDistance(-1), lastShotTime(0), unknown248(0), unknown252(0), projectile(0),
      shootSoundStopped(true), vxnPlaying(false), soundChecked(false)
{
}

Weapon* Weapon::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Weapon(unknown);
}

Weapon* Weapon::NewAndLoad(const Structs::Weapon& data, bool unknown)
{
    Weapon* weapon = New(unknown);
    weapon->Load(data);
    weapon->WarmUp();
    return weapon;
}

void Weapon::Release()
{
    if (secondNode) {
        secondNode->remove();
        dropAllInOne(secondNode);
    }
    if (projectile) {
        projectile->Release();
        projectile = 0;
    }
    LevelObject::Release();
}

void Weapon::update(int elapsed)
{
    LevelObject::Update(elapsed);
    if (shotRegistered) {
        coneFactor += coneGrowth;
        if (coneFactor >= 1.0f)
            coneFactor = 1.0f;
    } else {
        coneFactor -= elapsed * coneZoomRate;
        if (coneFactor < 0.0f)
            coneFactor = 0.0f;
    }
    shotRegistered = false;
    if (sceneNode)
        SoundManager::expandedInstance()->setSourcePos(vxnEmitter, LevelObject::GetPosition());
    if (metatype == METATYPE_CHAINSAW && !isVxnPlaying())
        playVxnSound();
}

void Weapon::registerShot() { shotRegistered = true; }

void Weapon::playVxnSound()
{
    SoundManager* sounds = SoundManager::expandedInstance();
    if (metatype == METATYPE_CHAINSAW)
        vxnEmitter = playSoundAt(sounds, "sfx_chainsaw", GetPosition(), 1);
    vxnPlaying = true;
}

bool Weapon::isVxnPlaying() { return vxnPlaying; }

void Weapon::stopVxnSound()
{
    SoundManager::expandedInstance()->stop(vxnEmitter, 0.0f);
    vxnPlaying = false;
}

const glf::Rtti* Weapon::GetRtti() const { return &sRtti; }

Vector3 Weapon::getSecondWeaponPosition() const { return secondNode->getAbsolutePosition(); }

Vector3 Weapon::getSecondWeaponFront() const { return getFrontOf(secondNode.operator->()); }

Vector3 Weapon::getWeaponShootStart() const
{
    if (shootStartNode)
        return shootStartNode->getAbsolutePosition();
    if (unknown368)
        return unknown368->getAbsolutePosition();
    if (flashNode)
        return flashNode->getAbsolutePosition();
    return GetPosition();
}

Vector3 Weapon::getSecondWeaponShootStart() const
{
    if (secondFlashNode)
        return secondFlashNode->getAbsolutePosition();
    return getSecondWeaponPosition();
}

Vector3 Weapon::getSecondWeaponShootDirection() const
{
    if (secondFlashNode)
        return getFrontOf(secondFlashNode.operator->());
    return getSecondWeaponFront();
}

void Weapon::loadWeaponFlash(ISceneNode*, ITimelineController*& controller, SceneNodePointer flash)
{
    const glitch::scene::AnimatorList& animators = flash->getAnimators();
    if (animators.empty())
        controller = 0;
    else
        controller = (*animators.begin()).get()->getTimelineCtrl().get();
}

void Weapon::drawMuzzleFlash(ITimelineController* controller, SceneNodePointer flash)
{
    if (!controller)
        return;
    if (loopsSound)
        controller->setLoop(true);
    else
        controller->setLoop(false);
    controller->setSpeed(1.0f);
    controller->setClip("shoot");
    controller->setCallback(WeaponAnimCallback, flash.get());
}

void Weapon::playStartShootSound(Vector3 position, Character* owner)
{
    if (!loopsSound)
        return;
    if (!owner || owner->isCurrentPlayer())
        owner->getShootEmitter() = playSoundAt(SoundManager::getInstance(), shootSound.c_str(), position, 1);
    else
        owner->getShootEmitter() = playSoundAt(SoundManager::getInstance(), npcShootSound.c_str(), position, 1);
    shootSoundStopped = false;
}

void Weapon::stopShootSound(Vector3 position, Character* owner)
{
    if (!loopsSound)
        return;
    if (SoundManager::expandedInstance()->isSoundPlaying(owner->getShootEmitter())) {
        if (owner->isCurrentPlayer()) {
            if (metatype == 245) {
                SoundManager::getInstance()->setInteractiveMusicState(owner->getShootEmitter(), "stop");
            } else if (!stopSound.empty()) {
                SoundManager::getInstance()->stop(owner->getShootEmitter(), 0.1f);
                playSoundAt(SoundManager::getInstance(), stopSound.c_str(), position, 0);
            } else {
                SoundManager::getInstance()->stop(owner->getShootEmitter(), 1.0f);
            }
        } else {
            if (metatype == 245) {
                SoundManager::getInstance()->setInteractiveMusicState(owner->getShootEmitter(), "stop");
            } else if (!npcStopSound.empty()) {
                SoundManager::getInstance()->stop(owner->getShootEmitter(), 0.0f);
                playSoundAt(SoundManager::getInstance(), npcStopSound.c_str(), position, 0);
            } else {
                SoundManager::getInstance()->stop(owner->getShootEmitter(), 1.0f);
            }
        }
    }
    shootSoundStopped = true;
}

void Weapon::playShootSound(Character* owner)
{
    Vector3 position(0.0f, 0.0f, 0.0f);
    if (owner && owner->isInAVehicle())
        position = owner->getVehicle()->GetPosition();
    else
        position = owner->GetPosition();
    if (shootSound.empty())
        return;
    if (loopsSound) {
        if (shootSoundStopped)
            playStartShootSound(position, owner);
        else
            SoundManager::getInstance()->setSourcePos(owner->getShootEmitter(), position);
    } else if (owner && owner->isCurrentPlayer()) {
        playSoundAt(SoundManager::getInstance(), shootSound.c_str(), position, 0);
    } else {
        playSoundAt(SoundManager::getInstance(), npcShootSound.c_str(), position, 0);
    }
}

void Weapon::playReloadSound(Character* owner)
{
    Vector3 position(0.0f, 0.0f, 0.0f);
    if (owner && owner->isInAVehicle())
        position = owner->getVehicle()->GetPosition();
    else
        position = GetPosition();
    if (loopsSound)
        stopShootSound(position, owner);
    if (!owner)
        return;
    if (owner->isCurrentPlayer()) {
        if (!reloadSound.empty())
            playSoundAt(SoundManager::getInstance(), reloadSound.c_str(), position, 0);
    } else {
        if (!npcReloadSound.empty())
            playSoundAt(SoundManager::getInstance(), npcReloadSound.c_str(), position, 0);
    }
}

void Weapon::startGrenadeTimer()
{
    if (getWeaponType() == 28 && projectile)
        projectile->startFuseTimer();
}

unsigned int Weapon::getProjectileFuseTime() const
{
    if (isProjectile() && projectile)
        return projectile->getFuseTime();
    return 0;
}

void Weapon::cleanShootSound() { shootSoundStopped = true; }

void Weapon::debug(glitch::video::IVideoDriver*)
{
    if (getWeaponType() == 1)
        return;
    Vector3 start = getWeaponShootStart();
    Vector3 direction = getWeaponShootDirection();
    {
        Vector3 end(start);
        end.X += direction.X * 200.0f;
        end.Y += direction.Y * 200.0f;
        end.Z += direction.Z * 200.0f;
        GS3DStuff::draw3DLineBuffered(start, end, glitch::video::SColor(0, 255, 0, 255));
    }
    if (isDouble()) {
        Vector3 start = getSecondWeaponShootStart();
        Vector3 end;
        Vector3 direction = getSecondWeaponShootDirection();
        end = start;
        end.X += direction.X * 200.0f;
        end.Y += direction.Y * 200.0f;
        end.Z += direction.Z * 200.0f;
        GS3DStuff::draw3DLineBuffered(start, end, glitch::video::SColor(0, 255, 0, 255));
    }
}

// The callback damages every object that the query finds.
void Weapon::AOEDamage(LevelObject* source, Vector3 position, Vector3 direction, float radius, float angle, int damage)
{
    b2AABB bounds;
    bounds.lowerBound.x = (position.X - radius) / 100.0f;
    bounds.lowerBound.y = (position.Y - radius) / 100.0f;
    bounds.bottom = (position.Z - radius) / 100.0f;
    bounds.upperBound.x = (position.X + radius) / 100.0f;
    bounds.upperBound.y = (position.Y + radius) / 100.0f;
    bounds.top = (position.Z + radius) / 100.0f;
    AABBQueryCallback callback(QUERY_AREA_DAMAGE);
    callback.source = source;
    callback.radius = radius;
    callback.damage = damage;
    callback.angle = angle;
    callback.direction = direction;
    PhysicAttributes::s_world->QueryAABB(reinterpret_cast<b2QueryCallback*>(&callback), bounds);
}

void Weapon::shootFromCar(bool, const Vector3&, const Vector3&, Vector3&) {}

bool Weapon::hasAmmo(WeaponInfos* infos) const
{
    if (!infos || WeaponManager::getInstance()->areAmmoUnlimited(*infos))
        return true;
    return WeaponManager::getInstance()->getAmmo(getAmmoType(), *infos) > 0;
}

bool Weapon::hasFullAmmo(WeaponInfos* infos) const
{
    WeaponManager* manager = WeaponManager::getInstance();
    if (!infos || manager->areAmmoUnlimited(*infos))
        return true;
    return manager->getAmmo(ammoType, *infos) >= maxAmmo + bonusMaxAmmo;
}

bool Weapon::isClipFull(WeaponInfos*) const { return clipSize == clip; }

template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }

void Weapon::reload(WeaponInfos* infos)
{
    if (!infos || WeaponManager::getInstance()->areAmmoUnlimited(*infos)) {
        clip = clipSize;
        return;
    }
    const int loaded = clip;
    const int missing = clipSize - loaded;
    const int available = max_(WeaponManager::getInstance()->getAmmo(getAmmoType(), *infos) - loaded, 0);
    clip += min_(available, missing);
}

int Weapon::getProjectileMetatypeFromAmmoType(int type)
{
    switch (type) {
    case 7: return 267;
    case 8: return 325;
    case 11: return 389;
    case 12: return 319;
    case 13: return 37;
    case 14: return 270;
    case 17: return 68;
    case 18: return 67;
    }
    return -1;
}

int Weapon::getWeaponType() const { return weaponType; }
int Weapon::getWeaponClass() const { return weaponClass; }
int Weapon::getAmmoType() const { return ammoType; }
int Weapon::getClipSize() const { return clipSize; }
int Weapon::getMaxAmmo() const { return maxAmmo; }
int Weapon::getAngle() const { return angle; }
int Weapon::getRange() const { return range; }
float Weapon::getCone() const { return cone; }
float Weapon::getConeZoomRate() const { return coneZoomRate; }

void Weapon::initializeGlobalConeVars()
{
    g_maxCone = static_cast<int>(maxCone);
    g_minCone = static_cast<int>(minCone);
}

int Weapon::getDamage() const { return damage + bonusDamage; }
int Weapon::getShootfrequency() const { return shootFrequency; }
int Weapon::getDryShootfrequency() const { return dryShootFrequency; }
bool Weapon::isLocked() const { return (weaponFlags & FLAG_LOCKED) != 0; }
void Weapon::setClipSize(int value) { clipSize = value; }
void Weapon::setMaxAmmo(int value) { maxAmmo = value; }
bool Weapon::isDouble() const { return (weaponFlags & FLAG_DOUBLE) != 0; }
bool Weapon::alternatesShots() const { return (weaponFlags & FLAG_ALTERNATES_SHOTS) != 0; }
bool Weapon::isTwoHanded() const { return (weaponFlags & FLAG_TWO_HANDED) != 0; }

bool Weapon::isDoubleBase() const
{
    switch (weaponType) {
    case 8:
    case 10:
    case 12:
    case 14:
    case 16:
    case 20:
        return true;
    }
    return false;
}

// Returns the type of the weapon that is held twice.
int Weapon::getDouble() const
{
    switch (weaponType) {
    case 8: return 9;
    case 10: return 11;
    case 12: return 13;
    case 14: return 15;
    case 16: return 17;
    case 20: return 21;
    }
    return -1;
}

bool Weapon::isGun() const { return isGun(weaponType); }

bool Weapon::isGun(int type)
{
    switch (type) {
    case 8:
    case 9:
    case 10:
    case 11:
    case 12:
    case 13:
    case 14:
    case 15:
    case 16:
    case 17:
    case 18:
    case 19:
    case 20:
    case 21:
    case 22:
    case 23:
    case 24:
    case 25:
    case 26:
    case 27:
    case 31:
    case 32:
    case 33:
    case 34:
    case 35:
        return true;
    }
    return false;
}

bool Weapon::isAutomatic() const { return (weaponFlags & FLAG_AUTOMATIC) != 0; }

bool Weapon::isProjectile() const
{
    return weaponType == 33 || weaponType == 34 || weaponType == 28 || weaponType == 29 || weaponType == 30
        || weaponType == 40 || weaponType == 41 || weaponType == 42;
}

bool Weapon::isMelee() const { return (weaponFlags & FLAG_MELEE) != 0; }

int Weapon::getMeleeSnapDistance() const { return meleeSnapDistance != -1 ? meleeSnapDistance : 125; }

bool Weapon::hasMeleeAOE() const { return weaponType == 2 || weaponType == 3 || weaponType == 5; }

bool Weapon::isGrenade() const { return weaponType == 28 || weaponType == 29 || weaponType == 30; }

bool Weapon::isVehicleMounted() const { return (weaponFlags & FLAG_VEHICLE_MOUNTED) != 0; }
bool Weapon::isUseableInVehicle() const { return (weaponFlags & FLAG_USEABLE_IN_VEHICLE) != 0; }
bool Weapon::isUseableInTurret() const { return (weaponFlags & FLAG_USEABLE_IN_TURRET) != 0; }
bool Weapon::isUseableInMelee() const { return (weaponFlags & FLAG_USEABLE_IN_MELEE) != 0; }
bool Weapon::isNotUseableByPlayer() const { return (weaponFlags & FLAG_NOT_USEABLE_BY_PLAYER) != 0; }
bool Weapon::isSafe() const { return (weaponFlags & FLAG_SAFE) != 0; }

bool Weapon::hasSpecialHUD() const
{
    return getWeaponType() == 26 || getWeaponType() == 31 || getWeaponType() == 27;
}

void Weapon::lock()
{
    AchievementManager::getInstance()->recordWeapon(getWeaponType(), true);
    weaponFlags |= FLAG_LOCKED;
}

void Weapon::unlock()
{
    if (isVehicleMounted())
        return;
    AchievementManager::getInstance()->recordWeapon(getWeaponType(), false);
    weaponFlags &= ~FLAG_LOCKED;
}

void Weapon::show()
{
    if (!Player::s_player->slot89() || !(objectFlags & FLAG_VISIBLE) || getWeaponType() == 1)
        return;
    sceneNode->setVisible(true);
    SceneNodePointer position = sceneNode->getSceneNodeFromName("pos").get();
    if (position)
        position->setVisible(false);
    if (isDouble())
        secondNode->setVisible(true);
    if (getWeaponType() == 6)
        changeVxnState("idle");
}

void Weapon::hide()
{
    if (getWeaponType() == 1)
        return;
    sceneNode->setVisible(false);
    if (isDouble())
        secondNode->setVisible(false);
    if (getWeaponType() == 6)
        stopVxnSound();
}

bool Weapon::isReady(float multiplier)
{
    if (multiplier <= 0.0f)
        return false;
    if (isProjectile() && !projectile)
        return false;
    const float frequency = static_cast<float>(getShootfrequency());
    const unsigned int now = Application::s_application->getDevice()->timer->getTime();
    const float delay = 1000.0f / (frequency * multiplier);
    return static_cast<float>(now - lastShotTime) >= delay;
}

const char* Weapon::getTypeName(int type)
{
    switch (type) {
    case 0: return "Unarmed";
    case 1: return "Fists";
    case 2: return "AluBat";
    case 3: return "NailBat";
    case 4: return "Machete";
    case 5: return "PoliceBaton";
    case 6: return "Chainsaw";
    case 8: return "Beretta";
    case 9: return "DoubleBeretta";
    case 10: return "DEagle";
    case 11: return "DoubleDEagle";
    case 12: return "DEagleGold";
    case 13: return "DoubleDEagleGold";
    case 14: return "Uzi";
    case 15: return "DoubleUzi";
    case 16: return "UziGold";
    case 17: return "DoubleUziGold";
    case 19: return "Shotgun";
    case 20: return "SawedShotgun";
    case 21: return "DoubleSawedShotgun";
    case 22: return "AK47";
    case 23: return "AK47Gold";
    case 24: return "LAPA";
    case 25: return "M16";
    case 26: return "Sniper";
    case 28: return "GrenadeLauncher";
    case 29: return "MolotovCocktail";
    case 30: return "Football";
    case 31: return "AntiTankSniper";
    case 32: return "FlameThrower";
    case 33: return "RPG";
    case 34: return "RPGGold";
    case 35: return "Minigun";
    case 36: return "Gatling";
    case 37: return "PlaneGatling";
    case 38: return "BoatGatling";
    case 39: return "SwatGatling";
    case 40: return "TankCannon";
    case 41: return "TankCannonAssn";
    case 42: return "HeliCannon";
    }
    return "INVALID";
}

const char* Weapon::getTypeName() const { return getTypeName(getWeaponType()); }

const char* Weapon::getClassName(int weaponClass)
{
    switch (weaponClass) {
    case 0: return "BareHands";
    case 1: return "Melee";
    case 2: return "SideArm";
    case 3: return "LongArm";
    case 4: return "Throwable";
    case 5: return "Heavy";
    }
    return "INVALID";
}

const char* Weapon::getClassName() const { return getClassName(getWeaponClass()); }

void Weapon::checkSound(Character* owner)
{
    if (!isMelee() && clip <= 0 && !hasAmmo(owner->getWeaponInfos()))
        playDrySound(owner);
    else
        soundChecked = true;
}

int Weapon::getWeaponDeathAnimation(bool unknown) const
{
    if (unknown) {
        int animation;
        switch (getWeaponType()) {
        case 19:
            animation = 231;
            break;
        case 20:
            animation = 231;
            break;
        case 21:
            animation = 231;
            break;
        case 31:
            animation = 231;
            break;
        default:
            animation = 87;
            break;
        }
        return animation;
    } else {
        switch (getWeaponType()) {
        case 8:
        case 9:
        case 10:
        case 11:
        case 12:
        case 13:
        case 14:
        case 15:
        case 16:
        case 17:
        case 18:
        case 22:
        case 23:
        case 24:
        case 25:
        case 27:
            return lrand48() % 3 + 228;
        case 19:
        case 20:
        case 21:
        case 28:
        case 29:
        case 30:
        case 31:
        case 33:
        case 34:
        case 40:
        case 41:
        case 42:
            return lrand48() % 3 + 222;
        case 26:
            return lrand48() % 3 + 232;
        case 32:
        case 35:
        case 36:
        case 37:
        case 38:
        case 39:
        case 43:
            return lrand48() % 3 + 225;
        }
    }
    return 87;
}

void Weapon::startChainsawBloodParticles()
{
    bloodNode->setVisible(true);
    ITimelineController* controller = (*bloodNode->getAnimators().begin())->getTimelineCtrl().get();
    if (controller) {
        controller->setTime(controller->getStart());
        controller->setSpeed(1.0f);
        controller->setLoop(true);
    }
}

void Weapon::stopChainsawBloodParticles()
{
    ITimelineController* controller = (*bloodNode->getAnimators().begin())->getTimelineCtrl().get();
    if (controller) {
        controller->setTime(controller->getEnd());
        controller->setSpeed(0.0f);
        controller->setLoop(false);
    }
}

void Weapon::startChainsawSmokeParticles()
{
    smokeNode->setVisible(true);
    ITimelineController* controller = (*smokeNode->getAnimators().begin())->getTimelineCtrl().get();
    if (controller) {
        controller->setTime(controller->getStart());
        controller->setSpeed(1.0f);
        controller->setLoop(true);
    }
}

void Weapon::stopChainsawSmokeParticles()
{
    ITimelineController* controller = (*smokeNode->getAnimators().begin())->getTimelineCtrl().get();
    if (controller) {
        controller->setTime(controller->getEnd());
        controller->setSpeed(0.0f);
        controller->setLoop(false);
    }
}

void Weapon::cleanupWeapon()
{
    cleanShootSound();
    if (metatype == METATYPE_CHAINSAW) {
        stopChainsawBloodParticles();
        stopChainsawSmokeParticles();
    }
}

// The out-of-line copy keeps the original body here, which decides the operand order where the next function expands it.
namespace glitch {
namespace core {
// Stand-in for uses elsewhere in the retail file: without it one word of Weapon::getTargetPointedByWeapon differs.
template vector3d<float>& vector3d<float>::normalize();
}
}

Character* Weapon::getTargetPointedByWeapon(Character* owner)
{
    Vector3 start = CameraManager::getInstance()->getPosition();
    Vector3 direction = CameraManager::getInstance()->getLookAt() - start;
    direction.normalize();
    Vector3 hitPoint(0.0f, 0.0f, 0.0f);
    Vector3 hitNormal(0.0f, 0.0f, 0.0f);
    b2Fixture* fixture = 0;
    owner->TestRay(start, direction * static_cast<float>(getRange()), false, true, false, true, &hitPoint, &hitNormal,
                   &fixture, 0);
    if (fixture && fixture->GetBody()->getUserData())
        return static_cast<Character*>(*fixture->GetBody()->getUserData());
    return 0;
}

GameObjectType::Enum Weapon::sType = GameObjectType::WEAPON;
