// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -finline-limit=300 -fno-unit-at-a-time
// Unit 14 of docs/UNITS.md: all 39 named functions of DayTime.cpp in the order of retail's addresses, with one set of
// class views and no stand-in for a second caller. 35 of 39 match, DayTime::UpdateSkyEntity among them.
// Open:
//   ~DayTime (both copies), 6 words each: the order of the failed checks. Retail inlines ~intrusive_ptr<CLightSceneNode>
//     early and ~intrusive_ptr<CustomSkyBoxSceneNode> late, which needs more callers of the second. The separate file
//     src/game/world/DayTimeDestructor.cpp gets that from an explicit instance.
//   UpdateInfo, 7 words: operand orders in the products of vectors. It matches in src/game/world/DayTimeUpdateInfo.cpp. With
//     that file's vector3d (empty default constructor, no assignment operator) 2 words are left here, but UpdateSkyEntity
//     then loses its match.
//   RegisterLights: 1,812 bytes here with LibraryContainers.h. With the library's own vector it has the retail size and
//     differs in the 4 words of DayTimeRegisterLights.cpp, the signed "<" of the loop over cine_lights.
// The unknown parts of local objects are arrays of int: -fstack-protector guards a function with a local char array,
// and retail calls __stack_chk_fail in no function of this unit.
#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);
extern "C" double acos(double value);
extern "C" void *memset(void *memory, int value, size_t size);
extern "C" void *memcpy(void *destination, const void *source, size_t count);
extern "C" char *strstr(const char *text, const char *part);

void operator delete(void *memory) throw();

void *GlitchAlloc(size_t size, int hint);
void GlitchFree(void *memory);

namespace glf {

struct color_argb {
    unsigned char channel0, channel1, channel2, channel3;
};

class Console {
public:
    static void Println(const char *format, ...);
};

struct Calendar {
    int unknown_00;
    int unknown_04;
    int hour;
    int minute;
    int second;
    int millisecond;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};


class SpinLock {
public:
    void Lock();
    void Unlock();
};

}

namespace glitch {

class IReferenceCountedBase {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }
    bool drop() const { return __sync_sub_and_fetch(&references, 1) == 0; }

private:
    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (object->drop()) {
        const_cast<IReferenceCounted *>(object)->onDelete();
        delete object;
    }
}

// The base of objects without virtual functions. Retail names the instance of CLight.
template <class T>
class ISharedObject {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0)
            delete static_cast<const T *>(this);
    }

private:
    mutable int references;
};

template <class T>
inline void intrusive_ptr_add_ref(const ISharedObject<T> *object) { object->grab(); }
template <class T>
inline void intrusive_ptr_release(const ISharedObject<T> *object) { object->drop(); }

template <class T>
struct ISharedMemoryBlockHeader {
};

namespace memory {

enum E_MEMORY_HINT { EMH_DEFAULT };

// Free matrices, linked through their first word.
extern void *Matrix4Pool;

}

namespace core {

extern glf::SpinLock Matrix4PoolLock;

template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
};

template <class T>
class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}

    T X;
    T Y;
};

inline float reciprocal_squareroot(float value) { return 1.0f / sqrtf(value); }

template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    // Retail's out-of-line copies prove these forms.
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
    vector3d operator-(const vector3d &other) const
    {
        vector3d result(*this);
        result -= other;
        return result;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d operator*(const T factor) const
    {
        vector3d result(*this);
        result *= factor;
        return result;
    }
    vector3d &operator*=(const T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    vector3d &normalize()
    {
        T length = getLengthSQ();
        if (length == 0)
            return *this;
        length = reciprocal_squareroot(length);
        X *= length;
        Y *= length;
        Z *= length;
        return *this;
    }
    vector3d &inlineNormalize()
    {
        const T length = getLengthSQ();
        if (length != 0)
            return *this *= T(1) / sqrtf(length);
        return *this;
    }
    void copyTo(T *values) const
    {
        values[0] = X;
        values[1] = Y;
        values[2] = Z;
    }

    T X;
    T Y;
    T Z;
};

template <class T>
class dimension2d {
public:
    dimension2d(T width, T height) : Width(width), Height(height) {}
    dimension2d &operator*=(const T factor)
    {
        Width *= factor;
        Height *= factor;
        return *this;
    }
    dimension2d operator*(const T factor) const
    {
        dimension2d result(*this);
        result *= factor;
        return result;
    }

    T Width;
    T Height;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}

    float X;
    float Y;
    float Z;
    float W;
};

template <class T>
class vector4d {
public:
    vector4d() : X(0), Y(0), Z(0), W(0) {}
    vector4d(T x, T y, T z, T w) : X(x), Y(y), Z(z), W(w) {}
    vector4d &operator=(const vector4d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    T X;
    T Y;
    T Z;
    T W;
};

template <class T>
class CMatrix4 {
public:
    enum eConstructor { EM4CONST_NOTHING, EM4CONST_COPY, EM4CONST_IDENTITY, EM4CONST_TRANSPOSED };

    CMatrix4(eConstructor constructor = EM4CONST_IDENTITY) : definitelyIdentityMatrix(false)
    {
        switch (constructor) {
        case EM4CONST_NOTHING:
        case EM4CONST_COPY:
            break;
        default:
            makeIdentity();
            break;
        }
    }
    CMatrix4(const CMatrix4 &other, eConstructor constructor = EM4CONST_COPY) : definitelyIdentityMatrix(false)
    {
        switch (constructor) {
        case EM4CONST_IDENTITY:
            makeIdentity();
            break;
        case EM4CONST_NOTHING:
            break;
        case EM4CONST_COPY:
            *this = other;
            break;
        case EM4CONST_TRANSPOSED:
            other.getTransposed(*this);
            break;
        }
    }
    void getTransposed(CMatrix4 &out) const;
    CMatrix4 &operator=(const CMatrix4 &other)
    {
        __builtin_memcpy(this, &other, 65); // The 16 elements and the flag.
        return *this;
    }

    CMatrix4 &makeIdentity()
    {
        definitelyIdentityMatrix = false;
        memset(M, 0, sizeof M);
        M[0] = T(1);
        M[5] = T(1);
        M[10] = T(1);
        M[15] = T(1);
        definitelyIdentityMatrix = true;
        return *this;
    }
    T *pointer()
    {
        definitelyIdentityMatrix = false;
        return M;
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};

inline float clamp(float value, float low, float high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

template <class T>
inline T min_(T a, T b)
{
    return a < b ? a : b;
}

namespace detail {

template <class T, class Id, bool Flag, class Properties, class Traits>
class SIDedCollection {
public:
    Id getId(const char *name) const;
};

}

}

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer, bool addReference = true) : px(pointer)
    {
        if (px != 0 && addReference)
            intrusive_ptr_add_ref(px);
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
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
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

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
namespace video {

class SColorf;
class IVideoDriver;
struct SShaderParameterDef;

class SColor {
public:
    SColor() {}
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }
    void set(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }
    unsigned int getAlpha() const { return a; }
    unsigned int getRed() const { return r; }
    unsigned int getGreen() const { return g; }
    unsigned int getBlue() const { return b; }
    SColor operator*(float factor) const
    {
        return SColor(core::min_((unsigned int)(factor * getAlpha()), 255u), core::min_((unsigned int)(factor * getRed()), 255u),
                      core::min_((unsigned int)(factor * getGreen()), 255u), core::min_((unsigned int)(factor * getBlue()), 255u));
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

class SColorf {
public:
    SColorf() : r(0.0f), g(0.0f), b(0.0f), a(1.0f) {}
    SColorf(float red, float green, float blue, float alpha) : r(red), g(green), b(blue), a(alpha) {}
    SColorf(SColor color)
    {
        const float scale = 1.0f / 255.0f;
        r = color.r * scale;
        g = color.g * scale;
        b = color.b * scale;
        a = color.a * scale;
    }
    SColor toSColor() const
    {
return SColor((unsigned char)(unsigned int)(a * 255.0f), (unsigned char)(unsigned int)(r * 255.0f), (unsigned char)(unsigned int)(g * 255.0f), (unsigned char)(unsigned int)(b * 255.0f));
    }

    float r;
    float g;
    float b;
    float a;
};

namespace detail {

template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace globalmaterialparametermanager {

struct SPropeties;
struct SValueTraits;
class SEmptyBase {
};

}

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameterCvt(unsigned short id, unsigned int index, const T &value);
};

}

class CGlobalMaterialParameterManager
    : public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
                                           detail::globalmaterialparametermanager::SPropeties,
                                           detail::globalmaterialparametermanager::SValueTraits>,
      public detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                         detail::globalmaterialparametermanager::SEmptyBase> {
};

class CTextureManager {
public:
    boost::intrusive_ptr<class ITexture> getTexture(const char *path, const char *unknown);
};

class IVideoDriver {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void setOption(int option, bool enabled); // Uncertain name.

    CTextureManager *getTextureManager() const { return textures; }
    CGlobalMaterialParameterManager *getGlobalMaterialParameterManager() const { return parameters; }
    unsigned short getFogParameterID() const { return fog_parameter; }

private:
    unsigned int data_04[0x31];
    CTextureManager *textures; // +0xc8
    unsigned int unknown_cc[1];
    CGlobalMaterialParameterManager *parameters;
    unsigned char unknown_d4[0x1a];
    unsigned short fog_parameter; // +0xee, the colour. The range follows two parameters later.
};

class ITexture {
public:
    virtual ~ITexture();
    void removeFromTextureManager() const;

    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            delete this;
        } else if (references == 1) {
            // Only the texture manager still refers to this texture.
            boost::intrusive_ptr<ITexture> linked(linkedTexture);
            removeFromTextureManager();
        }
    }

private:
    mutable int references;
    unsigned int unknown_08[0x12];
    boost::intrusive_ptr<ITexture> linkedTexture; // Meaning inferred.
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { texture->grab(); }
inline void intrusive_ptr_release(const ITexture *texture) { texture->drop(); }

enum E_LIGHT_TYPE { ELT_POINT, ELT_SPOT, ELT_DIRECTIONAL, ELT_AMBIENT }; // Uncertain names.

// Partial layout.
// A free matrix of the pool, linked through its first word.
struct PoolNode {
    explicit PoolNode(void *memory) : link(static_cast<void **>(memory)) {}
    void push(void *&head) const
    {
        *link = head;
        head = link;
    }

    void **link;
};
inline PoolNode asNode(void *memory) { return PoolNode(memory); }

// The matrix of a light, from the pool unless the light only refers to it. The name is inferred.
class LightTransform {
public:
    ~LightTransform()
    {
        if (!external) {
            const PoolNode node = asNode(matrix);
            core::Matrix4PoolLock.Lock();
            node.push(memory::Matrix4Pool);
            core::Matrix4PoolLock.Unlock();
        }
        matrix = 0;
    }

private:
    void *matrix;
    bool external;
};

class CLight : public ISharedObject<CLight> {
public:
    unsigned short getType() const { return type; }

    SColorf ambient;  // +0x04
    SColorf diffuse;  // +0x14
    unsigned int unknown_24[1];
    SColorf specular; // +0x28
    unsigned int unknown_38[0x7];
    LightTransform transform; // +0x54
    boost::intrusive_ptr<ITexture> unknown_5c;
    boost::intrusive_ptr<ITexture> unknown_60;
    unsigned short type;
};


class CMaterialRenderer {
public:
    ~CMaterialRenderer();
    unsigned char getTechniqueID(const char *name) const;
    unsigned short getParameterID(const char *name, unsigned short index) const;

    int references;
};

inline void intrusive_ptr_add_ref(CMaterialRenderer *renderer) { __sync_add_and_fetch(&renderer->references, 1); }
inline void intrusive_ptr_release(CMaterialRenderer *renderer)
{
    if (__sync_sub_and_fetch(&renderer->references, 1) == 0) {
        renderer->~CMaterialRenderer();
        operator delete(renderer);
    }
}

// Partial layout.
class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer> &renderer,
                                                    const char *name, unsigned char unknown);
    void setTechnique(unsigned char id) { technique = id; }
    ~CMaterial();
    void grab() const { __sync_add_and_fetch(&references, 1); }
    bool drop() const { return __sync_sub_and_fetch(&references, 1) == 0; }
    int getReferenceCount() const { return references; }
    unsigned short getParameterID(const char *name, unsigned short index) const
    {
        return renderer->getParameterID(name, index);
    }

