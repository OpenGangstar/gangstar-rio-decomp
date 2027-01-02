// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=2
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp. Rio keeps up to eight
// meshes per destructible instead of one block of saved points.
//
// The last flag is fitted: retail threads the second test of SegmentLock::locked, but not the null test of the lock.
// For the same reason the number of a segment is signed in Mesh.
//
// "__attribute__((used))" and "extern template" in this file are stand-ins for copies and callers in other files of retail.
// They delay the expansion of a member until GCC has estimated the branches, and each of them is needed for the match.
//
// Forms that do not work: the test of the mesh through operator-> or get() (15 words, order of the cold reports), the test for the
// buffer written in operator-> and expanded late (6 words, sums of the centre), getCenter() expanded early (12 words), the implicit
// assignment of quaternion (6 words) and the offset built by its constructor (8 words).

extern "C" float sinf(float angle);
extern "C" float cosf(float angle);
extern "C" float sqrtf(float value);
extern "C" float fabsf(float value);

void CustomFree(void *memory, int type);

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }

    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    vector3d &operator*=(T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    // Stand-in, like the one on normalize(): late expansion gives the order of the operands in the products.
    __attribute__((used)) vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    static T reciprocalSquareRoot(T value) { return 1.0f / sqrtf(value); }
    __attribute__((used)) vector3d &normalize()
    {
        const T square = getLengthSQ();
        if (square == 0)
            return *this;
        return *this *= reciprocalSquareRoot(square);
    }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    // Stand-in: late expansion gives the registers of the rotation.
    __attribute__((used)) quaternion(float angle, const vector3d<float> &axis)
    {
        fromAngleAxis(angle, axis);
    }
    quaternion() {}
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    vector3d<float> getAxis() const { return vector3d<float>(X, Y, Z); }
    quaternion &set(float x, float y, float z, float w)
    {
        X = x;
        Y = y;
        Z = z;
        W = w;
        return *this;
    }
    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis)
    {
        const float half = 0.5f * angle;
        const float sine = sinf(half);
        return set(sine * axis.X, sine * axis.Y, sine * axis.Z, cosf(half));
    }
    vector3d<float> operator*(const vector3d<float> &point) const
    {
        const vector3d<float> axis(X, Y, Z);
        vector3d<float> first = axis.crossProduct(point);
        vector3d<float> second = axis.crossProduct(first);
        first *= 2.0f * W;
        second *= 2.0f;
        return point + first + second;
    }

    float X;
    float Y;
    float Z;
    float W;
};

template<class T> class aabbox3d {
public:
    aabbox3d()
        : MinEdge(BIG, BIG, BIG), MaxEdge(-BIG, -BIG, -BIG)
    {
    }

    // Stand-in: the sums need the late expansion.
    __attribute__((used)) vector3d<T> getCenter() const { return (MinEdge + MaxEdge) * 0.5f; }
    void move(const vector3d<T> &offset)
    {
        MinEdge += offset;
        MaxEdge += offset;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;

private:
    static const T BIG = 3.4028234663852886e+38f;
};

}

}

struct b2Vec2 {
    b2Vec2() {}

    float x;
    float y;
};

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace std {

template<class T> struct equal_to;

template<class First, class Second> struct pair {
    First first;
    Second second;
};

}

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;
struct GroupExtraDataHandlingPolicy;
struct LodExtraDataHandlingPolicy;

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            __sync_add_and_fetch(&px->referenceCount, 1);
    }

    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            __sync_add_and_fetch(&px->referenceCount, 1);
    }

    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        check(px, __PRETTY_FUNCTION__);
        return px;
    }

    typedef T *intrusive_ptr::*Flag;
    operator Flag() const
    {
        // The "if" is a fitted form of Boost's conditional expression; it sets the place of the lock's report.
        if (px == 0)
            return 0;
        return &intrusive_ptr::px;
    }
    // Name inferred. The pointer is passed by value, so GCC can still keep a local smart pointer in a register.
    static void check(const T *object, const char *function)
    {
        if (!object)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      function, "px != 0");
    }
    T *get() const { return px; }

private:
    T *px;
};

}

namespace glf {

class SpinLock {
public:
    void Lock();
    void Unlock();

private:
    int state;
};

}

