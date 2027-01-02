#ifndef RIO_VEHICLES_AIRPLANE_H
#define RIO_VEHICLES_AIRPLANE_H

// The parts of Vehicle that Airplane uses, after vehicles/Helicopter.h of this project. The offsets and the order
// of the virtual functions come from the Rio library. Members called unknown_*
// and virtual functions called unknownSlot* have no name evidence.
typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);

// The atomic helpers of libstdc++; retail keeps them unnamed.
int exchangeAndAdd(volatile int *value, int amount);
void atomicAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
};

namespace __gnu_cxx {
template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

template <class Pointer, class Container>
inline bool operator==(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() == right.base();
}
}

// The parts of the libstdc++ 4.4.3 containers used here, with the library's
// member names where retail exports them.
namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        T *text() { return reinterpret_cast<T *>(this + 1); }
        T *grab(const Allocator &allocator)
        {
            if (references < 0)
                return _M_clone(allocator, 0);
            if (__builtin_expect(this != &empty(), false))
                atomicAdd(&references, 1);
            return text();
        }
        void dispose()
        {
            if (__builtin_expect(this != &empty(), false) && exchangeAndAdd(&references, -1) <= 0)
                CustomFree(this, 0);
        }
        T *_M_clone(const Allocator &allocator, size_t extra);
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const basic_string &other);
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->dispose(); }
    basic_string &operator=(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator;
            T *text = other.rep()->grab(allocator);
            rep()->dispose();
            data = text;
        }
        return *this;
    }
    const T *c_str() const { return data; }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

// The storage has its own destructor, as in libstdc++.
template <class T> struct _Vector_base {
    _Vector_base() : first(0), last(0), limit(0) {}
    ~_Vector_base()
    {
        if (first)
            CustomFree(first, 0);
    }

    T *first;
    T *last;
    T *limit;
};

