// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Projectile::Load in a file of its own. The attribute on operator-> keeps a separate copy of it; the compiler then expands
// the calls later, which gives retail's order of the assertion and the block with setClip.
// Rockets and grenades. The interfaces repeat those of Weapon.cpp. Members named unknown have no known meaning; the
// names of the other members are inferred from their use.
void* CustomAlloc(unsigned int size, const char* file, int line, int pool);
void CustomFree(void* memory, int pool);
void operator delete(void* memory);
extern "C" void __assert2(const char* file, int line, const char* function, const char* condition);

inline void* operator new(unsigned int size, const char* file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

// Unnamed in the retail symbol table: subtracts from a counter and returns the new value.
int subtractAndFetch(volatile int* value, int amount);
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
    void SetZero() { x = 0.0f; y = 0.0f; }

    float x;
    float y;
};

class b2World;

// The members are named after Box2D 2.0. The names are inferred from their use.
class b2Body {
public:
    void PutToSleep()
    {
        flags &= ~FLAG_AWAKE;
        sleepTime = 0.0f;
        linearVelocity.SetZero();
        angularVelocity = 0.0f;
        force.SetZero();
        torque = 0.0f;
    }

private:
    enum { FLAG_AWAKE = 0x400 };

    unsigned char unknown0[4];
    unsigned short flags;    // +4
    unsigned char unknown6[78];
    b2Vec2 linearVelocity;   // +84
    float angularVelocity;   // +92
    b2Vec2 force;            // +96
    float torque;            // +104
    unsigned char unknown108[52];
    float sleepTime;         // +160
};

void DestroyBody(b2World* world, b2Body*& body, bool unknown);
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
            rep()->_M_dispose(Allocator());
            data = copy;
        }
        return *this;
    }
    const C* c_str() const { return data; }
    bool empty() const { return rep()->length == 0; }
    unsigned int size() const { return rep()->length; }
    void swap(basic_string& other)
    {
        if (rep()->references < 0)
            rep()->references = 0;
        if (other.rep()->references < 0)
            other.rep()->references = 0;
        C* const text = data;
        data = other.data;
        other.data = text;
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
        void _M_dispose(const Allocator&)
        {
            if (__builtin_expect(this != &empty(), false)) {
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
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
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* const pointer = px;
        px = other.px;
        other.px = pointer;
    }
    T* get() const { return px; }
    T& operator*() const { return *px; }
    // Stand-in for callers elsewhere in the retail file: without used Projectile::Load does not match.
    __attribute__((used)) T* operator->() const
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

protected:
    mutable int referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const
    {
        if (subtractAndFetch(&referenceCount, 1) == 0) {
            const_cast<IReferenceCounted*>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_add_ref(const ReferenceCounter* object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted* object) { object->drop(); }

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
    virtual void jumpTo(float time);
    virtual void slot5();
    virtual int setClip(const char* name);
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
    virtual void setScale(float scale);

    float getStart() const { return start; }
    float getEnd() const { return end; }
    void setCallback(Callback newCallback, void* data)
    {
        callbackData = data;
        callback = newCallback;
    }

private:
    float time; // Name inferred.
    Callback callback;   // +8
    void* callbackData;  // +12
    float start;         // +16
    float end;           // +20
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

namespace vox {
class EmitterHandle {
public:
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
} // namespace vox

class SoundManager {
public:
    explicit SoundManager(vox::VoxEngine& engine);
    static SoundManager* getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }

private:
    static SoundManager* s_soundManager;

    unsigned char unknown0[344];
};

// This function has no name in the retail symbol table.
vox::EmitterHandle playSoundAt(SoundManager* manager, const char* name, const Vector3& position, int unknown);

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool unknown);
    ~PhysicAttributes();
    void SetPhysicInfo(const PhysicAttributes& other, int source, int target);

    static b2World* s_world;

private:
    unsigned char unknown0[160];
};

namespace Structs {
struct GameObjectBasic {
    unsigned char unknown0[104];
};

struct Projectile : public GameObjectBasic {
    int explosionSize;    // +104
    int damage;           // +108
    int explosionRadius;  // +112
    GameString explosionSound;  // +116
    int explosionType;    // +120
    int fuseTime;         // +124
    unsigned int flags;   // +128
    int unknown132;
    int unknown136;
    int unknown140;
};
}

namespace glitch {
namespace collada {
class CColladaFactory;
}
}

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

class Character;
class LevelObject;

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
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);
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



    enum { FLAG_KILL = 16 };

    unsigned int objectFlags;    // +8
    unsigned char unknown12[24];
    SceneNodePointer sceneNode;  // +36
    unsigned char unknown40[4];
    PhysicAttributes* physics;   // +44
    GameString name;             // +48; the name is a guess
    unsigned char unknown52[28];
    int metatype;                // +80
    unsigned char unknown84[24];
};

