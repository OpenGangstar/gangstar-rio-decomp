// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-sra
// -fno-tree-sra is fitted and stands for something in retail's source that is not known: without it 1 of the 546 words
// of Projectile::Update() differs.
// Projectile::Update in a file of its own, because it needs -fno-tree-sra: the order of the operands of one product depends
// on it.
// Rockets and grenades. The interfaces repeat those of Weapon.cpp. Members named unknown have no known meaning; the
// names of the other members are inferred from their use.
void* CustomAlloc(unsigned int size, const char* file, int line, int pool);
void CustomFree(void* memory, int pool);
void operator delete(void* memory);
extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" float sqrtf(float value);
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
class CoverInfo;
struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY) { x = newX; y = newY; }

    float x;
    float y;
};

inline b2Vec2 operator*(float scale, const b2Vec2 &vector) { return b2Vec2(scale * vector.x, scale * vector.y); }

struct b2Segment {
    b2Vec2 p1;
    b2Vec2 p2;
};

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct b2Transform {
    b2Vec2 position;
    b2Vec2 column1; // rotation matrix
    b2Vec2 column2;
};

struct b2RayCastInput {
    b2Vec2 p1;
    b2Vec2 p2;
    float unknown_10[2];
    float maxFraction;
};

struct b2RayCastOutput {
    b2Vec2 normal;
    float fraction;
    float unknown_0c[2];
};

class b2Shape {
public:
    enum Type {
        CIRCLE = 0,
        POLYGON = 1
    };

    virtual ~b2Shape() {}
    virtual void *Clone(void *allocator) const = 0;
    virtual int GetType() const = 0; // Uncertain name.
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const = 0;
    virtual bool RayCast(b2RayCastOutput *output, const b2RayCastInput &input, const b2Transform &transform) const = 0;

    int type;
    float radius;
};

class b2CircleShape : public b2Shape {
public:
    b2CircleShape()
    {
        type = CIRCLE;
        radius = 0.0f;
        center.x = 0.0f;
        center.y = 0.0f;
    }
    virtual void *Clone(void *allocator) const;
    virtual int GetType() const; // Uncertain name.
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;
    virtual bool RayCast(b2RayCastOutput *output, const b2RayCastInput &input, const b2Transform &transform) const;
    void SetZMax(float height);

    b2Vec2 center;
    float zMin; // Names inferred.
    float zMax;
};

// Uncertain class; a body used as cover refers to the character behind it.
class CoverInfo {
public:
    CoverInfo(class LevelObject *object) : object(object), unknown_04(0.0f), unknown_08(0.0f), user(0), unknown_10(0) {}

    class LevelObject *object;
    float unknown_04;
    float unknown_08;
    class Character *user;
    int unknown_10;
};

class b2Body;

class b2Fixture {
public:
    void SetFilterData(const b2Filter &filter);

    unsigned char unknown_00[28];
    b2Fixture *next;
    b2Body *body;
    b2CircleShape *shape;
    unsigned char unknown_28[4];
    float restitution;
    unsigned char unknown_30[4];
    b2Filter filter;
    bool isSensor; // Name inferred.
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.x = 0.0f;
        position.y = 0.0f;
        angle = 0.0f;
        linearVelocity.x = 0.0f;
        linearVelocity.y = 0.0f;
        angularVelocity = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        awake = true;
        fixedRotation = false;
        bullet = false;
        type = 0;
        active = true;
        inertiaScale = 1.0f;
        zMin = 0.0f;
        zMax = 0.0f;
    }

    int type;
    b2Vec2 position;
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool awake;
    bool fixedRotation;
    bool bullet;
    bool active;
    void *userData;
    float inertiaScale;
    float zMin; // Names inferred.
    float zMax;
};

