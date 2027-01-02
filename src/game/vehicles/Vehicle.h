// Declarations shared by the Vehicle sources.
//
// Function bodies that also exist in Miami Vindication and West Coast Hustle
// follow their gangstar-mv-decomp and gangstar-wch versions; every offset and
// constant below comes from the Rio library. Members called unknown_* and
// virtual functions called slot_* have no name evidence in Rio.

#include "../world/GameObjectType.h"

#ifndef GANGSTAR_RIO_VEHICLE_H
#define GANGSTAR_RIO_VEHICLE_H

// Retail reached GCC's inlining limits, so some functions call the shared weak copies of these
// inline functions. A source for such functions defines the switches it needs before this header.
//   VEHICLE_CALLS_SOUND_MANAGER  SoundManager::getInstance
//   VEHICLE_CALLS_SCRIPT_MANAGER ScriptManager::getInstance
//   VEHICLE_CALLS_MENU_MANAGER   MenuMgr::getInstance
//   VEHICLE_CALLS_FACTIONS_MANAGER FactionsManager::getInstance
//   VEHICLE_CALLS_NODE_CONSTRUCT intrusive_ptr<ISceneNode>::intrusive_ptr(ISceneNode *)
//   VEHICLE_CALLS_NODE_POINTER   intrusive_ptr<ISceneNode>::operator->
//   VEHICLE_CALLS_NODE_DESTROY   intrusive_ptr<ISceneNode>::~intrusive_ptr
//   VEHICLE_CALLS_NODE_RELEASE   intrusive_ptr_release
//   VEHICLE_EXPANDS_POINTER_DESTROY always expands ~intrusive_ptr, so that only the releases inside
//                                compete for the inlining limit
//   VEHICLE_USES_LIBRARY_CONTAINERS takes std::vector and std::basic_string from core/LibraryContainers.h
//   VEHICLE_USES_SOUND_VECTORS   declares std::vector members that would change the limits of Vehicle.cpp
//   VEHICLE_TESTS_POINTERS       the conversion of intrusive_ptr to bool
//   VEHICLE_CALLS_ROTATION       vector3d<float>::rotateXYBy
//   VEHICLE_INLINES_TEXTURE_COPY makes the copy constructor of intrusive_ptr<ITexture> inline
//   VEHICLE_INLINES_MATERIAL_RELEASE makes ~intrusive_ptr<CMaterial> inline
//   VEHICLE_EXPANDS_MATERIAL_RELEASE the same as an overload of intrusive_ptr_release, so that the file can
//                                hold an explicit instance of the destructor
//   VEHICLE_FORWARDS_TO_RENDERER CMaterial members that pass a name on to the renderer
//   VEHICLE_INLINES_ANIMATOR_RELEASE keeps intrusive_ptr_release inline for animators

// Vehicle.cpp defines this with __attribute__((used)) to emit the accessors.
#ifndef VEHICLE_INLINE
#define VEHICLE_INLINE inline
#endif

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *pointer, int pool);
extern "C" double cos(double);
extern "C" double sin(double);
extern "C" float sqrtf(float);
extern "C" long lrand48();
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

#ifndef VEHICLE_USES_LIBRARY_CONTAINERS
inline void *operator new(unsigned int, void *place) throw() { return place; }
#endif

#define VEHICLE_FILE "../../project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Vehicle.cpp"
#define VEHICLE_NEW(line) new (VEHICLE_FILE, line)

void *CustomAlloc(unsigned int size);

inline void *operator new(unsigned int size)
{
    return CustomAlloc(size);
}

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

inline void *operator new[](unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 2);
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }
    bool release() const { return __sync_sub_and_fetch(&references, 1) == 0; }

    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onRelease() const;

};


template <class T> inline void intrusive_ptr_add_ref(const T *object) { object->grab(); }

#ifdef VEHICLE_CALLS_NODE_RELEASE
void intrusive_ptr_release(const IReferenceCounted *object);
#else
inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (object->release()) {
        object->onRelease();
        delete object;
    }
}
#endif

#ifdef VEHICLE_INLINES_ANIMATOR_RELEASE
namespace scene {
class ISceneNodeAnimator;
}
void intrusive_ptr_release(const scene::ISceneNodeAnimator *animator);
#endif

}

namespace boost {
template <bool B, class T = void> struct enable_if_c {
    typedef T type;
};

template <class T> struct enable_if_c<false, T> {};

template <class Condition, class T = void> struct enable_if : public enable_if_c<Condition::value, T> {};

template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
#ifdef VEHICLE_CALLS_NODE_CONSTRUCT
    // Retail calls a copy of the constructor that lost its second parameter.
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            glitch::intrusive_ptr_add_ref(px);
    }
#else
    intrusive_ptr(T *pointer, bool addReference = true) : px(pointer)
    {
        if (px && addReference)
            glitch::intrusive_ptr_add_ref(px);
    }
#endif
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            glitch::intrusive_ptr_add_ref(px);
    }
#ifdef VEHICLE_EXPANDS_POINTER_DESTROY
    __attribute__((always_inline))
#endif
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }
    T *get() const { return px; }
#ifdef VEHICLE_TESTS_POINTERS
    typedef T *intrusive_ptr::*unspecified_bool;
    operator unspecified_bool() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }
#endif
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    T *px;
};
}

namespace glitch {
namespace core {
template <class T> class vector3d {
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
    bool equals(const vector3d<T> &other, const T tolerance = T(0.000001)) const
    {
        return X + tolerance >= other.X && X - tolerance <= other.X && Y + tolerance >= other.Y
            && Y - tolerance <= other.Y && Z + tolerance >= other.Z && Z - tolerance <= other.Z;
    }

    T dotProduct(const vector3d<T> &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getDistanceFromSQ(const vector3d<T> &other) const
    {
        const T x = X - other.X;
        const T y = Y - other.Y;
        const T z = Z - other.Z;
        return x * x + y * y + z * z;
    }
    vector3d<T> operator+(const vector3d<T> &other) const { return vector3d<T>(*this) += other; }
    vector3d<T> &operator*=(T factor) { X *= factor; Y *= factor; Z *= factor; return *this; }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator*(T factor) const
    {
        vector3d<T> result(*this);
        result *= factor;
        return result;
    }
    vector3d<T> operator/(T divisor) const
    {
        const T factor = T(1) / divisor;
        return vector3d<T>(X * factor, Y * factor, Z * factor);
    }
    vector3d<T> &operator+=(const vector3d<T> &other) { X += other.X; Y += other.Y; Z += other.Z; return *this; }
    vector3d<T> &operator-=(const vector3d<T> &other) { X -= other.X; Y -= other.Y; Z -= other.Z; return *this; }
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    vector3d<T> &normalize();
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }
#ifdef VEHICLE_CALLS_ROTATION
    void rotateXYBy(double degrees, const vector3d<T> &center);
#else
    __attribute__((always_inline)) void rotateXYBy(double degrees, const vector3d<T> &center)
    {
        degrees *= 0.017453292519943295;
        T cosine = (T)cos(degrees);
        T sine = (T)sin(degrees);
        X -= center.X;
        Y -= center.Y;
        T rotated = X * cosine - Y * sine;
        Y = X * sine + Y * cosine;
        X = rotated;
        X += center.X;
        Y += center.Y;
    }
#endif
    __attribute__((always_inline)) void rotateXZBy(double degrees, const vector3d<T> &center)
    {
        degrees *= 0.017453292519943295;
        T cosine = (T)cos(degrees);
        T sine = (T)sin(degrees);
        X -= center.X;
        Z -= center.Z;
        T rotated = X * cosine - Z * sine;
        Z = X * sine + Z * cosine;
        X = rotated;
        X += center.X;
        Z += center.Z;
    }
    __attribute__((always_inline)) void rotateYZBy(double degrees, const vector3d<T> &center)
    {
        degrees *= 0.017453292519943295;
        T cosine = (T)cos(degrees);
        T sine = (T)sin(degrees);
        Y -= center.Y;
        Z -= center.Z;
        T rotated = Y * sine + Z * cosine;
        Y = Y * cosine - Z * sine;
        Z = rotated;
        Z += center.Z;
        Y += center.Y;
    }

    T X;
    T Y;
    T Z;
};

template <class T> class aabbox3d {
public:
    bool isPointInside(const vector3d<T> &point) const
    {
        return point.X >= MinEdge.X && point.X <= MaxEdge.X && point.Y >= MinEdge.Y && point.Y <= MaxEdge.Y
            && point.Z >= MinEdge.Z && point.Z <= MaxEdge.Z;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> class vector2d {
public:
    T X, Y;
};

template <class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4<T> &other);
    T &operator[](unsigned int index)
    {
        definitelyIdentity = false;
        return M[index];
    }
    void rotateVect(vector3d<T> &out, const vector3d<T> &in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    vector3d<T> getRow(int row) const { return vector3d<T>(M[row * 4], M[row * 4 + 1], M[row * 4 + 2]); }

private:
    T M[16];
    bool definitelyIdentity;
};

class quaternion {
public:
    quaternion() {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    void toEulerDegree(vector3d<float> &euler) const;
    quaternion operator*(const quaternion &other) const;
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion &rotationFromTo(const vector3d<float> &from, const vector3d<float> &to);
    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis);

    float X, Y, Z, W;
};
}

namespace video {
class IVideoDriver;

union SColor {
public:
    SColor(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
        : red(red), green(green), blue(blue), alpha(alpha)
    {
    }

    struct {
        unsigned int red : 8;
        unsigned int green : 8;
        unsigned int blue : 8;
        unsigned int alpha : 8;
    };
    unsigned int value;
};
}

namespace video {
class ITexture;

class CMaterialRenderer {
public:
    unsigned char getTechniqueID(const char *name) const;
    unsigned short getParameterID(const char *name, unsigned short unknown) const;