namespace std {

template<class T> class allocator;

template<class T, class Allocator = allocator<T> > class deque {
public:
    void push_back(const T &value);

private:
    unsigned char unknown_00[40];
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void destroy(); // name inferred

    void drop() const
    {
        if (__sync_sub_and_fetch(&referenceCount, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->destroy();
            delete this;
        }
    }

    mutable int referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {

enum E_MEMORY_HINT { MEMORY_HINT_NONE };

}

namespace core {

template<class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    typedef T value_type;
    typedef T *pointer;

    template<class Other> struct rebind {
        typedef SAllocator<Other, Hint> other;
    };
};

}

}

namespace boost {

template<class T> struct hash;

namespace unordered_detail {

template<class Alloc> struct allocator_pointer {
    typedef typename Alloc::pointer type;
};

template<class Alloc, class T> struct rebind_wrap {
    typedef typename Alloc::template rebind<T>::other type;
};

template<class Alloc> class hash_table_data_unique_keys {
public:
    typedef typename Alloc::value_type value_type;

    struct bucket {
        bucket *next;
    };

    struct value_base {
        value_type value;
    };

    struct node : value_base, bucket {
    };

    typedef typename allocator_pointer<typename rebind_wrap<Alloc, bucket>::type>::type link_ptr;

    static node &get_node(typename allocator_pointer<typename rebind_wrap<Alloc, bucket>::type>::type p)
    {
        if (!p)
            __assert2("../../lib/glitch/include/boost/unordered/detail/hash_table_impl.hpp", 321,
                      __PRETTY_FUNCTION__, "p");
        return *static_cast<node *>(p);
    }

    static const unsigned int &get_key(link_ptr p) { return static_cast<node *>(p)->value.first; }
    static value_type &get_value(link_ptr p);
};

}

namespace unordered_detail {

// The part of the table that the meshes use directly.
template<class Value, class Key, class Hash, class Equal, class Allocator> class hash_table_unique_keys {
    typedef hash_table_data_unique_keys<Allocator> Data;
    typedef typename Data::bucket bucket;

public:
    class iterator {
    public:
        iterator(bucket *node) : buckets(0), node(node) {}
        Value *operator->() const { return &Data::get_node(node).value; }
        bool operator==(const iterator &other) const { return node == other.node; }
        bool operator!=(const iterator &other) const { return node != other.node; }

    private:
        bucket *buckets;
        bucket *node;
    };

    iterator find(const Key &key) const;
    iterator end() const { return iterator(buckets[bucketCount].next); }

private:
    unsigned char unknown_00[20];
    bucket *buckets;
    unsigned int bucketCount;
    unsigned char unknown_1c[8];
};

}

template<class Key, class Value, class Hash, class Equal, class Allocator> class unordered_map {
    typedef unordered_detail::hash_table_data_unique_keys<Allocator> Data;
    typedef typename Data::bucket bucket;

public:
    class iterator {
    public:
        iterator(bucket *node) : buckets(0), node(node) {}
        iterator(bucket *buckets, bucket *node) : buckets(buckets), node(node) {}
        std::pair<const Key, Value> *operator->() const { return &Data::get_value(node); }
        std::pair<const Key, Value> *get() const { return &Data::get_node(node).value; }
        bool operator==(const iterator &other) const { return node == other.node; }
        bool operator!=(const iterator &other) const { return node != other.node; }

    private:
        bucket *buckets;
        bucket *node;
    };

    iterator find(const Key &key);
    iterator end() { return iterator(buckets[bucketCount].next); }

private:
    unsigned char unknown_00[20];
    bucket *buckets;
    unsigned int bucketCount;
    unsigned char unknown_1c[20];
};

}

namespace glitch {

namespace video {

class IBuffer : public IReferenceCounted {
public:
    char *data;
};

class CVertexStreams : public IReferenceCounted {
public:
    unsigned short getStride() const { return stride; }

private:
    unsigned char unknown_08[26];
    unsigned short stride;
};

}

namespace scene {

class CMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

struct SProactiveMemoryAllocator;

struct SSegmentInfo {
    SSegmentInfo() : unknown_00(0), box(0) {}

    int unknown_00;
    core::aabbox3d<float> *box;
    int unknown_08[4];
    int first; // the kind of these two is not known; they are equal when there is no geometry
    int last;
    int unknown_20[2];
};

// One continuous range of vertices.
struct SVertexRange { // name inferred
    int offset;
    int size;
    unsigned short before; // skipped bytes at both ends
    unsigned short after;
    SVertexRange *next;

