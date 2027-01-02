// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// WorldPart::updateBillboards. The function follows CCustomBatchGridSceneNode::updateBillboards of gangstar-mv-decomp,
// src/game/rendering/CCustomBatchGridSceneNode.cpp. In Rio the billboards wait in a set, and their vertices are changed
// through the jobs of the streamed mesh, as in DestructibleInfo.cpp. The class views are partial; members named
// unknown_ have no confirmed use and most other member names are inferred.
//
// What decided the match:
// - vector3d and vector2d keep their components in an array that every member indexes, and the copy constructor of vector3d
//   assigns the components in order.
// - The test for a turned camera is nested: the test of the phone's setting stands in a block of its own. With one joined
//   condition or a helper function GCC estimates the code behind it as less frequent, and maxDistance gets another register.
// - The tests of the distance and of the side are two plain "continue" statements in the loop.
// - An iterator object walks the ranges of a job, and the side of the normal is a dot product with (-Y, X, 0).
typedef __SIZE_TYPE__ size_t;

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
float acosf(float value);
float cosf(float value);
float sinf(float value);
float floorf(float value);
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};

class SpinLock {
public:
    void Lock();
    void Unlock();

private:
    int unknown_00;
};
}

namespace std {

template <class T> class allocator {};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

const _Rb_tree_node_base *_Rb_tree_increment(const _Rb_tree_node_base *node);

template <class T> struct _Rb_tree_node : public _Rb_tree_node_base {
    T value;
};

template <class T> struct _Rb_tree_const_iterator {
    explicit _Rb_tree_const_iterator(const _Rb_tree_node_base *node) : node(node) {}
    const T &operator*() const { return static_cast<const _Rb_tree_node<T> *>(node)->value; }
    _Rb_tree_const_iterator &operator++()
    {
        node = _Rb_tree_increment(node);
        return *this;
    }
    bool operator!=(const _Rb_tree_const_iterator &other) const { return node != other.node; }

    const _Rb_tree_node_base *node;
};

template <class T> class set {
public:
    typedef _Rb_tree_const_iterator<T> iterator;

    iterator begin() const { return iterator(header.left); }
    iterator end() const { return iterator(&header); }
    bool empty() const { return count == 0; }

private:
    int compare;
    _Rb_tree_node_base header;
    size_t count;
};

template <class T, class Allocator = allocator<T> > class deque {
public:
    void push_back(const T &value);

private:
    int unknown_00[10];
};

}

namespace glitch {
class IReferenceCountedBase {
public:
    int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
void intrusive_ptr_release(const IReferenceCounted *object);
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
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};

template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::IBuffer>::intrusive_ptr(const intrusive_ptr &other);
template <> intrusive_ptr<glitch::video::IBuffer>::~intrusive_ptr();
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() { v[0] = 0; v[1] = 0; v[2] = 0; }
    vector3d(T x, T y, T z) { v[0] = x; v[1] = y; v[2] = z; }
    vector3d(const vector3d &other)
    {
        v[0] = other.v[0];
        v[1] = other.v[1];
        v[2] = other.v[2];
    }
    vector3d &operator=(const vector3d &other)
    {
        v[0] = other.v[0];
        v[1] = other.v[1];
        v[2] = other.v[2];
        return *this;
    }
    vector3d operator+(const vector3d &other) const { return vector3d(v[0] + other.v[0], v[1] + other.v[1], v[2] + other.v[2]); }
    vector3d operator-(const vector3d &other) const;
    vector3d &operator-=(const vector3d &other)
    {
        v[0] -= other.v[0];
        v[1] -= other.v[1];
        v[2] -= other.v[2];
        return *this;
    }
    vector3d operator*(T scale) const { return vector3d(v[0] * scale, v[1] * scale, v[2] * scale); }
    vector3d crossProduct(const vector3d &other) const;
    T dotProduct(const vector3d &other) const { return v[0] * other.v[0] + v[1] * other.v[1] + v[2] * other.v[2]; }
    vector3d &normalize();

