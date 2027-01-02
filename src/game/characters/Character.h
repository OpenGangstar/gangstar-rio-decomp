#ifndef GANGSTAR_RIO_CHARACTER_H
#define GANGSTAR_RIO_CHARACTER_H

typedef __SIZE_TYPE__ size_t;

// Partial reconstruction of the player and NPC class. Offsets come from the
// retail functions that access them; member names are inferred from those
// functions unless a retail symbol names them. unknown_XXX members hold their
// offset in hexadecimal.

class BoundingBox;

extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace std {
template <typename T, typename Allocator>
class vector;
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    intrusive_ptr<T> &operator=(T *pointer)
    {
        intrusive_ptr<T>(pointer).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr<T> &other)
    {
        T *old = px;
        px = other.px;
        other.px = old;
    }

    T *px;
};

}

extern "C" void *memmove(void *destination, const void *source, __SIZE_TYPE__ size);
extern "C" double cos(double value);
extern "C" double sin(double value);
extern "C" float cosf(float value);
extern "C" float sinf(float value);

namespace glitch {

class IUserData;

// Name unknown. That the count is a base of its own follows from the retail
// address arithmetic.
class ReferenceCount {
public:
    void grab() const { __sync_add_and_fetch(&value, 1); }

    mutable int value;
};

class IReferenceCounted : public ReferenceCount {
public:
    virtual ~IReferenceCounted();
    virtual void onLastRelease() const; // Name unknown.
};

#ifdef RELEASE_INLINED
inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (__sync_sub_and_fetch(&object->value, 1) == 0) {
        object->onLastRelease();
        delete object;
    }
}
#else
void intrusive_ptr_release(const IReferenceCounted *object);
#endif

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
#ifdef RETAIL_VECTOR_OPERATORS
    // The sum, difference and scaling follow the separate copies in retail
    // (0x3f4798, 0x3f4870 and 0x3f483c). Retail expands them in some places only.
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator+(const vector3d<T> &other) const
    {
        vector3d<T> result(*this);
        result += other;
        return result;
    }
    vector3d<T> operator-(const vector3d<T> &other) const
    {
        vector3d<T> result(*this);
        result -= other;
        return result;
    }
    vector3d<T> operator*(T scale) const
    {
        vector3d<T> result(*this);
        result *= scale;
        return result;
    }
    vector3d<T> &operator-=(const vector3d<T> &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
#else
    vector3d<T> operator-() const;
#ifdef VECTOR_SUM_OUT_OF_LINE
    vector3d<T> operator+(const vector3d<T> &other) const;
#else
    vector3d<T> operator+(const vector3d<T> &other) const { return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z); }
#endif
#ifdef VECTOR_DIFFERENCE_OUT_OF_LINE
    vector3d<T> operator-(const vector3d<T> &other) const;
#else
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
#endif
#ifdef VECTOR_SUM_OUT_OF_LINE
    vector3d<T> operator*(T scale) const;
