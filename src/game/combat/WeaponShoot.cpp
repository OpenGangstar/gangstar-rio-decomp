// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param min-crossjump-insns=4
// --param min-crossjump-insns=4 is fitted and stands for something in retail's source that is not known: without it
// Weapon::shoot() has 1792 bytes in place of 1776.
// Weapon::shoot(Character*): decides whether a weapon can fire and with which hand. In a file of its own because
// it calls helpers that Weapon.cpp expands. The declarations are those of Weapon.cpp.
//
// Adapted from gangstar-mv-decomp src/game/combat/Weapon.cpp. Members named unknown have no known
// meaning. The names of the members without an accessor are inferred from their use.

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
    vector3d operator-(const vector3d& other) const
    {
        vector3d result;
        result.X = X - other.X;
        result.Y = Y - other.Y;
        result.Z = Z - other.Z;
        return result;
    }
    vector3d& normalize();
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

template<class T> class vector2d {
public:
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}

    T X, Y;
};

template<class T> class line3d {
public:
    line3d() {}

    vector3d<T> start;
    vector3d<T> end;
};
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
    bool drop() const { return __sync_sub_and_fetch(&referenceCount, 1) == 0; }

private:
    mutable int referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter* object) { object->grab(); }
// The estimate has no known counterpart in the original source. Without it GCC moves the release out of line,
// while retail keeps it between the shots.
inline void intrusive_ptr_release(IReferenceCounted* object)
{
    if (__builtin_expect(object->drop(), true)) {
        object->onDelete();
        delete object;
    }
}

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

class ICameraSceneNode : public ISceneNode {
};

class ISceneCollisionManager {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3(); virtual void slot4();
    virtual core::line3d<float> getRayFromScreenCoordinates(const core::vector2d<int>& position,
                                                            boost::intrusive_ptr<ICameraSceneNode> camera);
};

class CSceneManager {
public:
    ISceneCollisionManager* getCollisionManager() const { return collisionManager; }

private:
    unsigned char unknown0[36];
    ISceneCollisionManager* collisionManager;  // +36
};
} // namespace scene
} // namespace glitch

// These members are not expanded in the retail function.
namespace boost {
template<> intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(const intrusive_ptr& other);
template<> intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
}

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
    unsigned char unknown0[24];
    glitch::scene::CSceneManager* sceneManager;  // +24
    ITimer* timer;                               // +28
};

class Application {
public:
    Device* getDevice() const { return device; }
    void getScreenCenter(glitch::core::vector2d<int>& center) const;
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
    virtual void slot70(); virtual void slot71(); virtual void slot72(bool unknown); virtual void slot73(); virtual void slot74();
    virtual void slot75(); virtual void slot76(); virtual void slot77(); virtual void slot78(); virtual void slot79();
    virtual Vehicle* getVehicle() const;

    virtual void slot81(); virtual void slot82(); virtual void slot83(); virtual void slot84(); virtual void slot85();
    virtual void slot86(); virtual void slot87(); virtual void slot88();
    virtual bool slot89();
    virtual void slot90(); virtual void slot91(); virtual void slot92(); virtual void slot93(); virtual void slot94();
    virtual void slot95(); virtual void slot96();
    virtual bool isInSnipingHUD() const;  // the name is that of the sibling game

    bool isPlayer() const;
    bool isCurrentPlayer() const;
    static bool heardGunshot(LevelObject* object);
    static void setScared(LevelObject* object);
    static LevelObject* s_shooter;
    float getReadyFactor() const { return readyFactor; }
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
    unsigned char unknown2240[360];
    float readyFactor;            // +2600
    unsigned char unknown2604[76];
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
    glitch::scene::ICameraSceneNode* getCamera() const;
    const Vector3& getPosition() const;
    Vector3 getLookAt() const;
};