template <class T, class Allocator = GameAllocator<T> > class vector : private _Vector_base<T> {
    using _Vector_base<T>::first;
    using _Vector_base<T>::last;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    ~vector() { destroy(first, last); }
    T &operator[](size_t index) { return first[index]; }

private:
    static void destroy(T *from, T *to)
    {
        for (; from != to; ++from)
            from->~T();
    }

public:
    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

void operator delete(void *memory);

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void *operator new[](size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

struct Rtti;
class DataStream {
public:
    void ReadString(String &text);
    int ReadInt();
    bool ReadBoolean();
};
class Box2DUserInfo;
class LevelObject;
class Vehicle;

extern "C" float sqrtf(float value);
extern "C" float sinf(float value);
extern "C" float cosf(float value);
extern "C" double atan2(double y, double x);
extern "C" double acos(double value);
extern "C" float acosf(float value);
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {
class IReferenceCountedBase {
public:
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }
    int release() const { return __sync_sub_and_fetch(&referenceCount, 1); } // the name is inferred

private:
    mutable int referenceCount;
};
class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void drop() const
    {
        if (release() == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
// Only Airplane::CreateBody copies pointers by reference count here. The material class has no declared base yet.
#ifdef COPY_COUNTS_REFERENCES
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
#endif
    void swap(T *&other)
    {
        T *const previous = px;
        px = other;
        other = previous;
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    // The boolean conversion of Boost: a pointer to the member, or a null member pointer.
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
namespace core {
template <class T> inline T clamp(T value, T low, T high)
{
    return value > high ? high : (value < low ? low : value);
}

template <class T> inline const T &max_(const T &a, const T &b) { return a < b ? b : a; }

template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d &operator*=(T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    vector3d operator/(T divisor) const
    {
        vector3d result(*this);
        result /= divisor;
        return result;
    }
    vector3d operator*(T factor) const
    {
        vector3d result(*this);
        result *= factor;
        return result;
    }
    bool equals(const vector3d &other, T tolerance = 0.000001f) const
    {
        return X + tolerance >= other.X && X - tolerance <= other.X && Y + tolerance >= other.Y
            && Y - tolerance <= other.Y && Z + tolerance >= other.Z && Z - tolerance <= other.Z;
    }
    vector3d &operator/=(T divisor)
    {
        const T factor = 1.0f / divisor;
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    vector3d &normalize();
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator-(const vector3d &other) const
    {
        vector3d result(*this);
        result -= other;
        return result;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
#ifdef VECTOR_DISTANCE_OUT_OF_LINE
    T getDistanceFrom(const vector3d &other) const { return (*this - other).getLength(); }
#else
    T getDistanceFrom(const vector3d &other) const
    {
        const vector3d difference(X - other.X, Y - other.Y, Z - other.Z);
        return sqrtf(difference.X * difference.X + difference.Y * difference.Y + difference.Z * difference.Z);
    }
#endif
    vector3d &invert()
    {
        X = -X;
        Y = -Y;
        Z = -Z;
        return *this;
    }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X;
    T Y;
    T Z;
};

#ifdef VECTOR_DIVISION_OUT_OF_LINE // retail calls these functions in Airplane::stepPhysic
template <> vector3d<float> &vector3d<float>::operator/=(float divisor);
template <> float vector3d<float>::getLength() const;
#endif

#ifdef VECTOR_DISTANCE_OUT_OF_LINE // retail calls these functions in Jetpack::stepPhysic and expands them elsewhere
template <> vector3d<float> vector3d<float>::operator-(const vector3d<float> &other) const;
template <> float vector3d<float>::getLength() const;
#endif

template <class T> struct CMatrix4 {
    void rotateVect(vector3d<T> &out, const vector3d<T> &in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    void transformVect(vector3d<T> &out, const vector3d<T> &in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8] + M[12];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9] + M[13];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10] + M[14];
    }
    vector3d<T> getUp() const { return vector3d<T>(M[8], M[9], M[10]); } // the name is inferred

    T M[16];
};
typedef CMatrix4<float> matrix4;

struct aabbox3d {
    vector3d<float> MinEdge;
    vector3d<float> MaxEdge;
};

struct quaternion {
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion &set(float x, float y, float z);
    quaternion(const vector3d<float> &angles) { set(angles.X, angles.Y, angles.Z); }
    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis);
    quaternion &set(float x, float y, float z, float w)
    {
        X = x;
        Y = y;
        Z = z;
        W = w;
        return *this;
    }
    // The same as fromAngleAxis, which one function has expanded.
    quaternion &setAngleAxis(float angle, const vector3d<float> &axis)
    {
        const float half = 0.5f * angle;
        const float sine = sinf(half);
        return set(sine * axis.X, sine * axis.Y, sine * axis.Z, cosf(half));
    }
    quaternion operator*(const quaternion &other) const;
    quaternion &rotationFromTo(const vector3d<float> &from, const vector3d<float> &to);
    vector3d<float> operator*(const vector3d<float> &vector) const;
    quaternion &operator*=(float factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        W *= factor;
        return *this;
    }
    quaternion &normalize()
    {
        const float length = X * X + Y * Y + Z * Z + W * W;
        if (length == 0.0f)
            return *this;
        return *this *= 1.0f / sqrtf(length);
    }
    quaternion &slerp(quaternion from, quaternion to, float time);
    void toEulerDegree(vector3d<float> &euler) const;
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    float X;
    float Y;
    float Z;
    float W;
};
}

namespace scene {
class ISceneNodeAnimator;
class IMesh : public IReferenceCounted {
public:
    virtual ~IMesh();
};

// The nodes of the library's list.
struct AnimatorList {
    struct Node {
        Node *next;
        Node *previous;
        boost::intrusive_ptr<ISceneNodeAnimator> data;
    };

    const boost::intrusive_ptr<ISceneNodeAnimator> &front() const { return first->data; }

    class const_iterator {
    public:
        const_iterator(const Node *node) : node(node) {}
        const boost::intrusive_ptr<ISceneNodeAnimator> &operator*() const { return node->data; }
        bool operator!=(const const_iterator &other) const { return node != other.node; }

    private:
        const Node *node;
    };

    const_iterator begin() const { return const_iterator(first); }
    const_iterator end() const { return const_iterator(reinterpret_cast<const Node *>(this)); }

    Node *first;
    Node *last;
};

class ISceneNode;

// An intrusive_ptr<ISceneNode> whose functions retail expands where a node gets a child, and whose destructor it
// expands for the wing points of an airplane.
class ChildReference {
public:
    ChildReference() : px(0) {}
    ChildReference &operator=(const boost::intrusive_ptr<ISceneNode> &other)
    {
        boost::intrusive_ptr<ISceneNode>(other).swap(px);
        return *this;
    }
    ISceneNode *get() const { return px; }
    ISceneNode *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      "T* boost::intrusive_ptr<T>::operator->() const [with T = glitch::scene::ISceneNode]", "px != 0");
        return px;
    }
    typedef ISceneNode *ChildReference::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &ChildReference::px; }
    bool operator!() const { return px == 0; }
    inline ChildReference(ISceneNode *node);
    inline ~ChildReference();

private:
    ISceneNode *px;
};

class ISceneNode : public virtual IReferenceCounted {
public:
    void updateAbsolutePosition(bool recursive);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *name);
    const AnimatorList &getAnimators() const;
    core::vector3d<float> getAbsolutePosition() const;

    virtual ~ISceneNode();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual const core::aabbox3d &getBoundingBox() const;
    virtual void unknownSlot48();
    virtual void unknownSlot4c();
    virtual const core::matrix4 &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual void unknownSlot58();
    virtual void unknownSlot5c();
    virtual void unknownSlot60();
    virtual void unknownSlot64();
    virtual void unknownSlot68();
    virtual void unknownSlot6c();
    virtual void addChild(const ChildReference &child);
    virtual void unknownSlot74();
    virtual void unknownSlot78();
    virtual void unknownSlot7c();
    virtual void unknownSlot80();
    virtual void unknownSlot84();
    virtual void unknownSlot88();
    virtual void unknownSlot8c();
    virtual void unknownSlot90();
    virtual void unknownSlot94();
    virtual void setScale(const core::vector3d<float> &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(const core::vector3d<float> &position);
    virtual void unknownSlotac();
    virtual void unknownSlotb0();
    virtual void unknownSlotb4();
    virtual void unknownSlotb8();
    virtual void unknownSlotbc();
    virtual void unknownSlotc0();
    virtual void unknownSlotc4();
    virtual void unknownSlotc8();
    virtual void unknownSlotcc();
    virtual void unknownSlotd0();
    virtual void unknownSlotd4();
    virtual void unknownSlotd8();
    virtual void unknownSlotdc();
    virtual void unknownSlote0();
    virtual void unknownSlote4();
    virtual void unknownSlote8();
    virtual void unknownSlotec();
    virtual void unknownSlotf0();
    virtual void unknownSlotf4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};

inline ChildReference::ChildReference(ISceneNode *node) : px(node)
{
    if (px)
        intrusive_ptr_add_ref(px);
}

inline ChildReference::~ChildReference()
{
    if (px)
        static_cast<const IReferenceCounted *>(px)->drop();
}
}
}