#else
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
#endif
#endif
    vector3d<T> &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    vector3d<T> crossProduct(const vector3d<T> &other) const
    {
        return vector3d<T>(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    T dotProduct(const vector3d<T> &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    void rotateXYBy(double degrees, const vector3d<T> &center)
    {
        degrees *= 0.017453292519943295;
        const T cosine = (T)cos(degrees);
        const T sine = (T)sin(degrees);
        X -= center.X;
        Y -= center.Y;
        set(X * cosine - Y * sine, X * sine + Y * cosine, Z);
        X += center.X;
        Y += center.Y;
    }
    void rotateYZBy(double degrees, const vector3d<T> &center)
    {
        degrees *= 0.017453292519943295;
        const T cosine = (T)cos(degrees);
        const T sine = (T)sin(degrees);
        Z -= center.Z;
        Y -= center.Y;
        set(X, Y * cosine - Z * sine, Y * sine + Z * cosine);
        Z += center.Z;
        Y += center.Y;
    }
    T getLength() const { return __builtin_sqrtf(X * X + Y * Y + Z * Z); }
    vector3d<T> &operator+=(const vector3d<T> &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
#ifdef RETAIL_VECTOR_OPERATORS
    vector3d<T> &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (length == 0.0f)
            return *this;
        length = 1.0f / __builtin_sqrtf(length);
        X *= length;
        Y *= length;
        Z *= length;
        return *this;
    }
    T getDistanceFromSQ(const vector3d<T> &other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
#else
    vector3d<T> &normalize();
    T getDistanceFromSQ(const vector3d<T> &other) const;
#endif
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    bool operator==(const vector3d<T> &other) const
    {
        if (X != other.X || Y != other.Y || Z != other.Z)
            return false;
        return true;
    }

    T X;
    T Y;
    T Z;
};

template <typename T>
class CMatrix4;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion &normalize()
    {
        float length = X * X + Y * Y + Z * Z + W * W;
        if (length == 0.0f)
            return *this;
        length = 1.0f / __builtin_sqrtf(length);
        X *= length;
        Y *= length;
        Z *= length;
        W *= length;
        return *this;
    }
    quaternion(const CMatrix4<float> &matrix);
    // Rotation around an axis.
    quaternion(float angle, const vector3d<float> &axis)
    {
        const float half = 0.5f * angle;
        const float sine = sinf(half);
        X = sine * axis.X;
        Y = sine * axis.Y;
        Z = sine * axis.Z;
        W = cosf(half);
    }
#ifdef RETAIL_VECTOR_OPERATORS
    vector3d<float> operator*(const vector3d<float> &vector) const
    {
        const vector3d<float> axis(X, Y, Z);
        vector3d<float> uv = axis.crossProduct(vector);
        vector3d<float> uuv = axis.crossProduct(uv);
        uv *= 2.0f * W;
        uuv *= 2.0f;
        return vector + uv + uuv;
    }
#elif defined(VECTOR_SUM_OUT_OF_LINE)
    vector3d<float> operator*(const vector3d<float> &vector) const;
#else
    vector3d<float> operator*(const vector3d<float> &vector) const
    {
        const float scale = 2.0f * W;
        vector3d<float> uv(Y * vector.Z - Z * vector.Y, Z * vector.X - X * vector.Z, X * vector.Y - Y * vector.X);
        vector3d<float> uuv(Y * uv.Z - Z * uv.Y, Z * uv.X - X * uv.Z, X * uv.Y - Y * uv.X);
        uv *= scale;
        uuv *= 2.0f;
        return vector + uv + uuv;
    }
#endif
    quaternion operator*(const quaternion &other) const
    {
        return quaternion(W * other.X + X * other.W + Y * other.Z - Z * other.Y,
            W * other.Y + Y * other.W + Z * other.X - X * other.Z,
            W * other.Z + Z * other.W + X * other.Y - Y * other.X,
            W * other.W - other.X * X - Y * other.Y - other.Z * Z);
    }
    void toEuler(vector3d<float> &euler) const;
    quaternion &operator*=(const quaternion &other) { return *this = other * *this; }
    quaternion &rotationFromTo(const vector3d<float> &from, const vector3d<float> &to);

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class CMatrix4 {
public:
    enum Constructor {
        EM4CONST_ZERO, // Uncertain name.
        EM4CONST_IDENTITY
    };

    CMatrix4() {}
    CMatrix4(Constructor type) : definitelyIdentity(false)
    {
        if (type == EM4CONST_ZERO)
            __builtin_memset(M, 0, sizeof(M));
        else
            makeIdentity();
    }
    CMatrix4<T> &makeIdentity()
    {
        __builtin_memset(M, 0, sizeof(M));
        M[0] = (T)1;
        M[5] = (T)1;
        M[10] = (T)1;
        M[15] = (T)1;
        definitelyIdentity = true;
        return *this;
    }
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

namespace video {
class CMaterial;
}

namespace collada {
class CColladaFactory;
class CModularSkinnedMeshSceneNode;
}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

namespace memory {
enum E_MEMORY_HINT {
    EMH_DEFAULT = 0 // Uncertain name.
};
}

namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator;

template <typename T>
class aabbox3d;
}

namespace scene {

class ISceneNodeAnimator;

enum E_SCENE_NODE_TYPE {
    ESNT_COLLADA_MODULAR = 0x4d656164, // Four characters: 'daeM'; the names are inferred.
    ESNT_COLLADA_SKINNED = 0x73656164
};

// Virtual functions in the order of the retail vtable.
class ISceneNode : public virtual IReferenceCounted {
public:
    core::vector3d<float> getAbsolutePosition() const;
    void updateAbsolutePosition(bool updateChildren);
    const core::CMatrix4<float> &getRelativeTransformation() const;
    void setAbsoluteTransformation(const core::CMatrix4<float> &transformation);
    void setRelativeTransformation(const core::CMatrix4<float> &transformation);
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
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::vector3d<float> &getScale() const;
    virtual void setScale(const core::vector3d<float> &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(const core::vector3d<float> &position);
    virtual void setAutomaticCulling(const void *pass, int type);
    virtual int getAutomaticCulling(const void *pass) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const void *selector); // Uncertain parameter.
    virtual void updateAbsolutePositionInternal();
    virtual E_SCENE_NODE_TYPE getType() const;
    virtual void unknown_c8() = 0;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);

    void getSceneNodesFromType(E_SCENE_NODE_TYPE type,
        std::vector<boost::intrusive_ptr<ISceneNode>, core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > &nodes);

    // Whether the node and its parents are visible; uncertain.
    bool isTrulyVisible() const { return (nodeFlags & 0x18) == 0x18; }

    unsigned char unknown_04[212];
    ISceneNode *parent;
    unsigned char unknown_dc[28];
    int nodeFlags;
    IUserData *userData; // Name inferred.
};

}

namespace video {
class IVideoDriver;
class SColor;
}
}

namespace Data {
struct AnimationSet {
    int unknown_00;
};
}

typedef glitch::core::vector3d<float> Vector3;

class BoundingBox {
public:
    Vector3 min;
    Vector3 max;
};

#ifdef LIBRARY_CONTAINERS
// The containers in the full shape of libstdc++, for files that expand them.
#include "../core/LibraryContainers.h"
#else
namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}
#endif

void GlitchFree(void *memory);
void CustomFree(void *memory, int hint);

namespace glitch {
namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
#ifdef LIBRARY_CONTAINERS
    template <typename U>
    struct rebind {
        typedef SAllocator<U, Hint> other;
    };

#endif
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
};
}
}

#ifndef LIBRARY_CONTAINERS
template <typename T>
class GameAllocator {
public:
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

// Layout of the three-pointer vector in the retail GCC C++ library; only the
// members used here are declared.
namespace std {

template <typename T>
struct char_traits {
};

// Reference-counted string of the retail GCC C++ library.
template <typename T, typename Traits, typename Allocator>
class basic_string {
public:
    struct Representation {
        size_t length;
        size_t capacity;
        int references;
    };

    class _Rep : public Representation {
    public:
        static size_t _S_empty_rep_storage[];
        void dispose()
        {
            if (__builtin_expect(reinterpret_cast<size_t>(this) != reinterpret_cast<size_t>(&_S_empty_rep_storage), false)) {
                if (__gnu_cxx::__exchange_and_add(&this->references, -1) <= 0)
                    Allocator().deallocate(reinterpret_cast<T *>(this), this->capacity + sizeof(_Rep));
            }
        }
        void _M_dispose(const Allocator &allocator); // Out of line in retail.
    };

    basic_string() : data(reinterpret_cast<T *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
#ifdef STRING_DESTRUCTOR_OUT_OF_LINE
    ~basic_string();
#elif defined(STRING_DISPOSE_OUT_OF_LINE)
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }
#else
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }
#endif
    const T *c_str() const { return data; }