    unsigned char unknown_00[8];
    const char *name;
};

class CMaterial : public ReferenceCounter {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    const char *getName() const { return name ? name + 4 : 0; }

#ifdef VEHICLE_FORWARDS_TO_RENDERER
    unsigned char getTechniqueID(const char *technique) const { return renderer->getTechniqueID(technique); }
    unsigned short getParameterID(const char *parameter, unsigned short unknown) const
    {
        return renderer->getParameterID(parameter, unknown);
    }
#endif

    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
    unsigned char unknown_09[19];
    const char *name;  // shared string: the text follows its reference count
};
}

namespace scene {
class ITimelineController;
class AnimatorList;

// Controls the clips of an animated node; the names are inferred.
class ITimelineController {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void setCurrentTime(float time);
    virtual void setAnimation(int animation);
    virtual void setClip(const char *name);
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
    virtual void setLoop(bool loop);
    virtual void slot_48();
    virtual void setSpeed(float speed);

    void setAnimationEndCallback(void (*newCallback)(ITimelineController *, void *), void *data)
    {
        callback = newCallback;
        callbackData = data;
    }

    int unknown_04;
    void (*callback)(ITimelineController *, void *);
    void *callbackData;
    float startTime;
    float endTime;
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual ~ISceneNodeAnimator();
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
    virtual void setCurrentAnimation(int animation);
    virtual void slot_38();
    virtual int getAnimationIndex(const char *name) const;  // name inferred
    virtual void slot_40();
    virtual boost::intrusive_ptr<ITimelineController> &getTimelineController();
};

struct AnimatorLink {
    AnimatorLink *next;
    AnimatorLink *previous;
};

struct AnimatorListNode : public AnimatorLink {
    boost::intrusive_ptr<ISceneNodeAnimator> animator;
};

class AnimatorList {
public:
    const AnimatorLink *begin() const { return header.next; }
    const AnimatorLink *end() const { return static_cast<const AnimatorLink *>(static_cast<const void *>(this)); }
    const boost::intrusive_ptr<ISceneNodeAnimator> &front() const
    {
        return static_cast<const AnimatorListNode *>(begin())->animator;
    }
    int size() const
    {
        int count = 0;
        const AnimatorLink *link = begin();
        const AnimatorLink *last = end();
        for (; link != last; link = link->next)
            ++count;
        return count;
    }

private:
    AnimatorLink header;
};

// Second base of ISceneNode; the parent link points here.
class SceneNodeContainer {
public:
    int unknown_00;
};

class IMesh;

class ISceneNode : public virtual IReferenceCounted, public SceneNodeContainer {
public:
    core::vector3d<float> getAbsolutePosition() const;
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *identifier);
    const AnimatorList &getAnimators() const;
    void updateAbsolutePosition(bool updateChildren);
    const core::CMatrix4<float> &getRelativeTransformation() const;

    virtual ~ISceneNode();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual const core::aabbox3d<float> &getLocalBoundingBox() const;  // name inferred
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual void slot_04c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeChild(const boost::intrusive_ptr<ISceneNode> &child);  // name inferred
    virtual void slot_078();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void slot_088();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
    virtual void slot_090();
    virtual void slot_094();
    virtual void setScale(const core::vector3d<float> &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual void slot_0a4();
    virtual void setPosition(const core::vector3d<float> &position);
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual int getType() const;
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4(int);
    virtual void slot_0d8();
    virtual void resetTransform(bool unknown);  // name from the sibling projects
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
    ISceneNode *getParent() const { return static_cast<ISceneNode *>(parent); }

    unsigned char unknown_008[212];
    SceneNodeContainer *parent;
    unsigned char unknown_0e0[24];
    unsigned int flags;
};
}

namespace collada {
class CColladaFactory;

class CResFile;
struct SMaterial;

class CColladaDatabase {
public:
    static boost::intrusive_ptr<scene::ISceneNodeAnimator> constructAnimator(const char *name, CColladaFactory *factory);
    const SMaterial *getMaterial(const char *name) const;
    const char *getAbsoluteFilename() const;

    boost::intrusive_ptr<CResFile> file;
};

struct SMaterialLibrary {
    unsigned char unknown_00[100];
    int materialCount;  // name inferred
};

struct SResource {
    unsigned char unknown_00[32];
    SMaterialLibrary *library;
};

class CResFile {
public:
    unsigned char unknown_00[16];
    SResource *resource;
};

class CSceneNode : public scene::ISceneNode {
public:
    int getMaterialCount() const { return file->resource->library->materialCount; }

    unsigned char unknown_0fc[40];
    boost::intrusive_ptr<CResFile> file;
};

class CRootSceneNode {
public:
    boost::intrusive_ptr<video::CMaterial> getMaterial(const char *name, video::IVideoDriver *driver);
};

class CSkinnedMeshSceneNode : public scene::ISceneNode {
public:
    void setIsSkinningEnabled(bool enabled);
};
}
}

namespace boost {
#ifdef VEHICLE_CALLS_NODE_POINTER
template <> glitch::scene::ISceneNode *intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
#endif
#ifdef VEHICLE_CALLS_NODE_CONSTRUCT
template <> intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(glitch::scene::ISceneNode *pointer);  // unnamed in retail
#endif
#ifdef VEHICLE_CALLS_NODE_DESTROY
template <> intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
#endif
}

namespace boost {
#ifdef VEHICLE_INLINES_MATERIAL_RELEASE
// Two references remain when only the root scene node still shares the material.
template <> inline intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr()
{
    glitch::video::CMaterial *const material = px;
    if (material) {
        if (material->references == 2)
            material->removeFromRootSceneNode();
        if (material->release()) {
            material->~CMaterial();
            operator delete(material);
        }
    }
}
#elif defined(VEHICLE_EXPANDS_MATERIAL_RELEASE)
__attribute__((always_inline)) inline void intrusive_ptr_release(const glitch::video::CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (material->release()) {
        material->~CMaterial();
        operator delete(const_cast<glitch::video::CMaterial *>(material));
    }
}
#else
// Retail calls these two instead of inlining them.
template <> intrusive_ptr<glitch::video::CMaterial> &intrusive_ptr<glitch::video::CMaterial>::operator=(const intrusive_ptr &other);
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
#endif
}

int exchangeAndAdd(int *value, int amount);  // __gnu_cxx::__exchange_and_add, unnamed in retail

#ifdef VEHICLE_USES_LIBRARY_CONTAINERS
#include "../core/LibraryContainers.h"
#else
template <class T> class GameAllocator {
public:
    static void release(void *pointer) { CustomFree(pointer, 0); }
};

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    Allocator::release(this);
        }
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }
    unsigned int size() const { return (reinterpret_cast<const _Rep *>(data) - 1)->length; }
    bool empty() const { return size() == 0; }
    const T *c_str() const { return data; }

private:
    T *data;
};
}

#endif

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

void GlitchFree(void *pointer);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { E_MEMORY_HINT_0 };
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    static void release(void *pointer) { GlitchFree(pointer); }
};
}
}

typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::E_MEMORY_HINT_0> > GlitchString;

#ifndef VEHICLE_USES_LIBRARY_CONTAINERS
namespace std {
// Only what reads a vector.
template <class T, class Allocator> class vector {
public:
    unsigned int size() const { return finish - start; }
    const T &operator[](unsigned int index) const { return start[index]; }
    void clear() { finish = start; }
#ifdef VEHICLE_USES_SOUND_VECTORS
    bool empty() const { return start == finish; }
    vector &operator=(const vector &other);
#endif

private:
    T *start;
    T *finish;
    T *limit;
};
}
#endif

class CCarMorphingMesh {
public:
    void setFrontWeight(float weight);
    void setBackWeight(float weight);
    void setTopWeight(float weight);
    void addFrontWeight(float weight);
    void addBackWeight(float weight);
    void addTopWeight(float weight);
    float getFrontWeight();
    float getBackWeight();
    int getWeightCount() const { return weights.size(); }  // name from Miami Vindication

    struct Weight {
        int unknown_00;
        int unknown_04;
    };

    unsigned char unknown_00[52];
    std::vector<Weight, GameAllocator<Weight> > weights;
};

#ifdef VEHICLE_INLINES_ANIMATOR_RELEASE
// Retail inlined the release of the first pointer and called it for the later ones.
inline void glitch::intrusive_ptr_release(const glitch::scene::ISceneNodeAnimator *animator)
{
    const glitch::IReferenceCounted *const object = animator;
    if (object->release()) {
        object->onRelease();
        delete object;
    }
}
#endif

using glitch::scene::ISceneNode;
using glitch::scene::ISceneNodeAnimator;
typedef glitch::core::vector3d<float> vector3df;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

enum b2BodyType { b2_staticBody, b2_kinematicBody, b2_dynamicBody };

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

class b2Body;
class Box2DUserInfo;
struct b2BodyDef;
struct b2FixtureDef;

struct b2Transform {
    b2Vec2 position;
    b2Vec2 axisX;
    b2Vec2 axisY;
    float height;  // added by the game
    unsigned char unknown_1c[12];
};

struct b2Shape {
    b2Shape() {}
    virtual ~b2Shape() {}
    virtual b2Shape *Clone(void *allocator) const = 0;
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const = 0;

    int type;
    float radius;
};

class b2PolygonShape : public b2Shape {
public:
    b2PolygonShape()
    {
        type = 1;
        radius = 0.01f;
        vertexCount = 0;
        centroid.x = 0.0f;
        centroid.y = 0.0f;
    }
    virtual b2Shape *Clone(void *allocator) const;
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;
    void Set(const b2Vec2 *vertices, int count, const float *heights);  // The game added the heights.

    b2Vec2 centroid;
    b2Vec2 vertices[6];
    b2Vec2 normals[6];
    int vertexCount;
};

struct b2Fixture {
    b2Body *GetBody() const { return body; }

    unsigned char unknown_00[28];
    b2Fixture *next;
    b2Body *body;
    b2Shape *shape;
    unsigned char unknown_28[18];
    bool sensor;
};