    void removeFromRootSceneNode() const;

private:
    mutable int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};

inline void intrusive_ptr_add_ref(const CMaterial *material) { material->grab(); }
inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->getReferenceCount() == 2)
        material->removeFromRootSceneNode();
    if (material->drop()) {
        // Unlike a delete expression, this has no null test.
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}

}

namespace video {

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };
enum E_VERTEX_ATTRIBUTE { EVA_COLOR = 18 };

class IBuffer : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void unmapImpl();

    void *map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);
    // Ends one of up to 31 nested mappings; the last one marks the data as changed.
    void unmap()
    {
        if (static_cast<unsigned int>(mapState & 31) <= 1) {
            if (flags & 64) {
                unmapImpl();
            } else if (static_cast<unsigned int>(mapState) >> 5 > 2 && usage != 4) {
                unsigned int changed = flags & 16 ? 0 : 4;
                unsigned int state = data ? flags | 2 : flags;
                flags = changed | state;
            }
            mapState = 0;
        } else {
            mapState = ((mapState & 31) - 1) | (mapState & ~31);
        }
    }

private:
    void *data;
    unsigned char unknown_0c[13];
    unsigned char usage;
    unsigned char flags;
    unsigned char mapState; // Count in bits 0-4, access in bits 5-7.
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short attribute;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    unsigned int getVertexCount() const { return vertexCount; }
    SVertexStream *getStreams() { return reinterpret_cast<SVertexStream *>(this + 1); }
    SVertexStream *getStreamsEnd() { return streamsEnd; }
    SVertexStream *getStream(E_VERTEX_ATTRIBUTE attribute, SVertexStream *begin, SVertexStream *end);
    SVertexStream *getStream(E_VERTEX_ATTRIBUTE attribute)
    {
        return getStream(attribute, getStreams(), streamsEnd);
    }

    mutable int references;

private:
    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned int unknown_0c;
    SVertexStream *streamsEnd;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams)
{
    __sync_add_and_fetch(&streams->references, 1);
}

inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    if (__sync_sub_and_fetch(&streams->references, 1) == 0) {
        streams->~CVertexStreams();
        ::operator delete(const_cast<CVertexStreams *>(streams));
    }
}

// Keeps a buffer mapped while it is in scope.
class ScopedBufferMap {
public:
    ScopedBufferMap(const boost::intrusive_ptr<IBuffer> &source, E_BUFFER_MAP_ACCESS access)
        : buffer(source), data(source->map(access))
    {
    }
    ~ScopedBufferMap()
    {
        if (data)
            buffer->unmap();
    }
    char *get() const { return static_cast<char *>(data); }

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void *data;
};


}

namespace io {

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual ~IAttributeExchangingObject();
};

}

namespace scene {

typedef core::vector3d<float> vector3df;

enum E_SCENE_NODE_TYPE {
    ESNT_COLLADA_MESH = 0x62656164, // 'daeb', uncertain name
    ESNT_LIGHT = 0x7468676c,        // 'lght'
    ESNT_DAEN = 0x6e656164,         // 'daen'
    ESNT_DAER = 0x72656164,         // 'daer'
    ESNT_DAEM = 0x6d656164,         // 'daem'
    ESNT_DAES = 0x73656164,         // 'daes'
    ESNT_DAE_UPPER_M = 0x4d656164   // 'daeM'
};

class ITimelineController {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void setTime(float time);
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual float getClipLength(int clip);
    virtual float getStart() const;
    virtual void unknown_34();
    virtual float getLength() const;
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void setSpeed(float speed);
};

class ISceneNodeAnimator {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void setCurrentAnimation(const char *name);
    virtual int getClipIndex(const char *name);
    virtual void unknown_40();
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineController();
};

struct AnimatorListNode {
    AnimatorListNode *next;
    AnimatorListNode *previous;
    ISceneNodeAnimator *animator;
};

struct AnimatorList {
    AnimatorListNode *first;
    AnimatorListNode *last;
};

class ISceneNode;
typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                    core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > NodeList;

// Link in the parent's list of children.
struct ChildLink {
    ChildLink *next;
    ChildLink *previous;
};

class SceneNodeIterator {
public:
    explicit SceneNodeIterator(ChildLink *link) : node(link) {}
    ISceneNode &operator*() const;
    SceneNodeIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const SceneNodeIterator &other) const { return node != other.node; }

private:
    ChildLink *node;
};

class SceneNodeList {
public:
    SceneNodeIterator begin() { return SceneNodeIterator(root.next); }
    SceneNodeIterator end() { return SceneNodeIterator(&root); }

private:
    ChildLink root;
};

// Partial layout.
class ISceneNode : public virtual io::IAttributeExchangingObject, public ChildLink {
public:
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual const char *getName() const;
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual const vector3df &getScale() const;
    virtual void setScale(const vector3df &scale);
    virtual void unknown_9c();
    virtual void setRotation(const core::quaternion &rotation);
    virtual const vector3df &getPosition() const;
    virtual void setPosition(const vector3df &position);
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual E_SCENE_NODE_TYPE getType() const;
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void setRenderingLayer(int layer);
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();

    const AnimatorList &getAnimators() const;
    void setAbsoluteTransformation(const core::CMatrix4<float> &matrix);
    vector3df getAbsolutePosition() const;
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type, NodeList &nodes);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromName(const char *name);
    ISceneNode *getParent() const { return parent; }
    SceneNodeList &getChildren() { return children; }
    bool isTrulyVisible() const { return (flags & 0x18) == 0x18; } // Uncertain name.

private:
    unsigned int unknown_00c[0x33];
    ISceneNode *parent;     // +0xd8
    SceneNodeList children; // +0xdc
    unsigned int unknown_0e4[0x5];
    unsigned int flags;     // +0xf8
};

inline ISceneNode &SceneNodeIterator::operator*() const
{
    return *static_cast<ISceneNode *>(node);
}

class CEmptySceneNode : public ISceneNode {
public:
    explicit CEmptySceneNode(int id);

private:
    unsigned int unknown_0fc[0x9];
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual const vector3df &getTarget() const;
};

class CLightSceneNode : public ISceneNode {
public:
    explicit CLightSceneNode(bool unknown);
    const boost::intrusive_ptr<video::CLight> &getLight() const { return light; }

private:
    unsigned int unknown_0fc[0x4];
    boost::intrusive_ptr<video::CLight> light;
    unsigned int unknown_110[0x8];
};