struct b2FixtureDef {
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 1;
        filter.maskBits = 0xffff;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef() {}

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2Filter filter;
};

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
    void QueryAABB(class b2QueryCallback *callback, const struct b2AABB &area) const;
    bool IsLocked() const { return (flags & 2) == 2; }

    unsigned char unknown_00[0x191d4];
    int flags;
};

class b2Body {
public:
    void SetActive(bool active);
    b2Fixture *CreateFixture(const b2FixtureDef *definition);
    void ResetMassData();
    void setCover(CoverInfo *newCover) { cover = newCover; }
    void SetMassData(const b2MassData *data);
    void SetTransform(const b2Vec2 &position, float angle);
    void SetTransformZ(float z, const float *axis);
    b2Vec2 getWorldPoint(const b2Vec2 &point) const
    {
        b2Vec2 result;
        result.x = transform.position.x + point.x * transform.column1.x + point.y * transform.column2.x;
        result.y = transform.position.y + point.x * transform.column1.y + point.y * transform.column2.y;
        return result;
    }
    void GetMassData(b2MassData *data) const
    {
        data->mass = mass;
        data->I = I + mass * (localCenter.x * localCenter.x + localCenter.y * localCenter.y);
        data->center = localCenter;
    }

    __attribute__((used)) void WakeUp()
    {
        if ((flags & FLAG_AWAKE) == 0) {
            flags |= FLAG_AWAKE;
            sleepTime = 0.0f;
        }
    }
    void SetLinearVelocity(const b2Vec2 &velocity);

    enum { FLAG_AWAKE = 0x400 };

    int type; // Zero for a static body.
    unsigned short flags;
    unsigned char unknown_06[6];
    b2Transform transform;
    float z; // Name inferred.
    unsigned char unknown_28[12];
    b2Vec2 localCenter;
    unsigned char unknown_3c[20];
    float angle;
    b2Vec2 linearVelocity;
    unsigned char unknown_5c[16];
    b2World *world;
    unsigned char unknown_70[8];
    b2Fixture *fixtures;
    unsigned char unknown_7c[12];
    float mass;
    float invMass;
    float I;
    unsigned char unknown_94[12];
    float sleepTime;
    CoverInfo *cover;
    unsigned char unknown_a8[4];
    float height; // Uncertain name.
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
    ~basic_string() { rep()->release(); }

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

    T getDistanceFromSQ(const vector3d& other) const;
    T getDistanceFrom(const vector3d& other) const
    {
        const vector3d difference(X - other.X, Y - other.Y, Z - other.Z);
        return sqrtf(difference.X * difference.X + difference.Y * difference.Y + difference.Z * difference.Z);
    }

    T X, Y, Z;
};

template<class T> class aabbox3d {
public:
    aabbox3d(const vector3d<T>& minimum, const vector3d<T>& maximum) : MinEdge(minimum), MaxEdge(maximum) {}

    vector3d<T> MinEdge, MaxEdge;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion operator*(const quaternion& other) const
    {
        return quaternion(other.W * X + other.X * W + other.Y * Z - other.Z * Y,
                          other.W * Y + other.Y * W + other.Z * X - other.X * Z,
                          other.W * Z + other.Z * W + other.X * Y - other.Y * X,
                          other.W * W - other.X * X - other.Y * Y - other.Z * Z);
    }
    quaternion& operator*=(float scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        W *= scale;
        return *this;
    }
    __attribute__((used)) quaternion& normalize()
    {
        const float length = X * X + Y * Y + Z * Z + W * W;
        if (length == 0.0f)
            return *this;
        return *this *= 1.0f / sqrtf(length);
    }
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);

    float X, Y, Z, W;
};