struct b2BodyState {
    b2BodyType type;
    unsigned short flags;
    unsigned char unknown_06[6];
};

// The two bases only name the first members of the retail layout.
class b2Body : public b2BodyState, public b2Transform {
public:
    const b2Transform &GetTransform() const { return *this; }
    void SetType(b2BodyType type);
    void SetActive(bool active);
    void WakeUp();  // unnamed in retail
    void SetMassData(const b2MassData *data);
    void ResetMassData();
    void SetUserData(Box2DUserInfo *data) { userData = data; }
    b2Fixture *CreateFixture(const b2FixtureDef *definition);
    enum { e_awakeFlag = 0x0400 };

    void SetTransformZ(float z, const float *up);
    void SetTransform(const b2Vec2 &position, float angle);
    void SetAwake(bool awake)
    {
        if (awake) {
            if ((flags & e_awakeFlag) == 0) {
                flags |= e_awakeFlag;
                sleepTime = 0.0f;
            }
        } else {
            flags &= ~e_awakeFlag;
            sleepTime = 0.0f;
            linearVelocity = b2Vec2(0.0f, 0.0f);
            angularVelocity = 0.0f;
            force = b2Vec2(0.0f, 0.0f);
            torque = 0.0f;
        }
    }
    const b2Vec2 &GetLinearVelocity() const { return linearVelocity; }
    b2Vec2 GetWorldPoint(const b2Vec2 &point) const
    {
        return b2Vec2(position.x + axisX.x * point.x + axisY.x * point.y,
                      position.y + axisX.y * point.x + axisY.y * point.y);
    }
    void SetLinearVelocity(const b2Vec2 &velocity)
    {
        if (type == b2_staticBody)
            return;
        if (velocity.x * velocity.x + velocity.y * velocity.y > 0.0f)
            WakeUp();
        linearVelocity = velocity;
    }
    void ClearLinearVelocity()
    {
        if (type != b2_staticBody)
            linearVelocity = b2Vec2(0.0f, 0.0f);
    }
    void SetAngularVelocity(float velocity)
    {
        if (type == b2_staticBody)
            return;
        if (velocity * velocity > 0.0f)
            SetAwake(true);
        angularVelocity = velocity;
    }

    unsigned char unknown_34[28];
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    b2Vec2 force;
    float torque;
    unsigned char unknown_6c[12];
    b2Fixture *fixtures;
    unsigned char unknown_7c[36];
    float sleepTime;
    Box2DUserInfo *userData;
};

class b2Joint;

// Default arguments of a joint, as in Box2D 2.0.
struct b2JointDef {
    b2JointDef() : type(0), userData(0), body1(0), body2(0), collideConnected(false) {}

    int type;
    void *userData;
    b2Body *body1;
    b2Body *body2;
    bool collideConnected;
};

struct b2RevoluteJointDef : public b2JointDef {
    b2RevoluteJointDef()
    {
        type = 1;
        localAnchor1.x = 0.0f;
        localAnchor1.y = 0.0f;
        localAnchor2.x = 0.0f;
        localAnchor2.y = 0.0f;
        referenceAngle = 0.0f;
        lowerAngle = 0.0f;
        upperAngle = 0.0f;
        maxMotorTorque = 0.0f;
        motorSpeed = 0.0f;
        enableLimit = false;
        enableMotor = false;
    }
    void Initialize(b2Body *first, b2Body *second, const b2Vec2 &anchor);

    b2Vec2 localAnchor1;
    b2Vec2 localAnchor2;
    float referenceAngle;
    bool enableLimit;
    float lowerAngle;
    float upperAngle;
    bool enableMotor;
    float motorSpeed;
    float maxMotorTorque;
};

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
    b2Joint *CreateJoint(const b2JointDef *definition);
    void DestroyJoint(b2Joint *joint);
};

// The layout of the height map follows PhysicAttributes.h.
struct WrongWay {
    unsigned char unknown_0 : 2;
    unsigned char firstLaneCount : 2;
    unsigned char direction : 2;
    unsigned char secondLaneCount : 2;
    unsigned char unknown_1;
};

struct HeightmapTriangle;
struct HeightmapLayer;
struct HeightmapSegment;

// Names one triangle of the height map. All bits set means no triangle.
class TriangleUID {
public:
    TriangleUID() : m_value(-1) {}
    TriangleUID(const TriangleUID &other) : m_value(other.m_value) {}

    bool isValid() const { return m_value != -1; }
    const HeightmapSegment &getSegment() const;
    const HeightmapLayer &getLayer() const;
    const HeightmapTriangle &getTriangle() const;

private:
    union {
        int m_value;
        struct {
            unsigned short m_unknown_00 : 1;
            unsigned short m_triangle : 15;
            unsigned short m_layer : 3;
            unsigned short m_segment : 13;
        };
    };
};

struct HeightmapTriangle {
    unsigned char unknown_00[18];
    WrongWay wrongWay;
    unsigned char unknown_14[12];
};

struct HeightmapLayer {
    HeightmapTriangle *triangles;
    unsigned char unknown_04[20];
    bool hasIntersections;
};

struct HeightmapSegment {
    unsigned char unknown_00[8];
    HeightmapLayer *layers;
    unsigned char unknown_0c[24];
};

class PhysicMgr {
public:
    unsigned char unknown_00[12];
    HeightmapSegment *segments;
};

extern PhysicMgr gPhysicMgr;

inline const HeightmapSegment &TriangleUID::getSegment() const { return gPhysicMgr.segments[m_segment]; }
inline const HeightmapLayer &TriangleUID::getLayer() const { return getSegment().layers[m_layer]; }
inline const HeightmapTriangle &TriangleUID::getTriangle() const { return getLayer().triangles[m_triangle]; }

void DestroyBody(b2World *world, b2Body *&body, bool unknown);

class PhysicInfo {
public:
    bool IsCurrentMaterialID(int material);

    TriangleUID triangle;
    unsigned char unknown_04[52];
    float unknown_38;
    float unknown_3c;
    float unknown_40;
    unsigned char unknown_44[20];
    unsigned short material;
    unsigned char unknown_5a[526];
};

class PhysicAttributes {
public:
    PhysicAttributes(int infoCount, b2Body *body, bool unknown);
    ~PhysicAttributes();
    void SetIsOnGround(int index, bool grounded);
    float GetWaterHeight(const vector3df &position);
    void Update(int elapsed, glitch::core::aabbox3d<float> box);

    unsigned int getInfoCount() const { return infoCount; }

    static b2World *s_world;
    static b2Body *s_groundBody;

    int identifier;  // name inferred
    unsigned char unknown_04[144];
    PhysicInfo *info;
    unsigned int infoCount;
    unsigned char unknown_9c[4];
};

class CollisionMesh {
public:
    const glitch::core::aabbox3d<float> &getAABB() const;
    void transform(const glitch::core::CMatrix4<float> &transformation);
};

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class LevelObject;
class Character;
class Vehicle;
class GameObjectManager;
class Box2DUserInfo;
class Trail {
public:
    void SetColor(glitch::video::SColor value) { color = value.value; }
    void Update(vector3df &position, vector3df &up, bool unknown);

    unsigned char unknown_00[64];
    unsigned int color;
};

class TireSmoke : public ISceneNode {};

class TrailMgr {
public:
    Trail *AllocTrail();
    void SetSegmentWidth(float width);
    void FreeTrail(Trail *trail);
};

class Weapon;
class IMesh;

namespace Structs {
struct GameObjectBasic;
struct Vehicle;
struct VehicleSoundPack;
struct NPCVehicleSoundPack;
}

struct CSInitParameters;
struct TurboSoundSettings;

namespace Structs {
// The members without a known name keep their offset; the others are named after the sound settings they fill.
struct VehicleSoundPack {
    typedef std::vector<int, GameAllocator<int> > IntegerList;

    float clutchVolume;
    const char *unknown_04;
    int gear;
    bool rumbleVariablePitch;
    float filterFrequency;
    bool clutchEnabled;
    bool filterRpm;
    bool unknown_16;
    bool rumbleEnabled;
    bool startupEnabled;
    bool unknown_19;
    bool secondaryTurboEnabled;
    bool unknown_1b;
    bool turboEnabled;
    int maximumRpm;
    int minimumRpm;
    int coastSoundCount;
    int loadSoundCount;
    int turboSoundCount;
    int unknown_34;
    const char **coastSounds;
    unsigned char unknown_3c[8];
    IntegerList coastUpperRpm;
    IntegerList coastLowerRpm;
    IntegerList coastReferenceRpm;
    float coastVolume;
    const char **loadSounds;
    unsigned char unknown_70[8];
    IntegerList loadUpperRpm;
    IntegerList loadLowerRpm;
    IntegerList loadReferenceRpm;
    float loadVolume;
    int unknown_a0;
    int unknown_a4;
    int rumbleMaximumRpm;
    int rumbleMinimumRpm;
    int unknown_b0;
    float rumbleVolume;
    int rumbleRampEndRpm;
    const char *unknown_bc;
    float startupVolume;
    const char *unknown_c4;
    int engineLoad;
    int unknown_cc;
    const int *turboLoads;
    unsigned char unknown_d4[8];
    const char **turboSounds;
    unsigned char unknown_e0[8];
    float auxiliaryTurboVolume;
    const char *unknown_ec;
    float secondaryTurboVolume;
    int unknown_f4;
    int unknown_f8;
    unsigned char unknown_fc[4];
    const char *unknown_100;
    float turboVolume;
    float turboPitchDepth;
    int unknown_10c;
    int unknown_110;
    int unknown_114;
};
}

class CSUpdateParameters {
public:
    CSUpdateParameters();
    ~CSUpdateParameters();

    // Names inferred from the values that Vehicle::UpdateCarSounds stores.
    int mode;
    bool trigger;
    int rpm;
    int gear;
    float scale;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int load;
};