// Collects the nodes of a frame. The class name and the meaning of the arguments are not known.
class RenderList {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void registerNode(CLightSceneNode *node, int unknown_1,
                              const boost::intrusive_ptr<video::CMaterial> &material, int unknown_3, int unknown_4,
                              int unknown_5, int unknown_6);
};


class CSceneManager {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void getSceneNodesFromType(E_SCENE_NODE_TYPE type, NodeList &nodes,
                                       const boost::intrusive_ptr<ISceneNode> &root);
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return camera; }

private:
    unsigned int data_04[0xa];

public:
    RenderList *render_list; // +0x2c

private:
    unsigned int unknown_30[0x2a];
    boost::intrusive_ptr<ICameraSceneNode> camera; // +0xd8
};

class IBillboard {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void setSize(const core::dimension2d<float> &size);
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
};

class CBillboardSceneNode : public IBillboard, public ISceneNode {
public:
    CBillboardSceneNode(video::IVideoDriver *driver, int id, const core::vector3d<float> &position,
                        const core::dimension2d<float> &size, video::SColor topColor, video::SColor bottomColor);
    void setMaterial(const boost::intrusive_ptr<video::CMaterial> &material);

private:
    unsigned int unknown_100[0x32];
};


class CMeshBuffer : public IReferenceCounted {
public:
    const boost::intrusive_ptr<video::CVertexStreams> &getVertexStreams() const { return vertexStreams; }

private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual unsigned int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(unsigned int index) const;
};

// A node of a collada mesh. The class name is inferred.
class CMeshSceneNode : public ISceneNode {
public:
    virtual void unknown_f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};

}

namespace collada {

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CRootSceneNode : public scene::ISceneNode {
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *path, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer>
    constructEffect(video::IVideoDriver *driver, const char *name,
                    const boost::intrusive_ptr<CRootSceneNode> &root) const;

private:
    unsigned int unknown_00[0x5];
};

}

// Partial layout.
class IDevice {
public:
    scene::CSceneManager *getSceneManager() const { return scene_manager; }

private:
    unsigned int unknown_00[0x6];
    scene::CSceneManager *scene_manager;
};

}

// Partial layout.
class MyBillboard : public glitch::scene::CBillboardSceneNode {
public:
    glitch::core::dimension2d<float> size; // +0x1c8
    glitch::scene::vector3df direction;    // +0x1d0
};

int exchangeAndAdd(volatile int *value, int amount); // Both unnamed in retail.
void atomicAdd(volatile int *value, int amount);

namespace std {

// The string of the game with the parts that GCC expanded in SetCinematicLightZone.
template <>
class basic_string<char, char_traits<char>, GameAllocator<char> > {
    typedef char Char;
    typedef unsigned int size_type;

    struct _Rep {
        static const size_type _S_max_size = ((size_type(-1) - 12) / sizeof(Char) - 1) / 4;
        static size_type _S_empty_rep_storage[];

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        static _Rep *_S_create(size_type capacity, size_type old_capacity)
        {
            if (capacity > _S_max_size)
                __throw_length_error("basic_string::_S_create");
            const size_type page_size = 4096;
            const size_type malloc_header_size = 4 * sizeof(void *);
            if (capacity > old_capacity && capacity < 2 * old_capacity)
                capacity = 2 * old_capacity;
            size_type size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
            const size_type adjusted_size = size + malloc_header_size;
            if (adjusted_size > page_size && capacity > old_capacity) {
                const size_type extra = page_size - adjusted_size % page_size;
                capacity += extra / sizeof(Char);
                if (capacity > _S_max_size)
                    capacity = _S_max_size;
                size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
            }
            _Rep *rep = new (CustomAlloc(size)) _Rep;
            rep->capacity = capacity;
            rep->references = 0;
            return rep;
        }

        Char *data() { return reinterpret_cast<Char *>(this + 1); }

        Char *_M_grab() { return references < 0 ? _M_clone() : _M_refcopy(); }

        Char *_M_refcopy()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&references, 1);
            return data();
        }

        Char *_M_clone()
        {
            _Rep *copy = _S_create(length, capacity);
            if (length)
                _M_copy(copy->data(), data(), length);
            copy->_M_set_length_and_sharable(length);
            return copy->data();
        }

        void _M_set_length_and_sharable(size_type count)
        {
            references = 0;
            length = count;
            data()[count] = Char();
        }

        void _M_dispose()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        size_type length;
        size_type capacity;
        int references;
    };

    static void _M_copy(Char *to, const Char *from, size_type count)
    {
        if (count == 1)
            *to = *from;
        else
            memcpy(to, from, count);
    }

public:
    basic_string(const basic_string &other) : text(other._M_rep()->_M_grab()) {}
    ~basic_string() { _M_rep()->_M_dispose(); }

private:
    _Rep *_M_rep() const { return &(reinterpret_cast<_Rep *>(text))[-1]; }

    Char *text;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

typedef glitch::scene::vector3df vector3df;

glitch::video::IVideoDriver *GetVideoDriver();
float GetHiResFarPlaneDistance();
float GetLowResFarPlane();
glitch::IDevice *GetDevice();
boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *file,
                                                               glitch::collada::CColladaFactory *factory);

inline void *operator new(size_t size, const char *file, int line, int hint) { return CustomAlloc(size, file, line, hint); }
inline void *operator new(size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    explicit CLightFactory(bool unknown);
    ~CLightFactory();

    static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

private:
    int unknown_04;
};

class World {
public:
    static World sWorld;
    glitch::scene::ISceneNode *GetObjectRoot();
};

class LightZoneInfo;

class EnvZone {
public:
    LightZoneInfo *getLightZone(bool unknown) const;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();
    EnvZone *getCurrentZone() const { return current; }

private:
    int unknown_00;
    EnvZone *current;
};

class LightsManager {
public:
    static LightsManager *GetInstance();
    LightZoneInfo *getLightZone(GameString name);

    unsigned int unknown_00[0x3];
    bool overrides_time;
    float hour; // +0x10
};

class Tweak {
public:
    virtual ~Tweak();
};

extern Tweak *g_dayTweak;
extern int gPatternLength;
extern const signed char *gPattern;

class SkyBoxColors {
public:
    SkyBoxColors();

    unsigned int unknown_00[0x9];
    glitch::video::SColor city[2]; // +0x24
    glitch::video::SColor fog;     // +0x2c
    glitch::core::vector2d<float> fog_range;
};

class CubeMapValues {
public:
    CubeMapValues();

private:
    unsigned int unknown_00[0x5];
};

class SpecValues {
public:
    SpecValues();

private:
    float unknown_00[7];
};

class ZonePostEffectsParam {
public:
    float amount;
    vector3df first;
    vector3df second;
    vector3df third;
};

// Partial layout.
class LightZoneInfo {
public:
    void getSkyboxValues(long long time, SkyBoxColors &values, int index);
    void getCubeMapValues(long long time, CubeMapValues &values, int index);
    void getLightValues(int id, long long time, glitch::video::SColor &diffuse, glitch::video::SColor &specular,
                        glitch::video::SColor &character, vector3df &position, int index);
    void getTimedValues(long long time, glitch::video::SColor &ambient, glitch::core::vector4d<float> &light_map,
                        ZonePostEffectsParam &effects, SpecValues &spec, float amount, int index);
    bool isInterior() const { return interior; }

private:
    int unknown_00;
    char *name;
    bool interior; // Uncertain name.
};

// Partial layout.
class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    CustomSkyBoxSceneNode(const char *file, int id);
    void setNightState(bool night);
    void updateAnim(long long time);
    void setSkyColor(SkyBoxColors &colors, float amount, float first, float second, float third);
    void setCityColor(glitch::video::SColor *colors);
    const boost::intrusive_ptr<MyBillboard> &getSun() const { return sun; }
    const boost::intrusive_ptr<MyBillboard> &getMoon() const { return moon; }

private:
    unsigned int unknown_0fc[0x3];
    boost::intrusive_ptr<MyBillboard> sun;  // +0x108
    boost::intrusive_ptr<MyBillboard> moon; // +0x10c
    unsigned int unknown_110[0x23];
};

class GS3DStuff {
public:
    static void UpdateCubeMapShader(CubeMapValues &values);

    static glitch::core::vector4d<float> s_LightMapFactor;
    static float s_LightMapPercentage[2];
};

class StateMachine {
public:
    static bool s_isInCarRentalMenu;
    static bool s_isInWeaponShopMenu;
};

class PostEffects {
public:
    void setZoneSpecificValues(const ZonePostEffectsParam &effects);
};

class Character {
public:
    static void updateSpecValues(SpecValues &values);
};

class Vehicle {
public:
    static void changeEnvMapTex(bool night);
};

class SunOcclusionManager {
public:
    static SunOcclusionManager *GetInstance();
    void setCurrentSet(int set);
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    void SetLightmapId(int id, float percentage);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    bool isActiveCamera(int type) const;
    glitch::scene::ICameraSceneNode *getCamera() const;
};

class b2Fixture;

class LevelObject {
public:
    bool TestRay(const vector3df &from, vector3df ray, bool unknown3, bool unknown4, bool unknown5, bool unknown6,
                 vector3df *unknown7, vector3df *unknown8, b2Fixture **unknown9, int *unknown10);
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

class Device {
public:
    glitch::scene::CSceneManager *getSceneManager() const { return manager; }

private:
    unsigned int unknown_00[0x6];
    glitch::scene::CSceneManager *manager;
};

// Partial layout.
class Application {
public:
    static Application *GetInstance() { return s_application; }
    Device *getDevice() const { return device; }
    PostEffects *getPostEffects() const { return effects; }

private:
    static Application *s_application;

