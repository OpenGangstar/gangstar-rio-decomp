// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-toplevel-reorder
// BulletTraceManager's two constructors, with real functions of the same unit in front of them in retail's order.
// Adapted from gangstar-mv-decomp, src/game/combat/BulletTraceManager.cpp. Rio has two impact nodes for each trace.
//
// Every function here reports MATCH (round 14). The constructors alone match only in C2. The reason: three constants of
// a constructor are spilled, and their stack slots follow GCC's gcse hash table. The hash of a string address depends
// on the number of its .LC name and of its position label, so the number of labels in front of the constructors counts.
// With -fno-toplevel-reorder (retail's functions stand in source order) labels are numbered in source order, and both
// constructors match in a window of four labels only. Functions without strings of their own do not move that window.
//
// So this file also holds the only source of Preferences (apart from Load and Save), InitEncryptionKey,
// GetLowResFarPlane, ComputeFadeParameters, CLowResCitySceneManager::drawAllLowRes and CLightFactory::createGeometry.
// Retail has more functions between them; this selection fits the window but does not show what retail's file counted.
// -fstack-protector is for Preferences::Exist.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// An empty enum stands for one whose values this file does not need.

#include "../rendering/ColladaFactory.h"

extern "C" {
float sqrtf(float value);
long lrand48();
char *strstr(const char *text, const char *pattern);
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
class ReferenceCounter;
int raiseReferences(const ReferenceCounter *counter, int amount);

class ReferenceCounter {
public:
    ReferenceCounter() : references(0) {}
    void grab() const { raiseReferences(this, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

void intrusive_ptr_release(const IReferenceCounted *object);

inline void intrusive_ptr_add_ref(const ReferenceCounter *counter)
{
    raiseReferences(counter, 1);
}

namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_READ = 3, EBMA_WRITE = 4 };

class IBuffer : public IReferenceCounted {
public:
    // The name and the parameter meanings are inferred from the caller.
    virtual void setData(unsigned int size, void *data, bool ownsData);

    void *map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);
    void unmap() const;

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

namespace std {

template<class T, class Allocator> class vector {
public:
    unsigned int size() const;
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};

}

namespace glitch {


namespace core {

template<class T, memory::E_MEMORY_HINT Hint> class SAllocator;
template<class T> void heapsort(T *array, int count);

}
}

namespace glitch {
namespace scene {
enum E_SCENE_NODE_RENDER_PASS { ESNRP_UNKNOWN = 0 };
enum E_SCENE_NODE_TYPE {};
}
namespace video {
enum E_ANTIALIASING_SETTING {};
enum E_PIXEL_FORMAT { EPF_12 = 12, EPF_43 = 43 };
enum E_TEXTURE_CUBE_MAP_FACE {};
enum E_TRANSFORMATION_STATE { ETS_WORLD = 0 };
}
}
namespace glitch {
namespace core {
template <class T> class dimension2d;
template <class T> class rect;
template <class T> class triangle3d;
}
namespace scene {
class CMeshBuffer;
class dummy_to_cause_error;
}
namespace video {
class CDriverBinding;
class CPrimitiveStream;
class IRenderBuffer;
class IRenderTarget;
class ITexture;
class SColor;
}
}

namespace glf {
class CoreEvent;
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

template <class T> class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X;
    T Y;
};

typedef vector2d<float> vector2df;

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

    T operator[](int index) const { return M[index]; }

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
        template <class T> const T &getElement(const void *data, unsigned int index) const
        {
            return *reinterpret_cast<const T *>(static_cast<const char *>(data) + index * stride);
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
    unsigned char streamCount;
    unsigned char unknown_0d[7];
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

namespace detail {
struct SVertexAttributeTypeInspection {
    static const unsigned char ValueTypeSize[];
};
}

// Maps the data of one vertex stream. unmap() can end the mapping before the end of the scope.
template <E_BUFFER_MAP_ACCESS Access> class SMapVertexStream {
public:
    explicit SMapVertexStream(const CVertexStreams::Stream *stream)
        : stream(stream), data(static_cast<unsigned char *>(stream->buffer->map(Access)) + stream->offset)
    {
    }
    ~SMapVertexStream() { unmap(); }
    void unmap()
    {
        if (data) {
            stream->buffer->unmap();
            data = 0;
        }
    }
    const void *get() const { return data; }

private:
    const CVertexStreams::Stream *stream;
    unsigned char *data;
};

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
    virtual ~IVideoDriver();
    virtual void onDelete();
    virtual bool beginScene();
    virtual bool endScene();
    virtual void beginScene2D();
    virtual void endScene2D();
    virtual void draw3DLine(const core::vector3d<float> &, const core::vector3d<float> &, SColor);
    virtual void draw3DLines(core::vector3d<float> *, unsigned short *, SColor *, unsigned int, unsigned int);
    virtual void draw3DTriangle(const core::triangle3d<float> &, SColor);
    virtual void draw3DBox(const core::aabbox3d<float> &, SColor);
    virtual void draw2DLine(const core::vector2d<int> &, const core::vector2d<int> &, SColor);
    virtual void draw2DLines(core::vector2d<int> *, unsigned short *, SColor *, unsigned int, unsigned int);
    virtual void draw2DRectangle(const core::rect<int> &, const core::rect<int> &, const SColor *,
                                 const core::rect<int> *);
    virtual void draw(const boost::intrusive_ptr<const CVertexStreams> &streams, const CPrimitiveStream &primitives,
                      CDriverBinding **binding, const boost::intrusive_ptr<const scene::CMeshBuffer> &meshBuffer);
    virtual unsigned int getDriverType() const;
    virtual void getMaximalPrimitiveCount() const;
    virtual void checkDriverReset();
    virtual void getColorFormat() const;
    virtual void setTransform(E_TRANSFORMATION_STATE state, const core::CMatrix4<float> &matrix);
    virtual void getTransform(E_TRANSFORMATION_STATE) const;
    virtual void restoreShadowState();
    // The name and the parameter meanings are inferred from the caller.
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size, void *data, bool ownsData);
    virtual void setMaxTextureSize(const core::dimension2d<int> &);
    virtual void createFrameBuffer(const core::dimension2d<int> &, void *);
    virtual boost::intrusive_ptr<IRenderBuffer> createRenderBuffer(const core::dimension2d<int> &size,
                                                                   E_PIXEL_FORMAT format);
    virtual void createRenderTarget(const boost::intrusive_ptr<ITexture> &, unsigned int, E_ANTIALIASING_SETTING);
    virtual void createMultipleRenderTarget(E_ANTIALIASING_SETTING);
    virtual bool pushRenderTarget(const boost::intrusive_ptr<IRenderTarget> &target);
    virtual boost::intrusive_ptr<IReferenceCounted> popRenderTarget();
    virtual void onResize(const core::dimension2d<int> &);
    virtual void createScreenShot();
    virtual void captureFramebufferImpl(const boost::intrusive_ptr<ITexture> &, const core::vector2d<int> &,
                                        const core::rect<int> &, unsigned char, E_TEXTURE_CUBE_MAP_FACE, bool);
    virtual void setOption(int option, bool enabled); // name inferred

    bool isOptionEnabled(unsigned int option) const { return (options & option) != 0; }

    unsigned int unknown_04[29];
    unsigned int options; // name inferred
    unsigned int unknown_7c[18];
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

    virtual void update(float);
    virtual void willReachClipEnd(float);
    virtual ~ITimelineController();
    virtual void jumpTo(float);
    virtual void setClip(int clip);
    virtual void setClip(const char *name);
    virtual void getClipIndex(const char *) const;
    virtual void getClipCount() const;
    virtual void getClipStart(int) const;
    virtual void getClipEnd(int) const;
    virtual void getClipLength(int) const;
    virtual void getCurrentClipStart() const;
    virtual void getCurrentClipEnd() const;
    virtual void getCurrentClipLength() const;
    virtual void getCurrentClipIndex() const;
    virtual void getClipName(int) const;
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
    virtual void animateNode(ISceneNode *, float);
    virtual void animateNode(ISceneNode *, int);
    virtual void updateTime(float);
    virtual void updateTime(int);
    virtual void clone() const;
    virtual void isEventReceiverEnabled() const;
    virtual void OnEvent(const glf::CoreEvent &event);
    virtual void onBind(ISceneNode *);
    virtual void onUnbind(ISceneNode *);
    virtual void setAnimationClip(int);
    virtual void setAnimationClip(const char *);
    virtual void getAnimationClipIndex(const char *);
    virtual void setTimelineCtrl(const boost::intrusive_ptr<ITimelineController> &);
    virtual boost::intrusive_ptr<ITimelineController> &getTimelineCtrl();
};

struct AnimatorListNode {
    AnimatorListNode *next;
    AnimatorListNode *previous;
    boost::intrusive_ptr<ISceneNodeAnimator> value;
};

class ICameraSceneNode;
class CSceneManager;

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
public:
    virtual void setProjectionMatrix(const core::CMatrix4<float> &projection, bool orthogonal);
    virtual const core::CMatrix4<float> &getProjectionMatrix() const;
    virtual const core::CMatrix4<float> &getViewMatrix() const;
    virtual void setTarget(const core::vector3d<float> &target);
    virtual const core::vector3d<float> &getTarget() const;
    virtual void getTargetNode() const;
    virtual void setUpVector(const core::vector3d<float> &up);
    virtual void getUpVector() const;
    virtual float getNearValue() const;
    virtual float getFarValue() const;
    virtual float getAspectRatio() const;
    virtual float getFOV() const;
    virtual void getFarToInifinity();
    virtual void setNearValue(float value);
    virtual void setFarValue(float value);
};

inline void intrusive_ptr_add_ref(const ICameraSceneNode *camera)
{
    camera->grab();
}

inline void intrusive_ptr_release(const ICameraSceneNode *camera)
{
    const IReferenceCounted *const object = camera;
    glitch::intrusive_ptr_release(object);
}

struct RegistrationState { // name inferred
    unsigned char unknown_00[40];
    bool unknown_28;
};

class CSceneManager {
public:
    struct SDefaultNodeEntry {
        unsigned int unknown_00[4];
    };
    typedef std::vector<SDefaultNodeEntry, core::SAllocator<SDefaultNodeEntry, memory::EMH_DEFAULT> > DefaultNodeList;

    virtual ~CSceneManager();
    virtual void registerNode(ISceneNode *node, const void *data,
                              const boost::intrusive_ptr<video::CMaterial> &material, void *renderData,
                              E_SCENE_NODE_RENDER_PASS pass, const core::vector3d<float> *position, int layer);
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual void getSceneNodeFromId(int id, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromUID(const char *uid, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromName(const char *name, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromType(E_SCENE_NODE_TYPE type, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodesFromType(
        E_SCENE_NODE_TYPE type,
        std::vector<boost::intrusive_ptr<ISceneNode>, core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > &nodes,
        const boost::intrusive_ptr<ISceneNode> &start);
    virtual void registerNodeForRendering(dummy_to_cause_error *unused, ISceneNode *node,
                                          const boost::intrusive_ptr<video::CMaterial> &material, void *renderData,
                                          E_SCENE_NODE_RENDER_PASS pass, const core::vector3d<float> *position,
                                          int layer);
    virtual void registerSceneNodes(const boost::intrusive_ptr<ISceneNode> &root); // name from Miami Vindication

    void setActiveCamera(const boost::intrusive_ptr<ICameraSceneNode> &camera);
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return activeCamera; }

protected:
    void renderListAutoBatching(DefaultNodeList &nodes, bool clear); // unnamed in retail

    boost::intrusive_ptr<ISceneNode> root;
    unsigned char unknown_08[8];
    video::IVideoDriver *driver;
    unsigned char unknown_14[20];
    RegistrationState *registrationState;
    unsigned char unknown_2c[76];
    DefaultNodeList defaultNodes;
    unsigned char unknown_84[84];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
    unsigned char unknown_dc[160];

public:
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

namespace glitch {
namespace scene {

class CMeshBuffer : public IReferenceCounted {
public:
    const boost::intrusive_ptr<video::CVertexStreams> &getVertexStreams() const { return vertexStreams; }

private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

}

namespace collada {

class CColladaDatabase;

struct SGeometry {
    int unknown_00;
    const char *name;
};

class CMesh : public IReferenceCounted {
public:
    virtual void clone() const;
    virtual unsigned int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<scene::CMeshBuffer> getMeshBuffer(unsigned int index) const;
};

}
}

using glitch::core::vector3df;
using glitch::scene::ISceneNode;

// Retail keeps these checks out of line. Without the first one the assertions of createGeometry change places.
template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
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

class Persistence {
public:
    Persistence();
    virtual ~Persistence();

private:
    unsigned char unknown_04[4];
};

class FileStream {
public:
    FileStream(const char *path, int mode);
    ~FileStream();
    bool isOpen() const { return open; }

    static void Delete(const char *path, int mode);

private:
    unsigned char unknown_000[4];
    bool open;
    char unknown_005[1399];
};

extern bool g_devCheat;

class Preferences : public Persistence {
public:
    Preferences();
    virtual ~Preferences();

    static const char *GetDefaultFilename();
    void DeleteFile(const char *path);
    bool Exist(const char *path);
};

// Name inferred. Retail reads the pointer at run time, as for a constant that the
// compiler sees only after its use.
namespace {
extern const char *const defaultFilename;
}

Preferences::Preferences() {}
Preferences::~Preferences() {}

const char *Preferences::GetDefaultFilename() { return defaultFilename; }

bool Preferences::Exist(const char *path)
{
    FileStream file(path, 129);
    return file.isOpen();
}

void Preferences::DeleteFile(const char *path)
{
    if (g_devCheat)
        FileStream::Delete(path, 128);
}

namespace {
const char *const defaultFilename = "Gangstar3.preferences";
}

extern unsigned char gEncryptionKey[16];

static bool s_keyInitialized;  // Name inferred.

// Fills the key with random bytes the first time.
void InitEncryptionKey()
{
    if (s_keyInitialized)
        return;
    for (int i = 0; i < 16; ++i)
        gEncryptionKey[i] = lrand48();
    s_keyInitialized = true;
}

class Character;
class LevelObject;
namespace glf {
class Rtti;
}

namespace Structs {
class GameObjectBasic;
}

class Vehicle;

// Only a few virtual slots are used below.
class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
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
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float amount);
    virtual void motionPitch(float pitch);
    virtual void hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual void getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual LevelObject *GetVehicle(); // name inferred
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

float GetLowResFarPlaneDistance();

float GetLowResFarPlane()
{
    const float farthest = 60000.0f;
    float distance = GetLowResFarPlaneDistance();
    if (distance < farthest) {
        float height = 0.0f;
        if (Player::s_player) {
            LevelObject *object = Player::s_player;
            LevelObject *vehicle = object->GetVehicle();
            if (vehicle)
                object = vehicle;
            height = object->GetPosition().Z;
        }
        float raised = distance + (height - 1000.0f) / 4000.0f * (farthest - distance);
        if (raised > farthest)
            raised = farthest;
        else if (raised < distance)
            raised = distance;
        return raised;
    }
    return distance;
}

// Depth after projection where the fade ends and the inverse of its length.
struct FadeParameters {
    float end;
    float inverseLength;
};

static inline float projectDepth(const glitch::core::CMatrix4<float> &projection, const float &depth)
{
    return projection[14] + projection[10] * depth;
}

FadeParameters ComputeFadeParameters(const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> &camera, float start,
                                     float end, bool fromNearPlane)
{
    float startDepth;
    if (fromNearPlane) {
        const float nearValue = camera->getNearValue();
        const float range = camera->getFarValue() - nearValue;
        startDepth = -(nearValue + start * range);
        end = -(nearValue + end * range);
    } else {
        const float farValue = -camera->getFarValue();
        startDepth = start * farValue;
        end = end * farValue;
    }

    const glitch::core::CMatrix4<float> &projection = camera->getProjectionMatrix();
    start = projectDepth(projection, startDepth);
    end = projection[14] + end * projection[10];
    float length = end - start;
    if (length < 0.01f)
        length = 0.01f;

    FadeParameters parameters;
    parameters.end = end;
    parameters.inverseLength = 1.0f / length;
    return parameters;
}

class CLowResCitySceneManager : public glitch::scene::CSceneManager {
public:
    void setFarPlane(float value);
    void drawAllLowRes(glitch::scene::CSceneManager *source);

private:
    float farPlane;
};

extern bool gDisplayLowRes;

// Draws the low-resolution city behind the normal one. The camera's near plane becomes the old far plane and its far
// plane the low-resolution one; the default nodes are sorted and drawn, and then the camera is restored.
void CLowResCitySceneManager::drawAllLowRes(glitch::scene::CSceneManager *source)
{
    registrationState->unknown_28 = false;
    if (!gDisplayLowRes)
        return;
    setFarPlane(GetLowResFarPlane());
    const bool option = driver->isOptionEnabled(2);
    if (option)
        driver->setOption(2, false);
    boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera = source->getActiveCamera();
    if (camera.get()) {
        source->setActiveCamera(boost::intrusive_ptr<glitch::scene::ICameraSceneNode>());
        const float nearValue = camera->getNearValue();
        const float farValue = camera->getFarValue();
        camera->setNearValue(farValue - 2000.0f);
        camera->setFarValue(farPlane);
        camera->onRegisterSceneNode(0);
        camera->render(0);
        setActiveCamera(camera);
        registerSceneNodes(root);
        if (defaultNodes.size() > 1)
            glitch::core::heapsort(&defaultNodes[0], defaultNodes.size());
        renderListAutoBatching(defaultNodes, true);
        camera->setNearValue(nearValue);
        camera->setFarValue(farValue);
        camera->onRegisterSceneNode(0);
        camera->render(0);
        source->setActiveCamera(camera);
    }
    if (option)
        driver->setOption(2, true);
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    virtual ~CLightFactory();
    virtual boost::intrusive_ptr<glitch::collada::CMesh> createGeometry(const glitch::collada::CColladaDatabase &database,
                                                                        glitch::video::IVideoDriver *driver,
                                                                        glitch::collada::SGeometry *geometry);
};

// Geometry whose name contains "car_body" gets its own copy of vertex stream 1 of mesh buffer 0:
// the first two floats of each vertex, packed in a new driver buffer.
boost::intrusive_ptr<glitch::collada::CMesh> CLightFactory::createGeometry(
    const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
    glitch::collada::SGeometry *geometry)
{
    using namespace glitch::video;
    boost::intrusive_ptr<glitch::collada::CMesh> mesh =
        glitch::collada::CColladaFactory::createGeometry(database, driver, geometry);
    if (strstr(geometry->name, "car_body")) {
        boost::intrusive_ptr<glitch::scene::CMeshBuffer> meshBuffer = mesh->getMeshBuffer(0);
        const glitch::scene::CMeshBuffer *const buffer = meshBuffer.operator->();
        const boost::intrusive_ptr<CVertexStreams> &streams = buffer->getVertexStreams();
        if (streams->streamCount > 1) {
            CVertexStreams::Stream *stream = &streams.get()->getStreams()[1];
            const int vertexCount = streams.get()->vertexCount;
            const unsigned short valueType = stream->type;
            const unsigned int typeSize = detail::SVertexAttributeTypeInspection::ValueTypeSize[valueType];
            const unsigned short componentCount = stream->count;
            const unsigned int size = vertexCount * componentCount * typeSize;
            const unsigned int stride = componentCount * typeSize;
            SMapVertexStream<EBMA_READ> source(stream);
            boost::intrusive_ptr<IBuffer> copy = GetVideoDriver()->createBuffer(0, 0, 0, 0, true);
            copy->setData(size, CustomAlloc(size, "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Utils/CGameFactory.cpp", 293, 2),
                        true);
            SMapBufferWrite mapping(copy, EBMA_WRITE);
            glitch::core::vector2df *destination = static_cast<glitch::core::vector2df *>(mapping.get());
            for (int vertex = 0; vertex < vertexCount; ++vertex)
                destination[vertex] = stream->getElement<glitch::core::vector2df>(source.get(), vertex);
            source.unmap();
            const SVertexStream data(copy, 0, valueType, componentCount, stride);
            buffer->getVertexStreams()->setStream(1, data);
        }
    }
    return mesh;
}

// Creates one vertex buffer for eight traces of three vertices and the two impact nodes of each trace.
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