class CarSounds {
public:
    CarSounds();
    ~CarSounds();
    void Init(CSInitParameters *parameters);
    void Update(CSUpdateParameters *parameters);
    void AddTurboSounds(TurboSoundSettings *settings);

    unsigned char unknown_000[2520];
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager &getInstance()
    {
        static CHudManager s_hudManager;
        return s_hudManager;
    }
    static void displayOnMinimap(LevelObject *object, bool display, bool unknown);
    void hide();
    void show();
    void pokeCarBar(bool unknown);
    void pokeHealthBar(bool unknown);
};

// A light model of the car and the names of its two dummies.
struct CarLight {
    const char *file;
    int unknown_04;
    const char *firstDummy;
    const char *secondDummy;
};

extern bool gEnableVehicles;
extern CarLight gCarLightBdae[];

// What setupSceneNode finds once for every pooled model.
struct VehicleNodeCache {
    CCarMorphingMesh *morphingMesh;
    ISceneNodeAnimator *doorAnimators[4];
    ISceneNode *doorDummies[4];
    ISceneNode *seatDummies[4];
    glitch::video::ITexture *unknown_34;
    glitch::video::ITexture *unknown_38;
    ISceneNode *unknown_3c;
    ISceneNode *secondaryNode;
    ISceneNode *bodyNode;  // name inferred
    ISceneNode *effectsParent;
    int unknown_4c[4];
    ISceneNode *turretParent;  // name inferred
};

// Two phases for each tenth of lost health; the names are inferred.
struct FlickerInterval {
    int enabled;
    int duration;
};

extern FlickerInterval gFlickerIntervals[][2];
extern int gSmoke00PoolId;
extern int gFirePoolId;
extern int gCrushedPoolId;
extern int gSmoke01PoolId;
extern bool g_lockFreelook;
extern bool g_updateVehicleMaterialsNow;
extern bool gTweakEnableShadow;

class Camera {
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
    virtual void setTarget(LevelObject *target);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void addFov(int elapsed, int limit, float rate);
    void subFov(int elapsed, int limit, float rate);
    float getFOV() const;

    unsigned char unknown_00[28];
    Camera *camera;
};

inline float clamp(float value, float low, float high)
{
    return value > high ? high : value < low ? low : value;
}

struct GearProfile {
    unsigned int gearCount;
    int loadDuration;
    const float *minPitches;
    const float *maxPitches;
    const float *shiftSpeeds;
    const float *gearRatios;
    float slowdown;  // names from the use in Vehicle::_processAccel
};

// A local table of retail; the name is inferred.
extern GearProfile gearProfiles[] __attribute__((visibility("hidden")));

void closeDoorCallback(glitch::scene::ITimelineController *controller, void *data);
void openDoorCallback(glitch::scene::ITimelineController *controller, void *data);

class ScriptManager {
public:
    ScriptManager();
    ~ScriptManager();
#ifdef VEHICLE_CALLS_SCRIPT_MANAGER
    static ScriptManager *getInstance();
#else
    static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }
#endif
    void setLockedVehicle(Vehicle *vehicle);
    bool isInCinematic() const;
    void taggedKilled();
    bool areBlockingCommandsSkipped() const;

    unsigned char unknown_000[1196];
    Vehicle *lockedVehicle;
};

namespace glitch {
namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};
}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool unknown);
    ~CLightFactory();
    static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

private:
    int unknown_04;
};

// Limits chosen for the speed of the device.
struct PhonePerf {
    unsigned char unknown_00[152];
    int vehicleCount;  // name inferred
    unsigned char unknown_9c[109];
    bool unknown_109;
};

extern PhonePerf *gPhonePerf;

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    ISceneNode *grab(int pool, LevelObject *object, int unknown, void ***data, bool visible);
    void drop(int pool, ISceneNode *node);
    int findOrCreatePool(const char *file, int unknown, glitch::collada::CColladaFactory *factory);
    void manage(int pool, LevelObject *object, int count);
};

class GS3DStuff {
public:
    enum eColorType { COLOR_2 = 2, COLOR_3 };  // the names of the values are inferred
    static void SetColor(ISceneNode *node, glitch::video::SColor color, eColorType type);
    static TrailMgr *GetTrailMgr();
    static void draw3DLineBuffered(const vector3df &start, const vector3df &end, glitch::video::SColor color);
    static void drawLine(vector3df start, vector3df end, float duration, glitch::video::SColor color);
    static void drawPoint(vector3df position, float duration, float size, glitch::video::SColor color);  // parameter names inferred
    static void forceDespawn(LevelObject *object);
    static void SetVisibility(ISceneNode *node, bool visible);
    static void SetAlpha(ISceneNode *node, GameString material, float alpha);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      glitch::video::ITexture *texture);

    static float s_dt;
};

struct Timer {
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual unsigned int getRealTime();  // name from the sibling projects
    virtual unsigned int getTime();
};

struct Device {
    unsigned char unknown_00[28];
    Timer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96956];
    Device *device;
};

// With VEHICLE_KEEPS_SOUND_HELPERS the compiler keeps a copy of these small functions and so expands them late in
// their callers, as retail does. Same method as in combat/WeaponPlayDrySound.cpp.
#ifdef VEHICLE_KEEPS_SOUND_HELPERS
#define VEHICLE_SOUND_HELPER __attribute__((used))
#else
#define VEHICLE_SOUND_HELPER
#endif

namespace vox {
class DataHandle {
public:
    ~DataHandle();
    DataHandle &operator=(const DataHandle &other);

private:
    long long identifier;  // gives the alignment of the retail class
    unsigned char unknown_08[32];
};

enum EmitterExternState { EMITTER_STATE_UNKNOWN };

// The vtable pointer is stored after these members, so they belong to a base class without virtual
// functions. The base class name is not known.
class Handle {
public:
#ifdef VEHICLE_KEEPS_SOUND_HELPERS
    explicit VEHICLE_SOUND_HELPER Handle(long long identifier)
        : identifier(identifier), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0)
    {
    }
    virtual ~Handle();
#else
    Handle() : identifier(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
#endif

    long long identifier;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

struct EmitterHandle : public Handle {
#ifdef VEHICLE_KEEPS_SOUND_HELPERS
    EmitterHandle() : Handle(-1) {}
#else
    EmitterHandle() {}
#endif
    EmitterHandle(const EmitterHandle &other);
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);
};

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};
}

// The names of both structures follow audio/CarSounds.h.
struct CSInitParameters {
    CSInitParameters(int loadSoundCount, int coastSoundCount);
    ~CSInitParameters();

    unsigned char unknown_000[32];
    int startupPriority;
    int priority;
    int minimumRpm;
    int maximumRpm;
    int rpm;
    int rpmMargin;
    unsigned char unknown_038[12];
    int gear;
    int unknown_048;
    int unknown_04c;
    int loadSoundCount;
    vox::DataHandle loadSounds[10];
    float loadVolume;
    int *loadReferenceRpm;
    int *loadLowerRpm;
    int *loadUpperRpm;
    unsigned char unknown_1f8[8];
    int coastSoundCount;
    vox::DataHandle coastSounds[10];
    float coastVolume;
    int *coastReferenceRpm;
    int *coastLowerRpm;
    int *coastUpperRpm;
    unsigned char unknown_3a8[8];
    bool rumbleEnabled;
    bool rumbleVariablePitch;
    vox::DataHandle unknown_3b8;
    float rumbleVolume;
    int rumbleReferenceRpm;
    int rumbleRampEndRpm;
    int rumbleMinimumRpm;
    int rumbleMaximumRpm;
    unsigned char unknown_3f4[8];
    bool startupEnabled;
    vox::DataHandle unknown_400;
    float startupVolume;
    bool clutchEnabled;
    vox::DataHandle unknown_430;
    float clutchVolume;
    bool filterRpm;
    float filterFrequency;
    bool createAsync;
};

struct TurboSoundSettings {
    explicit TurboSoundSettings(int soundCount);
    ~TurboSoundSettings();

    int unknown_00;
    vox::DataHandle unknown_08;
    float turboPitchDepth;
    int unknown_34;
    float turboVolume;
    int unknown_3c;
    int unknown_40;
    bool secondaryEnabled;
    vox::DataHandle unknown_48;
    float secondaryVolume;
    int unknown_74;
    int unknown_78;
    int soundCount;
    vox::DataHandle unknown_80[3];
    int *loads;
    float auxiliaryVolume;
    float unknown_100;
};

class SoundManager {
    // Sets a flag of the manager while a sound starts; follows the version in combat/Weapon.cpp.
    class StartingSound {
    public:
        explicit StartingSound(SoundManager *manager) : manager(manager) { manager->starting = true; }
        ~StartingSound() { manager->starting = false; }