    T v[3];
};

template <class T> class vector2d {
public:
    vector2d(T x, T y) { v[0] = x; v[1] = y; }
    vector2d(const vector3d<T> &other) { v[0] = other.v[0]; v[1] = other.v[1]; }
    vector2d operator-(const vector2d &other) const { return vector2d(v[0] - other.v[0], v[1] - other.v[1]); }
    T getLengthSQ() const { return v[0] * v[0] + v[1] * v[1]; }
    T dotProduct(const vector2d &other) const { return v[0] * other.v[0] + v[1] * other.v[1]; }

    T v[2];
};

template <class T> class aabbox3d {
public:
    vector3d<T> getCenter() const
    {
        return vector3d<T>((MinEdge.v[0] + MaxEdge.v[0]) * 0.5f, (MinEdge.v[1] + MaxEdge.v[1]) * 0.5f, (MinEdge.v[2] + MaxEdge.v[2]) * 0.5f);
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> inline const T &max_(const T &a, const T &b) { return a < b ? b : a; }
template <class T> inline const T &min_(const T &a, const T &b) { return b < a ? b : a; }
template <class T> inline T clamp(const T &value, const T &low, const T &high) { return min_(max_(value, low), high); }
}

namespace video {
enum E_BUFFER_READ_MAP_ACCESS { EBRMA_UNKNOWN_1 = 1 };

class IBuffer : public IReferenceCounted {
public:
    const void *map(E_BUFFER_READ_MAP_ACCESS access) const;
    void unmap() const;

    char *data;
};

enum E_VERTEX_COMPONENT_TYPE { EVCT_BYTE = 0, EVCT_SHORT = 2, EVCT_UNKNOWN = 0xff };

struct SVertexStream {
    int unknown_00;
    int offset;
    unsigned short unknown_08;
    unsigned short type;
    unsigned short unknown_0c;
    unsigned short stride;
};

class CVertexStreams : public IReferenceCountedBase {
public:
    enum { EVA_NORMAL = 0x20000 };

    const SVertexStream &getPositionStream() const { return *reinterpret_cast<const SVertexStream *>(this + 1); }
    const SVertexStream *begin() const { return reinterpret_cast<const SVertexStream *>(this + 1); }
    const SVertexStream &getNormalStream() const { return begin()[(unsigned char)(textureCoordinateCount + 1)]; }
    bool hasNormals() const { return (attributes & EVA_NORMAL) != 0; }

    unsigned int attributes;
    unsigned int vertexCount;
    unsigned char textureCoordinateCount;
    int unknown_10;
};
}

namespace scene {
struct SProactiveMemoryAllocator;

struct SSegmentInfo {
    SSegmentInfo() : unknown_00(0), box(0) {}

    int unknown_00;
    core::aabbox3d<float> *box;
    int unknown_08[4];
    int unknown_18[4];
};

// One continuous range of vertices; the name is inferred.
struct SVertexRange {
    int offset;
    int size;
    unsigned short before; // skipped bytes at both ends
    unsigned short after;
    SVertexRange *next;

    unsigned int skipped() const { return before + after; }
};

template <class Segment> struct SStreamBatchSegmentInternal {
    unsigned char unknown_00[24];
    SVertexRange *ranges;
    unsigned char unknown_1c[16];
    unsigned short batch;
};

class CMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};

// Unknown slots keep the places of the two that are used.
class ICameraSceneNode : public ISceneNode {
public:
#define UNKNOWN_SLOTS_8(n) \
    virtual void unknown_##n##0(); virtual void unknown_##n##1(); virtual void unknown_##n##2(); \
    virtual void unknown_##n##3(); virtual void unknown_##n##4(); virtual void unknown_##n##5(); \
    virtual void unknown_##n##6(); virtual void unknown_##n##7();
    UNKNOWN_SLOTS_8(0) UNKNOWN_SLOTS_8(1) UNKNOWN_SLOTS_8(2) UNKNOWN_SLOTS_8(3)
    UNKNOWN_SLOTS_8(4) UNKNOWN_SLOTS_8(5) UNKNOWN_SLOTS_8(6) UNKNOWN_SLOTS_8(7)
#undef UNKNOWN_SLOTS_8
    virtual void unknown_100();
    virtual const core::vector3d<float> &getTarget() const;
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual float getFarValue() const;
};

template <class Segment, class Policy, class Allocator> class CStreamedBatchMesh : public IReferenceCounted {
public:
    struct SBatch {
        int getVertexStride() const;
    };

    struct SSubDataJob {
        unsigned int segment;
        int offset;
        int size;
        char *data;
    };

    typedef SStreamBatchSegmentInternal<Segment> SegmentData;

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
    virtual boost::intrusive_ptr<CMeshBuffer> getBufferForSegment(unsigned int segment); // name inferred

    SegmentData *getSegment(unsigned int id);
    SBatch *getBatch(unsigned int id);
    boost::intrusive_ptr<video::IBuffer> getVertexBuffer();

    void addJob(const SSubDataJob &job)
    {
        jobLock.Lock();
        jobs.push_back(job);
        jobLock.Unlock();
    }

    unsigned char unknown_08_[504];
    boost::intrusive_ptr<video::IBuffer> vertexBuffer;
    unsigned char unknown_204[8];
    glf::Mutex mutex;
    unsigned char unknown_20d[80];
    std::deque<SSubDataJob> jobs;
    glf::SpinLock jobLock;
};

class CSceneManager {
public:
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return activeCamera; }

private:
    unsigned char unknown_00[216];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};
}