template<class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4& other) : definitelyIdentityMatrix(false) { memcpy(this, &other, sizeof elements + 1); }
    const T& operator[](unsigned int index) const { return elements[index]; }
    vector3d<T> getUp() const { return vector3d<T>(elements[8], elements[9], elements[10]); }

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
    virtual void setTime(int time);
    virtual void slot5();
    virtual int findClip(const char* name);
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
    virtual void setClip(int clip);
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

    void setRelativeTransformation(const core::CMatrix4<float>& transformation);
    void updateAbsolutePosition(bool updateChildren);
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
    static SoundManager* getInstance();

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
    void SetIsOnGround(int index, bool onGround);
    void ResetPlaneGrounds();
    void Update(int elapsed, glitch::core::aabbox3d<float> box);
    float GetHeight(const Vector3& position, float height, int unknown, float unknown2);
    float getMaxHeight() const { return info->maxHeight; }
    void setInfo(float unknown56, float unknown60, float unknown64)
    {
        PhysicInfo* const target = info;
        target->unknown56 = unknown56;
        target->unknown60 = unknown60;
        target->unknown64 = unknown64;
    }

    static b2World* s_world;

    int collisionGroup;

private:
    struct PhysicInfo {
        unsigned char unknown0[56];
        float unknown56;
        float unknown60;
        float unknown64;
        unsigned char unknown68[528];
        float maxHeight; // +596
    };

    unsigned char unknown4[144];
    PhysicInfo* info; // +148
    unsigned char unknown152[8];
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
    static unsigned int getTime() { return s_application->device->timer->getTime(); }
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
    virtual b2Body* getBody() const;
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
public:
    unsigned char unknown108[1256];
    bool isRaised;               // +1364; the name is a guess
    unsigned char unknown1365[915];
    void limitLockDistance(float distance)
    {
        if (distance < lockDistance)
            lockDistance = distance;
    }

    float lockDistance;          // +2280; the name is a guess
};

class World {
public:
    ISceneNode* GetObjectRoot();

    static World sWorld;
};

class GameObjectManager {
public:
    void Add(LevelObject* object, int unknown);

    static GameObjectManager sGom;
};

class Explosion {
public:
    static void loadExplosion(int type);
    static void drawExplosion(int type, const Vector3& position, Vector3 scale, bool unknown);
    static void applyExplosionDamage(LevelObject* source, LevelObject* launcher, Vector3 position, float radius,
                                     int damage, int metatype);
};

// The share of the current direction that a guided missile keeps in each update.
extern float g_guidedMissileFrontVectorWeight;
extern int g_projectileProximityRange;
extern int g_guidedMissileProximityRange;
extern int g_guidedMissileRotationUpdateInterval;

static inline int absolute(int value) { return value < 0 ? -value : value; }

class Projectile : public LevelObject {
public:
    Projectile(bool unknown);
    static Projectile* New(bool unknown);
    static LevelObject* NewAndLoad(const Structs::Projectile& data, bool unknown);
    virtual const glf::Rtti* GetRtti() const;
    virtual ~Projectile();
    virtual void Release();
    virtual b2Body* getBody() const;
    virtual void Update(int elapsed);
    virtual void notifyDespawned(LevelObject* object);

    void Load(const Structs::Projectile& data);
    void setLauncher(Character* launcher, LevelObject* target);
    void explode(bool explosion, bool sound);
    void playExplosionSound() const;
    void strikeObject(LevelObject* object);
    void startFuseTimer();
    void updateMissileRotation();
    void debug();
    void launch(Vector3 newDirection, Vector3 position, float distance);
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
    int speed;                  // +132
    int radius;                 // +136
    int explosionSize;          // +140
    int explosionType;          // +144
    int fuseTime;               // +148
    unsigned int fuseStart;     // +152
    GameString explosionSound;  // +156
    bool exploded;              // +160
    bool isFirstBounce;         // +161
    float bounceSpeed;          // +164
    Vector3 direction;          // +168
    Vector3 startPosition;      // +180
    Vector3 lastPosition;       // +192
    Vector3 unknown204;
    float unknown216;
    float fallSpeed;            // +220
    float height;               // +224
    float fallDuration;         // +228
    int rotationTimer;          // +232
};