    unsigned int unknown_00000[0x5eaf];
    Device *device;
    unsigned int unknown_17ac0[0x16];
    PostEffects *effects;
};

struct PhonePerf {
    unsigned char unknown_000[0x10a];
    bool unknown_10a; // Water reflects the light values.
    unsigned char unknown_10b[2];
    bool unknown_10d;
};

struct DayStateInfo {
    const char *name;
    int *start;
    int *duration;
};

extern DayStateInfo gDayStateInfos[4];
extern const char *gDefaultAmbientLightName;
extern PhonePerf *gPhonePerf;
extern float g_cubeMapColorFactor;
extern float g_cubeMapMaxColorFactor;
extern float g_SpecFactor;
extern bool gUseLightMapTransitions;
extern bool gUseDynamicLights;

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const;
};

class DayTime : public IUpdatable {
public:
    enum State { STATE_DAWN, STATE_DAY, STATE_DUSK, STATE_NIGHT };

    static DayTime &Get()
    {
        static DayTime s_dayTime;
        return s_dayTime;
    }

    DayTime();
    virtual ~DayTime();
    virtual void update(double elapsed);
    static void init();
    static void deinit();
    void setTime(int hour, int minute);
    void getTime(glf::Calendar &calendar) const;
    int getHour() const;
    int getMinute() const;
    float getTime() const;
    bool TestTime(int hour, int minute) const;
    bool isDay() const;
    int getStateDuration(State state) const;
    void stateChange();
    void adjustTime();
    void UpdateNeonObjects();
    void UpdateInfo();
    LightZoneInfo *getLightZone();
    void ClearCinematicLightZone();
    void RemoveCineLights();
    void UpdateSkyEntity(glitch::scene::CSceneManager *manager, MyBillboard *billboard,
                         glitch::scene::ISceneNode *node,
                         const boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> &glow,
                         glitch::scene::ISceneNode *lens_flare);
    void RegisterLights(glitch::scene::CSceneManager *manager);
    void SetCinematicLightZone(GameString name, int id);
    void SetLightInfo(glitch::scene::ISceneNode *node, LightZoneInfo *info);
    void AddCineLight(glitch::scene::CLightSceneNode *light);
    void Sleep();
    void UpdateLightZone();

private:
    static const int OneMin = 60000;
    static const int OneHour = 3600000;
    static const int OneDay = 86400000;
    typedef std::vector<glitch::scene::CLightSceneNode *> LightList;

    static float StartTime;
    static int DawnStart, DawnDuration;
    static int DayStart, DayDuration;
    static int DuskStart, DuskDuration;
    static int NightStart, NightDuration;

    float unknown_004;
    int state;               // +0x08
    long long time;          // +0x10, milliseconds
    long long previous_time; // +0x18
    long long last_step;     // +0x20
    long long elapsed_time;  // +0x28
    float time_scale;        // +0x30
    bool paused;             // +0x34
    bool state_changed;
    int unknown_038;
    int unknown_03c;
    bool unknown_040;
    bool use_fixed_hour;     // +0x41
    float fixed_hour;        // +0x44
    float unknown_048;
    glitch::scene::ISceneNode *ambient_node; // +0x4c, inferred
    float unknown_050;
    float unknown_054;
    float unknown_058;
    float unknown_05c;
    float unknown_060;
    bool unknown_064;
    int unknown_068;
    int unknown_06c;
    int unknown_070;
    int unknown_074;         // Durations and times in milliseconds.
    int unknown_078;
    int unknown_07c;
    int unknown_080;
    int unknown_084;
    float unknown_088;
    float unknown_08c;
    float unknown_090;
    float unknown_094;
    float unknown_098;
    float unknown_09c;
    float unknown_0a0;
    float unknown_0a4;
    float unknown_0a8;
    float flare_distances[4]; // +0xac, of the nodes 05, 04, 03 and 02
    float unknown_0bc;
    bool night_environment;  // +0xc0
    float unknown_0c4;
    float unknown_0c8;
    glitch::video::SColorf unknown_0cc;
    glitch::video::SColorf unknown_0dc;
    boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> sun;   // +0xec
    boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> moon;  // +0xf0
    boost::intrusive_ptr<glitch::scene::ISceneNode> lens_flare;     // +0xf4
    boost::intrusive_ptr<glitch::scene::ISceneNode> sun_node;       // +0xf8
    boost::intrusive_ptr<glitch::scene::ISceneNode> moon_node;      // +0xfc
    boost::intrusive_ptr<glitch::scene::CLightSceneNode> lights[2]; // +0x100, of the sun and the moon
    glitch::video::SColor sun_diffuse;  // +0x108, kept while the moon rises
    glitch::video::SColor sun_ambient;
    glitch::video::SColor sun_specular;
    glitch::video::SColor colors[4];                                // +0x114
    glitch::core::CMatrix4<float> light_matrix;                     // +0x124
    glitch::scene::ISceneNode *light_node;                          // +0x168
    glitch::scene::ISceneNode *light_parents[2];                    // +0x16c
    LightZoneInfo *light_zone;                                      // +0x174
    LightZoneInfo *cinematic_light_zone;                            // +0x178
    int cinematic_light_zone_id;                                    // +0x17c
    boost::intrusive_ptr<CustomSkyBoxSceneNode> sky_box;            // +0x180
    int unknown_184;
    LightList zone_lights; // +0x188
    LightList cine_lights; // +0x194
    int unknown_1a0;
    bool unknown_1a4;
};

template <class T>
static inline T interpolate(T from, T to, float amount)
{
    return from + (to - from) * amount;
}

void lerpColor(glitch::video::SColor &out, const glitch::video::SColor &from, const glitch::video::SColor &to, float amount)
{
    out.a = interpolate(from.a, to.a, amount);
    out.r = interpolate(from.r, to.r, amount);
    out.g = interpolate(from.g, to.g, amount);
    out.b = interpolate(from.b, to.b, amount);
}

void lerpColor(glitch::video::SColorf &out, const glitch::video::SColorf &from, const glitch::video::SColorf &to, float amount)
{
    out.a = interpolate(from.a, to.a, amount);
    out.r = interpolate(from.r, to.r, amount);
    out.g = interpolate(from.g, to.g, amount);
    out.b = interpolate(from.b, to.b, amount);
}

void lerpColor(glf::color_argb &out, const glf::color_argb &from, const glf::color_argb &to, float amount)
{
    out.channel0 = interpolate(from.channel0, to.channel0, amount);
    out.channel1 = interpolate(from.channel1, to.channel1, amount);
    out.channel2 = interpolate(from.channel2, to.channel2, amount);
    out.channel3 = interpolate(from.channel3, to.channel3, amount);
}


glitch::video::SColor FromHexa(unsigned int value)
{
    glitch::video::SColor color;
    color.r = value >> 16;
    color.g = value >> 8;
    color.b = value;
    color.a = value >> 24;
    return color;
}

#define DAY_TIME_FILE "../../project_vs2008/../sources_spec/Game/Gangstar/DayTime.cpp"
boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> SunMoonSetup(glitch::scene::CSceneManager *manager,
                                                                      glitch::scene::ISceneNode *light,
                                                                      const char *texture_name,
                                                                      glitch::scene::ISceneNode *child)
{
    const float DISTANCE = 1000.0f;
    const float SIZE = 2048.0f;

    glitch::core::vector3d<float> position = light->getPosition();
    position.normalize();
    position *= DISTANCE;

    boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> billboard(
        new (DAY_TIME_FILE, 248, 1) glitch::scene::CBillboardSceneNode(
            GetVideoDriver(), 0, position, glitch::core::dimension2d<float>(SIZE, SIZE), glitch::video::SColor(255, 255, 255, 255),
            glitch::video::SColor(255, 255, 255, 255)));
    billboard->setRenderingLayer(-1);
    billboard->setVisible(true);

    glitch::collada::CColladaDatabase effects("./CustomEffects.bdae", 0);
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer =
        effects.constructEffect(GetVideoDriver(), "Multilight-fx", boost::intrusive_ptr<glitch::collada::CRootSceneNode>());
    boost::intrusive_ptr<glitch::video::CMaterial> material = glitch::video::CMaterial::allocate(renderer, 0, 0);
    boost::intrusive_ptr<glitch::video::ITexture> texture =
        GetVideoDriver()->getTextureManager()->getTexture(texture_name, 0);
    material->setTechnique(renderer->getTechniqueID("L0_----_Ad_----_----_----_Ndt"));
    const unsigned short diffuse = material->getParameterID("Diffuse", 0);
    material->setParameterCvt(diffuse, 0, texture);
    billboard->setMaterial(material);

    manager->getActiveCamera()->addChild(billboard);
    if (child)
        manager->getActiveCamera()->addChild(child);
    return billboard;
}

#define GAME_NEW(line) new ("../../project_vs2008/../sources_spec/Game/Gangstar/DayTime.cpp", line)