    T *data;
};

template <typename T, typename Allocator>
class VectorStorage {
public:
    VectorStorage() : start(0), finish(0), endOfStorage(0) {}
    ~VectorStorage()
    {
        if (start)
            Allocator().deallocate(start, endOfStorage - start);
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

template <typename T, typename Allocator>
class vector : public VectorStorage<T, Allocator> {
public:
    using VectorStorage<T, Allocator>::start;
    using VectorStorage<T, Allocator>::finish;
    using VectorStorage<T, Allocator>::endOfStorage;

    ~vector()
    {
        destroy(start, finish);
    }
    size_t size() const;
    // Body of size(), which the retail build expanded in some callers only.
    size_t expandedSize() const { return finish - start; }
    bool empty() const { return start == finish; }
#ifdef DESTROY_TESTS_LAST_FIRST
    // The order of the first comparison is the one retail compiled.
    static void destroy(T *first, T *last)
    {
        if (!__has_trivial_destructor(T)) {
            if (last == first)
                return;
            do {
                first->~T();
                ++first;
            } while (last != first);
        }
    }
#else
    static void destroy(T *first, T *last)
    {
        if (!__has_trivial_destructor(T)) {
            for (; first != last; ++first)
                first->~T();
        }
    }
#endif
    void clear() { finish = start; }
    void push_back(const T &element);
    size_t _M_check_len(size_t count, const char *message) const;
    T *begin() { return start; }
    T *end() { return finish; }
    void erase(T *element)
    {
        if (element + 1 != finish)
            memmove(element, element + 1, (finish - (element + 1)) * sizeof(T));
        --finish;
    }
    T &operator[](size_t index) { return start[index]; }
};

}

#endif

class DataStream;
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > EngineString;

namespace boost {

template <bool Condition, class T>
struct enable_if_c {
    typedef T type;
};

template <class T>
struct enable_if_c<false, T> {
};

template <class Condition, class T>
struct enable_if : enable_if_c<Condition::value, T> {
};

}

namespace glitch {

template <typename T>
class ISharedMemoryBlockHeader;

}

namespace glitch {
namespace video {

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned short getParameterID(const char *name, unsigned short unknown) const;
    unsigned char getTechniqueID(const char *name) const;
};

namespace detail {

template <typename T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <typename Material, typename Header>
class IMaterialParameters {
public:
    template <typename T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
    template <typename T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameterCvt(unsigned short id, unsigned int index, const T &value);
};

}

class CMaterial;

// The retail function has no symbol (0x386c78); its name is inferred.
__attribute__((visibility("hidden"))) int lowerReferences(const CMaterial *material, int amount);

// The retail function has no symbol (0x386c40); its name is inferred.
__attribute__((visibility("hidden"))) int raiseReferences(const CMaterial *material, int amount);

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;
    void grab() const { raiseReferences(this, 1); }

    bool drop() const
    {
        if (lowerReferences(this, 1) == 0) {
            delete this;
            return true;
        }
        return false;
    }

    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
    unsigned char unknown_09[19];
    struct Name {
        int unknown_00;
        char text[4]; // Continues past the declared size.
    } *name; // Name inferred.

    const char *getName() const { return name ? name->text : 0; }
};

// Two references remain when only the root scene node still shares the material.
inline void intrusive_ptr_release(CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
#ifdef MATERIAL_DESTROYED_DIRECTLY
    // The same without the null test of a delete expression. It changes how likely GCC takes the branch
    // to be; Character::finalizeDeath needs it.
    if (lowerReferences(material, 1) == 0) {
        material->~CMaterial();
        ::operator delete(material);
    }
#else
    material->drop();
#endif
}

typedef boost::intrusive_ptr<CMaterial> MaterialPointer;

}
}

namespace vox {

class Handle {
public:
    Handle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}

    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public Handle {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
};

}

namespace Structs {
class GameObjectBasic {
public:
    void Read(::DataStream &stream);

    int unknown_00;
    GameString unknown_04;
    int unknown_08;
    std::vector<int, GameAllocator<int> > unknown_0c; // Uncertain element type.
    unsigned char unknown_18[16];
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
    unsigned char unknown_38[20];
    int unknown_4c;
    unsigned char unknown_50[20];
};
}

class Behavior;
class BoundingBox;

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

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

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
    float unknown_0c;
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

    b2Segment bounds; // The box that encloses the shape; name inferred.
    unsigned char unknown_10[12];
    b2Fixture *next;
    b2Body *body;
    b2CircleShape *shape;
    unsigned char unknown_28[12];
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
    void SetLinearVelocity(const b2Vec2 &velocity);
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

// Names one triangle of the height map. All bits set means no triangle.
class TriangleUID {
public:
    TriangleUID() : value(-1) {}
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    TriangleUID(int segment, int layer, int triangle) : unknown_00(1), layer(layer), segment(segment), triangle(triangle) {}

    union {
        int value;
        struct {
            unsigned short unknown_00 : 1;
            unsigned short triangle : 15;
            unsigned short layer : 3;
            unsigned short segment : 13;
        };
    };
};

class PhysicAttributes {
public:
    static Vector3 GetRandomDestination(unsigned short unknown, TriangleUID &destination);
    static Vector3 GetRandomDestination(unsigned short unknown, TriangleUID &destination, const Vector3 &position, float unknown2,
        float unknown3, bool unknown4);
    void Init(const Vector3 &position, float height);
    // Uncertain purpose.
    struct Ground {
        TriangleUID triangle;
        unsigned char unknown_04[36];
        Vector3 normal; // Name inferred.
        bool unknown_34;
        float unknown_38;
        float unknown_3c;
        float unknown_40;
        unsigned char unknown_44[20];
        unsigned short unknown_58;
        unsigned char unknown_5a[2];
        bool unknown_5c;
        Vector3 unknown_60;
        TriangleUID unknown_6c;
        unsigned char unknown_70[484];
        float ceiling; // Name inferred.
        Vector3 push; // Name inferred.
    };