class CGlitchDevice {
public:
    scene::CSceneManager *getSceneManager() const { return sceneManager; }

private:
    unsigned char unknown_00[24];
    scene::CSceneManager *sceneManager;
};
}

typedef glitch::core::vector3d<float> vector3df;

// Retail calls its own copies of these. The explicit instances are stand-ins for other callers in the original file.
template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;
template glitch::video::IBuffer *boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17abc];
    glitch::CGlitchDevice *device;
};

struct PhonePerf {
    unsigned char unknown_00[264];
    bool unknown_108; // billboards turn only when the camera does or when they are new
};
extern PhonePerf *gPhonePerf;

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator> SegmentBatchMesh;

class SegmentHandle {
public:
    bool GetSegmentInfo(glitch::scene::SSegmentInfo &info);

    SegmentBatchMesh *mesh;
    unsigned int id;
};

class SSegmentExt {
public:
    enum { FLAG_UNKNOWN_100 = 0x100 };

    bool hasFlag(int flag) const { return (flags & flag) == flag; }

    short state;
    short flags;
    int unknown_04[3];
    SegmentHandle handle;
};

// Turns the vertices about the vertical axis and gives them the new normal, which points against the given one.
struct BillboardWriter {
    BillboardWriter(float xx, float xy, float moveX, float yx, float yy, float moveY, unsigned short normalOffset,
                    int normalType, const vector3df &normal)
        : xx(xx), xy(xy), moveX(moveX), yx(yx), yy(yy), moveY(moveY), normalOffset(normalOffset),
          normalType(normalType), normal(normal)
    {
    }

    // Stores the opposite of a component between -1 and 1 as an integer.
    template <class T> static T quantize(float value, float low, float high)
    {
        return (T)(int)floorf((value + 1.0f) * 0.5f * (low - high) + 0.5f + low);
    }
    template <class T> void setNormal(T *target, float low, float high) const
    {
        target[0] = quantize<T>(normal.v[0], low, high);
        target[1] = quantize<T>(normal.v[1], low, high);
        target[2] = quantize<T>(normal.v[2], low, high);
    }
    void operator()(char *vertex) const
    {
        vector3df &point = *reinterpret_cast<vector3df *>(vertex);
        const float x = point.v[0];
        const float y = point.v[1];
        point.v[0] = xx * x + xy * y + moveX;
        point.v[1] = yx * x + yy * y + moveY;
        if (normalOffset != 0xffff) {
            char *const target = vertex + normalOffset;
            switch (normalType) {
            case glitch::video::EVCT_BYTE:
                setNormal(reinterpret_cast<signed char *>(target), -128.0f, 127.0f);
                break;
            case glitch::video::EVCT_SHORT:
                setNormal(reinterpret_cast<short *>(target), -32768.0f, 32767.0f);
                break;
            default: {
                *reinterpret_cast<vector3df *>(target) = vector3df(-normal.v[0], -normal.v[1], -normal.v[2]);
            }
            }
        }
    }