DayTime::DayTime() : unknown_040(false), night_environment(false), unknown_1a0(0), unknown_1a4(false)
{
    time = 27000000;
    previous_time = 26999999;
    time_scale = 1.0f;
    paused = false;
    ambient_node = 0;
    unknown_050 = 1.0f;
    unknown_054 = 4.5f;
    unknown_058 = 9.5f;
    unknown_05c = 14.0f;
    unknown_060 = 19.0f;
    unknown_064 = false;
    unknown_068 = 0;
    unknown_06c = 140;
    unknown_070 = 140;
    unknown_098 = 10.0f;
    unknown_09c = 90.0f;
    unknown_0a0 = 5.0f;
    unknown_0a4 = 40.0f;
    unknown_0a8 = 1.0f;
    flare_distances[0] = 0.0f;
    flare_distances[1] = 100.0f;
    flare_distances[2] = 200.0f;
    flare_distances[3] = 350.0f;
    unknown_0c8 = 50.0f;
    unknown_0cc = glitch::video::SColorf(0.106f, 0.082f, 0.075f, 0.0f);
    unknown_088 = 1.3f;
    unknown_08c = 0.4f;
    unknown_0dc = glitch::video::SColorf(0.0f, 0.078f, 0.078f, 0.0f);
    unknown_074 = 2 * OneHour;
    unknown_078 = 3 * OneHour;
    unknown_07c = OneHour;
    unknown_080 = 18 * OneHour;
    unknown_084 = OneHour;
    unknown_090 = 0.6f;
    unknown_094 = 0.6f;
    unknown_0bc = 0.0f;
    unknown_0c4 = 20.0f;
    use_fixed_hour = false;
    fixed_hour = 0.0f;
    StartTime = 3.0f;
    g_dayTweak = 0;
    unknown_048 = -110.0f;

    sun_node = GAME_NEW(334) glitch::scene::CEmptySceneNode(0);
    moon_node = GAME_NEW(335) glitch::scene::CEmptySceneNode(0);
    lights[0] = GAME_NEW(336) glitch::scene::CLightSceneNode(true);
    lights[1] = GAME_NEW(337) glitch::scene::CLightSceneNode(true);

    glitch::scene::CSceneManager *manager = GetDevice()->getSceneManager();
    World::sWorld.GetObjectRoot()->addChild(lights[0]);
    World::sWorld.GetObjectRoot()->addChild(lights[1]);

    boost::intrusive_ptr<glitch::scene::ISceneNode> scene =
        ConstructScene("./lensflare.bdae", CLightFactory::getInstance());
    lens_flare = scene->getSceneNodeFromName("lensFlare");
    lens_flare->setRotation(glitch::core::quaternion());
    manager->getActiveCamera()->addChild(lens_flare);
    lens_flare->setRenderingLayer(-2);

    sun = SunMoonSetup(manager, sun_node.get(), "./add-glow.tga", 0);
    moon = SunMoonSetup(manager, moon_node.get(), "./add-glow-moon.tga", 0);
    GetVideoDriver()->setOption(1, false);
    sky_box = GAME_NEW(355) CustomSkyBoxSceneNode("backgroundtex.tga", 0);
    World::sWorld.GetObjectRoot()->addChild(sky_box);
    GetVideoDriver()->setOption(1, true);
    Vehicle::changeEnvMapTex(night_environment);

    colors[1].set(204, 204, 204, 255);
    colors[0].set(25, 25, 25, 255);
    colors[2].set(204, 204, 204, 255);
    colors[3].set(255, 255, 255, 255);
    light_matrix.makeIdentity();
    glitch::core::vector3d<float>(-0.41891786f, -0.5015458f, 0.7569410f).copyTo(light_matrix.pointer() + 8);
}

DayTime::~DayTime()
{
}

template <typename T>
static inline const T &minimum(const T &left, const T &right)
{
    return right < left ? right : left;
}

void DayTime::init()
{
    Get().unknown_03c = -1;
}

void DayTime::adjustTime()
{
    if (!light_node)
        return;
    glitch::scene::ISceneNodeAnimator *animator = light_node->getAnimators().first->animator;
    glitch::scene::ITimelineController *timeline = animator->getTimelineController().get();
    long long lengths[4] = {0};
    long long total = 0;
    for (int i = 0; i < 4; ++i) {
        int clip = animator->getClipIndex(gDayStateInfos[i].name);
        lengths[i] = (long long)timeline->getClipLength(clip);
        total += lengths[i];
    }
    int start = (long long)(StartTime * 3600000.0f) % 86400000LL;
    for (int i = 0; i < 4; ++i) {
        *gDayStateInfos[i].start = start;
        *gDayStateInfos[i].duration = lengths[i] * 86400000LL / total;
        start += *gDayStateInfos[i].duration;
    }
}

void DayTime::deinit()
{
    delete g_dayTweak;
    g_dayTweak = 0;
    Get().ambient_node = 0;
}

void DayTime::update(double elapsed)
{
    elapsed = minimum(elapsed, 100.0);
    adjustTime();
    elapsed_time = (long long)elapsed;
    if (!paused) {
        previous_time = time;
        if (use_fixed_hour) {
            time = (long long)(fixed_hour * 3600000.0f);
        } else if (LightsManager::GetInstance()->overrides_time) {
            time = (long long)(LightsManager::GetInstance()->hour * 3600000.0f);
        } else {
            last_step = (long long)(elapsed * 20.0 * time_scale);
            time += last_step;
        }
    }
    UpdateInfo();
}

void DayTime::setTime(int hour, int minute)
{
    time = (hour % 24) * 3600000 + (minute % 60) * 60000;
}

void DayTime::getTime(glf::Calendar &calendar) const
{
    calendar.unknown_00 = 0;
    calendar.unknown_18 = 0;
    calendar.unknown_1c = 0;
    calendar.unknown_20 = 0;
    calendar.hour = getHour();
    calendar.minute = (time % 3600000LL) / 60000LL;
    calendar.second = (time % 60000LL) / 1000LL;
    calendar.millisecond = time % 1000LL;
}

int DayTime::getHour() const
{
    return (time % 86400000LL) / 3600000LL;
}

int DayTime::getMinute() const
{
    return (time % 3600000LL) / 60000LL;
}

float DayTime::getTime() const
{
    return (float)(time % 86400000LL) / 3600000.0f;
}

bool DayTime::TestTime(int hour, int minute) const
{
    long long value = ((hour + minute / 60) % 24) * 3600000 + (minute % 60) * 60000;
    return previous_time <= value && value <= time;
}


// Moves the sun or the moon, its glow and its lens flare along with the camera.
void DayTime::UpdateSkyEntity(glitch::scene::CSceneManager *manager, MyBillboard *billboard,
                              glitch::scene::ISceneNode *node,
                              const boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> &glow,
                              glitch::scene::ISceneNode *lens_flare)
{
    typedef glitch::scene::vector3df vector3df;
    const int DEBUG_CAMERA = 6; // Uncertain name.

    if (node && node->getParent()) {
        vector3df position = node->getParent()->getAbsolutePosition();
        const float scale = node->getParent()->getScale().X;
        position.normalize();
        position *= 1000.0f;

        glitch::scene::ICameraSceneNode *camera = manager->getActiveCamera().get();
        if (glow) {
            if (CameraManager::getInstance()->isActiveCamera(DEBUG_CAMERA)) {
                if (glow->getParent() != World::sWorld.GetObjectRoot())
                    World::sWorld.GetObjectRoot()->addChild(glow);
            } else {
                if (camera != glow->getParent()) {
                    glow->remove();
                    camera->addChild(glow);
                }
                glow->setPosition(position);
            }
        }

        const vector3df eye = manager->getActiveCamera()->getAbsolutePosition();
        if (billboard)
            billboard->direction = position;
        position = position + eye;
        if (billboard) {
            billboard->setPosition(position);
            billboard->setSize(billboard->size * scale);
        }

        if (!lens_flare)
            return;
        if (CameraManager::getInstance()->isActiveCamera(DEBUG_CAMERA)) {
            if (lens_flare->getParent() != World::sWorld.GetObjectRoot()) {
                lens_flare->remove();
                World::sWorld.GetObjectRoot()->addChild(lens_flare);
            }
            glow->setPosition(billboard->getAbsolutePosition());
            vector3df view = (CameraManager::getInstance()->getCamera()->getTarget()
                                    - CameraManager::getInstance()->getCamera()->getAbsolutePosition()).normalize();
            view *= 1500.0f;
            lens_flare->setPosition(camera->getAbsolutePosition() + view);
            const vector3df direction =
                (billboard->getAbsolutePosition() - (camera->getAbsolutePosition() + view)).normalize();
            lens_flare->getSceneNodeFromUID("lens_flare_05-node")->setPosition(direction + direction * flare_distances[0]);
            lens_flare->getSceneNodeFromUID("lens_flare_04-node")->setPosition(direction + direction * flare_distances[1]);
            lens_flare->getSceneNodeFromUID("lens_flare_03-node")->setPosition(direction + direction * flare_distances[2]);
            lens_flare->getSceneNodeFromUID("lens_flare_02-node")->setPosition(direction + direction * flare_distances[3]);
        } else {
            if (camera != lens_flare->getParent()) {
                lens_flare->remove();
                camera->addChild(lens_flare);
            }
            const vector3df view = (camera->getTarget() - camera->getPosition()).normalize() * 1000.0f;
            lens_flare->setPosition(view);
            vector3df sight = billboard->getPosition() - camera->getTarget();
            sight.normalize();
            lens_flare->getSceneNodeFromUID("lens_flare_05-node")->setPosition(sight + sight * flare_distances[0]);
            lens_flare->getSceneNodeFromUID("lens_flare_04-node")->setPosition(sight + sight * flare_distances[1]);
            lens_flare->getSceneNodeFromUID("lens_flare_03-node")->setPosition(sight + sight * flare_distances[2]);
            lens_flare->getSceneNodeFromUID("lens_flare_02-node")->setPosition(sight + sight * flare_distances[3]);
        }
    }
}

