// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/combat/BulletTraceManager.cpp. Rio
// has two impact nodes for each trace and draws a trace with a fixed colour.
extern "C" {
float sqrtf(float value);
long lrand48();
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);

// Unnamed in the retail symbol table: the first adds to a counter, the second
// takes one from it and returns the rest.
extern void atomicAdd(volatile int *value, int amount);
extern int atomicSubtract(volatile int *value, int amount);

namespace std {
template <class Char> struct char_traits;
template <class Char, class Traits, class Alloc> class basic_string;
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
}

typedef std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > EngineString;

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

private:
    int references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

template <class T> inline void intrusive_ptr_add_ref(T *object)
{
    atomicAdd(reinterpret_cast<int *>(static_cast<IReferenceCounted *>(object)) + 1, 1);
}

namespace video {
class IBuffer : public IReferenceCounted {
};

// Partial storage. The counter comes first.
class CVertexStreams;
void intrusive_ptr_add_ref(const CVertexStreams *streams);
void intrusive_ptr_release(const CVertexStreams *streams);
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U> intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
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
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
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
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result.X += other.X;
        result.Y += other.Y;
        result.Z += other.Z;
        return result;
    }
    vector3d operator-(const vector3d &other) const
    {
        vector3d result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }
    vector3d operator*(T value) const
    {
        vector3d result(*this);
        result.X *= value;
        result.Y *= value;
        result.Z *= value;
        return result;
    }
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    vector3d &operator*=(T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    vector3d &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (length != T(0)) {
            length = T(1) / sqrtf(length);
            X *= length;
            Y *= length;
            Z *= length;
        }
        return *this;
    }
    T getLength() const { return __builtin_sqrtf(X * X + Y * Y + Z * Z); }

    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;

template <class T> class aabbox3d {
public:
    aabbox3d(T minX, T minY, T minZ, T maxX, T maxY, T maxZ)
        : MinEdge(minX, minY, minZ), MaxEdge(maxX, maxY, maxZ)
    {
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> inline vector3d<T> operator*(T value, const vector3d<T> &vector)
{
    return vector * value;
}

template <class T> inline vector3d<T> lerp(const vector3d<T> &from, const vector3d<T> &to, T amount)
{
    return from + (to - from) * amount;
}

template <class T> class CMatrix4 {
public:
    CMatrix4() : isDefinitelyIdentity(false) { makeIdentity(); }
    CMatrix4 &makeIdentity();

private:
    T M[16];
    bool isDefinitelyIdentity;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion &rotationFromTo(const vector3df &from, const vector3df &to);

    float X;
    float Y;
    float Z;
    float W;
};
}

namespace video {
class CVertexAttributeMap;

class CMaterial {
public:
    unsigned char getTechnique() const;
};

void intrusive_ptr_release(const CMaterial *material);

class CVertexStreams {
public:
    ~CVertexStreams();

    mutable int references;
    unsigned int unknown_04[4];
    boost::intrusive_ptr<IBuffer> buffer;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams)
{
    atomicAdd(&streams->references, 1);
}

inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    if (!atomicSubtract(&streams->references, 1))
        delete streams;
}

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE_DISCARD = 5 };

// Keeps a buffer mapped during the life of the object.
class SMapBufferWrite {
public:
    SMapBufferWrite(const boost::intrusive_ptr<IBuffer> &buffer, E_BUFFER_MAP_ACCESS access);
    ~SMapBufferWrite();
    void *get() const { return data; }

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void *data;
};

struct CPrimitiveStream {
    CPrimitiveStream(unsigned int indexCount, unsigned int vertexStart, unsigned int vertexEnd, unsigned short indexType,
                     unsigned short primitiveType)
        : indexOffset(0), indexCount(indexCount), vertexStart(vertexStart), vertexEnd(vertexEnd), indexType(indexType),
          primitiveType(primitiveType)
    {
    }

    boost::intrusive_ptr<IBuffer> indexBuffer;
    unsigned int indexOffset;
    unsigned int indexCount;
    unsigned int vertexStart;
    unsigned int vertexEnd;
    unsigned short indexType;
    unsigned short primitiveType;
};

enum E_TRANSFORMATION_STATE { ETS_WORLD };

class IVideoDriver {
public:
    virtual void slot_000();
    virtual void slot_004();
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
    virtual void slot_044();
    virtual void slot_048();
    virtual void setTransform(E_TRANSFORMATION_STATE state, const core::CMatrix4<float> &matrix);

    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material)
    {
        setMaterial(material, material.get() ? material.get()->getTechnique() : 0xff, 0);
    }
};

// Unnamed in the retail symbol table.
extern void drawStreams(IVideoDriver *driver, const boost::intrusive_ptr<const CVertexStreams> &streams,
                        const CPrimitiveStream &primitives);
}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *output, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *input, SAttributeReadWriteOptions *options);
};
}

