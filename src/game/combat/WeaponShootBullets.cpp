// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Weapon::shoot(Character*, Vector3, Vector3): fires the bullets or the projectile of one shot.
//
// The outline follows gangstar-mv-decomp src/game/combat/Weapon.cpp; the declarations are those of Weapon.cpp of this
// project. Members named unknown have no known meaning, other names of members are inferred from their use.
// toEulerDegree follows src/game/world/CoverObjectLoad.cpp. The attribute "used" keeps separate copies of small
// functions; the compiler then expands them later, which gives retail's order of the seldom executed blocks.
//
// Irrlicht 1.4.2: altered excerpts of the vector3d and quaternion code.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Box2D 2.1: altered partial declarations. Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com

extern "C" float sinf(float value);
extern "C" float cosf(float value);
extern "C" float asinf(float value);
extern "C" double sin(double value);
extern "C" double cos(double value);
extern "C" double acos(double value);
extern "C" double atan2(double y, double x);
extern "C" double fabs(double value);
extern "C" int abs(int value);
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
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float Length() const { return sqrtf(x * x + y * y); }
    float Normalize()
    {
        const float length = Length();
        if (length < 1.1920929e-07f)
            return 0.0f;
        const float inverse = 1.0f / length;
        x *= inverse;
        y *= inverse;
        return length;
    }
    void operator+=(const b2Vec2& other)
    {
        x += other.x;
        y += other.y;
    }

    float x;
    float y;
};

inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 operator*(float factor, const b2Vec2& a) { return b2Vec2(factor * a.x, factor * a.y); }
inline float b2Cross(const b2Vec2& a, const b2Vec2& b) { return a.x * b.y - a.y * b.x; }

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
    float GetMass() const { return mass; }
    void WakeUp()
    {
        if (!(flags & AWAKE)) {
            flags |= AWAKE;
            sleepTime = 0.0f;
        }
    }
    void ApplyForce(const b2Vec2& amount, const b2Vec2& point)
    {
        if (type != 2)
            return;
        WakeUp();
        force += amount;
        torque += b2Cross(point - center, amount);
    }

private:
    enum { AWAKE = 0x400 };

    int type;
    unsigned short flags;    // +4
    unsigned char unknown6[62];
    b2Vec2 center;           // +68
    unsigned char unknown76[20];
    b2Vec2 force;            // +96
    float torque;            // +104
    unsigned char unknown108[28];
    float mass;              // +136
    unsigned char unknown140[20];
    float sleepTime;         // +160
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
    vector3d& operator-=(const vector3d& other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d& operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    vector3d operator/(T divisor) const { return *this * (T(1) / divisor); }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d crossProduct(const vector3d& other) const
    {
        vector3d result(*this);
        result.X = Y * other.Z - Z * other.Y;
        result.Y = Z * other.X - X * other.Z;
        result.Z = X * other.Y - Y * other.X;
        return result;
    }
    vector3d& normalize();
    // The body of normalize, which retail expands everywhere but at one call.
    vector3d& expandedNormalize()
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
    vector3d& set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
        return *this;
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator+(const vector3d& other) const
    {
        vector3d result(*this);
        result.X += other.X;
        result.Y += other.Y;
        result.Z += other.Z;
        return result;
    }
    vector3d operator*(T scale) const
    {
vector3d result; result.X = X * scale; result.Y = Y * scale; result.Z = Z * scale; return result;
    }

    T X, Y, Z;
};