bool DayTime::isDay() const
{
    const long long time_of_day = time % 86400000LL;
    return time_of_day >= DawnStart && time_of_day < NightStart;
}

void OverrideVertexColor(boost::intrusive_ptr<glitch::scene::IMesh> mesh, int index,
                         const glitch::video::SColor &color)
{
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams = mesh->getMeshBuffer(index)->getVertexStreams();
    glitch::video::SVertexStream *stream = streams->getStream(glitch::video::EVA_COLOR);
    if (stream == streams->getStreamsEnd())
        return;
    glitch::video::ScopedBufferMap map(streams->getStreams()->buffer, glitch::video::EBMA_WRITE);
    char *vertex = map.get() + stream->offset;
    const int count = streams->getVertexCount();
    for (int i = 0; i < count; ++i) {
        *reinterpret_cast<unsigned int *>(vertex) = color.value;
        vertex += stream->stride;
    }
}

// Colors every mesh of the node, or of the mesh nodes below a root node.
void OverrideVertexColor(glitch::scene::ISceneNode *node, const glitch::video::SColor &color)
{
    const glitch::scene::E_SCENE_NODE_TYPE type = node->getType();
    if (type == glitch::scene::ESNT_DAER || type == glitch::scene::ESNT_DAEN) {
        glitch::scene::NodeList nodes;
        node->getSceneNodesFromType(glitch::scene::ESNT_DAEM, nodes);
        boost::intrusive_ptr<glitch::scene::ISceneNode> *it = nodes.begin().base();
        boost::intrusive_ptr<glitch::scene::ISceneNode> *const end = nodes.end().base();
        while (end != it) {
            boost::intrusive_ptr<glitch::scene::ISceneNode> child = *it++;
            OverrideVertexColor(child.get(), color);
        }
    } else if (type == glitch::scene::ESNT_DAEM || type == glitch::scene::ESNT_DAES ||
               type == glitch::scene::ESNT_DAE_UPPER_M) {
        boost::intrusive_ptr<glitch::scene::IMesh> mesh = static_cast<glitch::scene::CMeshSceneNode *>(node)->getMesh();
        const int count = mesh->getMeshBufferCount();
        for (int i = 0; i < count; ++i)
            OverrideVertexColor(mesh, i, color);
    }
}

#define SET_GLOBAL_PARAMETER(name, value)                                                                              \
    GetVideoDriver()->getGlobalMaterialParameterManager()->setParameter(                                               \
        GetVideoDriver()->getGlobalMaterialParameterManager()->getId(name), 0, value)

namespace {

inline bool isInRange(long long time, int start, int duration)
{
    return time >= start && time < start + duration;
}

}