namespace scene {
class ISceneNode;

class ITimelineController {
public:
    typedef void (*Callback)(ITimelineController *controller, void *data);

    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void jumpTo(float time);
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
    virtual void setLoop(bool loop);

    void setCallback(Callback function, void *data)
    {
        callback = function;
        callbackData = data;
    }

    float time; // Name inferred.
    Callback callback;
    void *callbackData;
    float startTime;
};

class ISceneNodeAnimator : public IReferenceCounted {
public:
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
    virtual boost::intrusive_ptr<ITimelineController> &getTimelineCtrl();
};

struct AnimatorListNode {
    AnimatorListNode *next;
    AnimatorListNode *previous;
    boost::intrusive_ptr<ISceneNodeAnimator> value;
};

class RenderQueue {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void registerNode(ISceneNode *node, const void *data, const boost::intrusive_ptr<video::CMaterial> *material,
                              int unknown, int layer, int unknown2, int order);
};

class ICameraSceneNode;

struct CSceneManager {
    unsigned int unknown_00[4];
    video::IVideoDriver *videoDriver;
    unsigned int unknown_14[6];
    RenderQueue *renderQueue;
    unsigned int unknown_30[42];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};

class ITriangleSelector;
class ICullingDataConsumer;
struct SRenderTree;
enum E_CULLING_TYPE { EAC_OFF };

// The virtual functions follow the retail vtable of BulletTraceManager; the result types
// of those that this file does not use are inferred.
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    ISceneNode(int id, const core::vector3df &position, const core::quaternion &rotation, const core::vector3df &scale);

    virtual void serializeAttributes(io::IAttributes *output, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *input, io::SAttributeReadWriteOptions *options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *data);
    virtual bool onRegisterSceneNodeCompile(const void *data);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void *data);
    virtual void renderCompile(void *data);
    virtual void getRenderTree(SRenderTree *tree);
    virtual int getRenderVertexCount(void *data) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(const EngineString &name);
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual const core::aabbox3d<float> &getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *data, core::aabbox3d<float> &box) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *data) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual const char *getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimators();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::vector3df &getScale() const;
    virtual void setScale(const core::vector3df &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3df &getPosition() const;
    virtual void setPosition(const core::vector3df &position);
    virtual void setAutomaticCulling(const void *data, E_CULLING_TYPE type);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *data) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector> &selector);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual boost::intrusive_ptr<ISceneNode> clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void resetTransform(bool recursive);
    virtual void setAsShadowCaster(bool caster);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager *manager);
    virtual void onVisibilityChange(bool visible);
    virtual void onChangedSceneManager();

    void updateAbsolutePosition(bool unknown);
    const AnimatorListNode &getAnimators() const;
    core::vector3df getAbsolutePosition() const;

protected:
    unsigned int unknown_004[59];
    CSceneManager *sceneManager;
    unsigned int unknown_0f4[5];
};

class ICameraSceneNode : public ISceneNode {
};

inline void intrusive_ptr_release(ISceneNode *node)
{
    IReferenceCounted *const object = node;
    if (!atomicSubtract(reinterpret_cast<int *>(object) + 1, 1)) {
        object->onDelete();
        delete object;
    }
}
}
}

namespace boost {
// Retail keeps this destructor out of line.
template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();
}

using glitch::core::vector3df;
using glitch::scene::ISceneNode;

// Ends an impact effect.
void BulletAnimCallback(glitch::scene::ITimelineController *controller, void *data);

extern unsigned int g_bulletTraceHead;
extern unsigned int g_bulletTraceTail;

struct BulletTraceVertex {
    vector3df position;
    unsigned int color;
};

class BulletTraceManager : public ISceneNode {
public:
    enum eImpactSize { ImpactSmall, ImpactLarge };

    struct Impact {
        boost::intrusive_ptr<ISceneNode> small;
        boost::intrusive_ptr<ISceneNode> large;
    };

    virtual ~BulletTraceManager();
    virtual bool onRegisterSceneNode(const void *data);
    virtual void onAnimate(float time);
    virtual void render(void *data);
    virtual const glitch::core::aabbox3d<float> &getBoundingBox() const;
    virtual boost::intrusive_ptr<ISceneNode> clone() const;

    void PlayBulletTrace(const vector3df &start, const vector3df &target, bool showImpact, const vector3df &normal,
                         float width, eImpactSize size);
    Impact *getImpacts();

private:
    struct Trace {
        eImpactSize size;
        vector3df start;
        vector3df target;
        vector3df normal;
        bool showImpact;
        float current;
        float progress;
        float rate;
        float width;
    };

    Trace traces[8];
    int traceCount;
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    boost::intrusive_ptr<glitch::video::CVertexStreams> vertexStreams;
    boost::intrusive_ptr<glitch::video::IBuffer> vertexBuffer;
    Impact impacts[8];
};

BulletTraceManager::~BulletTraceManager()
{
}