    float xx, xy, moveX;
    float yx, yy, moveY;
    unsigned short normalOffset;
    int normalType;
    vector3df normal;
};

// Steps through the ranges of a segment. The name is inferred; with a plain pointer GCC spills the address of the lock instead.
struct VertexRangeIterator {
    explicit VertexRangeIterator(const glitch::scene::SVertexRange *range) : range(range) {}
    bool valid() const { return range != 0; }
    void operator++() { range = range->next; }
    const glitch::scene::SVertexRange &operator*() const { return *range; }
    const glitch::scene::SVertexRange *operator->() const { return range; }

    const glitch::scene::SVertexRange *range;
};

template <class Visitor> static inline void changeVertices(SegmentBatchMesh *mesh, unsigned int id, Visitor visitor)
{
    const SegmentBatchMesh::SegmentData *segment = mesh->getSegment(id);
    if (!segment)
        return;
    const int stride = mesh->getBatch(segment->batch)->getVertexStride();
    VertexRangeIterator range(segment->ranges);
    boost::intrusive_ptr<glitch::video::IBuffer> buffer(mesh->vertexBuffer);
    for (; range.valid(); ++range) {
        const int offset = range->before + range->offset;
        unsigned int size = range->size - range->skipped();
        char *vertex = buffer->data + offset;
        SegmentBatchMesh::SSubDataJob job;
        job.segment = id;
        job.offset = offset;
        job.size = size;
        job.data = vertex;
        mesh->addJob(job);
        for (; size != 0; size -= stride) {
            visitor(vertex);
            vertex += stride;
        }
    }
}

// The batched part of a world map.
class WorldPart {
public:
    void updateBillboards();

private:
    unsigned char unknown_00[32];
    boost::intrusive_ptr<SegmentBatchMesh> mesh;
    unsigned char unknown_24[56];
    std::set<SSegmentExt *> billboards;
};

// Retail has a copy of each of these members too. The explicit instances are stand-ins: with the first two missing GCC expands
// calls that retail keeps.
template glitch::scene::ICameraSceneNode *boost::intrusive_ptr<glitch::scene::ICameraSceneNode>::operator->() const;
template vector3df glitch::core::aabbox3d<float>::getCenter() const;
template SegmentBatchMesh *boost::intrusive_ptr<SegmentBatchMesh>::operator->() const;

static inline float safeAcos(float value)
{
    if (value > 1.0f)
        value = 1.0f;
    else if (value < -1.0f)
        value = -1.0f;
    return acosf(value);
}