    private:
        SoundManager *manager;
    };

public:
    SoundManager(vox::VoxEngine &engine);
#ifdef VEHICLE_CALLS_SOUND_MANAGER
    static SoundManager *getInstance();
#else
    static SoundManager *getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
#endif
    bool isSoundPlaying(vox::EmitterHandle &handle);
    void stop(vox::EmitterHandle &handle, float fadeTime);
    void setSourcePos(vox::EmitterHandle &handle, const vector3df &position);
    void setVolume(vox::EmitterHandle &handle, float volume);
    void setVelocity(vox::EmitterHandle &handle, const vector3df &velocity);
    void setPitch(vox::EmitterHandle &handle, float pitch);
    float getSfxVolume() const;
    bool IsSoundPaused(vox::EmitterHandle &handle);
    vox::EmitterHandle getEmitter(const char *name, const vector3df *position);
    vox::EmitterHandle playSound(const char *name);  // unnamed in retail
    void playEmitter(vox::EmitterHandle handle, const vector3df &position);  // unnamed in retail
    static bool isSuspended();
    static Structs::VehicleSoundPack *getVehicleSoundPack(int vehicle);
    static Structs::NPCVehicleSoundPack *getNPCVehicleSoundPack(int vehicle);
    static void resetRadioListeningTime();
    void recordRadioListeningTime();
    void setInteractiveMusicState(vox::EmitterHandle &handle, const char *state);
    void playRadio(int station);
    vox::EmitterHandle playEx(const char *name, const vector3df *position, bool loop, float volume, float fadeTime,
                              bool unknown, float pitch,
                              void (*callback)(vox::EmitterHandle &, void *, vox::EmitterExternState));
    VEHICLE_SOUND_HELPER vox::EmitterHandle play(const char *name, const vector3df &position, bool loop, float volume, float fadeTime)
    {
        if (!isSuspended()) {
            StartingSound starting(this);
            return playEx(name, &position, loop, volume, fadeTime, true, 1.0f, 0);
        }
        return vox::EmitterHandle();
    }
    VEHICLE_SOUND_HELPER vox::EmitterHandle play(const char *name, bool loop, float volume, float fadeTime)
    {
        if (isSuspended())
            return vox::EmitterHandle();
        StartingSound starting(this);
        return playEx(name, 0, loop, volume, fadeTime, true, 1.0f, 0);
    }
    vox::DataHandle getDataHandle(const char *name) const;
    vox::EmitterHandle playSound(const char *name, const vector3df &position, bool unknown, float fadeTime);  // unnamed in retail
    void resetEmitterHandle(vox::EmitterHandle &handle);

    static SoundManager *s_soundManager;

    unsigned char unknown_000[192];
    int radioStation;
    unsigned char unknown_0c4[120];
    bool starting;
    unsigned char unknown_13d[27];
};

class AchievementManager {
public:
    void recordDamage(int amount);
    void recordVehicleSpeed(int speed);
    void recordDeath(Character &character);
    void recordCrushedVehicle(const Vehicle &vehicle);
    void recordDestroyedVehicle(const Vehicle &vehicle);

    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    int unknown_00;
};

// One entry of the table of object types.
struct MetaType {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    void disable(LevelObject *object, bool unknown);
    static bool isAirplane(int type);
    static bool isJetpack(int type);

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    MetaType *metaTypes;
};

class FactionsManager {
public:
#ifdef VEHICLE_CALLS_FACTIONS_MANAGER
    static FactionsManager *getInstance();
#else
    static FactionsManager *getInstance()
    {
        if (!s_factionsManager) {
            s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54) FactionsManager();
            s_factionsManager->init();
        }
        return s_factionsManager;
    }
#endif
    FactionsManager();
    void init();
    bool isFriendly(int faction, int other);

    static FactionsManager *s_factionsManager;
};

namespace glitch {
namespace video {
class ITexture;
class SShaderParameterDef;
class CGlobalMaterialParameterManager;

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *file, const char *alphaFile);
};

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace globalmaterialparametermanager {
struct SPropeties;
struct SValueTraits;
struct SEmptyBase;
}

template <class Material, class Base> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}
}

namespace core {
namespace detail {
template <class T, class Id, bool Flag, class Properties, class ValueTraits> class SIDedCollection {
public:
    Id getId(const char *name) const;
};
}
}

namespace video {
class CGlobalMaterialParameterManager
    : public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
                                           detail::globalmaterialparametermanager::SPropeties,
                                           detail::globalmaterialparametermanager::SValueTraits>,
      public detail::IMaterialParameters<CGlobalMaterialParameterManager, detail::globalmaterialparametermanager::SEmptyBase> {
};

// Partial: only the two managers are known.
class IVideoDriver {
public:
    CTextureManager *getTextureManager() const { return textureManager; }
    CGlobalMaterialParameterManager *getGlobalParameters() const { return globalParameters; }

    unsigned char unknown_00[200];
    CTextureManager *textureManager;
    unsigned char unknown_cc[4];
    CGlobalMaterialParameterManager *globalParameters;
};
}
}

namespace boost {
#ifndef VEHICLE_INLINES_TEXTURE_COPY
template <> intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(const intrusive_ptr &other);
#endif
template <> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

glitch::video::IVideoDriver *GetVideoDriver();

class World {
public:
    ISceneNode *GetObjectRoot();

    static World sWorld;
};

struct ObjectAttributes {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[4];
    unsigned long long flags;
};

class VehicleTab {
public:
    VehicleTab(Vehicle *vehicle, const char *name, const char *group);
    virtual ~VehicleTab();

    unsigned char unknown_04[124];
};

class LevelObject {
public:
    bool TestRay(const vector3df &start, vector3df direction, bool, bool, bool, bool, vector3df *hitPosition,
                 vector3df *hitNormal, b2Fixture **fixture, int *material);
    class AttachedParticleSystem {
    public:
        void grab(int pool);
        void drop();

        ISceneNode *node;
        ISceneNode *previousNode;
        int id;
    };

    static void startParticlesFX(AttachedParticleSystem &system, bool loop, bool special);

    bool isEnabled() const;
    bool isActor() const;
    GlitchString getIdString() const;
    int getMapIcon() const;
    void setMapIcon(int icon);
    void setLod(unsigned char lod);
    void showHighlight(int unknown);
    bool hasNodePool() const;
    void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    void setTypeFlag(int type);
    int getNodePoolID() const;
    void initSunOcclusion();

    virtual const Rtti *GetRtti() const;
    virtual ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual ISceneNode *setupSceneNode(int, ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual int GetMeshID() const;
    virtual int GetMatID() const;
    virtual int GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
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
    virtual vector3df getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::collada::CSkinnedMeshSceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual bool applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual void playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual float *getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    unsigned char unknown_004[4];
    unsigned int objectFlags8;
    GameObjectManager *manager;
    unsigned char unknown_010[20];
    boost::intrusive_ptr<ISceneNode> sceneNode;
    unsigned char unknown_028[4];
    PhysicAttributes *physics;
    unsigned char unknown_030[28];
    ObjectAttributes *attributes;
    int metaType;
    unsigned char currentLod;  // name inferred
    unsigned char unknown_055[23];
    float sunOcclusion;
    unsigned char unknown_070[24];
    float unknown_088;
    float unknown_08c;
    float unknown_090;
    float unknown_094;
    float speed;
    ISceneNode *collisionNode;  // name inferred
    CollisionMesh collisionMesh;
    unsigned char unknown_0a4[56];
    ISceneNode *unknown_0dc;
    ISceneNode *secondaryNode;
    int unknown_0e4;
    unsigned char unknown_0e8[4];
    float unknown_0ec;
    float unknown_0f0;
    float maxSpeed;
    float baseMaxSpeed;
    unsigned char objectFlags;
    unsigned char unknown_0fd[3];
    float unknown_100;
    unsigned char unknown_104[4];
    int unknown_108;
    LevelObject *unknown_10c;
    bool hornPlaying;
    unsigned char unknown_111[3];
    vector3df worldOffset;
    ISceneNode *smokeNode;
    glitch::scene::ITimelineController *smokeTimeline;
    ISceneNode *fireNode;
    glitch::scene::ITimelineController *fireTimeline;
    ISceneNode *crushedNode;
    glitch::scene::ITimelineController *crushedTimeline;
    vector3df acceleration;
    vector3df velocity;
    glitch::collada::CSkinnedMeshSceneNode *skinMesh;
    ISceneNode *interior;  // name from the sibling projects
    ISceneNode *turretBarrel;  // name inferred
    unsigned char unknown_15c[8];
    unsigned char collisionFlags;
    unsigned char unknown_165[3];
    unsigned int collisionTime;  // name inferred
    unsigned char unknown_16c[12];
    vector3df localOffset;
    b2Body *body;
    b2MassData massData;
    unsigned char unknown_198[4];
    float groundHeight;
};

struct WeaponInfos;

class Weapon : public LevelObject {
public:
    int getWeaponType() const;
    bool reloadProjectile(WeaponInfos *infos);
    void playReloadSound(Character *character);
    void stopShootSound(vector3df position, Character *character);
};

struct ListNode {
    void hook(ListNode *position);  // std::_List_node_base::hook()
    void unhook();  // std::_List_node_base::unhook()

    ListNode *next;
    ListNode *previous;
};

struct MapObject {
    MapObject(LevelObject *object, int icon, int identifier)
        : object(object), icon(icon), identifier(identifier), unknown_0c(0)
    {
    }

    LevelObject *object;
    int icon;
    int identifier;
    int unknown_0c;
};

struct ObjectListNode : public ListNode {
    MapObject value;
};

class ListIterator {
public:
    explicit ListIterator(ListNode *node) : node(node) {}
    ListIterator(const ListIterator &other) : node(other.node) {}
    LevelObject *operator*() const { return static_cast<ObjectListNode *>(node)->value.object; }
    ListIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const ListIterator &other) const { return node == other.node; }
    bool operator!=(const ListIterator &other) const { return node != other.node; }

private:
    ListNode *node;
};

// The list header is its own end.
class ObjectList : public ListNode {
public:
    void pushBack(const MapObject &object)
    {
        ObjectListNode *node = static_cast<ObjectListNode *>(CustomAlloc(sizeof(ObjectListNode)));
        new (&node->value) MapObject(object);
        node->hook(this);
    }
    ListIterator find(LevelObject *object)
    {
        ListIterator iterator(next);
        const ListIterator last(this);
        while (iterator != last && *iterator != object)
            ++iterator;
        return iterator;
    }
    void remove(LevelObject *object)
    {
        ListNode *node = next;
        ListNode *const last = this;
        ListNode *following;
        for (; node != last; node = following) {
            following = node->next;
            if (static_cast<ObjectListNode *>(node)->value.object == object) {
                node->unhook();
                CustomFree(node, 0);
            }
            node = following;
        }
    }
};

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
#ifdef VEHICLE_CALLS_MENU_MANAGER
    static MenuMgr *getInstance();
#else
    static MenuMgr *getInstance()
    {
        static MenuMgr mgr;
        return &mgr;
    }
#endif
    void addObject(LevelObject *object)
    {
        if (objects.find(object) == ListIterator(&objects)) {
            objects.pushBack(MapObject(object, object->getMapIcon(), nextIdentifier));
            ++nextIdentifier;
        }
    }

