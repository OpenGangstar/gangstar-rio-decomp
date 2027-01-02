// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/combat/BulletTraceManager.cpp. Rio
// has two impact nodes for each trace and draws a trace with a fixed colour.
// Round 7: in one file with the other members of the class and -fno-toplevel-reorder, C2 gives the retail bytes and
// C1 differs in 8 of 690 words. No file was found that gives both.
// Round 8, two attempts: -fdump-rtl-gcse1 shows the cause. GCSE numbers its expressions by hash bucket. The hash of
// a string address adds the number of its PIC label and a hash of the string's .LCn name, and the bucket of
// "./sfx_muzzle_flash_large.bdae" decides whether its register, and so its stack slot, comes first or last. C2 needs that bucket
// above 75 (of 169), C1 below 36 (of 173). With only these constructors that means 88 to 94 more PIC labels before them in the
// source order of -fno-toplevel-reorder. Tried: the RandomEncountersTweaks constructor before them with that flag (buckets
// 13 and 162), and after all members of the class without it (60 and 138). The source itself is complete.
// Round 9, two attempts with real functions of the same unit in this file; the bucket of "./sfx_muzzle_flash_large.bdae"
// must be above 75 of 169 in C2 and below 36 of 173 in C1. As long as no other string comes first, that is so when C1 starts
// at PIC label 107 to 141 and C2 at 104 to 194 (here: 31 and 62).
// 1. The other members of the class with ConsumableItem and PlayerCustoms, which follow it in retail: C2 starts at 76 and C1
//    at 107. C1 then gives the retail bytes, C2 differs in 6 words, and render() and onAnimate() do not match with this header.
// 2. The members that match in one file (without those two), RandomEncountersTweaks, ConsumableItem and PlayerCustoms, in all
//    combinations: C1 matches in five of them, C2 in none. GCC emits C2 first as soon as PlayerCustoms is there, and
//    the strings of RandomEncountersTweaks move the range of C2 to 131 to 221, which excludes that of C1 in that order.
// Round 10, two files of real neighbours: Script from its first member with BulletAnimCallback (C2 starts at label 57, C1
// at 88) leaves 8 words in both; the same from Script::nextCommand on makes C1 match and leaves 8 words in C2, as the
// hash model above predicts. Labels and strings of the matching functions back to 0x454350 were then counted: the model
// allows no run of neighbours that starts after 0x4673b8, about 1,000 labels and 150 strings before C2, for both constructors.
// With all of Script and RandomEncounterManager the buckets are 139 and 111, so only C2 would match.
// The other functions before 0x483d60 belong to Script and RandomEncounterManager.
extern "C" {
float sqrtf(float value);
long lrand48();
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);

// Unnamed in the retail symbol table: the first adds to a counter, the second
// takes one from it and returns the rest.
extern void atomicAdd(volatile int *value, int amount);
extern int atomicSubtract(volatile int *value, int amount);

namespace glitch {
// Set up before the virtual table pointer, so it is a base class.
class ReferenceCounter {
public:
    ReferenceCounter() : references(0) {}

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

void intrusive_ptr_release(const IReferenceCounted *object);

int raiseReferences(const ReferenceCounter *counter, int amount);

inline void intrusive_ptr_add_ref(const ReferenceCounter *counter)
{
    raiseReferences(counter, 1);
}

namespace video {
class IBuffer : public IReferenceCounted {
public:
    // The name and the parameter meanings are inferred from the caller.
    virtual void setData(unsigned int size, void *data, bool ownsData);

    // Retail has no name for this function; it is at 0x49e9a0.
    void discardLocalCopy();
};

// Partial storage. The counter comes first.
class CVertexStreams;
void intrusive_ptr_add_ref(const CVertexStreams *streams);
void intrusive_ptr_release(const CVertexStreams *streams);
}
}

namespace glitch {
namespace video {
class CVertexStreams;
class IBuffer;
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
    intrusive_ptr &operator=(const intrusive_ptr &other);
    void swap(intrusive_ptr &other)
    {
        T *pointer = other.px;
        other.px = px;
        px = pointer;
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

template <class T> inline intrusive_ptr<T> &intrusive_ptr<T>::operator=(const intrusive_ptr &other)
{
    intrusive_ptr(other).swap(*this);
    return *this;
}

// Retail keeps these functions out of line.
template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::IBuffer> &
intrusive_ptr<glitch::video::IBuffer>::operator=(const intrusive_ptr &other);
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

namespace collada {
class CColladaFactory;
}

namespace video {
class CVertexAttributeMap;

// Partial views; the member names are inferred.
struct SRenderState {
    // Changes the lowest byte of the flags.
    void setBlend(unsigned int value)
    {
        const unsigned char previous = static_cast<unsigned char>(flags);
        flags = (flags & ~0xffu) | value;
        if (previous != value)
            isDirty = true;
    }

    unsigned int flags;
    unsigned int unknown_04[11];
    bool isDirty;
};

struct STechnique {
    unsigned int unknown_00[2];
    SRenderState *state;
};

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned int unknown_08[4];
    STechnique *techniques;
};

class CMaterial {
public:
    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_add_ref(CMaterial *material)
{
    atomicAdd(&material->references, 1);
}
void intrusive_ptr_release(const CMaterial *material);

struct SVertexStream {
    SVertexStream(const boost::intrusive_ptr<IBuffer> &buffer, unsigned int offset, int type, unsigned short count,
                  unsigned short stride)
        : buffer(buffer), offset(offset), type(type), count(count), stride(stride)
    {
    }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    int type;
    unsigned short count;
    unsigned short stride;
};

class CVertexStreams {
public:
    ~CVertexStreams();

    mutable int references;
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned char count, unsigned int attributes);
    void setStream(unsigned int index, const SVertexStream &stream)
    {
        getStreams()[index] = stream;
        updateHomogeneityInternal(false);
    }
    void setVertexCount(unsigned int count) { vertexCount = count; }

public:
    void updateHomogeneityInternal(bool force);

    struct Stream;
    Stream *getStreams() { return reinterpret_cast<Stream *>(this + 1); }

    struct Stream {
        Stream &operator=(const SVertexStream &stream)
        {
            buffer = stream.buffer;
            offset = stream.offset;
            type = stream.type;
            count = stream.count;
            stride = stream.stride;
            return *this;
        }

        boost::intrusive_ptr<IBuffer> buffer;
        unsigned int offset;
        unsigned short unknown_08;
        unsigned short type;
        unsigned short count;
        unsigned short stride;
    };

    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned int unknown_0c[2];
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

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };

// Keeps a buffer mapped during the life of the object.
class SMapBufferWrite {
public:
    SMapBufferWrite(const boost::intrusive_ptr<IBuffer> &buffer, E_BUFFER_MAP_ACCESS access);
    ~SMapBufferWrite();
    void *get() const { return data; }
    // Retail has no name for this function; it is at 0x49fd0c.
    void reset(const boost::intrusive_ptr<IBuffer> &buffer);

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void *data;
};

enum E_MATERIAL_TYPE { EMT_TRANSPARENT = 1 };

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
};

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
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    // The name and the parameter meanings are inferred from the caller.
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size, void *data, bool ownsData);