    PhysicAttributes(int unknown, b2Body *body, bool unknown2);
    ~PhysicAttributes();
    void SetPhysicInfo(const PhysicAttributes &other, int unknown, int unknown2);
    void ResetPlaneGrounds();
    void ResetPhysicInfo();
    bool ComputeShortestPath(int unknown1, int unknown2, const Vector3 *start, LevelObject *object, TriangleUID *startTriangle,
        const Vector3 *end, LevelObject *target, TriangleUID *endTriangle, bool unknown3, bool unknown4, int unknown5);
    float GetHeight(const Vector3 &position, float height, int unknown, float unknown2);
    void Update(int elapsed, glitch::core::aabbox3d<float> box);
    Vector3 GetPathPos(int index, Vector3 position, bool unknown);
    bool UpdateCurrentLane();

    // Uncertain name.
    void clearSlope()
    {
        Ground *current = ground;
        current->unknown_3c = 0.0f;
        current->unknown_38 = 0.0f;
        current->unknown_40 = 999999.0f;
    }

    static class b2World *s_world;

    int collisionGroup; // Name inferred.
    b2Body *body;
    float groundHeight; // Uncertain name.
    unsigned char unknown_0c[32];
    bool isPushed; // Name inferred.
    unsigned char unknown_2d[3];
    std::vector<int, GameAllocator<int> > unknown_30;
    std::vector<int, GameAllocator<int> > unknown_3c;
    Vector3 pathDestination; // Name inferred.
    int unknown_54;
    int unknown_58;
    int unknown_5c;
    float unknown_60;
    bool unknown_64;
    bool unknown_65;
    bool unknown_66;
    b2Vec2 unknown_68;
    b2Vec2 unknown_70;
    Vector3 unknown_78;
    bool unknown_84;
    bool unknown_85;
    unsigned char unknown_86[2];
    void *intersectionQueue; // Names inferred.
    int intersection;
    bool isQueued;
    bool unknown_91;
    unsigned char unknown_92[2];
    Ground *ground;
    unsigned char unknown_98[8];
};

// Allocator with an explicit source location, as the retail build used it.
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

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

    static AnimationManager *getInstance();
    static const Descriptor *getAnimationDescriptor(int animation);
    static bool isFullAnimation(int animation);
    static bool isMainAnimation(int animation);
    static bool isSubAnimation(int animation);
    static bool canBeFrameSkipped(int action, int animation, const Data::AnimationSet &set);
    static bool canBeInterrupted(int action, int animation, Data::AnimationSet &set);

    AnimationManager();
    void init();
    void resetCombatAnimList(class Character &character) const;
    int getAnimation(const Data::AnimationSet &set, int action) const;
    void getDrivingAnimList(class Character &character, const class Vehicle &vehicle) const;
    const Data::AnimationSet &getAnimationSet(int set) const;
    int getAnimationID(const Data::AnimationSet &set, int action) const;
    void getCombatAnimList(class Character &character, const class Weapon &weapon) const;
    void switchAnimations(const class Character &character, Data::AnimationSet &destination, const Data::AnimationSet &source) const;
    void switchAnimation(Data::AnimationSet &destination, int action, const Data::AnimationSet &source, int variant) const;

    static AnimationManager *s_animMgr;

private:
    unsigned char unknown_00[76];
};

// Uncertain class; it owns the pool entry of an object.
class Spawner {
public:
    unsigned char unknown_00[248];
    int flags;
};

class AnimatorTree;

class CharacterAnimator {
public:
    struct AnimationInfo;

    CharacterAnimator();
    ~CharacterAnimator();
    bool isCurrentMainAnimation(int animation) const;
    int getDescriptorID(int animation) const;
    bool isPlaying(int animation) const { return mainAnimation.clip.id == getDescriptorID(animation); }
    bool isCurrentAnimation(int animation, bool main) const;
    bool isCurrentSubAnimation(int animation) const;
    bool isAnimationEnded(bool main) const;
    bool updateAnimation(int elapsed);
    bool setAnimationClip(const AnimationManager::Clip &clip, int transition);
    void setMainAnimationClips(int first, int second);
    void setMainAnimationScale(float first, float second);
    void setMainAnimationWeights(float first, float second);
    void setMainAnimationFrame(float first, float second);

    struct SkinMeshLod {
        boost::intrusive_ptr<glitch::scene::ISceneNode> node;
        glitch::scene::ISceneNode *skin; // Uncertain name.
    };

    class SkinMeshes {
    public:
        SkinMeshLod &operator[](int index) const { return data[index]; }

        SkinMeshLod *data;
    };

    struct AnimationSlot {
        AnimationManager::Clip clip;
        int unknown_20;
        bool unknown_24;
        unsigned char unknown_25[3];

        // Forgets the animation; name inferred.
        void reset()
        {
            clip.fallback = -1;
            clip.id = -1;
            clip.loop = false;
            clip.speed = 1.0f;
            clip.unknown_01 = false;
            clip.unknown_02 = false;
            clip.priority = 0;
            clip.blend = 125;
            clip.action = -1;
            clip.callback = 0;
            unknown_20 = 0;
            unknown_24 = false;
        }
    };

    typedef bool (*AnimationCallback)(Character *character, AnimationManager::Clip clip);