    unsigned int skipped() const { return before + after; }
};

template<class Segment> struct SStreamBatchSegmentInternal {
    unsigned char unknown_00[24];
    SVertexRange *ranges;
    unsigned char unknown_1c[16];
    unsigned short batch;
};

template<class Segment, class Policy, class Allocator> class CStreamedBatchMesh : public IReferenceCounted {
public:
    struct SBatch {
        int getVertexStride() const;
        // The same value; retail expands this in update and BackupGeometry.
        int getInlinedVertexStride() const { return meshBuffer->vertexStreams->getStride(); }

        unsigned char unknown_00[24];
        boost::intrusive_ptr<CMeshBuffer> meshBuffer;
    };

    struct SSubDataJob {
        unsigned int segment;
        int offset;
        int size;
        char *data;
    };

    typedef SStreamBatchSegmentInternal<Segment> SegmentData;
    typedef boost::unordered_detail::hash_table_unique_keys<
        std::pair<const unsigned int, SegmentData *>, unsigned int, boost::hash<unsigned int>,
        std::equal_to<unsigned int>,
        core::SAllocator<std::pair<const unsigned int, SegmentData *>, memory::MEMORY_HINT_NONE> > SegmentMap;
    typedef boost::unordered_detail::hash_table_unique_keys<
        std::pair<const unsigned int, SBatch *>, unsigned int, boost::hash<unsigned int>,
        std::equal_to<unsigned int>,
        core::SAllocator<std::pair<const unsigned int, SBatch *>, memory::MEMORY_HINT_NONE> > BatchMap;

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
    virtual int getSegmentInfo(unsigned int segment, SSegmentInfo &info); // these names are inferred
    virtual int isLoaded(unsigned int segment);
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setSegmentVisible(unsigned int segment, bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual int lockSegment(unsigned int segment, bool wait, bool unknown);
    virtual void unlockSegment(unsigned int segment, bool changed);

    typename SegmentMap::iterator findSegment(unsigned int id) const { return segments.find(id); }
    typename BatchMap::iterator findBatch(unsigned int id) const { return batches.find(id); }

    void addJob(const SSubDataJob &job)
    {
        jobLock.Lock();
        jobs.push_back(job);
        jobLock.Unlock();
    }

    unsigned char unknown_08[56];
    BatchMap batches;
    SegmentMap segments;
    unsigned char unknown_88[376];
    boost::intrusive_ptr<video::IBuffer> vertexBuffer;
    unsigned char unknown_204[92];
    std::deque<SSubDataJob> jobs;
    glf::SpinLock jobLock;
};

class ISceneNodeAnimator {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual int getType() const;
};

template<class Mesh, class Segment, class Group, class GroupPolicy, class LodPolicy>
class CLODStreaming : public ISceneNodeAnimator {
public:
    struct SSubSegment {
        unsigned int id;
        unsigned char unknown_04[48];
    };

    struct SLevel {
        unsigned int size() const { return last - first; }

        SSubSegment *first;
        SSubSegment *last;
        SSubSegment *limit;
        int unknown_0c;
    };

    struct SLevels { // name inferred
        SLevel &operator[](unsigned int index) { return data[index]; }

        int unknown_00;
        unsigned int count;
        int unknown_08;
        SLevel data[1]; // the real length is not known
    };

    struct SGroup {
        unsigned char unknown_00[28];
        SLevels levels;
    };

    struct SLODState {
        int level;
        int unknown_04;
        int unknown_08;
        SGroup group;
        unsigned char unknown_44[140];
        signed char forcedLevel;
        bool changed;
        bool loaded;
    };

    typedef boost::unordered_map<unsigned int, SLODState *, boost::hash<unsigned int>, std::equal_to<unsigned int>,
                                 core::SAllocator<std::pair<const unsigned int, SLODState *>,
                                                  memory::MEMORY_HINT_NONE> > StateMap;

    SGroup *findGroup(unsigned int id)
    {
        typename StateMap::iterator state = states.find(id);
        if (state != states.end())
            return &state->second->group;
        return 0;
    }

    typename StateMap::iterator findState(unsigned int id) { return states.find(id); }

    void forceLevel(unsigned int id, int level)
    {
        typename StateMap::iterator state = states.find(id);
        if (state != states.end())
            state.get()->second->forcedLevel = level;
    }

    unsigned char unknown_04[40];
    StateMap states;
    Mesh *mesh;
    unsigned char unknown_60[28];
    glf::SpinLock lock;
};

class ISceneNode {
public:
    struct Animator {
        Animator *next;
        Animator *previous;
        ISceneNodeAnimator *value;
    };

    class iterator {
    public:
        explicit iterator(Animator *link) : link(link) {}
        ISceneNodeAnimator *operator*() const { return link->value; }
        iterator &operator++()
        {
            link = link->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return link != other.link; }

    private:
        Animator *link;
    };

    iterator begin() { return iterator(animators.next); }
    iterator end() { return iterator(&animators); }

    unsigned char unknown_00[188];
    Animator animators;
};

}

}

namespace glitch {

namespace scene {

// Retail expands this release for the mesh, but not for the vertex buffer.
template<class Segment, class Policy, class Allocator>
inline void intrusive_ptr_release(const CStreamedBatchMesh<Segment, Policy, Allocator> *mesh)
{
    mesh->drop();
}

}

}

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator> SegmentBatchMesh;
typedef glitch::scene::CLODStreaming<SegmentBatchMesh, SSegmentExtPtr, SSegmentExtPtr, GroupExtraDataHandlingPolicy,
                                     LodExtraDataHandlingPolicy> SegmentLODStreaming;

SegmentLODStreaming *getCurrentLodStreamingAlgo();

class GameWorld { // name inferred
public:
    unsigned char unknown_00[40];
    bool destroyed; // name inferred
};

class SceneOwner { // name inferred
public:
    unsigned char unknown_00[40];
    GameWorld *world;
};

class Device {
public:
    unsigned char unknown_00[24];
    SceneOwner *owner;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

class AutoLockSegment {
public:
    AutoLockSegment(SegmentBatchMesh *mesh);
    ~AutoLockSegment();

private:
    SegmentBatchMesh *mesh;
};

class SegmentHandle {
public:
    SegmentHandle(SegmentBatchMesh *mesh, unsigned int segment);
    void GetSegmentInfo(glitch::scene::SSegmentInfo &info);

private:
    SegmentBatchMesh *mesh;
    unsigned int segment;
};

// The report of operator->, written out for the lock.
static inline void reportNullMesh() // name inferred
{
    __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
              "T* boost::intrusive_ptr<T>::operator->() const [with T = "
              "glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, "
              "glitch::scene::SProactiveMemoryAllocator>]",
              "px != 0");
}

// Keeps a segment in memory while its vertices are read or changed.
class SegmentLock { // name inferred
public:
    SegmentLock(const boost::intrusive_ptr<SegmentBatchMesh> &reference, unsigned int segment, bool write)
        : mesh(reference.get()), segment(segment), write(write)
    {
        if (mesh)
            __sync_add_and_fetch(&mesh->referenceCount, 1);
        if (!reference)
            reportNullMesh();
        locked = mesh->lockSegment(segment, write, false);
    }
    ~SegmentLock()
    {
        if (locked)
            mesh->unlockSegment(segment, write);
        mesh->drop();
    }
    bool isLocked() const { return locked != 0; }

private:
    SegmentBatchMesh *mesh;
    unsigned int segment;
    bool write;
    int locked;
};

class DestructibleInfo;

struct SSegmentExt {
    enum { STREAMED = 0x20 };