void DayTime::UpdateInfo()
{
    const int DEBUG_CAMERA = 6; // Uncertain name.

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    const long long now = time % OneDay;
    isDay();
    const int previous_state = state;
    SkyBoxColors sky;
    CubeMapValues cube_map;

    if (isInRange(now, DawnStart, DawnDuration)) {
        if (state != STATE_DAWN) {
            sun_diffuse = lights[0]->getLight()->diffuse.toSColor();
            sun_ambient = lights[0]->getLight()->ambient.toSColor();
            sun_specular = lights[0]->getLight()->specular.toSColor();
            glitch::core::CMatrix4<float> matrix(lights[0]->getAbsoluteTransformation());
            lights[1]->setAbsoluteTransformation(matrix);
            lights[1]->getLight()->type = lights[0]->getLight()->type;
            g_cubeMapColorFactor = 0.0f;
            SET_GLOBAL_PARAMETER("cubeMapColorFactor", g_cubeMapColorFactor);
            state = STATE_DAWN;
        }
    } else if (isInRange(now, DayStart, DayDuration)) {
        if (state != STATE_DAY) {
            g_cubeMapColorFactor = 0.0f;
            SET_GLOBAL_PARAMETER("cubeMapColorFactor", g_cubeMapColorFactor);
            state = STATE_DAY;
        }
    } else if (isInRange(now, DuskStart, DuskDuration)) {
        if (state != STATE_DUSK) {
            g_cubeMapColorFactor = 0.0f;
            SET_GLOBAL_PARAMETER("cubeMapColorFactor", g_cubeMapColorFactor);
            state = STATE_DUSK;
        }
    } else {
        float ratio;
        if (now < NightStart)
            ratio =
                float((now + NightDuration + OneDay - NightStart) % NightDuration) / float(NightDuration);
        else
            ratio = float((now + NightDuration - NightStart) % NightDuration) / float(NightDuration);
        if (state != STATE_NIGHT) {
            sun_diffuse = lights[0]->getLight()->diffuse.toSColor();
            sun_ambient = lights[0]->getLight()->ambient.toSColor();
            sun_specular = lights[0]->getLight()->specular.toSColor();
            glitch::core::CMatrix4<float> matrix(lights[0]->getAbsoluteTransformation());
            lights[1]->setAbsoluteTransformation(matrix);
            lights[1]->getLight()->type = lights[0]->getLight()->type;
            state = STATE_NIGHT;
        }
        g_cubeMapColorFactor = g_cubeMapMaxColorFactor;
        if (ratio < 0.1)
            g_cubeMapColorFactor = ratio * 10.0f * g_cubeMapMaxColorFactor;
        else if (ratio > 0.9)
            g_cubeMapColorFactor = (1.0f - (ratio - 0.9f) * 10.0f) * g_cubeMapMaxColorFactor;
        SET_GLOBAL_PARAMETER("cubeMapColorFactor", g_cubeMapColorFactor);
    }

    LightZoneInfo *zone = getLightZone();
    if (zone) {
        zone->getSkyboxValues(now, sky, cinematic_light_zone_id);
        zone->getCubeMapValues(now, cube_map, cinematic_light_zone_id);
        GS3DStuff::UpdateCubeMapShader(cube_map);
    }
    UpdateNeonObjects();
    state_changed = state != previous_state;
    if (state_changed)
        stateChange();

    CustomSkyBoxSceneNode *sky_node = sky_box.get();
    sky_node->setNightState(state == STATE_NIGHT);
    GetHiResFarPlaneDistance();
    GetLowResFarPlane();
    glitch::core::vector2d<float> fog_range(sky.fog_range.X, sky.fog_range.Y);
    driver->getGlobalMaterialParameterManager()->setParameter(driver->getFogParameterID(), 0, sky.fog);
    driver->getGlobalMaterialParameterManager()->setParameter(driver->getFogParameterID() + 2, 0, fog_range);
    glitch::scene::CSceneManager *manager = Application::GetInstance()->getDevice()->getSceneManager();

    bool sun_visible = false;
    glitch::scene::ISceneNode *node = light_node;
    if (node) {
        glitch::scene::ISceneNodeAnimator *animator = node->getAnimators().first->animator;
        glitch::scene::ITimelineController *timeline = animator->getTimelineController().get();
        animator->setCurrentAnimation(gDayStateInfos[state].name);
        const int start = int(timeline->getStart());
        int length = int(timeline->getLength());
        float ratio;
        float brightness = 1.0f;
        if (state == STATE_NIGHT) {
            if (now < NightStart) {
                ratio = float(now + OneDay - NightStart) / float(NightDuration);
            } else {
                const float elapsed = float(now - NightStart);
                ratio = elapsed / NightDuration;
                brightness = glitch::core::clamp(elapsed / (NightDuration / 100.0f), 0.0f, 1.0f);
            }
        } else {
            if (state == STATE_DAWN)
                brightness = glitch::core::clamp(
                    float(now - *gDayStateInfos[0].start) / (*gDayStateInfos[0].duration / 1.5f), 0.0f, 1.0f);
            ratio = float(now - *gDayStateInfos[state].start) / *gDayStateInfos[state].duration;
        }
        length = int(length * ratio);
        timeline->setSpeed(0.0f);
        length += start;
        timeline->setTime(float(length));
        sky_node->updateAnim(now);

        glitch::scene::ISceneNode *ambient = ambient_node;
        if (!ambient)
            ambient = node->getSceneNodeFromUID(gDefaultAmbientLightName).get();
        glitch::scene::CLightSceneNode *direct = static_cast<glitch::scene::CLightSceneNode *>(
            node->getSceneNodeFromUID(state == STATE_NIGHT ? "moon-light" : "sun-light").get());
        if (!direct)
            direct = static_cast<glitch::scene::CLightSceneNode *>(node->getSceneNodeFromUID("sun-light").get());

        boost::intrusive_ptr<glitch::video::CLight> light = lights[0]->getLight();
        if (direct)
            light->type = glitch::video::ELT_DIRECTIONAL;
        else
            light->type = glitch::video::ELT_AMBIENT;
        sun_visible = !zone->isInterior();
        if (StateMachine::s_isInCarRentalMenu) {
            light->diffuse = colors[0];
            light->ambient = colors[1];
            lights[0]->setAbsoluteTransformation(light_matrix);
        } else if (StateMachine::s_isInWeaponShopMenu) {
            light->diffuse = colors[2];
            light->ambient = colors[3];
            lights[0]->setAbsoluteTransformation(light_matrix);
        } else if (!zone->isInterior()) {
            glitch::video::SColor diffuse;
            glitch::video::SColor specular;
            glitch::video::SColor character;
            vector3df position(0, 0, 0);
            zone->getLightValues(state == STATE_NIGHT, now, diffuse, specular, character, position,
                                 cinematic_light_zone_id);
            diffuse = diffuse * brightness;
            specular = specular * brightness;
            GetVideoDriver()->getGlobalMaterialParameterManager()->setParameterCvt(
                GetVideoDriver()->getGlobalMaterialParameterManager()->getId("SpecColor"), 0,
                glitch::video::SColorf(character));
            light->diffuse = diffuse;
            light->specular = specular;
        }
        boost::intrusive_ptr<glitch::scene::CLightSceneNode> *node_light = lights;
        if (direct && !StateMachine::s_isInCarRentalMenu && !StateMachine::s_isInWeaponShopMenu) {
            vector3df direction = direct->getParent()->getAbsolutePosition();
            direction.normalize();
            glitch::core::CMatrix4<float> matrix;
            matrix.makeIdentity();
            direction.copyTo(matrix.pointer() + 8);
            node_light[0]->setAbsoluteTransformation(matrix);
        }

        glitch::video::SColor ambient_color;
        glitch::core::vector4d<float> light_map;
        ZonePostEffectsParam effects;
        SpecValues spec;
        zone->getTimedValues(now, ambient_color, light_map, effects, spec, unknown_0bc, cinematic_light_zone_id);
        GS3DStuff::s_LightMapFactor = light_map;
        if (!StateMachine::s_isInCarRentalMenu && !StateMachine::s_isInWeaponShopMenu)
            light->ambient = ambient_color;
        Application::GetInstance()->getPostEffects()->setZoneSpecificValues(effects);
        Character::updateSpecValues(spec);
        if (ambient)
            ambient->setVisible(false);
        if (direct)
            direct->setVisible(false);

        light = node_light[1]->getLight();
        if (!zone->isInterior()) {
            brightness = 1.0f - brightness;
            light->diffuse = sun_diffuse * brightness;
            light->specular = sun_specular * brightness;
            light->ambient = glitch::video::SColorf(0.0f, 0.0f, 0.0f, 0.0f);
        }
        if (gPhonePerf->unknown_10a) {
            const glitch::video::SColorf &ambient_light = lights[0]->getLight()->ambient;
            const float average = (ambient_light.g + ambient_light.r + ambient_light.b) * 0.3333;
            const vector3df water_ambient(average, average, average);
            SET_GLOBAL_PARAMETER("WaterAverageAmbient", water_ambient);
            const glitch::video::SColorf specular = lights[0]->getLight()->specular;
            const vector3df water_specular(g_SpecFactor * specular.r, g_SpecFactor * specular.g,
                                           g_SpecFactor * specular.b);
            SET_GLOBAL_PARAMETER("WaterSpecColor", water_specular);
        }
    }

    UpdateSkyEntity(manager, sky_box->getMoon().get(), moon_node.get(), moon, 0);
    UpdateSkyEntity(manager, sky_box->getSun().get(), sun_node.get(), sun, lens_flare.get());
    glitch::scene::CBillboardSceneNode *sun_glow = sun.get();
    glitch::scene::CBillboardSceneNode *moon_glow = moon.get();
    glitch::scene::CBillboardSceneNode *const glows[2] = {sun_glow, moon_glow};
    for (int i = 0; i < 2; ++i) {
        if (glows[i])
            glows[i]->setVisible(false);
    }
    if (lens_flare)
        lens_flare->setVisible(false);

    float moon_alpha = 0.0f;
    {
        boost::intrusive_ptr<glitch::video::CMaterial> material = sky_box->getMoon().get()->getMaterial(0);
        const unsigned short id = material->getParameterID("Object_Alpha", 0);
        if (now < unknown_078)
            moon_alpha = 1.0f - float(now - unknown_074) / unknown_07c;
        if (now > unknown_080)
            moon_alpha = float(now - unknown_080) / unknown_084;
        moon_alpha = glitch::core::clamp(moon_alpha, 0.0f, 1.0f);
        material->setParameter(id, 0, moon_alpha);
    }

    vector3df direction;
    vector3df view = (CameraManager::getInstance()->getCamera()->getTarget()
        - CameraManager::getInstance()->getCamera()->getAbsolutePosition()).inlineNormalize();
    if (moon_alpha > 0)
        direction = sky_box->getMoon()->getPosition() - CameraManager::getInstance()->getCamera()->getAbsolutePosition();
    else
        direction = sky_box->getSun()->getPosition() - CameraManager::getInstance()->getCamera()->getAbsolutePosition();

    // The player hides the sun after a while, unknown_068 counts down.
    if (unknown_068 > 0)
        unknown_068 -= int(elapsed_time);
    Player *const player = Player::s_player;
    if (player && (++unknown_1a0 & 3) == 3) {
        if (direction.Z < -10.0f)
            unknown_1a4 = false;
        else
            unknown_1a4 = player->TestRay(CameraManager::getInstance()->getCamera()->getAbsolutePosition(),
                                                    direction * 20.0f, false, true, true, true, 0, 0, 0, 0);
    }
    if (unknown_064 != unknown_1a4)
        unknown_068 = unknown_1a4 ? unknown_070 : unknown_06c;
    unknown_064 = unknown_1a4;

    if (sun_visible && (unknown_1a4 || float(unknown_068) > 0)) {
        const float remaining = unknown_068;
        const bool changing = remaining > 0;
        float height = 1.0f;
        if (direction.Z < 80.0f)
            height = direction.Z <= 0 ? 0.0f : direction.Z / 80.0f;
        float visibility = 1.0f;
        if (changing) {
            if (unknown_1a4)
                visibility = 1.0f - remaining / unknown_070;
            else
                visibility = remaining / unknown_06c;
        }
        direction.inlineNormalize();
        const float angle =
            acos(glitch::core::clamp(view.dotProduct(direction), -1.0f, 1.0f)) * 57.2957763671875;

        if (sun_glow && moon_alpha == 0 && angle < unknown_09c) {
            const float strength =
                angle > unknown_098 ? 1.0f - (angle - unknown_098) / (unknown_09c - unknown_098) : 1.0f;
            float alpha = strength * visibility;
            unknown_0bc = alpha;
            alpha *= height;
            boost::intrusive_ptr<glitch::video::CMaterial> material = sun_glow->getMaterial(0);
            const unsigned short id = material->getParameterID("Object_Alpha", 0);
            material->setParameter(id, 0, alpha);
            sun_glow->setVisible(false);
            float flare;
            if (angle >= unknown_0a4)
                flare = 0.0f;
            else if (angle > unknown_0a0)
                flare = (1.0f - (angle - unknown_0a0) / (unknown_0a4 - unknown_0a0)) * unknown_0a8;
            else
                flare = 1.0f;
            if (height < 1.0f) {
                if (height >= 0.5f)
                    flare *= (height - 0.5f) * 2.0f;
                else
                    flare = 0.0f;
            }
            const unsigned int intensity = (unsigned int)(flare * 255.0f);
            const glitch::video::SColor tint(255, intensity, intensity, intensity);
            OverrideVertexColor(lens_flare.get(), glitch::video::SColor(tint));
            lens_flare->setVisible(false);
            if (!unknown_040 && CameraManager::getInstance()->isActiveCamera(DEBUG_CAMERA)) {
                unknown_040 = true;
                glitch::scene::NodeList nodes;
                manager->getSceneNodesFromType(glitch::scene::ESNT_COLLADA_MESH, nodes, lens_flare);
                unsigned int i = 0;
                if (i < nodes.size()) {
                    do {
                        nodes[i].get()->setScale(vector3df(0.5f, 0.5f, 0.5f));
                        ++i;
                    } while (i < nodes.size());
                }
            } else if (unknown_040 && !CameraManager::getInstance()->isActiveCamera(DEBUG_CAMERA)) {
                unknown_040 = false;
                glitch::scene::NodeList nodes;
                manager->getSceneNodesFromType(glitch::scene::ESNT_COLLADA_MESH, nodes, lens_flare);
                unsigned int i = 0;
                if (i < nodes.size()) {
                    do {
                        nodes[i].get()->setScale(vector3df(1.0f, 1.0f, 1.0f));
                        ++i;
                    } while (i < nodes.size());
                }
            }
        } else {
            unknown_0bc = 0.0f;
        }
        if (moon_glow && moon_alpha > 0 && angle < unknown_09c) {
            const float strength =
                angle > unknown_098 ? 1.0f - (angle - unknown_098) / (unknown_09c - unknown_098) : 1.0f;
            const float alpha = strength * visibility;
            boost::intrusive_ptr<glitch::video::CMaterial> material = moon_glow->getMaterial(0);
            const unsigned short id = material->getParameterID("Object_Alpha", 0);
            material->setParameter(id, 0, alpha * moon_alpha);
            moon_glow->setVisible(false);
        }
        if (sun_glow && sun_glow->isTrulyVisible()) {
            float factor;
            if (angle > unknown_0c8)
                factor = 0.0f;
            else
                factor = angle > unknown_0c4 ? 1.0f - (angle - unknown_0c4) / (unknown_0c8 - unknown_0c4) : 1.0f;
            const glitch::core::vector4d<float> color((unknown_0cc.r - unknown_0dc.r) * factor,
                                                      (unknown_0cc.g - unknown_0dc.g) * factor,
                                                      (unknown_0cc.b - unknown_0dc.b) * factor, 1.0f);
            SET_GLOBAL_PARAMETER("sunFactor", color);
        } else {
            SET_GLOBAL_PARAMETER("sunFactor", glitch::core::vector4d<float>());
        }
    } else {
        SET_GLOBAL_PARAMETER("sunFactor", glitch::core::vector4d<float>());
    }

    if (gUseLightMapTransitions && zone) {
        const long long current = time;
        int light_map_set = 0;
        if (zone->isInterior()) {
            GS3DStuff::s_LightMapPercentage[0] = 1.0f;
            light_map_set = state == STATE_NIGHT;
        } else {
            const int hour = int(current % OneDay);
            const bool night = hour > unknown_054 * OneHour && hour < unknown_060 * OneHour;
            if (night_environment != night) {
                night_environment = night;
                Vehicle::changeEnvMapTex(night);
            }
            if (hour < unknown_054 * OneHour) {
                GS3DStuff::s_LightMapPercentage[0] = 1.0f;
                GS3DStuff::s_LightMapPercentage[1] = 0.0f;
                unknown_004 = 1.0f;
                SunOcclusionManager::GetInstance()->setCurrentSet(2);
                light_map_set = 3;
            } else {
                const int transition = int(unknown_050 * OneMin);
                float elapsed;
                if (hour >= unknown_060 * OneHour) {
                    elapsed = hour - unknown_060 * OneHour;
                    light_map_set = 3;
                    SunOcclusionManager::GetInstance()->setCurrentSet(2);
                } else if (hour >= unknown_05c * OneHour) {
                    unknown_004 = 0.2f;
                    elapsed = hour - unknown_05c * OneHour;
                    light_map_set = 2;
                    SunOcclusionManager::GetInstance()->setCurrentSet(2);
                } else if (hour >= unknown_058 * OneHour) {
                    unknown_004 = 0.2f;
                    elapsed = hour - unknown_058 * OneHour;
                    light_map_set = 1;
                    SunOcclusionManager::GetInstance()->setCurrentSet(1);
                } else if (hour >= unknown_054 * OneHour) {
                    elapsed = hour - unknown_054 * OneHour;
                    light_map_set = 0;
                    SunOcclusionManager::GetInstance()->setCurrentSet(0);
                }
                const float percentage = elapsed > transition ? 1.0f : elapsed / transition;
                GS3DStuff::s_LightMapPercentage[0] = percentage;
                GS3DStuff::s_LightMapPercentage[1] = 1.0f - percentage;
                if (hour >= unknown_060 * OneHour)
                    unknown_004 = 0.2f + percentage * 0.8f;
                else if (hour >= unknown_054 * OneHour && hour < unknown_058 * OneHour)
                    unknown_004 = 1.0f - percentage * 0.8f;
            }
        }
        CStreamTextureManager::Get()->SetLightmapId(light_map_set, GS3DStuff::s_LightMapPercentage[1]);
        const vector3df factor(GS3DStuff::s_LightMapFactor.X, GS3DStuff::s_LightMapFactor.Y,
                               GS3DStuff::s_LightMapFactor.Z);
        static const char *const names[2] = {"lmpercentage0", "lmpercentage1"};
        for (int i = 0; i < 2; ++i)
            SET_GLOBAL_PARAMETER(names[i], factor * GS3DStuff::s_LightMapPercentage[i]);
    }
    SET_GLOBAL_PARAMETER("lmboost", GS3DStuff::s_LightMapFactor.W);

    if (gUseDynamicLights && sky_node) {
        vector3df flat_view = view;
        vector3df flat_direction = direction;
        flat_view.Z = 0.0f;
        flat_direction.Z = 0.0f;
        flat_view.inlineNormalize();
        flat_direction.inlineNormalize();
        const float angle =
            acos(glitch::core::clamp(flat_view.dotProduct(flat_direction), -1.0f, 1.0f)) * 57.2957763671875;
        sky_node->setSkyColor(sky, glitch::core::clamp(angle / 180.0f * unknown_088, 0.0f, 1.0f), unknown_08c,
                              unknown_090, unknown_094);
        sky_node->setCityColor(sky.city);
    }
}