typedef glitch::core::vector3d<float> vector3df;

// Airplane::UpdatePhysic keeps the separate copies of three inline functions. The compiler then
// weighs their calls by frequency, which the partial expansion in the original needs.
#ifndef AIRPLANE_KEEP_COPY
#define AIRPLANE_KEEP_COPY
#endif

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }

    float Length() const { return sqrtf(x * x + y * y); }
    float LengthSquared() const { return x * x + y * y; }
    float Normalize();
    void operator*=(float factor)
    {
        x *= factor;
        y *= factor;
    }
    void operator+=(const b2Vec2 &other)
    {
        x += other.x;
        y += other.y;
    }

    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x + b.x, a.y + b.y); }
inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 operator*(float s, const b2Vec2 &a) { return b2Vec2(s * a.x, s * a.y); }
inline b2Vec2 operator-(const b2Vec2 &a) { return b2Vec2(-a.x, -a.y); }
inline float b2Dot(const b2Vec2 &a, const b2Vec2 &b) { return a.x * b.x + a.y * b.y; }
inline b2Vec2 b2Cross(float s, const b2Vec2 &a) { return b2Vec2(-s * a.y, s * a.x); }

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

inline b2Vec2 b2Mul(const b2Mat22 &A, const b2Vec2 &v)
{
    return b2Vec2(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
}

class b2Fixture;

class b2Shape {
public:
    b2Shape() { type = -1; } // unknown shape
    virtual ~b2Shape() {}

    int type;
    float radius;
};

class b2CircleShape : public b2Shape {
public:
    b2CircleShape()
    {
        type = 0;
        radius = 0.0f;
        position.Set(0.0f, 0.0f);
    }
    virtual b2Shape *Clone(void *allocator) const;

    b2Vec2 position;
    b2Vec2 height; // not part of the public Box2D release; the name is inferred
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2FixtureDef {
public:
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 0x0001;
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
    b2FilterData filter;
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

class b2Body {
public:
#ifdef BODY_VELOCITY_OUT_OF_LINE // retail calls this function in Jetpack::UpdatePhysic
    void SetLinearVelocity(const b2Vec2 &velocity);
#else
    AIRPLANE_KEEP_COPY void SetLinearVelocity(const b2Vec2 &velocity)
    {
        if (type == 0)
            return;
        if (b2Dot(velocity, velocity) > 0.0f)
            WakeUp();
        linearVelocity = velocity;
    }
#endif
    AIRPLANE_KEEP_COPY void SetAngularVelocity(float velocity)
    {
        if (type == 0)
            return;
        if (velocity * velocity > 0.0f)
            WakeUp();
        angularVelocity = velocity;
    }
    int GetType() const { return type; }
    void WakeUp(); // unnamed in retail, the name comes from Box2D
    void ApplyLinearImpulse(const b2Vec2 &impulse, const b2Vec2 &point);
    float GetAngularVelocity() const { return angularVelocity; }
    const b2Mat22 &GetRotation() const { return rotation; }
    void SetActive(bool active);
    void SetTransformZ(float z, const float *axis);
    void SetTransform(const b2Vec2 &position, float angle);
    void ApplyForce(const b2Vec2 &force, const b2Vec2 &point);
    float GetMass() const { return mass; }

    const b2Vec2 &GetLinearVelocity() const { return linearVelocity; }
    const b2Vec2 &GetPosition() const { return position; }
    float GetAngle() const { return angle; }
    AIRPLANE_KEEP_COPY b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2 &point) const
    {
        return linearVelocity + b2Cross(angularVelocity, point - center);
    }
    b2Fixture *CreateFixture(const b2FixtureDef *definition);
    void ResetMassData();
    void SetMassData(const b2MassData *data);
    void SetUserData(void *data) { userData = data; }
    void *GetUserData() const { return userData; }

private:
    enum { AWAKE = 0x400 };

    int type; // 0 is a static body
    unsigned short flags;
    unsigned char unknown_06[6];
    b2Vec2 position;
    b2Mat22 rotation;
    unsigned char unknown_24[32];
    b2Vec2 center;
    unsigned char unknown_4c[4];
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    unsigned char unknown_60[40];
    float mass;
    unsigned char unknown_8c[20];
    float sleepTime;
    void *userData;
};

namespace glitch {
namespace collada {
class CColladaFactory;
}
}

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void manage(int pool, LevelObject *object, int unknown);
    bool drop(int pool, glitch::scene::ISceneNode *node);
    glitch::scene::ISceneNode *grab(int pool, LevelObject *object, int unknown, void ***parts, bool unknown2);
    int findOrCreatePool(const char *file, int count, glitch::collada::CColladaFactory *factory);
};

namespace Structs {
struct Vehicle {
    Vehicle() {}
    ~Vehicle();
    void Read(DataStream &stream);

    int unknown_000;
    String unknown_004;
    int unknown_008;
    std::vector<int> unknown_00c;
    int unknown_018[4];
    String unknown_028;
    int unknown_02c;
    String unknown_030;
    String unknown_034;
    int unknown_038[25];
    std::vector<int> unknown_09c;
    int unknown_0a8[11];
    String unknown_0d4;
    int unknown_0d8[11];
    String unknown_104;
    int unknown_108[3];
    bool unknown_114;
    int unknown_118[3];
    String unknown_124;
    int unknown_128[16];
};

struct Airplane : Vehicle {
    void Read(DataStream &stream)
    {
        Vehicle::Read(stream);
        unknown_168 = stream.ReadBoolean();
        unknown_16c = stream.ReadInt();
        unknown_170 = stream.ReadInt();
        stream.ReadString(waterImpactSound);
        stream.ReadString(impactSound);
        unknown_17c = stream.ReadInt();
    }

    bool unknown_168;
    int unknown_16c;
    int unknown_170;
    String waterImpactSound;
    String impactSound;
    int unknown_17c;
};
}

namespace vox {
struct HandleState {
    HandleState() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}

    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : private HandleState {
public:
    EmitterHandle() {}
    EmitterHandle(const EmitterHandle &other);
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);
};

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
    void Play(EmitterHandle &emitter, bool loop, float fadeIn);
};
}

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance();
    static SoundManager *createInstance() // the name is inferred
    {
        if (!s_soundManager) {
            vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }
    void resetEmitterHandle(vox::EmitterHandle &handle);
    float getVolume(vox::EmitterHandle &handle);
    void setVolume(vox::EmitterHandle &handle, float volume);
    void setInteractiveMusicState(vox::EmitterHandle &handle, const char *state);
    void stop(vox::EmitterHandle &handle, float fadeTime);
    bool isSoundPlaying(vox::EmitterHandle &handle);
    bool IsSoundPaused(vox::EmitterHandle &handle);
    float getSfxVolume() const;
    void setPitch(vox::EmitterHandle &handle, float pitch);
    void setSourcePos(vox::EmitterHandle &handle, const vector3df &position);
    static bool isSuspended();
    // The switch reproduces the block order of retail: an "if" moves the call of Play to the end of the function.
    void playEmitterAt(vox::EmitterHandle handle, const vector3df &position) // the name is inferred
    {
        switch (isSuspended()) {
        case false:
            break;
        default:
            return;
        }
        unknown_13c = true;
        vox::VoxEngine::GetVoxEngine().Play(handle, false, 0.0f);
        setSourcePos(handle, position);
        unknown_13c = false;
    }
    // Not named in retail.
    vox::EmitterHandle play(const char *name, int unknown, float fadeTime);
    vox::EmitterHandle getEmitter(const char *name, const vector3df *position);
    // Not named in retail.
    vox::EmitterHandle playAt(const char *name, const vector3df &position, int unknown, int priority, float fadeTime);

    static SoundManager *s_soundManager;

private:
    unsigned char unknown_000[316];
    bool unknown_13c;
    unsigned char unknown_13d[27];
};