template<class T> inline T clamp(T value, T low, T high)
{
    return value > high ? high : (value < low ? low : value);
}

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion& set(float x, float y, float z, float w)
    {
        X = x;
        Y = y;
        Z = z;
        W = w;
        return *this;
    }
    quaternion& set(float x, float y, float z)
    {
        double angle = x * 0.5f;
        const float sr = (float)sin(angle);
        const float cr = (float)cos(angle);
        angle = y * 0.5f;
        const float sp = (float)sin(angle);
        const float cp = (float)cos(angle);
        angle = z * 0.5f;
        const float sy = (float)sin(angle);
        const float cy = (float)cos(angle);
        const float cpcy = cp * cy;
        const float spcy = sp * cy;
        const float cpsy = cp * sy;
        const float spsy = sp * sy;
        X = sr * cpcy - cr * spsy;
        Y = cr * spcy + sr * cpsy;
        Z = cr * cpsy - sr * spcy;
        W = cr * cpcy + sr * spsy;
        return *this;
    }
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis)
    {
        const float half = 0.5f * angle;
        const float sine = sinf(half);
        return set(sine * axis.X, sine * axis.Y, sine * axis.Z, cosf(half));
    }
    quaternion& operator*=(const quaternion& other)
    {
        const quaternion old(*this);
        W = other.W * old.W - other.X * old.X - other.Y * old.Y - other.Z * old.Z;
        X = other.W * old.X + other.X * old.W + other.Y * old.Z - other.Z * old.Y;
        Y = other.W * old.Y + other.Y * old.W + other.Z * old.X - other.X * old.Z;
        Z = other.W * old.Z + other.Z * old.W + other.X * old.Y - other.Y * old.X;
        return *this;
    }
    quaternion operator*(const quaternion& other) const
    {
        return quaternion(other.W * X + other.X * W + other.Y * Z - other.Z * Y,
                          other.W * Y + other.Y * W + other.Z * X - other.X * Z,
                          other.W * Z + other.Z * W + other.X * Y - other.Y * X,
                          other.W * W - other.X * X - other.Y * Y - other.Z * Z);
    }
    vector3d<float> operator*(const vector3d<float>& vector) const
    {
        const vector3d<float> axis(X, Y, Z);
        vector3d<float> first = axis.crossProduct(vector);
        vector3d<float> second = axis.crossProduct(first);
        first *= 2.0f * W;
        second *= 2.0f;
        return vector + first + second;
    }

    void toEulerDegree(vector3d<float>& angles) const;

    float X, Y, Z, W;
};

// The rotation matrix, column by column.
struct RotationMatrix {
    RotationMatrix(const quaternion& rotation)
    {
        const float x1 = rotation.X;
        const float x2 = x1 + x1;
        const float y1 = rotation.Y;
        const float y2 = y1 + y1;
        const float z1 = rotation.Z;
        const float z2 = z1 + z1;
        const float w1 = rotation.W;
        const float xx = x1 * x2;
        const float yy = y1 * y2;
        const float zz = z1 * z2;
        const float xy = x2 * y1;
        const float xz = x2 * z1;
        const float yz = y2 * z1;
        const float yw = y2 * w1;
        const float zw = z2 * w1;
        M[0] = 1.0f - yy - zz;
        M[1] = xy + zw;
        M[2] = xz - yw;
        M[3] = 0.0f;
        M[4] = xy - zw;
        M[5] = 1.0f - xx - zz;
        M[6] = x2 * w1 + y2 * z1;
        M[7] = 0.0f;
        M[8] = xz + yw;
        M[9] = yz - x2 * w1;
        M[10] = 1.0f - yy - xx;
        M[11] = 0.0f;
        M[12] = 0.0f;
        M[13] = 0.0f;
        M[14] = 0.0f;
        M[15] = 1.0f;
    }
    float M[16];
};

// The angles of a rotation in degrees from 0 to 360. "used" stands for the callers in other files of the unit: GCC then
// expands this function late.
__attribute__((used)) inline void quaternion::toEulerDegree(vector3d<float>& angles) const
{
    RotationMatrix matrix(*this);
    const double DEGREES = 57.29577951308232;

    double y = -asinf(clamp(matrix.M[2], -1.0f, 1.0f));
    const double cosine = cos(y);
    y *= DEGREES;
    double x;
    double z;
    if (fabs(cosine) > 1e-8) {
        const double inverse = 1.0 / cosine;
        x = atan2(matrix.M[6] * inverse, matrix.M[10] * inverse) * DEGREES;
        z = atan2(matrix.M[1] * inverse, matrix.M[0] * inverse) * DEGREES;
    } else {
        x = 0.0;
        z = atan2(-matrix.M[4], matrix.M[5]) * DEGREES;
    }
    if (x < 0.0)
        x += 360.0;
    if (y < 0.0)
        y += 360.0;
    if (z < 0.0)
        z += 360.0;
    angles.X = static_cast<float>(x);
    angles.Y = static_cast<float>(y);
    angles.Z = static_cast<float>(z);
}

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
    virtual void jumpTo(float time);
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

void dropAllInOne(const SceneNodePointer& node);
void WeaponAnimCallback(ITimelineController* controller, void* data);