bool IsNeonVisible(int &frame)
{
    return gPattern[frame++ % gPatternLength] != 0;
}

// Shows or hides every "neon_" child node according to the neon pattern and
// searches the other children recursively.
void ParseSceneNodeList(glitch::scene::ISceneNode &node, int &neonState)
{
    for (glitch::scene::SceneNodeIterator it = node.getChildren().begin(); it != node.getChildren().end(); ++it) {
        glitch::scene::ISceneNode *child = &*it;
        if (strstr(child->getName(), "neon_"))
            child->setVisible(IsNeonVisible(neonState));
        else
            ParseSceneNodeList(*child, neonState);
    }
}

void DayTime::RegisterLights(glitch::scene::CSceneManager *manager)
{
    LightList active;
    if (light_parents[0])
        active.push_back(lights[0].get());
    if (light_parents[1])
        active.push_back(lights[1].get());
    for (unsigned int i = 0; i < zone_lights.size(); ++i)
        active.push_back(zone_lights[i]);
    for (int i = 0; i < (int)cine_lights.size(); ++i)
        active.push_back(cine_lights[i]);
    for (unsigned int i = 0; i < active.size(); ++i) {
        glitch::scene::CLightSceneNode *light = active[i];
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        manager->render_list->registerNode(light, 0, material, 0, 1, 0, 0);
    }
}

void DayTime::UpdateNeonObjects()
{
}

int DayTime::getStateDuration(State state) const
{
    return *gDayStateInfos[state].duration;
}

void DayTime::stateChange()
{
    sky_box->setNightState(state == STATE_NIGHT);
}

LightZoneInfo *DayTime::getLightZone()
{
    return cinematic_light_zone ? cinematic_light_zone : light_zone;
}

void DayTime::ClearCinematicLightZone()
{
    cinematic_light_zone_id = -1;
    cinematic_light_zone = 0;
}


void DayTime::SetCinematicLightZone(GameString name, int id)
{
    cinematic_light_zone_id = id;
    cinematic_light_zone = LightsManager::GetInstance()->getLightZone(name);
}

void DayTime::SetLightInfo(glitch::scene::ISceneNode *node, LightZoneInfo *info)
{
    light_zone = info;
    if (light_node)
        return;
    light_node = node;
    zone_lights.clear();
    if (!light_node)
        return;

    glitch::scene::NodeList nodes;
    light_node->getSceneNodesFromType(glitch::scene::ESNT_LIGHT, nodes);
    for (glitch::scene::NodeList::iterator it = nodes.begin(); it != nodes.end(); ++it) {
        const boost::intrusive_ptr<glitch::scene::ISceneNode> found(*it);
        glitch::scene::CLightSceneNode *light = static_cast<glitch::scene::CLightSceneNode *>(found.get());
        const unsigned short type = light->getLight()->getType();
        const char *name = light->getParent()->getName();
        if (type == glitch::video::ELT_AMBIENT || (type == glitch::video::ELT_POINT && strstr(name, "ambient_"))
            || (type == glitch::video::ELT_DIRECTIONAL && (strstr(name, "sun") || strstr(name, "moon"))))
            light->setVisible(false);
        else
            zone_lights.push_back(light);
    }

    World::sWorld.GetObjectRoot()->addChild(light_node);
    light_parents[0] = light_node->getSceneNodeFromUID("sun_dummy-node").get();
    light_parents[1] = light_node->getSceneNodeFromUID("moon_dummy-node").get();
    if (light_parents[0])
        light_parents[0]->addChild(sun_node);
    if (light_parents[1])
        light_parents[1]->addChild(moon_node);
}

void DayTime::AddCineLight(glitch::scene::CLightSceneNode *light)
{
    cine_lights.push_back(light);
}

void DayTime::RemoveCineLights()
{
    cine_lights.clear();
}

// Jumps from the day to the matching time of the night, or from the night to that of the day.
void DayTime::Sleep()
{
    glf::Console::Println("Sleep...\n");
    const float time = Get().getTime();
    glf::Console::Println("\ttime: %f\n", Get().getTime());
    glf::Console::Println("\thour: %2i\n", Get().getHour());

    const int night = NightStart % OneDay / OneHour;
    const int day = DawnStart % OneDay / OneHour;
    const int night_hours = NightDuration / OneHour;
    const int day_hours = (DawnDuration + DayDuration + DuskDuration) / OneHour;
    glf::Console::Println("\tNight[%i..%i] (%i)\n", night, night + night_hours, night_hours);
    glf::Console::Println("\tDay[%i..%i] (%i)\n", day, day + day_hours, day_hours);

    const int hour = Get().getHour();
    if (time >= day && time < day + day_hours) {
        glf::Console::Println("\tstate: Day\n");
        const float ratio = (float)(hour - day) / day_hours;
        const int jump = (int)(night_hours * ratio);
        Get().setTime(night + jump, 10);
        glf::Console::Println("\tjump: %i (% f)\n", jump, ratio);
        glf::Console::Println("Jump from day %i to night %i\n", hour, Get().getHour());
    } else {
        glf::Console::Println("\tstate: Night\n");
        float ratio;
        if (hour >= night && hour < 24)
            ratio = (float)(24 - hour) / night_hours;
        else
            ratio = (float)(24 - night - day + hour) / night_hours;
        const int jump = (int)(day_hours * ratio);
        Get().setTime(day + jump, 10);
        glf::Console::Println("\tjump: %i (% f)\n", jump, ratio);
        glf::Console::Println("Jump from night %i to day %i\n", hour, Get().getHour());
    }
}

void DayTime::UpdateLightZone()
{
    light_zone = EnvZoneMgr::Get()->getCurrentZone()->getLightZone(gPhonePerf->unknown_10d);
}