    unsigned char unknown_06c[4];
    Data::AnimationSet animations;
    unsigned char unknown_074[948];
    class Character *owner;
    unsigned char unknown_42c[4];
    glitch::scene::ISceneNode *attachNode;
    SkinMeshes skinMeshes;
    glitch::scene::ISceneNode *shadowNode;
    glitch::scene::ISceneNode *headNode;
    glitch::scene::ISceneNode *aimNode;
    unsigned char unknown_444[8];
    AnimatorTree *animatorTree;
    int animationDatabase;
    AnimationSlot pendingAnimation;
    AnimationSlot mainAnimation;
    AnimationSlot subAnimation;
    AnimationSlot nextMainAnimation;
    AnimationSlot nextSubAnimation;
    unsigned char unknown_51c[4];
    bool unknown_520;
    bool unknown_521;
    bool unknown_522;
    unsigned char unknown_523[1];
    float animationPlayerSpeed;
    unsigned char unknown_528[4];
    int animationPlayerBlend;
    unsigned char unknown_530[32];
    bool unknown_550;
    unsigned char unknown_551[3];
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
    ~AIController();
    void setBehavior(const Behavior *behavior);
    void update(int elapsed);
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
    bool hasNodePool() const;
    void showHighlight(int highlight);
    void setHighlightVisible(bool visible);
    void initSunOcclusion();
    std::basic_string<char, std::char_traits<char>,
                      glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    getIdString() const;
    glitch::scene::ISceneNode *getSceneNode() const { return sceneNode.get(); }
    bool isEnabled() const;
    bool isVehicle() const { return info->isVehicle; }
    bool isHuman() const { return (info->flags & 2) != 0; }
    void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    void setTypeFlag(int flag);
    bool TestRay(const Vector3 &start, Vector3 direction, bool unknown1, bool unknown2, bool unknown3, bool unknown4,
        Vector3 *unknown5, Vector3 *unknown6, class b2Fixture **fixture, int *unknown7);
    void setMetatype(int metatype);
    static void startParticlesFX(AttachedParticleSystem &system, bool unknown1, bool unknown2);
    static void stopParticlesFX(AttachedParticleSystem &system);
    void updateParticles();
    void updateShaderTechnique(bool unknown);

    unsigned int objectFlags;
    class GameObjectManager *manager;
    unsigned char unknown_010[4];
    LevelObject *next;
    unsigned char unknown_018[12];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    Spawner *spawner;
    PhysicAttributes *physicAttributes;
    unsigned char unknown_030[11];
    signed char highlight;
    unsigned char unknown_03c[16];
    const ObjectInfo *info;
    int metatype;
    unsigned char lod;
    unsigned char unknown_055[7];
    std::vector<AttachedParticleSystem *, GameAllocator<AttachedParticleSystem *> > particles;
    unsigned char unknown_068[4];
};

class Vehicle : public LevelObject {
public:
    bool canBeEntered(Character *character);
    bool hasAccessibleSeat() const;
    int getAccessibleSeat() const;
    bool isDoorClosing(int seat) const;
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
    virtual void unknown_190();
    virtual void unknown_194();
    virtual void unknown_198();
    virtual void unknown_19c();
    virtual void unknown_1a0();
    virtual void unknown_1a4();
    virtual void unknown_1a8();
    virtual void unknown_1ac();
    virtual void unknown_1b0();
    virtual void unknown_1b4();
    virtual void unknown_1b8();
    virtual void unknown_1bc();
    virtual float getMaxSpeed() const;
    virtual bool isDoorBlocked(int seat, Character *character, class b2Fixture **obstacle, int unknown); // Name inferred.

    void accelerate(float amount);
    void brake(float amount);
    void reverse(float amount);
    Character *getDoorUser(int door) const;
    bool isDoorUsable(const Character *user, int door) const;
    void grabDoor(Character *user, int door);
    glitch::scene::ISceneNode *getDoorDummy(int door) const;
    void mobilize();
    Vector3 getDoorPosition(int door) const;
    LevelObject *getDriver() const { return doorCount > 0 ? doors[0].user : 0; }

    void clearDriver()
    {
        if (doorCount > 0) {
            LevelObject *driver = doors[0].user;
            if (driver->highlight != -1 && highlight == driver->highlight)
                showHighlight(-1);
            doors[0].user = 0;
        }
    }

    struct Wheel {
        const Vector3 &getPosition() const { return position; }

        unsigned char unknown_00[12];
        Vector3 position;
        unsigned char unknown_18[12];
        float height; // Name inferred.
    };

    bool areDoorsClosed() const;
    Wheel *getWheel(int wheel);
    void setTargetSpeed(float speed, bool unknown);
    static float getSpawnInitialSpeed(int, int, int);
    void driveRecklessly()
    {
        setTargetSpeed(maxTargetSpeed, false);
        driveFlags |= 0x1000;
    }
    void clearChase();
    bool removeOccupant(Character *character);
    void closeDoor(int door);
    void immobilize();
    int getExitAnimation(int door) const;
    int getThrowOutAnimation(int seat) const;
    int getPushOutAnimation(int seat) const;
    int getOpenDoorFromOutsideAnimation(int door) const;
    int getCloseDoorFromOutsideAnimation(int door) const;
    int getCloseDoorFromInsideAnimation(int door) const;
    Character *getSeatOccupant(int door) const;
    bool isDoorOpened(int door) const;
    bool isDoorClosed(int door) const;
    bool isDoorOpening(int door) const;
    void openDoor(int door);
    void closeAllDoors();
    bool swapSeats(int door);
    int getPushedOutAnimation(int door) const;
    int getThrownOutAnimation(int door) const;
    int getEjectAnimation(int door) const;
    bool isOnWater() const;
    bool isInWater() const;
    bool isAirborne() const;
    void resetCollisions();
    int getEnterAnimation(int door) const;
    void swapSeats(int from, int to, bool unknown);
    int getFreeSeat(int door) const;
    // Index of the first turret door, or -1; name inferred.
    int getTurretDoor() const
    {
        for (int door = 0; door < doorCount; ++door) {
            if (doors[door].isTurret)
                return door;
        }
        return -1;
    }
    void notifyOccupantsOfHijacking(Character *hijacker);

    void getCollisionRect(Vector3 *corners, float height);

    // Uncertain purpose.
    struct Seat {
        unsigned char unknown_00[20];
        int door;
        int unknown_18; // Index of another door; uncertain purpose.
        unsigned char unknown_1c[16];
    };

    int getSeatDoor(int seat) const
    {
        if (seat < 0 || seat >= seatCount)
            return -1;
        return seats[seat].door;
    }