namespace vox {
class Handle {
public:
    // The attributes on this function and on SoundManager::play keep a copy of each, so that GCC inlines them into
    // their callers late, as retail does.
    explicit __attribute__((used)) Handle(long long id) : id(id), unknown16(0), unknown20(0), unknown24(0), unknown28(0), unknown32(0) {}
    virtual ~Handle();

protected:
    long long id;
    int unknown16;
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
};

class EmitterHandle : public Handle {
public:
    EmitterHandle() : Handle(-1) {}
    EmitterHandle& operator=(const EmitterHandle& other);
    virtual ~EmitterHandle();

private:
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
    __attribute__((used)) vox::EmitterHandle play(const char* name)
    {
        if (isSuspended())
            return vox::EmitterHandle();
        StartingSound starting(this);
        return playEx(name, 0, false, 1.0f, 0.0f, true, 1.0f, 0);
    }
    __attribute__((used)) vox::EmitterHandle play(const char* name, const Vector3& position)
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
        explicit StartingSound(SoundManager* manager) : manager(manager) { manager->playingMenuSound = true; }
        ~StartingSound() { manager->playingMenuSound = false; }

    private:
        SoundManager* manager;
    };

    unsigned char unknown0[316];
    bool playingMenuSound; // Name inferred.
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
    static WeaponManager* getInstance();
    bool areAmmoUnlimited(WeaponInfos& infos) const;
    int getAmmo(int ammoType, WeaponInfos& infos);
    void subAmmo(int ammoType, int count, WeaponInfos& infos);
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

class BulletTraceManager {
public:
    enum eImpactSize { ImpactSmall, ImpactLarge };

    void PlayBulletTrace(const Vector3& start, const Vector3& target, bool showImpact, const Vector3& normal, float width,
                         eImpactSize size);
};

class GS3DStuff {
public:
    static BulletTraceManager* GetBulletManager();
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

class Weapon;

// What a type of objects is; the names are inferred.
struct ObjectTypeInfo {
    enum { CHARACTER = 2 };

    unsigned char unknown0[24];
    unsigned long long flags;  // +24
    bool vehicle;              // +32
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

    bool TestRay(const Vector3& start, Vector3 end, bool unknown1, bool unknown2, bool unknown3, bool unknown4,
                 Vector3* hitPoint, Vector3* hitNormal, b2Fixture** hitFixture, int* unknown5);
    ISceneNode* getSceneNode() const { return sceneNode.get(); }
    int GetMetatype() const { return metatype; }
    // The name is inferred: the two guns that turn with their vehicle.
    bool isFixedGun() const { return GetMetatype() == 493 || GetMetatype() == 494; }
    bool isCharacter() const { return typeInfo->flags & ObjectTypeInfo::CHARACTER; }
    bool isVehicle() const { return typeInfo->vehicle; }

protected:
    enum { FLAG_VISIBLE = 2 };

    unsigned int objectFlags;    // +8
    unsigned char unknown12[24];
    SceneNodePointer sceneNode;  // +36
    unsigned char unknown40[36];
    ObjectTypeInfo* typeInfo;    // +76
    int metatype;                // +80
    unsigned char unknown84[28];
};

namespace Data {
struct AnimationSet {
    unsigned char unknown0[16];
};
}

class AnimationManager {
public:
    AnimationManager();
    void init();
    static AnimationManager* getInstance()
    {
        if (!s_animMgr) {
            s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager;
            s_animMgr->init();
        }
        return s_animMgr;
    }
    void switchAnimation(Data::AnimationSet& set, int animation, const Data::AnimationSet& source, int sourceAnimation) const;

private:
    static AnimationManager* s_animMgr;

    unsigned char unknown0[76];
};

class Vehicle : public LevelObject {
public:
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void slot87();
    virtual void slot88();
    virtual void slot89();
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96();
    virtual void slot97();
    virtual void slot98();
    virtual void slot99();
    virtual void slot100();
    virtual void slot101();
    virtual void slot102();
    virtual void slot103();
    virtual void slot104();
    virtual void slot105();
    virtual void slot106();
    virtual void setCollisionParams(Vector3 impulse, Vector3 direction, int unknown, Vehicle* other);
    virtual int mustProcessCollision() const;
    virtual void collision(float force);

    LevelObject* getTurret() const { return turret; }

private:
    unsigned char unknown112[756];
    LevelObject* turret;  // +868, name inferred
};

class Character : public LevelObject {
public:
    virtual void slot65(); virtual void slot66(); virtual void slot67(); virtual void slot68(); virtual void slot69();
    virtual void slot70(); virtual void slot71(); virtual void slot72(); virtual void slot73(); virtual void slot74();
    virtual void slot75(); virtual void slot76(); virtual void slot77(); virtual void slot78(); virtual void slot79();
    virtual Vehicle* getVehicle() const;