    void Hit();
    bool hasFlag(int flag) const { return (flags & flag) != 0; }

    short type;
    short flags;
    unsigned char unknown_04[12];
    union { // the kind of mesh depends on the flags
        glitch::scene::ISceneNode *node;
        SegmentBatchMesh *mesh;
    };
    unsigned int segmentId;
    void *body;
    void *definition;
    DestructibleInfo *destructible;
    unsigned int state;
    unsigned int magic;
};

void ReleaseDestructible(DestructibleInfo *info);

class DestructibleInfo {
public:
    DestructibleInfo();
    ~DestructibleInfo();

    void Init();
    void Deinit();
    bool Hit();
    void BackupGeometry();
    void RestoreGeometry();
    void update(unsigned int elapsed);

    template<class T> class Array {
    public:
        Array() : first(0), last(0), limit(0) {}
        ~Array()
        {
            if (first)
                CustomFree(first, 0);
        }
        const T &operator[](unsigned int index) const { return first[index]; }
        void release()
        {
            T *old = first;
            first = 0;
            last = 0;
            limit = 0;
            if (old)
                CustomFree(old, 0);
        }

    private:
        T *first;
        T *last;
        T *limit;
    };

    struct Mesh {
        int segment; // name inferred
        glitch::core::aabbox3d<float> bounds;
        Array<glitch::core::vector3d<float> > points;
    };