    unsigned char unknown_00[202];
    bool unknown_ca;
    unsigned char unknown_cb[33];
    int nextIdentifier;
    unsigned char unknown_f0[12];
    ObjectList objects;
};

namespace Data {
class AnimationSet;
}

class AnimationManager {
public:
    struct Clip;

    static AnimationManager *getInstance();
    int getAnimation(const Data::AnimationSet &set, int action) const;
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
};

class AIController;

class Character : public LevelObject {
public:
    typedef bool (*AnimationCallback)(Character *, AnimationManager::Clip);

    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
    void setAnimationSet(int, int, float, float);
    bool setAnimation(int, float, int, AnimationCallback, bool);
    // A character keeps these members where a vehicle has others.
    CharacterAnimator &getAnimator() { return *reinterpret_cast<CharacterAnimator *>(&sunOcclusion); }
    const Data::AnimationSet &getAnimationSet() const
    {
        return *reinterpret_cast<const Data::AnimationSet *>(unknown_070);
    }

    bool isCurrentPlayer() const;
    // Virtual functions of Character that follow those of LevelObject, with the names and the parameters of the retail virtual
    // table. Their return types are inferred.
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
    virtual void setVehicle(Vehicle *vehicle);  // name inferred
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
    virtual int getThreatFactor(LevelObject *);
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

    void setInSeat();
    void onVehicleBumped();
    void stopShooting();
    void equipWeapon(Weapon *weapon, bool first, bool second);

    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    // The next three names are inferred; retail expanded the tests.
    bool isDriving() const { return hasState(0x100) && hasState(0x800000); }
    bool isInVehicle() const { return unknown_884 && hasState(0x100); }
    bool isMovingBetweenSeats() const { return hasState(0x80000000ULL) || hasState(0x100000000ULL); }
    void setHealth(int health);
    bool isPlayer() const;
    void reparentToWorld(bool unknown);
    void setAssignedVehicleDoor(int door, Vehicle *vehicle);
    unsigned char unknown_1a0[656];
    ISceneNode *unknown_430;
    unsigned char unknown_434[8];
    ISceneNode *unknown_43c;
    unsigned char unknown_440[468];
    float accelerationScale;
    unsigned char unknown_618[4];
    bool unknown_61c;
    unsigned char unknown_61d[2];
    bool unknown_61f;
    unsigned char unknown_620;
    bool unknown_621;
    unsigned char unknown_622[78];
    unsigned int characterFlags;  // name inferred
    unsigned char unknown_674[56];
    float accelerationInput;  // name inferred
    unsigned char unknown_6b0[68];
    Character *hijacker;
    unsigned char unknown_6f8[16];
    int seat;
    unsigned char unknown_70c[100];
    int unknown_770;
    unsigned char unknown_774[200];
    Vehicle *assignedVehicle;
    unsigned char unknown_840[68];
    Vehicle *unknown_884;  // the block order of Vehicle::Update shows a pointer; the type is inferred
    unsigned char unknown_888[48];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[16];
    int faction;
    unsigned char unknown_8d4[140];
    LevelObject *unknown_960;
    unsigned char unknown_964[77];
    bool unknown_9b1;
    unsigned char unknown_9b2[14];
    int unknown_9c0;
};

class WantedLevelManager {
public:
    WantedLevelManager();
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133) WantedLevelManager();
        return sWlm;
    }
    bool isAffected(const LevelObject &object) const;

    static WantedLevelManager *sWlm;

    unsigned char unknown_00[128];
};

class Player : public Character {
public:
    void onVehicleImpact(LevelObject *vehicle);
    void setNextWeapon(int type);
    void setLastUsedVehicle(Vehicle *vehicle);
    void onObjectKilled(LevelObject *object, int unknown);

    // Inferred: retail inlined it and carries no symbol for it.
    static bool isInstance(const Character *character) { return character == s_player; }

    static Player *s_player;

    unsigned char unknown_9c4[456];
    Vehicle *currentVehicle;  // name inferred
};

class DayTime {
public:
    DayTime();
    ~DayTime();
    static DayTime &Get()
    {
        static DayTime s_dayTime;
        return s_dayTime;
    }
    int getHour() const;

    unsigned char unknown_000[424];
};

class Lock {
public:
    static Lock *getInstance();
    void setTarget(LevelObject *target, bool unknown);

    int unknown_00;
    LevelObject *target;
};

class Explosion {
public:
    static void drawExplosion(int type, const vector3df &position, vector3df size, bool shake);
    static void applyExplosionDamage(LevelObject *source, LevelObject *owner, vector3df position, float radius, int damage,
                                     int unknown);
};

void VehicleExplosionAnimCallback(glitch::scene::ITimelineController *controller, void *data);

class Vehicle : public LevelObject {
public:
    // The seat layouts and animation names shared by all vehicles.
    class DoorsAndSeats {
    public:
        // One entry for each door-and-seat configuration.
        struct Configuration {
            typedef std::vector<GameString, GameAllocator<GameString> > StringList;
            typedef std::vector<int, GameAllocator<int> > IntegerList;

            StringList animationFiles;
            GameString closeSoundName;
            StringList doorDummies;
            GameString openSoundName;
            std::vector<IntegerList, GameAllocator<IntegerList> > doorSeats;  // name inferred
            GameString unknown_2c;
            std::vector<IntegerList, GameAllocator<IntegerList> > seatDoors;  // name inferred
            StringList seatDummies;
        };

        DoorsAndSeats();
        ~DoorsAndSeats();

        static DoorsAndSeats *getInstance();
        static void deleteInstance();

        const Configuration *getDoorsAndSeats(int index) const;
        const char *getSeatDummy(int index, int seat) const;
        const char *getDoorDummy(int index, int door) const;
        const char *getAnimationFile(int index, int animation) const;
        const char *getOpenSoundName(int index) const;
        const char *getCloseSoundName(int index) const;

        static DoorsAndSeats *s_instance;

        int configurationCount;
        Configuration **configurations;
    };

    struct LightNodeInfo {
        LightNodeInfo();
        void SetScene(ISceneNode *scene);
        void ResetAnim();
        void StartAnim(bool loop);
        void UpdateVisible(int elapsed, float health);
        void Enable(bool enabled);
        bool HasDummies();
        void SetVisible(bool visible);
        void SetVisible(bool first, bool second);
        bool IsVisible() const;

        int pool;
        ISceneNode *scene;
        // One lamp of the pair, with the dummy node that carries it.
        struct Light {
            const char *dummyName;
            ISceneNode *node;
            ISceneNode *dummy;
        };
        enum { LIGHT_COUNT = 2 };

        Light lights[LIGHT_COUNT];
        bool flickerOff;
        bool on;
        int timer;
        int side;
        int shift;
    };

    struct Seat {
        Seat()
        {
            dummy = 0;
            occupant = 0;
        }
        ~Seat() {}

        Character *occupant;
        ISceneNode *dummy;
        int firstDoor;  // name inferred
        int door;
        bool withoutDoor;  // name inferred
    };

    // The names come from the names of the nodes.
    enum LodNode {
        LOD_BODY,
        LOD_INTERIOR,
        LOD_WINDOWS,
        LOD_WINDOWS_1 = 12,
        LOD_BODY_2,
        LOD_BODY_3,
        LOD_WHEEL_BACK,
        LOD_WHEEL_FRONT
    };
    enum { WINDOW_NODE_COUNT = 10, LOD_NODE_COUNT = 32 };

    enum DoorState { DOOR_CLOSED, DOOR_OPENING, DOOR_OPENED, DOOR_CLOSING };

    struct Door {
        Door() : openAnimation(-1), closeAnimation(-1), dummy(0), node(0), user(0), locked(false) { state = DOOR_CLOSED; }
        ~Door() {}

        Vehicle *vehicle;
        int index;
        int state;
        int openAnimation;
        int closeAnimation;
        int seat;
        int unknown_18;
        ISceneNode *dummy;
        ISceneNodeAnimator *node;
        Character *user;
        bool locked;
    };

    struct Wheel {
        ISceneNode *node;
        TireSmoke *smoke;
        unsigned char unknown_08[4];
        vector3df position;
        unsigned char unknown_18[12];
        float squishHeight;
        float unknown_28[2];
        float unknown_30;
        bool grounded;
        unsigned char unknown_35[3];
        b2Vec2 load;  // name from the sibling projects
        unsigned char unknown_40[4];
        Trail *trail;
        bool crushed;
        unsigned char unknown_49[3];
        float crushOffset;
    };

    enum VehicleFlags {
        VEHICLE_ACCELERATING = 1 << 0,
        VEHICLE_BRAKING = 1 << 1,
        VEHICLE_TURNING = 1 << 2,
        VEHICLE_REVERSING = 1 << 3,
        VEHICLE_TURRET_SOUND = 1 << 15,
        VEHICLE_CRASH_DIRECTION_SET = 1 << 19,
        VEHICLE_TAGGED_FOR_KILL = 1 << 25,
        VEHICLE_UNKNOWN_27 = 1 << 27,
        VEHICLE_TARGET_SPEED_LOCKED = 1 << 29
    };