    virtual bool isCovered() const;
    virtual void slot82(); virtual void slot83(); virtual void slot84(); virtual void slot85();
    virtual void slot86(); virtual void slot87(); virtual void slot88();
    virtual Weapon* getWeapon() const;
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96();
    virtual bool isInSnipingHUD() const;

    bool isCurrentPlayer() const;
    bool isInAVehicle() const { return vehicle && hasState(STATE_IN_VEHICLE); }
    WeaponInfos* getWeaponInfos() const { return weaponInfos; }
    vox::EmitterHandle& getShootEmitter() { return shootEmitter; }

    void debugWeaponAdd(Vector3 start, Vector3 end, LevelObject* object);
    void triggerBloodSplash(const Vector3& position, const Vector3& direction);

    static bool b_isBloodOn;

    enum { STATE_IN_VEHICLE = 256, STATE_400 = 0x400, STATE_800000 = 0x800000 };
    bool hasState(unsigned long long mask) const { return (states & mask) == mask; }

    Data::AnimationSet animations;  // +112
    unsigned char unknown128[956];
    ISceneNode* headNode;           // +1084
    unsigned char unknown1088[4];
    ISceneNode* bodyNode;           // +1092
    unsigned char unknown1096[268];
    bool isInCover;                 // +1364
    unsigned char unknown1365[427];
    WeaponInfos* weaponInfos;     // +1792
    unsigned char unknown1796[54];
    bool debugWeapons;            // +1850
    unsigned char unknown1851[329];
    Vehicle *vehicle;
    unsigned char unknown2184[48];
    unsigned long long states;    // +2232
    unsigned char unknown2240[160];
    LevelObject* target;          // +2400
    unsigned char unknown2404[200];
    float spread;                 // +2604
    float spreadFactor;           // +2608
    float crouchedSpread;         // +2612
    unsigned char unknown2616[64];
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
    void setLauncher(Character* character, LevelObject* target);
    void launch(Vector3 direction, Vector3 position, float range);

private:
    unsigned char unknown112[16];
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
    LevelObject *attacker; // Name inferred.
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

class Camera {
public:
    virtual ~Camera();
    virtual const Vector3& getPosition() const;
    virtual Vector3 getLookAt() const;
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual Vector3 getFacing() const;
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
};

class CameraManager {
public:
    Camera* getCamera() const { return camera; }
    static CameraManager* getInstance();
    const Vector3& getPosition() const;
    Vector3 getLookAt() const;

private:
    unsigned char unknown0[28];
    Camera* camera;  // +28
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
    void shoot(Character* shooter, Vector3 position, Vector3 direction);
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
        FLAG_LARGE_IMPACT = 0x400,
        FLAG_NOT_USEABLE_BY_PLAYER = 0x800,
        FLAG_SAFE = 0x1000
    };

    static const glf::Rtti sRtti;

    static Vector3 getFrontOf(const ISceneNode* node)
    {
        const glitch::core::CMatrix4<float>& matrix = node->getAbsoluteTransformation();
        return -Vector3(matrix[4], matrix[5], matrix[6]);
    }