    void *staticShape; // both shape names follow the sibling project
    void *shape;
    b2Vec2 velocity;
    glitch::core::vector3d<float> push;
    SSegmentExt *segment;
    SegmentBatchMesh *streamedMesh;
    unsigned int meshCount;
    Mesh meshes[8];
    int count;
};

// Copies the saved points back to the vertices.
struct PointWriter {
    PointWriter(const DestructibleInfo::Array<glitch::core::vector3d<float> > &points) : points(points), index(0) {}
    void operator()(char *vertex) { *reinterpret_cast<glitch::core::vector3d<float> *>(vertex) = points[index++]; }

    const DestructibleInfo::Array<glitch::core::vector3d<float> > &points;
    int index;
};

struct CalledStride {
    static int get(const SegmentBatchMesh::SBatch *batch) { return batch->getVertexStride(); }
};

struct InlinedStride {
    static int get(const SegmentBatchMesh::SBatch *batch) { return batch->getInlinedVertexStride(); }
};

template<class Stride, class Visitor>
static inline void changeVertices(SegmentBatchMesh *mesh, unsigned int id, Visitor visitor)
{
    SegmentBatchMesh::SegmentMap::iterator found = mesh->findSegment(id);
    const SegmentBatchMesh::SegmentData *segment = found != mesh->segments.end() ? found->second : 0;
    if (!segment)
        return;
    SegmentBatchMesh::BatchMap::iterator batch = mesh->findBatch(segment->batch);
    const int stride = Stride::get(batch != mesh->batches.end() ? batch->second : 0);
    const glitch::scene::SVertexRange *range = segment->ranges;
    boost::intrusive_ptr<glitch::video::IBuffer> buffer(mesh->vertexBuffer);
    for (; range; range = range->next) {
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

// Moves the vertices and turns them around the centre of the mesh.
struct PointMover {
    PointMover(const glitch::core::vector3d<float> &offset, const glitch::core::quaternion &rotation,
               const glitch::core::vector3d<float> &center)
        : offset(offset), rotation(rotation), center(center)
    {
    }
    void operator()(char *vertex)
    {
        glitch::core::vector3d<float> &point = *reinterpret_cast<glitch::core::vector3d<float> *>(vertex);
        point += offset - center;
        point = center + rotation * point;
    }

    glitch::core::vector3d<float> offset;
    glitch::core::quaternion rotation;
    glitch::core::vector3d<float> center;
};

// Stand-ins. Retail keeps copies of the last two at 0x3f4c30 (CMeshBuffer) and 0x3f4b54 (CVertexStreams); the first one is inferred.
// GCC then expands them only after the branch estimates, and the cold reports get the order of retail.
extern template void boost::intrusive_ptr<glitch::video::IBuffer>::check(const glitch::video::IBuffer *, const char *);
extern template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;
extern template glitch::video::CVertexStreams *boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;

void DestructibleInfo::update(unsigned int elapsed)
{
    if (!segment) {
        Deinit();
        return;
    }
    AutoLockSegment lock(streamedMesh);
    bool changed = false;
    for (unsigned int i = 0; i < meshCount; ++i) {
        SegmentHandle handle(streamedMesh, meshes[i].segment);
        glitch::scene::SSegmentInfo info;
        SegmentLock access(streamedMesh, meshes[i].segment, true);
        if (access.isLocked()) {
            handle.GetSegmentInfo(info);
            const float time = elapsed;
            const float fall = (segment->type == 1 ? 0.08f : 0.04f) * time * (fabsf(velocity.y) + fabsf(velocity.x));
            const float strength = segment->type == 1 ? 3.0f : 1.0f;
            glitch::core::vector3d<float> offset = push * strength;
            offset.Z = fall;
            glitch::core::aabbox3d<float> &box = *info.box;
            box.move(offset);
            const glitch::core::vector3d<float> axis = glitch::core::vector3d<float>(-velocity.y, velocity.x, 0.0f).normalize();
            glitch::core::quaternion rotation;
            rotation = glitch::core::quaternion((segment->type == 1 ? 0.25f : 0.5f) * 0.017453292f * time, axis);
            const glitch::core::vector3d<float> center = box.getCenter();
            changeVertices<InlinedStride>(streamedMesh, meshes[i].segment, PointMover(offset, rotation, center));
            changed = true;
        }
    }
    count -= elapsed;
    if (count < 0 || !changed) {
        Application::s_application->device->owner->world->destroyed = true;
        count = 0;
        Deinit();
    }
}