    virtual const Rtti *GetRtti() const;
    virtual ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual ISceneNode *setupSceneNode(int, ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual int getTargetingOffset() const;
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
    virtual glitch::collada::CSkinnedMeshSceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual bool applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual void hide(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual float *getSunOcclusion();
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
    virtual void slot_184() = 0;
    virtual void loadExplosion(const char *);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void slot_198() = 0;
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual Trail **getTrails() const;
    virtual TireSmoke **getTireSmoke() const;
    virtual void setCollisionParams(vector3df, vector3df, int, Vehicle *);
    virtual int mustProcessCollision() const;
    virtual void collision(float);
    virtual const char *getImpactSound(float, int, Vehicle *) const;
    virtual void onImpact(const vector3df &impact, float speed) = 0;  // name inferred
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, const Character *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(const Character *);
    virtual void removeGlow();
    bool getHasBeenStolen();
    ISceneNode *getNearestDoorDummy(vector3df);
    bool canBeEntered(Character *);
    bool isBoat() const { return GameObjectManager::sGom.metaTypes[metaType].type == 6; }
    void _updateNPCEngine(const vector3df &, int);
    void enableBackfaceCulling(bool);
    float _calculatePercentSkid(float);
    void accelerate(float);
    void grabDoor(Character *, int);
    int getUniqueId();
    bool hasPassengers() const;
    bool removePassenger(Character *);
    bool shouldLeaveWheelTrail() const;
    void playSiren();
    int getcarAchievementID();
    void resetNitroTimer();
    void setShaderTechniques(bool);
    void stopNitroParticles();
    void playTurret();
    int getOpenDoorFromOutsideAnimation(int) const;
    float getMass();
    void removeCollisions();
    void stopTurret();
    void triggerHeavyHitParticles();
    void HandleLights(float);
    void updateCrashed();
    bool isPlayerInCar() const;
    void setTargetSpeed(float, bool);
    int getEnterAnimation(int) const;
    int getFreePassengerSeat() const;
    void _handleBurnoutTrigger(bool, const b2Vec2 &);
    void enableSkinning(bool);
    void initEngineSounds();
    bool hasAWheelDown() const;
    void notifyOccupantsOfHijacking(Character *);
    void cleanupSounds();
    void getCollisionRect(vector3df *, float);
    void resetWeaponDestinationVector(float);
    bool isAnyDoorOpened() const;
    void brake(float);
    int getFreeSeat(int) const;
    void openDoor(int);
    static void GetNumPooledNodes(int &, int &);
    Character *getSeatOccupant(int) const;
    void damageOccupants(int, int, LevelObject *);
    static float getSpawnInitialSpeed(int, int, int);
    void debugDoors();
    bool hasOccupants() const;
    void hideOccupants();
    void _adjustTraction(b2Body *, float);
    void tagForKill(bool, bool);
    void pokeHudLifeBar();
    ISceneNode *getDoorDummy(int) const;
    void setFireSwitch(bool);
    void InitPools();
    void setAttacked(bool);
    void _shiftGears(unsigned int);
    void killOccupants();
    void triggerNitroParticles();
    void useNitros();
    void resetCollisions();
    void swapSeats(int, int, bool);
    void mobilize();
    vector3df getDoorPosition(int) const;
    void _getDataHandles(CSInitParameters &, Structs::VehicleSoundPack *);
    void setSpeed();
    int getEjectAnimation(int) const;
    void setDoorUser(Character *, int);
    void clearChase();
    Character *getDoorUser(int) const;
    void repair(bool);
    void persistCollision(int, Vehicle *);
    bool isAirborne() const;
    void reverse(float);
    static void changeEnvMapTex(bool);
    void destroy();
    void cleanupCrush();
    bool removeOccupant(Character *);
    void resetMaxSpeeds();
    void _setYaw(float);
    void updateNitro(int);
    void _pitch(float);
    void removeWheelCollisions();
    void UnRegisterCarSoundsCallbacks();
    void closeDoor(int);
    ISceneNode *getSeatedDummy(int);
    float _accelerateVelocity(float, float, float, float) const;
    void initDoorsAndSeats(int);
    void resetPreviousPos();
    void SetUv(bool);
    bool areDoorsClosed() const;
    void addHealth(int, bool);
    void rent(bool);
    void setWeaponDestinationVector(const vector3df &, float, bool);
    bool isDoorClosing(int) const;
    void _handleWheelie(glitch::core::vector2d<float> const &, const vector3df &);
    int getOpenDoorFromInsideAnimation(int) const;
    ISceneNode *getMesh();
    void RegisterCarSoundsCallbacks();
    float getTargetSpeed() const;
    int getNearestDoor(const Character &);
    bool isOnWater() const;
    void immobilize();
    void enableLights(bool);
    int getPushedOutAnimation(int) const;
    ISceneNode *getSmokeNode(bool);
    void adjustPosForSquishedPedestrian(glitch::core::aabbox3d<float> const &);
    void setHasBeenStolen();
    Wheel *getWheel(int);
    bool isInWater() const;
    int getCloseDoorFromInsideAnimation(int) const;
    void onCameraEnter();
    void toggleInterior(bool);
    void playHorn();
    bool canPlayNPCEngineSound() const;
    bool isSeatAccessible(int) const;
    void clearWithNitro();
    void resetDoorsAnimations();
    bool swapSeats(int);
    void _getTurboDataHandles(TurboSoundSettings &, Structs::VehicleSoundPack *);
    int getBurnoutAnimation() const;
    int getVelDirec();
    float getCrushOffset() const;
    void setCrashed();
    void closeAllDoors();
    void hideWheels();
    int getAccessibleSeat() const;
    void swapSeats(Character *, int, int);
    int getCloseDoorFromOutsideAnimation(int) const;
    ISceneNode *getFireNode(bool);
    bool isDoorOpened(int) const;
    void _yaw(float);
    int getNearestDoor(Character *) const;
    void stopSiren();
    float _adjustEnginePitch(unsigned int);
    void cleanDoors();
    void _roll(float);
    int getThrowOutAnimation(int) const;
    void showWheels();
    bool isDoorUsable(const Character *, int) const;
    bool hasAccessibleSeat() const;
    void _setRoll(float);
    int getExitAnimation(int) const;
    bool isCompletelyGrounded() const;
    ISceneNode *getCrushedDebrisNode(bool);
    bool addPassenger(Character *);
    void getLodNodes();
    void cleanSeats();
    void onDoorClosed();
    void _setPitch(float);
    void setDoorAnimation(int, int, void (*)(glitch::scene::ITimelineController *, void *));
    const glitch::core::aabbox3d<float> &GetMeshBoundingBox(const ISceneNode *) const;
    bool isDoorClosed(int) const;
    void _handleDriverLean();
    void showOccupants();
    int getThrownOutAnimation(int) const;
    bool isDoorLocked(int) const;
    int getPushOutAnimation(int) const;
    bool isDoorOpening(int) const;
    void _shiftWeight(vector3df &, float);

    int getWheelCount() const { return wheelCount; }
    bool canIgnoreCollision(const Vehicle *other) const { return unknown_368 && other && other->unknown_369; }
    bool isDriver(const Character *character) const { return character == getDriver(); }
    bool isPlayerDriving() const
    {
        Character *driver = getDriver();
        return Player::s_player == driver;
    }
    int getDoorCount() const { return doorCount; }
    int getSeatCount() const { return seatCount; }
    int getDoorSeat(int door) const { return door >= 0 && door < doorCount ? doors[door].seat : -1; }
    int getSeatFirstDoor(int seat) const { return seat < seatCount ? seats[seat].firstDoor : -1; }
    int getSeatDoor(int seat) const { return seat < seatCount ? seats[seat].door : -1; }
    void takeDoor(Character *character, int door)
    {
        setDoorUser(character, door);
        character->setAssignedVehicleDoor(door, 0);
    }
    ISceneNode *getDummyOfSeat(int seat) const { return seat < seatCount ? seats[seat].dummy : 0; }
    Character *getDriver() const { return seatCount > 0 ? seats[0].occupant : 0; }
    bool canDriverLean() const;

    static const Rtti sRtti;
    static int m_heavyHitParticlePoolId;
    static int m_doubleNitroParticlePoolId;
    static int m_singleNitroParticlePoolId;
    static bool s_radioOn;
    ISceneNode *shadowNode;  // name from the sibling projects
    ISceneNode *beaconNode;  // name from the sibling projects
    bool unknown_1a8;
    bool unknown_1a9;
    bool unknown_1aa;
    bool unknown_1ab;
    unsigned char unknown_1ac[8];
    float targetSpeed;
    unsigned char unknown_1b8[4];
    int spawnType;
    vox::EmitterHandle skidHandle;
    bool skidPlaying;
    unsigned char unknown_1e9[3];
    ISceneNode *effectsParent;
    bool unknown_1f0;
    unsigned char unknown_1f1[3];
    LightNodeInfo frontLights;
    LightNodeInfo rearLights;
    LightNodeInfo sirenLights;
    std::vector<int, GameAllocator<int> > unknown_284;
    vector3df unknown_290;
    vector3df basisY;
    vector3df basisX;
    vector3df basisZ;
    float impactSpeed;  // name inferred
    int driveDirection;  // name inferred
    int previousDriveDirection;  // name inferred
    unsigned char unknown_2cc[4];
    float rotationZ;
    float rotationX;
    float rotationY;
    int wheelCount;
    Wheel *wheels;
    float accelerationForce;
    float reverseForce;
    float braking;
    unsigned int mass;
    float tireGrip;
    float unknown_2f8;
    float unknown_2fc;
    float unknown_300;
    float weight;  // name inferred
    float unknown_308;
    float unknown_30c;
    float unknown_310;
    float unknown_314;
    int unknown_318;
    float unknown_31c;
    float unknown_320;
    bool unknown_324;
    unsigned char unknown_325[3];
    float bodyLength;  // names inferred
    float bodyWidth;
    float wheelieForce;  // name inferred
    float unknown_334;
    unsigned char unknown_338[12];
    b2Joint *burnoutJoint;
    unsigned char unknown_348[8];
    bool burnoutActive;
    bool burnoutEnabled;
    bool wheelieEnabled;  // name inferred
    unsigned char unknown_353;
    float wheelieScale;  // name inferred
    bool attacked;
    unsigned char unknown_359[3];
    float previousAcceleration;  // name inferred
    float impactDamageScale;  // name inferred
    Weapon *turretWeapon;  // name inferred
    bool unknown_368;
    bool unknown_369;
    unsigned char unknown_36a[2];
    float crushOffset;
    int unknown_370;
    int unknown_374;
    bool overrideCharacterTurn;
    bool overrideCharacterLean;
    unsigned char unknown_37a[2];
    vector3df collisionPosition;
    vector3df collisionNormal;
    bool crashed;
    unsigned char unknown_395[3];
    int collisionMaterial;
    Vehicle *collisionVehicle;
    int pendingCollisions;
    int radioStation;
    int unknown_3a8;
    int unknown_3ac;
    GameString npcEngineSound;
    GameString npcSecondEngineSound;
    vox::EmitterHandle npcEngineHandle;
    vox::EmitterHandle npcSecondEngineHandle;
    vox::EmitterHandle engineHandle;
    vox::EmitterHandle secondEngineHandle;
    int unknown_458;
    int unknown_45c;
    bool unknown_460;
    unsigned char unknown_461[3];
#ifdef VEHICLE_USES_LIBRARY_CONTAINERS
    GameString smallImpactSound;
    GameString mediumImpactSound;
    GameString hardImpactSound;
#else
    const char *smallImpactSound;
    const char *mediumImpactSound;
    const char *hardImpactSound;
#endif
    float unknown_470;
    float unknown_474;
    float unknown_478;
    float unknown_47c;
    float unknown_480;
    unsigned int trailWidth;
    unsigned int unknown_488;
    unsigned int fireStartTime;
    unsigned int fireUpdateTime;
    float unknown_494;
    float unknown_498;
    std::vector<int, GameAllocator<int> > loadReferenceRpm;  // names from the sound settings
    std::vector<int, GameAllocator<int> > loadLowerRpm;
    std::vector<int, GameAllocator<int> > loadUpperRpm;
    std::vector<int, GameAllocator<int> > coastReferenceRpm;
    std::vector<int, GameAllocator<int> > coastLowerRpm;
    std::vector<int, GameAllocator<int> > coastUpperRpm;
    Character *targetingCharacter;
    int gearProfile;
    float gearProgress;
    int defaultRadioStation;
    bool unknown_4f4;
    bool unknown_4f5;
    unsigned char unknown_4f6[2];
    float unknown_4f8;
    bool usingNitro;
    unsigned char unknown_4fd[3];
    int nitroTimer;
    unsigned char unknown_504[8];
    bool turnRight;
    unsigned char unknown_50d[3];
    float turnIntensity;
    float pitchMotion;
    unsigned int vehicleFlags;
    unsigned int stopTime;  // name inferred
    unsigned char unknown_520[4];
    float acceleratorAmount;
    unsigned char unknown_528[4];
    float throttle;
    int gear;
    vector3df crashDirection;
    unsigned char unknown_540[4];
    bool unknown_544;
    unsigned char unknown_545[3];
    int unknown_548;
    bool unknown_54c;
    bool unknown_54d;
    bool stopWhenSlow;
    unsigned char unknown_54f[1];
    float engineForce;
    float unknown_554;
    int unknown_558;
    unsigned char unknown_55c[4];
    glitch::video::ITexture *unknown_560;
    glitch::video::ITexture *unknown_564;
    ISceneNode *unknown_568;
    bool unknown_56c;
    bool destroyed;
    unsigned char unknown_56e[2];
    int uniqueId;
    int explosionType;  // name inferred
    int highlightOffset;
    CarSounds *carSounds;
    CSUpdateParameters *soundParameters;
    unsigned int idleRpm;
    unsigned int unknown_588;
    unsigned int currentRpm;
    int soundMode;
    bool soundTrigger;
    unsigned char unknown_595[3];
    int soundIdleRpm;
    int rpmRange;
    float unknown_5a0;
    float enginePitchSpeed;
    float npcMaxSpeed;
    float baseNpcMaxSpeed;
    int engineLoad;
    int loadTimer;
    float previousGear;
    float previousX;
    float previousY;
    float previousZ;
    bool stolen;
    unsigned char unknown_5c9[3];
    CCarMorphingMesh *morphingMesh;
    bool unknown_5d0;
    bool unknown_5d1;
    unsigned char unknown_5d2[2];
    float damageFactor;  // name from Miami Vindication
    int maxHealth;
    int health;
    int unknown_5e0;
    int baseMaxHealth;  // name inferred
    int achievementId;
    int unknown_5ec;
    int unknown_5f0;
    unsigned char unknown_5f4[4];
    vox::EmitterHandle sirenHandle;
    vox::EmitterHandle turretHandle;
    unsigned char unknown_648[80];
    int unknown_698;
    int unknown_69c;
    int unknown_6a0;
    int unknown_6a4;
    int unknown_6a8;
    float unknown_6ac;
    boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator> explosionAnimator;
    glitch::scene::ITimelineController *explosionTimeline;
    int unknown_6b8;
    int unknown_6bc;
    bool unknown_6c0;
    bool unknown_6c1;
    bool isTransparent;  // name inferred
    unsigned char unknown_6c3[5];
    bool unknown_6c8;
    unsigned char unknown_6c9[7];
    bool immobilized;
    unsigned char unknown_6d1[23];
    float unknown_6e8;
    unsigned char unknown_6ec[12];
    Structs::VehicleSoundPack *soundPack;
    float capAngle;  // name inferred
    bool unknown_700;
    unsigned char unknown_701[3];
    float unknown_704;
    float unknown_708;
    bool unknown_70c;
    unsigned char unknown_70d[3];
    ISceneNode *lodNodes[32];  // indexed by LodNode
    bool exploding;
    bool exploded;
    bool fireSwitch;
    bool unknown_793;
    bool sirenPlaying;
    bool unknown_795;
    unsigned char unknown_796[2];
    vox::EmitterHandle nitroHandle;
    bool nitroSoundPlaying;
    unsigned char unknown_7c1[3];
    int swappedFrom;
    int swappedTo;
    int doorsAndSeatsIndex;
    int seatCount;
    int doorCount;
    bool hasDoors;
    bool unknown_7d9;
    unsigned char unknown_7da[2];
    Seat *seats;
    bool unknown_7e0;
    unsigned char unknown_7e1[7];
    Door *doors;
    bool drawDoorsAndSeats;  // name inferred
    unsigned char unknown_7ed;
    bool logDamage;  // name inferred
    bool logDoorUsers;
    bool drawVelocity;  // name inferred
    unsigned char unknown_7f1[3];
    float unknown_7f4;
    AttachedParticleSystem nitroParticles;
    bool nitroActive;
    unsigned char unknown_805[3];
    AttachedParticleSystem heavyHitParticles;
    bool heavyHitActive;
    unsigned char unknown_815[3];
    VehicleTab *debuggerTab;
    static GameObjectType::Enum sType;
    static int accelerometerLeanCenter;
    static const int FIRST_CAR_STRID;
};

// Number of engine sounds that vehicles driven by others are playing (unnamed in retail).
extern int npcEngineSoundCount __attribute__((visibility("hidden")));

// Accessors that retail keeps as weak copies, so they were inline there.

VEHICLE_INLINE float *Vehicle::getSunOcclusion() { return &sunOcclusion; }
VEHICLE_INLINE glitch::collada::CSkinnedMeshSceneNode *Vehicle::getSkinMesh() { return skinMesh; }
VEHICLE_INLINE int Vehicle::getTargetingOffset() const { return 100; }
VEHICLE_INLINE b2Body *Vehicle::getBody() const { return body; }

VEHICLE_INLINE void Vehicle::playDriveSfx(unsigned int) {}
VEHICLE_INLINE void Vehicle::spinWheels(float) {}
VEHICLE_INLINE void Vehicle::motionPitch(float pitch) { pitchMotion = pitch; }
VEHICLE_INLINE float Vehicle::GetTireGrip() const { return tireGrip; }
VEHICLE_INLINE int Vehicle::getSpawnType() { return spawnType; }
VEHICLE_INLINE void Vehicle::setSpawnType(int type) { spawnType = type; }
VEHICLE_INLINE bool Vehicle::hasLod() const { return lodNodes[LOD_WINDOWS_1] || lodNodes[LOD_BODY_2]; }
VEHICLE_INLINE int Vehicle::getMaxHealth() const { return maxHealth; }
VEHICLE_INLINE int Vehicle::getHealth() const { return health; }
VEHICLE_INLINE bool Vehicle::isDead() const { return health <= 0; }
VEHICLE_INLINE bool Vehicle::isTaggedForKill() const { return (vehicleFlags & VEHICLE_TAGGED_FOR_KILL) != 0; }
VEHICLE_INLINE bool Vehicle::hasWheels() const { return true; }
VEHICLE_INLINE bool Vehicle::shouldOverrideCharacterTurn() const { return overrideCharacterTurn; }
VEHICLE_INLINE bool Vehicle::shouldOverrideCharacterLean() const { return overrideCharacterLean; }
VEHICLE_INLINE float Vehicle::getTurnIntensity() const { return turnIntensity; }
VEHICLE_INLINE float Vehicle::turningRight() const { return turnRight; }
VEHICLE_INLINE float Vehicle::GetBraking() { return braking; }
VEHICLE_INLINE int Vehicle::mustProcessCollision() const { return pendingCollisions; }
VEHICLE_INLINE float Vehicle::getSpeed() const { return speed / 1000.0f * 3600.0f; }
VEHICLE_INLINE float Vehicle::getMaxSpeed() const { return maxSpeed; }

VEHICLE_INLINE vector3df Vehicle::getLinearVelocity() const
{
    return vector3df(getBody()->GetLinearVelocity().x, getBody()->GetLinearVelocity().y, 0.0f);
}

VEHICLE_INLINE float Vehicle::getHeight() const { return GetPosition().Z - groundHeight; }
VEHICLE_INLINE void Vehicle::removeGlow() {}

#endif