    struct Door {
        LevelObject *user;
        glitch::scene::ISceneNode *node;
        int seat; // Uncertain name.
        int closeIndex; // Uncertain name.
        bool isTurret;
    };

    bool isDoorIndex(int door) const { return door >= 0 && door < doorCount; }
    bool isDoorTurret(int door) const
    {
        if (door < 0 || door >= doorCount)
            return false;
        return doors[door].isTurret;
    }
    bool isTurretDoor(int door) const
    {
        if (door < 0 || door >= doorCount)
            return false;
        return doors[door].isTurret;
    }
    void setDoorUser(int door, LevelObject *user)
    {
        if (door < 0 || door >= doorCount)
            return;
        doors[door].user = user;
    }
    int getDoorSeat(int door) const
    {
        if (door < 0 || door >= doorCount)
            return -1;
        return doors[door].seat;
    }
    int getOtherSeat(int seat) const
    {
        if (seat < 0 || seat >= seatCount)
            return -1;
        return getDoorSeat(seats[seat].unknown_18);
    }
    int getDoorCloseIndex(int door) const
    {
        if (door < 0 || door >= doorCount)
            return -1;
        return doors[door].closeIndex;
    }
    glitch::scene::ISceneNode *getDoorNode(int door) const
    {
        if (door < 0 || door >= doorCount)
            return 0;
        return doors[door].node;
    }

    unsigned char unknown_06c[44];
    float forwardSpeed; // Name inferred.
    unsigned char unknown_09c[80];
    float enterAnimationSpeed;
    unsigned char unknown_0f0[4];
    float maxTargetSpeed;
    unsigned char unknown_0f8[16];
    int unknown_108;
    int unknown_10c;
    unsigned char unknown_110[116];
    void *field_184;
    unsigned char unknown_188[416];
    float unknown_328;
    unsigned char unknown_32c[36];
    bool unknown_350;
    unsigned char unknown_351[19];
    Weapon *turretWeapon;
    unsigned char unknown_368[380];
    Character *taggedBy;
    unsigned char unknown_4e8[12];
    bool unknown_4f4;
    unsigned char unknown_4f5[35];
    int driveFlags;
    unsigned char unknown_51c[24];
    Vector3 travelDirection; // Uncertain name.
    unsigned char unknown_540[48];
    int carName;
    unsigned char unknown_574[604];
    int doorCount;
    int seatCount;
    bool unknown_7d8;
    bool unknown_7d9;
    unsigned char unknown_7da[2];
    Door *doors;
    unsigned char unknown_7e0[8];
    Seat *seats;
    unsigned char unknown_7ec[8];
    float destinationRadius;
};

class Character : public LevelObject, public CharacterAnimator {
public:
    enum eChaseDrivingAction {
        CHASE_NONE = 0,
        CHASE_2 = 2,
        CHASE_3 = 3,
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
    static const unsigned long long STATE_FOLLOWING = 0x1000000ULL;
    static const unsigned long long STATE_20000000 = 0x20000000ULL;
    static const unsigned long long STATE_40000000 = 0x40000000ULL;
    static const unsigned long long STATE_ENTERING_VEHICLE = 0x80000000ULL;
    static const unsigned long long STATE_EXITING_VEHICLE = 0x100000000ULL;
    static const unsigned long long STATE_EJECTED = 0x200000000ULL;
    static const unsigned long long STATE_THROWN_OUT = 0x400000000ULL;

    // Sprint stamina, updated from the game clock.
    void playDoorAnimation(int animation, float blend)
    {
        if (!isAnimationValid(animation))
            return;
        setAnimationSet(211, animation, 1.0f, blend);
        setAnimationToMonitor(211, false);
    }
    bool isDown() const { return isCurrentMainAnimation(-1) || isCurrentMainAnimation(65); }

    class SprintManagement {
    public:
        SprintManagement()
            : startTime(0), duration(5000), stopTime(0), unknown_0c(2500), stamina(1.0f), unknown_14(1.0f), exhausted(false) {}
        float getCurrentStamina(bool sprinting);
        void Update(bool &sprinting, Character *owner);

        unsigned int startTime;
        unsigned int duration; // Uncertain name.
        unsigned int stopTime;
        int unknown_0c;
        float stamina;
        float unknown_14;
        bool exhausted;
    };

    // Uncertain purpose.
    struct Climb {
        Climb()
        {
            unknown_04 = 0.0f;
            height = 0.0f;
        }

        float height;
        float unknown_04;
    };

    // Position and range that the character guards. Name inferred.
    struct Guard {
        Guard();
        ~Guard();

        Transformation *zone;
        float radius;
        float currentRadius;
        float nearDetectionRadius;
        float viewAngle;
        bool unknown_14;
    };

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
    static int getCoverPoint(b2Fixture *, float &, b2Vec2 &, b2Segment &, bool, bool);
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
    TriangleUID teleportToNearestTriangle(unsigned short);
    void shutDown(bool);
    void flee(bool);
    Vehicle *getClosestVehicleFrom(bool) const;
    void setInSeat();
    void removeRandomAnimation();
    void updateRandomAnimations();
    void setRandomAnimation(int, int);
    void updateShader();
    static void updateSpecValues(SpecValues &);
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

    void setState(unsigned long long state, bool set)
    {
        if (set)
            stateFlags |= state;
        else
            stateFlags &= ~state;
    }
    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    bool isInAVehicle() const { return vehicle && hasState(STATE_IN_VEHICLE); }
    // Uncertain name; the kinds are not identified.
    void startClimbing(int kind, float height)
    {
        unknown_640 = 0.0f;
        climbKind = kind;
        climbState.unknown_04 = 0.0f;
        unknown_650 = 1;
        unknown_64c = 0.0f;
        unknown_654 = true;
        unknown_658 = 5000.0f;
        climbState.height = height;
    }
    // Returns whether the vehicle has stopped; name inferred.
    bool stopAndLeaveVehicle();
    bool isMainAnimationEnded() const { return mainAnimation.clip.unknown_02; }
    bool isSubAnimationEnded() const { return subAnimation.clip.unknown_02; }