class Character : public LevelObject {
};

class Explosion {
public:
    static void loadExplosion(int type);
    static void drawExplosion(int type, const Vector3& position, Vector3 scale, bool unknown);
    static void applyExplosionDamage(LevelObject* source, LevelObject* launcher, Vector3 position, float radius,
                                     int damage, int metatype);
};

class Projectile : public LevelObject {
public:
    Projectile(bool unknown);
    static Projectile* New(bool unknown);
    static LevelObject* NewAndLoad(const Structs::Projectile& data, bool unknown);
    virtual const glf::Rtti* GetRtti() const;
    virtual ~Projectile() {}
    virtual void Release();
    virtual const void* getBody() const;
    virtual void Update(int elapsed);
    virtual void notifyDespawned(LevelObject* object);

    void Load(const Structs::Projectile& data);
    void setLauncher(Character* launcher, LevelObject* target);
    void explode(bool explosion, bool sound);
    void playExplosionSound() const;
    void strikeObject(LevelObject* object);
    void startFuseTimer();
    void debug();
    bool isExplosive() const;
    bool isMissile() const;
    bool isGuided() const;
    bool isProximity() const;
    bool canBounce() const;

private:
    enum {
        FLAG_EXPLOSIVE = 1,
        FLAG_UNKNOWN_2 = 2,
        FLAG_BOUNCE = 4,
        FLAG_PROXIMITY = 8,
        FLAG_MISSILE = 16,
        FLAG_GUIDED = 32
    };

    static const glf::Rtti sRtti;

    LevelObject* target;        // +108
    b2Body* body;               // +112
    Character* launcher;        // +116
    unsigned int flags;         // +120
    int damage;                 // +124
    int explosionRadius;        // +128
    int speed; // Name inferred.
    int radius; // Name inferred.
    int explosionSize;          // +140
    int explosionType;          // +144
    int fuseTime;               // +148
    unsigned int fuseStart;     // +152
    GameString explosionSound;  // +156
    bool exploded;              // +160
    float bounceSpeed; // Name inferred.
    Vector3 direction; // Name inferred.
    Vector3 startPosition; // Name inferred.
    Vector3 lastPosition; // Name inferred.
    Vector3 unknown204;
    float unknown216;
    float fallSpeed; // Name inferred.
    float height;    // Name inferred.
    float fallDuration; // Name inferred.
    int rotationTimer; // Name inferred.
};

template GameString& GameString::operator=(const GameString&);

void Projectile::Load(const Structs::Projectile& data)
{
    LevelObject::Load(data, 0);
    GameString().swap(name);
    flags = data.flags;
    explosionType = data.explosionType;
    damage = data.damage;
    explosionRadius = data.explosionRadius;
    fallDuration = data.unknown140;
    speed = data.unknown136;
    radius = data.unknown132;
    explosionSize = data.explosionSize;
    fuseTime = data.fuseTime;
    explosionSound = data.explosionSound;
    physics = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Weapon/Projectile.cpp", 76, 1)
        PhysicAttributes(1, 0, true);
    const glitch::scene::AnimatorList& animators = sceneNode.get()->getAnimators();
    if (!animators.empty()) {
        ITimelineController* const controller = (*animators.begin()).get()->getTimelineCtrl().get();
        if (controller) {
            if (controller->setClip("idle") < 0) {
                controller->setLoop(false);
                controller->jumpTo(controller->getEnd());
            }
        }
    }
    Explosion::loadExplosion(explosionType);
    SceneNodePointer rocket = sceneNode->getSceneNodeFromName("gun_rocket").get();
    if (rocket)
        rocket->setVisible(true);
}