class GameObjectManager {
public:
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    void testGameObjects(int type, bool (*filter)(LevelObject*), void (*action)(LevelObject*));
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
    void shoot(Character* shooter, Vector3 start, Vector3 direction);
    bool shoot(Character* shooter);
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
    unsigned int throwDelay;       // +248
    unsigned int lastThrowTime;    // +252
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
    ITimelineController* flashController;        // +348
    SceneNodePointer secondNode;        // +352
    ITimelineController* secondFlashController;  // +356
    SceneNodePointer flashNode;         // +360
    SceneNodePointer secondFlashNode;   // +364
    SceneNodePointer unknown368;
    SceneNodePointer shootStartNode;    // +372
    SceneNodePointer bloodNode;         // +376
    SceneNodePointer smokeNode;         // +380
    SceneNodePointer unknown384;
    SceneNodePointer unknown388;
    bool soundChecked;                  // +392
    bool secondHandNext;                // +393
    int unknown396[5];
};

// Fires with one hand, with both hands, or with the hands in turn. Returns whether it fired.
bool Weapon::shoot(Character* shooter)
{
    if ((shooter->isPlayer() && isGrenade()) || isReady(shooter->getReadyFactor())) {
        if (isGrenade() || clip > 0 || !shooter->isPlayer()) {
            if (alternatesShots() && secondHandNext) {
                drawMuzzleFlash(secondFlashController, secondNode);
                secondHandNext = false;
                shoot(shooter, getSecondWeaponShootStart(), getSecondWeaponShootDirection());
            } else if (isDouble() && !alternatesShots()) {
                drawMuzzleFlash(flashController, sceneNode);
                shoot(shooter, getWeaponShootStart(), getWeaponShootDirection());
                drawMuzzleFlash(secondFlashController, secondNode);
                shoot(shooter, getSecondWeaponShootStart(), getSecondWeaponShootDirection());
            } else if (weaponType == 33 || weaponType == 34 || weaponType == 40 || weaponType == 41 || weaponType == 42) {
                drawMuzzleFlash(flashController, sceneNode);
                shoot(shooter, getWeaponShootStart(), getWeaponShootDirection());
            } else if (weaponType == 28 || weaponType == 29 || weaponType == 30) {
                if (Application::s_application->getDevice()->timer->getTime() - lastThrowTime > throwDelay) {
                    drawMuzzleFlash(flashController, sceneNode);
                    if (shooter->isCurrentPlayer()) {
                        glitch::core::vector2d<int> center;
                        Application::s_application->getScreenCenter(center);
                        glitch::core::line3d<float> ray =
                            Application::s_application->getDevice()->sceneManager->getCollisionManager()->getRayFromScreenCoordinates(
                                center, CameraManager::getInstance()->getCamera());
                        shoot(shooter, getWeaponShootStart(), (ray.end - shooter->GetPosition()).normalize());
                        if (isGrenade())
                            hide();
                    } else {
                        shoot(shooter, getWeaponShootStart(), shooter->GetFront());
                    }
                } else if (soundChecked) {
                    playDrySound(shooter);
                    soundChecked = false;
                }
                lastThrowTime = Application::s_application->getDevice()->timer->getTime();
            } else {
                if (!shooter->isInSnipingHUD())
                    drawMuzzleFlash(flashController, sceneNode);
                secondHandNext = true;
                shoot(shooter, getWeaponShootStart(), getWeaponShootDirection());
            }
            Character::s_shooter = shooter;
            GameObjectManager::sGom.testGameObjects(0, Character::heardGunshot, Character::setScared);
            return true;
        }
        lastShotTime = Application::s_application->getDevice()->timer->getTime();
        if (soundChecked) {
            playDrySound(shooter);
            soundChecked = false;
        }
        if (clip <= 0) {
            Vector3 position;
            if (shooter && shooter->isInAVehicle())
                position = shooter->getVehicle()->GetPosition();
            else
                position = GetPosition();
            stopShootSound(position, shooter);
            if (isGrenade() && clip == 0 && !hasAmmo(shooter->getWeaponInfos()))
                shooter->slot72(true);
        }
    }
    return false;
}