namespace glitch {
namespace video {
class IVideoDriver;

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned char getTechniqueID(const char *name) const;
};

class CMaterial {
public:
    int referenceCount;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};
}

namespace collada {
class CRootSceneNode {
public:
    boost::intrusive_ptr<video::CMaterial> getMaterial(const char *name, video::IVideoDriver *driver);
};
}
}

namespace boost {
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

glitch::video::IVideoDriver *GetVideoDriver();

struct PhonePerf {
    unsigned char unknown_000[265];
    bool unknown_109;
};
extern PhonePerf *gPhonePerf;

namespace GS3DStuff {
extern float s_dt;
void SetAlpha(glitch::scene::ISceneNode *node, String material, float alpha);
}

class StoryManager {
public:
    static StoryManager *getInstance();

    unsigned int flags;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

class InGameTextLayout {
public:
    void showTutorial(int title, int text, int unknown);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *inGameText;
};

class CollisionMesh {
public:
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);
    void transform(const glitch::core::matrix4 &matrix);

    int unknown_00;
};

struct BoundingBox;

class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class INotifiable { // the name is inferred
public:
    virtual void notify(int event, LevelObject *sender);
};

class Character;
class TireSmoke;
class Trail;

class LevelObject : public ILevelObject, public INotifiable {
public:
    virtual const Rtti *GetRtti() const;
    virtual bool grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual bool setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual float getTargetingOffset() const;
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
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vector3df GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const vector3df &);
    virtual void SetRotation(const vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    bool isEnabled() const;
    bool hasNodePool() const;
    int getNodePoolID() const;
};

// The parts of a character that a vehicle uses for its driver.
class Character {
public:
    virtual void unknownSlot000();
    virtual void unknownSlot004();
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void unknownSlot03c();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void unknownSlot054();
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
    virtual vector3df GetPosition() const;
    virtual void unknownSlot070();
    virtual void unknownSlot074();
    virtual void unknownSlot078();
    virtual void unknownSlot07c();
    virtual void unknownSlot080();
    virtual void unknownSlot084();
    virtual void unknownSlot088();
    virtual void unknownSlot08c();
    virtual void unknownSlot090();
    virtual int getHealth() const;
    virtual void unknownSlot098();
    virtual void unknownSlot09c();
    virtual void unknownSlot0a0();
    virtual void unknownSlot0a4();
    virtual void unknownSlot0a8();
    virtual void unknownSlot0ac();
    virtual void unknownSlot0b0();
    virtual void unknownSlot0b4();
    virtual void unknownSlot0b8();
    virtual void unknownSlot0bc();
    virtual void unknownSlot0c0();
    virtual void unknownSlot0c4();
    virtual void unknownSlot0c8();
    virtual void unknownSlot0cc();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void unknownSlot0d4();
    virtual void unknownSlot0d8();
    virtual void unknownSlot0dc();
    virtual void unknownSlot0e0();
    virtual void unknownSlot0e4();
    virtual void unknownSlot0e8();
    virtual void unknownSlot0ec();
    virtual void unknownSlot0f0();
    virtual void unknownSlot0f4();
    virtual void unknownSlot0f8();
    virtual void unknownSlot0fc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
    virtual Vehicle *getVehicle();
    virtual void unknownSlot144();
    virtual void unknownSlot148();
    virtual void unknownSlot14c();
    virtual void unknownSlot150();
    virtual void unknownSlot154();
    virtual void unknownSlot158();
    virtual void unknownSlot15c();
    virtual void unknownSlot160();
    virtual void unknownSlot164();
    virtual void unknownSlot168();
    virtual void unknownSlot16c();
    virtual void unknownSlot170();
    virtual void unknownSlot174();
    virtual void unknownSlot178();
    virtual void unknownSlot17c();
    virtual void unknownSlot180();
    virtual void unknownSlot184();
    virtual void unknownSlot188();
    virtual void unknownSlot18c();
    virtual void unknownSlot190();
    virtual void unknownSlot194();
    virtual void unknownSlot198();
    virtual void unknownSlot19c();
    virtual void unknownSlot1a0();
    virtual void unknownSlot1a4();
    virtual void unknownSlot1a8();
    virtual void unknownSlot1ac();
    virtual void unknownSlot1b0();
    virtual void unknownSlot1b4();
    virtual void unknownSlot1b8();
    virtual void unknownSlot1bc();
    virtual void unknownSlot1c0();
    virtual void unknownSlot1c4();
    virtual void unknownSlot1c8();
    virtual void unknownSlot1cc();
    virtual void unknownSlot1d0();
    virtual void unknownSlot1d4();
    virtual void unknownSlot1d8();
    virtual void unknownSlot1dc();
    virtual void unknownSlot1e0();
    bool isCurrentPlayer() const;
    void jetpackLean(float angle, float vertical, float strength);

