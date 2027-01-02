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

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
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

void intrusive_ptr_release(CMaterial *material);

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

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *data);
    virtual void onAnimate(float time);
    virtual void slot_018();
    virtual void render(void *data);
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void setVisible(bool visible);
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3df &getPosition() const;
    virtual void setPosition(const core::vector3df &position);
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual boost::intrusive_ptr<ISceneNode> clone() const;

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

// Releases one reference and tells whether it was the last one. Name inferred.
inline bool isLastReference(IReferenceCounted *object)
{
    if (!atomicSubtract(reinterpret_cast<int *>(object) + 1, 1))
        return true;
    return false;
}

inline void intrusive_ptr_release(ISceneNode *node)
{
    IReferenceCounted *const object = node;
    if (isLastReference(object)) {
        object->onDelete();
        delete object;
    }
}
}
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
        // Inferred; the end of this inline function decides the block order of onAnimate.
        boost::intrusive_ptr<ISceneNode> getNode(eImpactSize size) const { return size ? large : small; }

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

const glitch::core::aabbox3d<float> &BulletTraceManager::getBoundingBox() const
{
    static glitch::core::aabbox3d<float> emptyBox(0, 0, 0, 0, 0, 0);
    return emptyBox;
}

bool BulletTraceManager::onRegisterSceneNode(const void *)
{
    if (traceCount > 0)
        sceneManager->renderQueue->registerNode(this, 0, &material, 0, 8, 0, 0x7fffffff);
    return true;
}

boost::intrusive_ptr<ISceneNode> BulletTraceManager::clone() const
{
    return boost::intrusive_ptr<ISceneNode>();
}

BulletTraceManager::Impact *BulletTraceManager::getImpacts()
{
    return impacts;
}

// Traces shorter than 400 units are stretched.
void BulletTraceManager::PlayBulletTrace(const vector3df &start, const vector3df &target, bool showImpact,
                                         const vector3df &normal, float width, eImpactSize size)
{
    if (traceCount < 8) {
        const int index = traceCount++;
        traces[index].start = start;
        traces[index].target = target;
        traces[index].showImpact = showImpact;
        traces[index].size = size;
        if (showImpact)
            traces[index].normal = normal;
        traces[index].width = width;
        const vector3df delta = traces[index].target - traces[index].start;
        const float length = delta.getLength();
        if (length < 400.0f)
            traces[index].target = traces[index].start + delta * (400.0f / length);
        traces[index].progress = 1.0f;
        traces[index].rate = 1.0f;
        traces[index].current = traces[index].rate
            + traces[index].progress * -0.01f * static_cast<float>(lrand48() % 100);
        if (traces[index].current + traces[index].progress > 1.0f)
            traces[index].current = traces[index].rate - traces[index].progress - 0.001f;
    }
}

// Draws every trace as one triangle that faces the camera, with one corner at
// the tail and two at the head.
void BulletTraceManager::render(void *)
{
    const boost::intrusive_ptr<glitch::video::IBuffer> buffer(vertexStreams->buffer);
    const glitch::video::SMapBufferWrite map(buffer, glitch::video::EBMA_WRITE_DISCARD);
    BulletTraceVertex *vertices = static_cast<BulletTraceVertex *>(map.get());
    const vector3df camera = sceneManager->activeCamera->getAbsolutePosition();
    sceneManager->videoDriver->setMaterial(material);
    sceneManager->videoDriver->setTransform(glitch::video::ETS_WORLD, glitch::core::CMatrix4<float>());
    for (int i = 0; i < traceCount; ++i) {
        const vector3df head = glitch::core::lerp(traces[i].start, traces[i].target, traces[i].current);
        const vector3df tail = glitch::core::lerp(traces[i].start, traces[i].target, traces[i].current - traces[i].rate);
        vector3df side = (camera - head).crossProduct(tail - head);
        const float width = traces[i].width;
        side.normalize();
        const vector3df offset = width * side;
        vertices[2].position = head;
        vertices[2].color = g_bulletTraceHead;
        vertices[1].position = head + side * width;
        vertices[1].color = g_bulletTraceHead;
        vertices[0].position = tail;
        vertices[0].color = g_bulletTraceTail;
        vertices += 3;
    }
    glitch::video::drawStreams(sceneManager->videoDriver, vertexStreams,
        glitch::video::CPrimitiveStream(traceCount * 3, 0, traceCount * 3, 0xff, 6));
}

// Advances every trace. A trace that has reached its target shows its impact
// and is replaced by the last active trace.
void BulletTraceManager::onAnimate(float)
{
    for (int i = 0; i < traceCount; ++i) {
        traces[i].current += traces[i].progress;
        if (traces[i].current > 1.0f) {
            if (traces[i].showImpact) {
                const boost::intrusive_ptr<ISceneNode> impact = impacts[i].getNode(traces[i].size);
                impact->setVisible(true);
                impact->setPosition(traces[i].target);
                glitch::core::quaternion rotation;
                rotation.rotationFromTo(vector3df(0.0f, -1.0f, 0.0f), traces[i].normal);
                impact->setRotation(rotation);
                impact->updateAbsolutePosition(true);
                glitch::scene::ITimelineController *const controller =
                    impact->getAnimators().next->value->getTimelineCtrl().get();
                if (controller) {
                    controller->setLoop(false);
                    controller->setTime(controller->startTime);
                    controller->setCallback(BulletAnimCallback, impact.get());
                }
            }
            --traceCount;
            traces[i] = traces[traceCount];
            --i;
        }
    }
}