    bool unknown_554;
    bool unknown_555;
    bool coverFacingLeft;
    bool unknown_557;
    bool coverMovingLeft;
    bool unknown_559;
    unsigned char unknown_55a[2];
    int coverCameraState;
    int coverEdge; // Name inferred.
    float unknown_564;
    Vector3 coverDestination;
    Vector3 coverNormal;
    Vector3 unknown_580;
    Vector3 unknown_58c;
    Vector3 unknown_598;
    b2Vec2 coverEnd; // Name inferred.
    b2Fixture *coverFixture;
    bool unknown_5b0;
    unsigned char unknown_5b1[3];
    std::vector<glitch::video::MaterialPointer, GameAllocator<glitch::video::MaterialPointer> > sunOcclusion;
    std::vector<int, GameAllocator<int> > unknown_5c0;
    unsigned char unknown_5cc[4];
    SprintManagement sprint;
    bool isMeleeing;
    unsigned char unknown_5ed[3];
    int kicksLeft;
    int kickState;
    int flinchVariant;
    int unknown_5fc;
    int unknown_600;
    float unknown_604;
    float unknown_608;
    int armorAbsorption;
    float unknown_610;
    float unknown_614;
    float speed;
    bool unknown_61c;
    bool isAttacked;
    bool isFleeing;
    bool enterVehicleInstantly;
    bool unknown_620;
    bool unknown_621;
    bool unknown_622;
    bool isHurdling;
    bool isClimbing;
    bool unknown_625;
    unsigned char unknown_626[2];
    LevelObject *unknown_628;
    int unknown_62c;
    bool hasCustomMass;
    unsigned char unknown_631[3];
    float mass;
    int climbKind;
    bool unknown_63c;
    unsigned char unknown_63d[3];
    float unknown_640;
    Climb climbState;
    float unknown_64c;
    int unknown_650;
    bool unknown_654;
    unsigned char unknown_655[3];
    float unknown_658;
    bool unknown_65c;
    unsigned char unknown_65d[3];
    float unknown_660;
    float unknown_664;
    bool unknown_668;
    bool positionChanged;
    bool unknown_66a;
    bool unknown_66b;
    bool unknown_66c;
    bool unknown_66d;
    unsigned char unknown_66e[2];
    int vehicleFlags;
    int unknown_674;
    int unknown_678;
    int level;
    int unknown_680;
    int unknown_684;
    bool knowsTargetLastPosition;
    unsigned char unknown_689[3];
    Vector3 targetLastKnownPosition;
    LevelObject *catchUpTarget;
    float catchUpFactor;
    int unknown_6a0;
    int unknown_6a4;
    bool unknown_6a8;
    unsigned char unknown_6a9[3];
    float vehiclePitch;
    bool unknown_6b0;
    bool unknown_6b1;
    unsigned char unknown_6b2[2];
    int unknown_6b4;
    int coverState;
    float unknown_6bc;
    b2Vec2 blastVelocity;
    float blastZVelocity;
    bool unknown_6cc;
    unsigned char unknown_6cd[3];
    int unknown_6d0;
    unsigned int crashTime; // Name inferred.
    eChaseDrivingAction drivingManeuver;
    bool isShutDown;
    bool unknown_6dd;
    bool unknown_6de;
    bool unknown_6df;
    int unknown_6e0;
    int unknown_6e4;
    bool unknown_6e8;
    bool unknown_6e9;
    bool unknown_6ea;
    bool unknown_6eb;
    int previousWeapon;
    LevelObject *unknown_6f0;
    LevelObject *unknown_6f4;
    LevelObject *attacker;
    int unknown_6fc;
    WeaponInfos *weaponInfos;
    int assignedVehicleDoor;
    int vehicleDoor;
    std::vector<Vector3, GameAllocator<Vector3> > debugWeaponStarts;
    std::vector<Vector3, GameAllocator<Vector3> > debugWeaponEnds;
    std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > debugWeaponColors;
    bool unknown_730;
    bool unknown_731;
    bool unknown_732;
    bool unknown_733;
    bool unknown_734;
    bool unknown_735;
    bool unknown_736;
    bool unknown_737;
    bool debugCover;
    bool unknown_739;
    bool unknown_73a;
    bool unknown_73b;
    bool unknown_73c;
    bool unknown_73d;
    bool unknown_73e;
    bool unknown_73f;
    bool unknown_740;
    bool debugVehicleCollision;
    bool unknown_742;
    unsigned char unknown_743[1];
    float unknown_744;
    float unknown_748;
    float unknown_74c;
    float unknown_750;
    bool unknown_754;
    bool unknown_755;
    unsigned char unknown_756[2];
    std::vector<EngineString, GameAllocator<EngineString> > unknown_758;
    int monitoredAnimation;
    bool monitoredUninterruptible;
    bool monitoredFinished;
    unsigned char unknown_76a[2];
    LevelObject *unknown_76c;
    Vehicle *unknown_770;
    bool unknown_774;
    bool unknown_775;
    unsigned char unknown_776[2];
    int unknown_778;
    bool isFallenDown;
    bool unknown_77d;
    bool unknown_77e;
    bool unknown_77f;
    bool unknown_780;
    unsigned char unknown_781[3];
    AttachedParticleSystem bloodSplashParticles;
    AttachedParticleSystem bloodPuddleParticles;
    AttachedParticleSystem fireParticles;
    AttachedParticleSystem bigWaterSplashParticles;
    AttachedParticleSystem smallWaterSplashParticles;
    AttachedParticleSystem bloodExplosionParticles;
    AttachedParticleSystem miniBloodExplosionParticles;
    AttachedParticleSystem voodooParticles;
    AttachedParticleSystem handParticles;
    AttachedParticleSystem shieldParticles;
    AttachedParticleSystem secondShieldParticles;
    LevelObject *unknown_834;
    LevelObject *aiDestination;
    LevelObject *aiVehicle;
    Vehicle *lastVehicle;
    Vehicle *taggedVehicle;
    AIController *aiController;
    const Behavior *defaultBehavior;
    LevelObject *followTarget;
    b2Filter collisionFilter;
    unsigned char unknown_85a[2];
    Vector3 driveDestination;
    int destinationRadius;
    TriangleUID destinationTriangle;
    Vector3 cornerOffset;
    float unknown_87c;
    b2Body *body;
    Vehicle *vehicle;
    Vehicle *collidingVehicle;
    LevelObject *unknown_88c;
    int unknown_890;
    int maxHealth;
    int initialHealth; // Name inferred.
    int health;
    int armor;
    int unknown_8a4;
    int shield;
    int unknown_8ac;
    int fallHealth;
    unsigned int lastOverTimeDamage;
    unsigned long long stateFlags;
    int unknown_8c0;
    int unknown_8c4;
    int unknown_8c8;
    unsigned char unknown_8cc[4];
    int faction;
    int unknown_8d4;
    int unknown_8d8;
    bool unknown_8dc;
    bool unknown_8dd;
    bool isMeleeFlinching;
    bool knockedOut;
    bool unknown_8e0;
    bool unknown_8e1;
    bool unknown_8e2;
    bool unknown_8e3;
    unsigned int meleeRecoverTime;
    float targetDistance;
    int nameStringId;
    const Prop *prop;
    bool unknown_8f4;
    bool unknown_8f5;
    bool unknown_8f6;
    bool unknown_8f7;
    bool unknown_8f8;
    bool unknown_8f9;
    bool unknown_8fa;
    unsigned char unknown_8fb[5];
    bool unknown_900;
    bool unknown_901;
    bool unknown_902;
    bool unknown_903;
    int unknown_904;
    int unknown_908;
    int unknown_90c;
    int unknown_910;
    const Path *path;
    const Path *pausedPath;
    bool loopPath;
    bool unknown_91d;
    bool unknown_91e;
    bool reversePath;
    int unknown_920;
    int waypoint;
    int unknown_928;
    int unknown_92c;
    Guard guard;
    bool unknown_948;
    unsigned char unknown_949[3];
    float initialGuardRadius; // Name inferred.
    float maxGuardRadius;
    float initialNearDetectionRadius; // Name inferred.
    float initialViewAngle; // Name inferred.
    unsigned char unknown_95c[4];
    LevelObject *target;
    LevelObject *unknown_964;
    int spawnType;
    Vector3 turnDirection;
    float turnIntensity;
    bool isTurning;
    bool unknown_97d;
    bool isSprinting;
    bool unknown_97f;
    bool unknown_980;
    unsigned char unknown_981[3];
    float aimPitch;
    float aimYaw;
    Vector3 unknown_98c;
    Vector3 unknown_998;
    Vector3 turnTowardPoint;
    bool hasTurnTowardPoint;
    bool unknown_9b1;
    bool rotatesClockwise;
    bool unknown_9b3;
    bool unknown_9b4;
    bool unknown_9b5;
    bool unknown_9b6;
    bool unknown_9b7;
    float unknown_9b8;
    int unknown_9bc;
    unsigned int aimingTimer;
    unsigned int attackTimer;
    int unknown_9c8;
    unsigned int lastShotTime;
    unsigned int reloadingTimer2;
    unsigned int reloadingTimer;
    int unknown_9d8;
    int unknown_9dc;
    int unknown_9e0;
    int unknown_9e4;
    unsigned int climbTimer;
    unsigned int shoutTimer;
    unsigned int attackedShoutTimer;
    Vector3 unknown_9f4;
    float previousRotationDistance;
    bool previousRotationSmall;
    bool previousRotationNegative;
    bool previousRotatesClockwise;
    bool unknown_a07;
    bool unknown_a08;
    unsigned char unknown_a09[3];
    int lastUsedWeapon;
    int minBurstLength;
    int maxBurstLength;
    int minBurstWait;
    int maxBurstWait;
    int burstCount;
    unsigned char unknown_a24[4];
    float unknown_a28;
    unsigned char unknown_a2c[4];
    float unknown_a30;
    unsigned char unknown_a34[4];
    float reloadSpeed;
    float minSweetSpot;
    float maxSweetSpot;
    unsigned char unknown_a44[4];
    int unknown_a48;
    int unknown_a4c;
    int unknown_a50;
    bool unknown_a54;
    unsigned char unknown_a55[3];
    int meleeRange;
    glitch::scene::ISceneNode *otherHandNode;
    glitch::scene::ISceneNode *handNode;
    bool isOnFire;
    bool isBurning;
    unsigned char unknown_a66[2];
    unsigned int onFireTime;
    unsigned int fireStartTime;
    bool unknown_a70;
    unsigned char unknown_a71[7];
    vox::EmitterHandle emitter;
    int firstRandomAnimation;
    int randomAnimationCount;
    int randomAnimation;
    bool unknown_aac;
    bool unknown_aad;
    bool unknown_aae;
    bool unknown_aaf;
    unsigned char unknown_ab0[4];
    CharacterTab *debugTab;
    bool readyToShoot;
    unsigned char unknown_ab9[3];
    Character *combatToken;
    unsigned int combatTokenId;
    std::vector<Character *, GameAllocator<Character *> > tokenHolders;
    Character *combatTokenOwner;
    std::vector<int, GameAllocator<int> > playerAnimations;
    int animationPlayerIndex;
    unsigned int animationPlayerStartTime;
    unsigned int animationPlayerTime;
    unsigned int animationPlayerLength;
    bool busted;
    bool unknown_af1;
    bool unknown_af2;
    unsigned char unknown_af3[1];
    bool destinationSet;
    bool unknown_af5;
    unsigned char unknown_af6[2];
    int unknown_af8;
    Vector3 destination;
    int unknown_b08;
    unsigned char unknown_b0c[4];
};

#endif