    unsigned char unknown_0004[32];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknown_0028[1704];
    int controlMode; // the name is inferred
    unsigned char unknown_06d4[484];
    unsigned long long stateFlags; // the name is inferred
};

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearVelocity.Set(0.0f, 0.0f);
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
        height.Set(0.0f, 0.0f);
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
    b2Vec2 height; // not part of the public Box2D release; the name is inferred
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float lowerHeight; // the last two names are inferred
    float upperHeight;
};

class b2QueryCallback {
public:
    virtual bool ReportFixture(void *fixture);
};

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
    void QueryAABB(b2QueryCallback *callback, const b2AABB &box) const;
};

class Box2DUserInfo {
public:
    explicit Box2DUserInfo(void *owner)
        : object(owner), minimumHeight(0.0f), maximumHeight(0.0f), unknown_0c(0), unknown_10(0)
    {
    }

    void *object;
    float minimumHeight;
    float maximumHeight;
    int unknown_0c;
    int unknown_10;
};

class PhysicInfo {
public:
    bool IsCurrentMaterialID(int material);

    int triangle; // the name is inferred, -1 when there is none
    unsigned char unknown_04[36];
    vector3df normal;
    unsigned char unknown_34[544];
    float ceiling; // the name is inferred
    vector3df ceilingNormal; // the name is inferred
    unsigned char unknown_264[4];
};