// Turns each billboard about the vertical axis through its centre until it faces the camera direction. Billboards
// behind the camera or too far away, and those less than 0.01 rad off, stay as they are.
// "used" is a stand-in: it keeps the function in the object although nothing in this file calls it.
__attribute__((used)) inline void WorldPart::updateBillboards()
{
    glitch::scene::CSceneManager *const scene = Application::s_application->device->getSceneManager();
    if (!scene->getActiveCamera().get())
        return;
    if (billboards.empty())
        return;

    const vector3df position = scene->getActiveCamera().get()->getAbsolutePosition();
    const vector3df &target = scene->getActiveCamera()->getTarget();
    const glitch::core::vector2d<float> flat =
        glitch::core::vector2d<float>(target) - glitch::core::vector2d<float>(position);
    vector3df direction(flat.v[0], flat.v[1], 0.0f);
    direction.normalize();

    static vector3df lastCamFront(1.0f, 0.0f, 0.0f);
    const bool turned = __builtin_fabsf(lastCamFront.dotProduct(direction)) <= 0.99619472f;
    if (turned)
        lastCamFront = direction;

    const float farValue = scene->getActiveCamera()->getFarValue();
    const float maxDistance = farValue * (farValue * 1.5f);

    mesh->mutex.Lock();
    glitch::scene::SSegmentInfo info;
    for (std::set<SSegmentExt *>::iterator i = billboards.begin(); i != billboards.end(); ++i) {
        SSegmentExt *const segment = *i;
        if (!turned && !segment->hasFlag(SSegmentExt::FLAG_UNKNOWN_100)) {
            if (gPhonePerf->unknown_108)
                continue;
        }
        if (!segment->handle.GetSegmentInfo(info))
            continue;
        segment->flags &= ~SSegmentExt::FLAG_UNKNOWN_100;

        const vector3df center = info.box->getCenter();
        const glitch::core::vector2d<float> offset(center.v[0] - position.v[0], center.v[1] - position.v[1]);
        if (offset.getLengthSQ() >= maxDistance)
            continue;
        if (offset.dotProduct(glitch::core::vector2d<float>(direction)) < 0.0f)
            continue;

        boost::intrusive_ptr<glitch::scene::CMeshBuffer> buffer = mesh->getBufferForSegment(segment->handle.id);
        boost::intrusive_ptr<glitch::video::CVertexStreams> streams = buffer->vertexStreams;
        const SegmentBatchMesh::SegmentData *const data = mesh->getSegment(segment->handle.id);
        if (!data)
            continue;

        const unsigned int stride = buffer->vertexStreams->getPositionStream().stride;
        boost::intrusive_ptr<glitch::video::IBuffer> vertexBuffer = mesh->getVertexBuffer();
        const char *const vertices = static_cast<const char *>(vertexBuffer->map(glitch::video::EBRMA_UNKNOWN_1));
        const glitch::scene::SVertexRange *range = data->ranges;
        vector3df corners[4];
        int missing = 4;
        for (; range && missing > 0; range = range->next) {
            const char *vertex = vertices + (range->before + range->offset);
            for (unsigned int size = range->size - range->skipped(); size != 0; size -= stride) {
                corners[4 - missing] = *reinterpret_cast<const vector3df *>(vertex);
                if (--missing == 0)
                    break;
                vertex += stride;
            }
        }
        vertexBuffer->unmap();

        const vector3df a = corners[1] - corners[0];
        const vector3df b = corners[2] - corners[0];
        vector3df normal = b.crossProduct(a);
        normal.v[2] = 0.0f;
        normal.normalize();

        float angle = safeAcos(direction.dotProduct(normal));
        if (__builtin_fabsf(angle) < 0.01f)
            continue;
        if (vector3df(-normal.v[1], normal.v[0], 0.0f).dotProduct(direction) < 0.0f)
            angle = -angle;

        const float c = cosf(angle);
        const float s = sinf(angle);
        const float minusS = -s;
        const float moveX = center.v[0] - c * center.v[0] + s * center.v[1] - 0.0f * center.v[2];
        const float moveY = center.v[1] - s * center.v[0] - c * center.v[1] - 0.0f * center.v[2];

        const glitch::video::SVertexStream &positions = streams->getPositionStream();
        unsigned short normalOffset = 0xffff;
        int normalType = glitch::video::EVCT_UNKNOWN;
        if (streams->hasNormals()) {
            const glitch::video::SVertexStream &normals = streams->getNormalStream();
            normalOffset = normals.offset - positions.offset;
            normalType = normals.type;
        }
        const BillboardWriter writer(c, minusS, moveX, s, c, moveY, normalOffset, normalType, normal);
        changeVertices(mesh.operator->(), segment->handle.id, writer);
    }
    mesh->mutex.Unlock();
}