    unsigned char unknown112[16];
    int weaponType;                // +128
    int weaponClass;               // +132
    int clipSize;                  // +136
    int maxAmmo;                   // +140
    int bonusMaxAmmo;              // +144
    float traceWidth;              // +148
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
    int bulletCount;               // +192
    int damage;                    // +196
    int shootFrequency;            // +200
    int dryShootFrequency;         // +204
    int ammoType;                  // +208
    unsigned int weaponFlags;      // +212
    int damageType;                // +216
    int bonusDamage;               // +220
    int unknown224[2];
    int bonusMeleeDamage; // Name inferred.
    int meleeRange; // Name inferred.
    int meleeSnapDistance;         // +240
    unsigned int lastShotTime;     // +244
    int unknown248;
    unsigned int lastThrowTime; // Name inferred.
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
    glitch::scene::ITimelineController *flashController; // Name inferred.
    SceneNodePointer secondNode;        // +352
    glitch::scene::ITimelineController *secondFlashController; // Name inferred.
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
};

// A random number from -1 to 1 in steps of 0.01.
#define RANDOM_SPREAD(factor) ((factor) * (lrand48() % 201 - 100) * 0.01f)

void Weapon::shoot(Character* shooter, Vector3 position, Vector3 direction)
{
    bool mounted = false;
    if (shooter->isInAVehicle()) {
        if (shooter->getVehicle()->getTurret())
            mounted = true;
        else if (shooter->hasState(Character::STATE_400))
            position = shooter->getVehicle()->GetPosition();
    }
    if (!mounted) {
        WeaponManager::getInstance()->subAmmo(getAmmoType(), 1, *shooter->getWeaponInfos());
        if (!isGrenade())
            --clip;
    }

    for (int i = 0; i < bulletCount; ++i) {
        Vector3 shot(0.0f, 0.0f, 0.0f);
        if (shooter->isInSnipingHUD()) {
            position = CameraManager::getInstance()->getPosition();
            shot = CameraManager::getInstance()->getLookAt();
            shot = shot - position;
        } else {
            if (shooter->target) {
                Vector3 aim;
                if (shooter->target->isCharacter()) {
                    if (static_cast<Character*>(shooter->target)->isInAVehicle()) {
                        direction = static_cast<Character*>(shooter->target)->getVehicle()->GetPosition();
                        aim = static_cast<Character*>(shooter->target)->getVehicle()->GetPosition();
                        direction.Z += 100.0f;
                        aim.Z += 100.0f;
                    } else if (static_cast<Character*>(shooter->target)->isInCover) {
                        direction = static_cast<Character*>(shooter->target)->headNode->getAbsolutePosition();
                        aim = static_cast<Character*>(shooter->target)->headNode->getAbsolutePosition();
                    } else {
                        direction = static_cast<Character*>(shooter->target)->bodyNode->getAbsolutePosition();
                        aim = static_cast<Character*>(shooter->target)->bodyNode->getAbsolutePosition();
                    }
                } else {
                    direction = shooter->target->GetPosition();
                    aim = shooter->target->GetPosition();
                    if (shooter->target->isVehicle()) {
                        direction.Z += 100.0f;
                        aim.Z += 100.0f;
                    }
                }
                aim -= position;
                const float cosine = aim.dotProduct(direction) / (aim.getLength() * direction.getLength());
                // Retail computes this angle and does not use it.
                acos(glitch::core::clamp(cosine, -1.0f, 1.0f));
                direction -= position;
                direction.expandedNormalize();
                if (shooter->hasState(Character::STATE_IN_VEHICLE) && shooter->hasState(Character::STATE_800000)) {
                    Vehicle* const vehicle = shooter->getVehicle();
                    LevelObject* const turret = vehicle->getTurret();
                    if (turret && turret->isFixedGun()) {
                        const Vector3 front = vehicle->GetFront();
                        Vector3 rotation;
                        turret->getSceneNode()->getRotation().toEulerDegree(rotation);
                        const float heading = atan2(front.X, -front.Y);
                        const float aimHeading = atan2(direction.X, -direction.Y);
                        const float angle = heading + rotation.Z * 0.017453292f;
                        float difference = angle - aimHeading;
                        while (difference > 3.1415927f)
                            difference -= 6.2831855f;
                        while (difference < -3.1415927f)
                            difference += 6.2831855f;
                        if (abs(static_cast<int>(difference)) > 0.1f) {
                            const float height = direction.Z;
                            direction.set(sin(angle) * (1.0f - height), -cos(angle) * (1.0f - height), height);
                            direction.normalize();
                        }
                    }
                }
            } else if (!mounted) {
                direction = CameraManager::getInstance()->getCamera()->getFacing();
            }

            float minimum = minCone;
            float maximum = maxCone;
            if (shooter->isCurrentPlayer()) {
                minimum = g_minCone;
                maximum = g_maxCone;
            }
            if (minimum == 0.0f && maximum == 0.0f) {
                shot = direction;
            } else {
                const float spread =
                    (shooter->isCovered() ? shooter->crouchedSpread : shooter->spread) * shooter->spreadFactor;
                cone = (minimum + (maximum - minimum) * coneFactor) * spread;
                const float horizontal = RANDOM_SPREAD(cone * 0.5f * 0.017453292f);
                const float vertical = RANDOM_SPREAD(3.1415927f);
                glitch::core::quaternion yaw;
                yaw.fromAngleAxis(horizontal, Vector3(0.0f, 0.0f, 1.0f));
                glitch::core::quaternion roll;
                roll.fromAngleAxis(vertical, Vector3(direction));
                shot = yaw * roll * direction;
                shot.expandedNormalize();
            }
            registerShot();
        }

        if (isProjectile()) {
            if (isGrenade()) {
                hide();
                objectFlags &= ~FLAG_VISIBLE;
            }
            projectile->setLauncher(shooter, shooter->target);
            projectile->launch(shot, getWeaponShootStart(), getRange());
            projectile = 0;
            if (shooter->debugWeapons)
                shooter->debugWeaponAdd(getWeaponShootStart(), getWeaponShootStart() + shot * 5000.0f, 0);
        } else if (weaponType == 32) {
            AOEDamage(shooter, shooter->GetPosition(), shooter->GetFront(), shooter->getWeapon()->getRange(),
                      shooter->getWeapon()->getAngle(), shooter->getWeapon()->getDamage());
        } else {
            Vector3 hitPosition(0.0f, 0.0f, 0.0f);
            Vector3 hitNormal(0.0f, 0.0f, 0.0f);
            shot.expandedNormalize();
            b2Fixture* fixture = 0;
            const bool hit = !shooter->TestRay(position, shot * static_cast<float>(getRange()), true, true, false, true,
                                               &hitPosition, &hitNormal, &fixture, 0);
            LevelObject* const object =
                fixture && fixture->GetBody()->getUserData() ? *fixture->GetBody()->getUserData() : 0;
            if (hit)
                shot = hitPosition;
            else
                shot = position + shot * 7500.0f;
            const BulletTraceManager::eImpactSize impactSize =
                weaponFlags & FLAG_LARGE_IMPACT ? BulletTraceManager::ImpactLarge : BulletTraceManager::ImpactSmall;
            if (getWeaponType() != 18)
                GS3DStuff::GetBulletManager()->PlayBulletTrace(position, shot, hit, hitNormal, traceWidth, impactSize);
            if (shooter->debugWeapons)
                shooter->debugWeaponAdd(position, shot, object);
            if (object) {
                const int damaged = object->applyDamage(getDamage(), damageType, shooter, metatype);
                if (object->isCharacter() && damaged) {
                    Character* const character = static_cast<Character*>(object);
                    const int type = getWeaponType();
                    int animation;
                    if (type == 19 || type == 20 || type == 21 || type == 31) {
                        glitch::core::quaternion rotation = shooter->GetRotation();
                        const float side = hitNormal.dotProduct(character->GetFront());
                        if (glitch::core::clamp(side, -1.0f, 1.0f) < 0.0f) {
                            animation = getWeaponDeathAnimation(true);
                        } else {
                            animation = getWeaponDeathAnimation(false);
                            rotation *= glitch::core::quaternion(0.0f, 0.0f, 3.1415927f);
                        }
                        character->SetRotation(rotation);
                    } else {
                        animation = getWeaponDeathAnimation(false);
                    }
                    AnimationManager::getInstance()->switchAnimation(character->animations, 64, character->animations,
                                                                    animation);
                    if (Character::b_isBloodOn)
                        character->triggerBloodSplash(hitPosition, hitNormal);
                    if (character->isCurrentPlayer())
                        SoundManager::expandedInstance()->play("env_impact_bullet_body");
                    else
                        SoundManager::expandedInstance()->play("env_npc_impact_bullet_body", character->GetPosition());
                } else if (object->isVehicle() && impactSize == BulletTraceManager::ImpactLarge) {
                    Vehicle* const vehicle = static_cast<Vehicle*>(object);
                    const Vector3 path = (shot - position).expandedNormalize();
                    const float mass = fixture->GetBody()->GetMass();
                    if (mass > 0.0f) {
                        vehicle->setCollisionParams(
                            path * (getWeaponType() == 19 || getWeaponType() == 20 ? 0.5f : 1.0f) * 50000.0f / mass,
                            path, -2, 0);
                        vehicle->collision(0.0f);
                    }
                    b2Vec2 push(path.X, path.Y);
                    push.Normalize();
                    fixture->GetBody()->ApplyForce(50000.0f * push,
                                                   b2Vec2(hitPosition.X / 100.0f, hitPosition.Y / 100.0f));
                }
            }
        }
    }

    if (shooter->isInSnipingHUD())
        CameraManager::getInstance()->getCamera()->slot16();
    lastShotTime = Application::s_application->getDevice()->timer->getTime();
    if (Player::s_player != shooter
        || ((clip >= 0 || getWeaponType() == 33 || getWeaponType() == 34) && !isGrenade())) {
        playShootSound(shooter);
    } else if (Player::s_player == shooter && clip <= 0) {
        Vector3 soundPosition;
        if (shooter->isInAVehicle())
            soundPosition = shooter->getVehicle()->GetPosition();
        else
            soundPosition = GetPosition();
        stopShootSound(soundPosition, shooter);
    }
}