struct CSUpdateParameters {
    int mode;
    bool trigger;
    int rpm;
    int gear;
    float scale;
    int rpmCopyA;
    int rpmCopyB;
    int unknown_1c;
    int load;
};

class CarSounds {
public:
    void Update(CSUpdateParameters *parameters);
};

struct VehicleSoundSettings { // the name is inferred
    int unknown_00;
    int loadDuration;
    int unknown_08[5];
};

// Not exported; the name is inferred.
extern __attribute__((visibility("hidden"))) VehicleSoundSettings s_vehicleSoundSettings[8];

class PhysicAttributes {
public:
    PhysicAttributes(int count, b2Body *body, bool unknown);
    void SetIsOnGround(int index, bool onGround);
    float GetWaterHeight(const vector3df &position);

    static b2World *s_world;

    int id; // the name is inferred
    unsigned char unknown_004[40];
    bool blocked; // the name is inferred
    unsigned char unknown_02d[103];
    PhysicInfo *ground; // the object and then each wheel
    unsigned char unknown_098[8];

    float GetHeight(const vector3df &position, float size, int unknown, float limit);
    float GetHeightFrom(int unknown, float size, const vector3df &position, int index);
};

struct BoundingBox {
    vector3df getExtent() const { return MaxEdge - MinEdge; }

    vector3df MinEdge;
    vector3df MaxEdge;
};

struct TireTrail { // the name is inferred
    unsigned char unknown_00[68];
    bool restart;
};

struct VehicleWheel { // the name is inferred
    VehicleWheel()
        : node(0), unknown_04(0), unknown_08(false), position(0.0f, 0.0f, 0.0f), offset(0.0f, 0.0f, 0.0f),
          unknown_24(0.0f, 0.0f, 0.0f), speed(0.0f), onGround(false), unknown_38(0.0f, 0.0f, 0.0f), unknown_44(0),
          unknown_48(false), unknown_4c(0.0f)
    {
    }
    void reset()
    {
        node = 0;
        unknown_04 = 0;
        unknown_08 = false;
        position.X = 0.0f;
        position.Y = 0.0f;
        position.Z = 0.0f;
        offset.X = 0.0f;
        offset.Y = 0.0f;
        offset.Z = 0.0f;
        unknown_24.X = 0.0f;
        unknown_24.Y = 0.0f;
        unknown_24.Z = 0.0f;
        speed = 0.0f;
        onGround = false;
        unknown_38.Z = 0.0f;
        unknown_38.Y = 0.0f;
        unknown_38.X = 0.0f;
        unknown_44 = 0;
        unknown_48 = false;
        unknown_4c = 0.0f;
    }

    glitch::scene::ISceneNode *node;
    int unknown_04;
    bool unknown_08;
    vector3df position;
    vector3df offset;
    vector3df unknown_24;
    float speed;
    bool onGround; // the name is inferred
    vector3df unknown_38;
    TireTrail *unknown_44;
    bool unknown_48;
    float unknown_4c;
};

class Vehicle : public LevelObject {
public:
    Vehicle(bool unknown);

    struct LightNodeInfo {
        LightNodeInfo();
        void SetVisible(bool visible);
        void SetScene(glitch::scene::ISceneNode *scene);
        int pool; // the name is inferred
        unsigned char unknown_04[4];
        int unknown_08;
        unsigned char unknown_0c[8];
        int unknown_14;
        unsigned char unknown_18[24];
    };

