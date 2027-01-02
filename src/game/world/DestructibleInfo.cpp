// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=1
// --param max-jump-thread-duplication-stmts=1 is fitted and stands for something in retail's source that is not known:
// without it DestructibleInfo::RestoreGeometry() has 1412 bytes in place of 1420.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp. Rio keeps up to eight
// meshes per destructible instead of one block of saved points.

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

    T X;
    T Y;
    T Z;
};

template<class T> class aabbox3d {
public:
    aabbox3d()
        : MinEdge(BIG, BIG, BIG), MaxEdge(-BIG, -BIG, -BIG)
    {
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
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      __PRETTY_FUNCTION__, "px != 0");
        return px;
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

}

namespace scene {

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

    typename StateMap::iterator findState(unsigned int id) { return states.find(id); }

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

// The failed check of boost::intrusive_ptr::operator->. Retail makes a single test for the check and
// for the new reference, which a call of that operator does not reproduce.
static inline void reportNullMesh()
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
        else
            reportNullMesh();
        locked = mesh->lockSegment(segment, write, false);
    }
    ~SegmentLock()
    {
        if (locked)
            mesh->unlockSegment(segment, write);
        if (mesh)
            glitch::intrusive_ptr_release(mesh);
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
        unsigned int segment; // name inferred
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

DestructibleInfo::DestructibleInfo()
    : staticShape(0), shape(0), segment(0), count(0)
{
    Init();
}

DestructibleInfo::~DestructibleInfo()
{
    Deinit();
}

void DestructibleInfo::Init()
{
    staticShape = 0;
    shape = 0;
    count = 0;
    segment = 0;
}

// Finds the streaming animator of a scene node.
static inline SegmentLODStreaming *findLodStreaming(glitch::scene::ISceneNode *node)
{
    typedef glitch::scene::ISceneNode::Animator Link;
    for (Link *link = node->animators.next, *end = &node->animators; link != end; link = link->next) {
        glitch::scene::ISceneNodeAnimator *animator = link->value;
        if (animator->getType() == 0x434c4f44)
            return static_cast<SegmentLODStreaming *>(animator);
    }
    return 0;
}

// Reloads the visible meshes of a segment whose geometry was changed.
static inline void reloadSegment(SegmentLODStreaming *streaming, unsigned int id)
{
    SegmentLODStreaming::StateMap::iterator state = streaming->states.find(id);
    if (state == streaming->states.end())
        return;
    if (state->second->loaded) {
        streaming->lock.Lock();
        const int level = state->second->level;
        SegmentLODStreaming::SLODState *current = state->second;
        current->changed = true;
        current->loaded = false;
        const SegmentLODStreaming::SLevel &segments = current->group.levels[level];
        for (SegmentLODStreaming::SSubSegment *segment = segments.first, *last = segments.last; segment != last;
             ++segment) {
            if (streaming->mesh->lockSegment(segment->id, true, false)) {
                streaming->mesh->setSegmentVisible(segment->id, false);
                streaming->mesh->unlockSegment(segment->id, true);
            }
        }
        streaming->lock.Unlock();
    }
}

void DestructibleInfo::Deinit()
{
    if (segment && segment->magic == 0x53454745) {
        segment->destructible = 0;
        if (segment->node) {
            SegmentLODStreaming *streaming = findLodStreaming(segment->node);
            if (segment->state != ~0u)
                reloadSegment(streaming, segment->state);
        }
        RestoreGeometry();
    }
    staticShape = 0;
    shape = 0;
    segment = 0;
    streamedMesh = 0;
    ReleaseDestructible(this);
}

// Copies the saved points back to the vertices.
struct PointWriter {
    PointWriter(const DestructibleInfo::Array<glitch::core::vector3d<float> > &points) : points(points), index(0) {}
    void operator()(char *vertex) { *reinterpret_cast<glitch::core::vector3d<float> *>(vertex) = points[index++]; }

    const DestructibleInfo::Array<glitch::core::vector3d<float> > &points;
    int index;
};

template<class Visitor>
static inline void changeVertices(SegmentBatchMesh *mesh, unsigned int id, Visitor visitor)
{
    SegmentBatchMesh::SegmentMap::iterator found = mesh->findSegment(id);
    const SegmentBatchMesh::SegmentData *segment = found != mesh->segments.end() ? found->second : 0;
    if (!segment)
        return;
    SegmentBatchMesh::BatchMap::iterator batch = mesh->findBatch(segment->batch);
    const int stride = (batch != mesh->batches.end() ? batch->second : 0)->getVertexStride();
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

void DestructibleInfo::RestoreGeometry()
{
    if (streamedMesh) {
        AutoLockSegment lock(streamedMesh);
        for (unsigned int i = 0; i < meshCount; ++i) {
            glitch::scene::SSegmentInfo info;
            SegmentHandle handle(streamedMesh, meshes[i].segment);
            SegmentLock access(streamedMesh, meshes[i].segment, true);
            if (access.isLocked()) {
                handle.GetSegmentInfo(info);
                if (info.last != info.first)
                    changeVertices(streamedMesh, meshes[i].segment, PointWriter(meshes[i].points));
                meshes[i].points.release();
                *info.box = meshes[i].bounds;
            }
        }
    }
    meshCount = 0;
    if (segment && segment->node) {
        SegmentLODStreaming *streaming = findLodStreaming(segment->node);
        SegmentLODStreaming::StateMap::iterator state = streaming->findState(segment->state);
        if (state != streaming->states.end())
            state.get()->second->forcedLevel = -1;
    }
}