    unsigned int unknown_04[48];
    CMaterialRendererManager *materials;
};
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
    virtual void setTime(int time);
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

    int unknown_04;
    Callback callback;
    void *callbackData;
    int startTime;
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

struct SceneManager {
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
    virtual void setNameString(const void *name); // takes an engine string in retail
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
    virtual void setSceneManager(SceneManager *manager);
    virtual void onVisibilityChange(bool visible);
    virtual void onChangedSceneManager();

    void updateAbsolutePosition(bool unknown);
    const AnimatorListNode &getAnimators() const;
    core::vector3df getAbsolutePosition() const;

protected:
    unsigned int unknown_004[59];
    SceneManager *sceneManager;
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

using glitch::core::vector3df;
using glitch::scene::ISceneNode;

template glitch::video::CVertexStreams *boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;
template glitch::video::IBuffer *boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
glitch::video::IVideoDriver *GetVideoDriver();
boost::intrusive_ptr<ISceneNode> ConstructScene(const char *file, bool unknown, glitch::collada::CColladaFactory *factory);

class World {
public:
    ISceneNode *GetObjectRoot();

    static World *getInstance() { return &sWorld; }
    static World sWorld;
};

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

    BulletTraceManager();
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

// Creates one vertex buffer for eight traces of three vertices and the two impact nodes of
// each trace.
// C1 and C2 have retail's sizes (2760 and 2716 bytes), but 8 words differ in each: three
// constants that the compiler spills are in other stack slots. The slots depend only on the
// numbers of the compiler's string labels: with 46 to 55 other string literals earlier in the
// file, both match. Which literals retail's file had is not known, so none are invented here.
// GCC's -fgcse numbers the registers of the constants that it shares in the order of a hash table, and the hash of a
// string address adds the number of its position label. All functions of the original file together (they match in one
// file, and GCC then compiles C2 before C1) still need 46 to 52 more labels before the constructors.
BulletTraceManager::BulletTraceManager()
    : ISceneNode(-1, vector3df(0.0f, 0.0f, 0.0f), glitch::core::quaternion(), vector3df(1.0f, 1.0f, 1.0f)), traceCount(0)
{
    material = GetVideoDriver()->materials->createMaterialInstance(glitch::video::EMT_TRANSPARENT, 0);
    material->renderer->techniques->state->setBlend(0x11);
    vertexStreams = glitch::video::CVertexStreams::allocate(0, 0x40001);
    vertexBuffer = GetVideoDriver()->createBuffer(0, 1, 0, 0, true);
    boost::intrusive_ptr<glitch::video::IBuffer> buffer(vertexBuffer);
    vertexStreams->setStream(0, glitch::video::SVertexStream(buffer, 0, 6, 3, sizeof(BulletTraceVertex)));
    vertexStreams->setStream(1, glitch::video::SVertexStream(buffer, 12, 1, 4, sizeof(BulletTraceVertex)));
    vertexStreams->setVertexCount(24);
    void *const data = CustomAlloc(24 * sizeof(BulletTraceVertex),
        "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/BulletTraceManager.cpp", 62, 2);
    buffer->setData(24 * sizeof(BulletTraceVertex), data, true);
    glitch::video::SMapBufferWrite map(buffer, glitch::video::EBMA_WRITE);
    BulletTraceVertex *vertices = static_cast<BulletTraceVertex *>(map.get());
    for (int i = 0; i < 24; ++i) {
        BulletTraceVertex *const vertex = &vertices[i];
        vertex->position = vector3df(0.0f, 0.0f, 0.0f);
        vertices[i].color = i % 3 != 2 ? g_bulletTraceHead : g_bulletTraceTail;
    }
    for (int i = 0; i < 8; ++i) {
        impacts[i].small = ConstructScene("./sfx_muzzle_flash.bdae", true, 0);
        impacts[i].small->setVisible(false);
        impacts[i].large = ConstructScene("./sfx_muzzle_flash_large.bdae", true, 0);
        impacts[i].large->setVisible(false);
        World::sWorld.GetObjectRoot()->addChild(impacts[i].small);
        World::sWorld.GetObjectRoot()->addChild(impacts[i].large);
    }
    map.reset(boost::intrusive_ptr<glitch::video::IBuffer>());
    buffer->discardLocalCopy();
}