    virtual const Rtti *GetRtti() const;
    virtual bool grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual bool setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getHighlightOffset() const;
    virtual void SetPosition(const vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual void hide(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void UpdateCarSounds();
    virtual void menuCleanup();
    virtual void crush(Vehicle *);
    virtual void Load(const Structs::Vehicle &);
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
    virtual void CreateWheels(Box2DUserInfo *);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual float GetTireGrip() const;
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual float turningRight() const;
    virtual float GetBraking();
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion();
    virtual void loadExplosion(char const *);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void UpdatePhysic(float);
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual Trail **getTrails() const;
    virtual TireSmoke **getTireSmoke() const;
    virtual void setCollisionParams(vector3df, vector3df, int, Vehicle *);
    virtual int mustProcessCollision() const;
    virtual void collision(float);
    virtual const char *getImpactSound(float, int, Vehicle *) const;
    virtual void respondToCollision(const glitch::core::vector3d<float> &, float);
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, Character const *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(Character const *);
    virtual void removeGlow();

    float _accelerateVelocity(float velocity, float target, float acceleration, float elapsed) const;
    bool isAirborne() const;
    bool isInWater() const;
    void accelerate(float amount);
    void resetPreviousPos();
    void _setYaw(float yaw);
    void enableSkinning(bool enabled);
    void enableBackfaceCulling(bool enabled);
    void toggleInterior(bool visible);
    float getTargetSpeed() const;
    void HandleLights(float elapsed);
    bool shouldLeaveWheelTrail() const;
    void _adjustEnginePitch(unsigned int gear);
    Character *getDriver() const { return driverCount > 0 ? drivers[0] : 0; } // the name is inferred
    bool hasDriver() const { return driverCount > 0 && drivers[0]; } // the name is inferred
    bool isDrivenByPlayer() const; // the name is inferred
    bool isDrivenBy(const Character *character) const { return character == getDriver(); }
    bool hasMovingWheel() const
    {
        for (int i = 0; i < wheelCount; ++i)
            if (wheels[i].speed != 0.0f)
                return true;
        return false;
    }

    unsigned int flags;
    unsigned char unknown_00c[24];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknown_028[4];
    PhysicAttributes *physicAttributes;
    unsigned char unknown_030[32];
    int vehicleType; // the name is inferred
    unsigned char unknown_054[60];
    float unknown_090;
    float unknown_094;
    float speed;
    glitch::scene::ISceneNode *collisionNode;
    CollisionMesh collisionMesh;
    unsigned char unknown_0a4[56];
    glitch::scene::ISceneNode *bodyNode; // the name is inferred
    glitch::scene::ISceneNode *shadowNode; // the name is inferred
    unsigned char unknown_0e4[16];
    float maxSpeed;
    unsigned char unknown_0f8[4];
    unsigned char unknown_0fc; // bit 0 blocks the stop condition
    unsigned char unknown_0fd[3];
    float driftAmount; // the name is inferred
    unsigned char unknown_104[16];
    vector3df transformedOffset; // the name is inferred
    unsigned char unknown_120[24];
    vector3df previousVelocity; // the name is inferred
    vector3df linearVelocity;
    void *unknown_150;
    void *unknown_154;
    unsigned char unknown_158[4];
    b2Vec2 driveForce; // the name is inferred
    unsigned char unknown_164[20];
    vector3df wheelCenter;
    b2Body *body;
    b2MassData massData;
    float steeringAngle;
    float groundHeight; // the name is inferred
    unsigned char unknown_1a0[12];
    float distanceSQ;
    float accelerationSQ;
    unsigned char unknown_1b4[272];
    int driveState;
    unsigned char unknown_2c8[8];
    float yawDegrees; // the name is inferred
    float pitchAngle; // the name is inferred
    float rollAngle;  // the name is inferred
    int wheelCount;
    VehicleWheel *wheels;
    unsigned char unknown_2e4[12];
    unsigned int mass;
    float skidThreshold; // the names up to waterOffset are inferred
    unsigned char unknown_2f8[8];
    float steeringLimit;
    unsigned char unknown_304[4];
    float driftRearGrip;
    unsigned char unknown_30c[8];
    float dragFactor;
    unsigned char unknown_318[8];
    float waterOffset;
    bool unknown_324;
    unsigned char unknown_325[3];
    float length;
    float width;
    unsigned char unknown_330[68];
    int unknown_374;
    unsigned char unknown_378[232];
    bool engineLoadFlag;
    unsigned char unknown_461[3];
    const char *softImpactSound;
    const char *mediumImpactSound;
    const char *hardImpactSound;
    unsigned char unknown_470[8];
    float suspensionUp; // the names are inferred
    float suspensionDown;
    unsigned char unknown_480[8];
    unsigned int unknown_488;
    unsigned char unknown_48c[8];
    float steeringSpeedFactor; // the names are inferred
    float steeringScale;
    unsigned char unknown_49c[76];
    int soundType; // the name is inferred
    unsigned char unknown_4ec[8];
    bool unknown_4f4;
    unsigned char unknown_4f5[23];
    bool unknown_50c;
    unsigned char unknown_50d[3];
    float unknown_510;
    unsigned char unknown_514[4];
    unsigned int soundFlags;
    unsigned char unknown_51c[8];
    float unknown_524;
    unsigned char unknown_528[4];
    float unknown_52c;
    int gear;
    unsigned char unknown_534[16];
    bool noLandingSound; // the name is inferred
    unsigned char unknown_545[9];
    bool unknown_54e;
    unsigned char unknown_54f[1];
    float thrust; // the name is inferred
    unsigned char unknown_554[25];
    bool unknown_56d;
    unsigned char unknown_56e[14];
    CarSounds *carSounds;
    CSUpdateParameters *carSoundParameters;
    unsigned char unknown_584[8];
    int rpm;
    int carSoundMode;
    bool carSoundTrigger;
    unsigned char unknown_595[3];
    int idleRpm;
    int rpmRange;
    unsigned char unknown_5a0[4];
    float enginePitchSpeed;
    float soundMaximumSpeed;
    unsigned char unknown_5ac[4];
    int load;
    int loadCountdown;
    float gearFloat;
    vector3df previousPosition; // the name is inferred
    unsigned char unknown_5c8[16];
    int maximumHealth; // the name is inferred
    int unknown_5dc;
    unsigned char unknown_5e0[226];
    bool isTransparent;
    unsigned char unknown_6c3[1];
    float spinAngle; // the name is inferred
    unsigned char unknown_6c8[8];
    bool unknown_6d0;
    unsigned char unknown_6d1[3];
    float unknown_6d4;
    unsigned char unknown_6d8[36];
    float capAngle; // the name is inferred
    unsigned char unknown_700[4];
    float heightOffset; // the name is inferred
    unsigned char unknown_708[137];
    bool unknown_791;
    unsigned char unknown_792[1];
    bool unknown_793;
    unsigned char unknown_794[60];
    int driverCount;
    unsigned char unknown_7d4[8];
    Character **drivers;
    bool unknown_7e0;
    unsigned char unknown_7e1[59];
};

class Application {
public:
    bool getPowerAConnected();

    static Application *s_application;
};

namespace glf {
class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

class Player : public Character {
public:
    void addDistanceTravelled(float distance, int vehicle);
    void driftFinished();

    static Player *s_player;
};

inline bool Vehicle::isDrivenByPlayer() const { return driverCount > 0 && drivers[0] == Player::s_player; }

extern bool isFlagPowerAOnAirplane;

class Airplane : public Vehicle {
public:
    Airplane(bool unknown);
#ifdef AIRPLANE_DEFINE_DESTRUCTOR // only Airplane.cpp emits it; an inline definition leaves out the unused base destructor, as retail does
    __attribute__((used, noinline)) virtual ~Airplane() {}
#else
    virtual ~Airplane();
#endif
    virtual const Rtti *GetRtti() const;
    virtual bool grabSceneNode(int, void ***, bool);
    virtual bool setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual int getProperty(int) const;
    virtual void WarmUp();
    virtual bool isAlive() const;
    virtual void Stop();
    virtual void init();
    virtual void UpdateCarSounds();
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual void spinWheels(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo *);
    virtual void ResetBodyPosition();
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual void _applyStopCondition();
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion();
    virtual void UpdatePhysic(float);
    virtual const char *getImpactSound(float, int, Vehicle *) const;
    virtual void respondToCollision(const glitch::core::vector3d<float> &, float);
    virtual void Load(const Structs::Airplane &);

    static Airplane *New(bool unknown);
    static Airplane *NewAndLoad(DataStream &stream, bool unknown);
    static Airplane *NewAndLoad(const Structs::Airplane &data, bool unknown);
    void tilt(float angle, float strength);
    void _updateWaterSound();

    bool isPointInB2Poly(const b2Vec2 *vertices, int count, const b2Vec2 &point);

    static const Rtti sRtti;
    static bool s_airplaneTutorial;

private:
    float unknown_81c;
    float unknown_820;
    float unknown_824;
    float unknown_828;
    float unknown_82c;
    float unknown_830;
    float unknown_834;
    int engineState; // the name is inferred
    float propellerSpeed; // the name is inferred
    vox::EmitterHandle emitter_840;
    vox::EmitterHandle emitter_868;
    vox::EmitterHandle emitter_890;
    vox::EmitterHandle emitter_8b8;
    vox::EmitterHandle emitter_8e0;
    vox::EmitterHandle emitter_908;
    vox::EmitterHandle waterEmitter; // the name is inferred
    bool unknown_958;
    glitch::scene::ISceneNode *propellerNode; // the name is inferred
    bool unknown_960;
    bool hasWaterSound; // the name is inferred
    bool unknown_962;
    String impactSound;
    String waterImpactSound;
    unsigned char unknown_96c[4];
};

#endif