void Projectile::Update(int elapsed)
{
    if (exploded)
        return;
    const float ground = physics->GetHeight(GetPosition(), radius, 0, 0.0f);
    if (body) {
        const float x = body->transform.position.x * 100.0f;
        const float y = body->transform.position.y * 100.0f;
        if (!isMissile()) {
            const float newHeight = height + elapsed * fallSpeed;
            if (newHeight <= ground + 1.0f) {
                if (canBounce()) {
                    b2Vec2 velocity = getBody()->linearVelocity;
                    const float restitution = getBody()->fixtures->restitution;
                    velocity.Set(velocity.x * restitution, velocity.y * restitution);
                    getBody()->SetLinearVelocity(velocity);
                    if (isFirstBounce) {
                        isFirstBounce = false;
                        bounceSpeed = fallSpeed = absolute(fallSpeed) * restitution;
                        playSoundAt(SoundManager::getInstance(), "env_grenade_lands", GetPosition(), 0);
                    } else {
                        fallSpeed = bounceSpeed = restitution * bounceSpeed;
                    }
                    height = ground + 1.0f;
                    SetPosition(Vector3(x, y, height));
                } else {
                    explode(true, true);
                }
            } else if (newHeight + radius >= physics->getMaxHeight()) {
                if (canBounce()) {
                    b2Vec2 velocity = getBody()->linearVelocity;
                    const float restitution = getBody()->fixtures->restitution;
                    velocity.Set(velocity.x * restitution, velocity.y * restitution);
                    getBody()->SetLinearVelocity(velocity);
                    playSoundAt(SoundManager::getInstance(), "env_grenade_lands", GetPosition(), 0);
                    fallSpeed = -(absolute(fallSpeed) * restitution);
                    SetPosition(Vector3(x, y, ground));
                } else {
                    explode(true, true);
                }
            } else {
                height = newHeight;
                fallSpeed -= elapsed / fallDuration;
                SetPosition(Vector3(x, y, newHeight));
            }
        } else {
            float z;
            if (isGuided() && target) {
                Vector3 front;
                if (GetPosition().getDistanceFromSQ(target->GetPosition())
                    < g_guidedMissileProximityRange * g_guidedMissileProximityRange) {
                    updateMissileRotation();
                    front = (target->GetPosition() - GetPosition()).normalize();
                } else {
                    rotationTimer += elapsed;
                    if (rotationTimer >= g_guidedMissileRotationUpdateInterval) {
                        updateMissileRotation();
                        rotationTimer = 0;
                    }
                    front = GetFront();
                }
                body->SetLinearVelocity(b2Vec2(speed * front.X, speed * front.Y));
                z = (y - startPosition.Y) / GetFront().Y * GetFront().Z + startPosition.Z;
                startPosition = GetPosition();
            } else {
                z = (y - startPosition.Y) / direction.Y * direction.Z + startPosition.Z;
            }
            SetPosition(Vector3(x, y, z));
        }
        body->SetTransformZ(GetPosition().Z / 100.0f, &sceneNode->getAbsoluteTransformation().getUp().X);
    }
    if (exploded)
        return;
    if (isProximity() && target
        && GetPosition().getDistanceFromSQ(target->GetPosition())
            <= g_projectileProximityRange * g_projectileProximityRange) {
        explode(true, true);
        return;
    }
    if (isMissile()
        && (GetPosition().Z <= ground + radius || GetPosition().Z + radius > physics->getMaxHeight())) {
        explode(true, true);
        return;
    }
    if (fuseStart && Application::getTime() >= fuseTime + fuseStart) {
        explode(!isMissile(), !isMissile());
        return;
    }
    physics->ResetPlaneGrounds();
    const Vector3 extent(100.0f, 100.0f, 100.0f);
    const glitch::core::aabbox3d<float> box(GetPosition() - extent, GetPosition() + extent);
    physics->Update(elapsed, box);
}
