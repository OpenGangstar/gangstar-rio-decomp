// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=2
// DestructibleInfo::Hit: 8 of 168 words differ, first at +0x80. Only stack slots differ: retail keeps the address
// of the lock at sp+0x1c and the three texts of the failed check at sp+0x10 to 0x18; here the lock comes first.
// The slots follow the estimated block frequencies. Without the extra test of the count, the slots are right but
// r5 and r6 are swapped (25 words). Do-while loops, continue statements and other forms of the search: no match.
// A continue statement for an empty level gives 10 words, and __attribute__((used)) on the helpers changes nothing.
// Cause: the pseudo registers of this (r5 in retail) and of the byte offset of the level (r6) have nearly the same
// reference frequency. The extra test of the count doubles the frequency of the outer blocks, which gives the
// registers of retail, but it also moves the spill slot of the lock.
// Round 12, six attempts (limit reached), none closer. Measured: the lock's slot is last only when its frequency is
// below that of the three texts, so the block of the lock must stay below 20 (19 without the count test, 39 with it).
// Without the count test `this` needs about a tenth more references than the byte offset to get r5.
// A delayed helper with an early return for a mesh that is not loaded raises that block from 50 to 61 percent, which
// closes most of the gap, but not all of it (25 words). Its level must be passed as group->levels[level] directly;
// through a local reference GCC computes the address again (704 bytes).
// Forms tried: group and count tests with four loop exits (36), helpers for the inner body (24), outer branches (32),
// ways to pass the level (28, of which 13 did not compile), a second early return for a full list (10), and
// combinations of these helpers (36).
// Round 15: in a merged scratch file with all ten functions of the class in the order of retail and
// -fno-unit-at-a-time the same 8 words differ (584 bytes without the fitted flag), so neighbours are not the cause.
// Two attempts, no gain: delayed expansion of seven helpers of the search, with and without the count test (36 forms;
// only size() changes the code, 712 bytes); a member that adds to the list, and expansion after the estimates (30).
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp. Rio keeps up to eight
// meshes per destructible instead of one block of saved points.

void CustomFree(void *memory, int type);

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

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

namespace glf {

class SpinLock {
public:
    void Lock();
    void Unlock();

private:
    int state;
};

}

namespace glitch {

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
    // The same search, for the place where retail expands it.
    static bucket *findNode(bucket *first, const Key &key)
    {
        bucket *link = first->next;
        while (link && !(key == Data::get_key(link)))
            link = link->next;
        return link;
    }

    iterator findInline(const Key &key)
    {
        bucket *link = findNode(buckets + key % bucketCount, key);
        if (link)
            return iterator(link);
        return end();
    }
    iterator end() { return iterator(buckets[bucketCount].next); }

private:
    unsigned char unknown_00[20];
    bucket *buckets;
    unsigned int bucketCount;
    unsigned char unknown_1c[20];
};

}

namespace glitch {

namespace scene {

struct SProactiveMemoryAllocator;

template<class Segment, class Policy, class Allocator> class CStreamedBatchMesh {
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
    virtual int isLoaded(unsigned int segment);
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setSegmentVisible(unsigned int segment, bool visible); // these names are inferred
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual int lockSegment(unsigned int segment, bool wait, bool unknown);
    virtual void unlockSegment(unsigned int segment, bool changed);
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

    void forceLevel(unsigned int id, int level)
    {
        typename StateMap::iterator state = states.findInline(id);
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

private:
    template<class T> class Array {
    public:
        Array() : first(0), last(0), limit(0) {}
        ~Array()
        {
            if (first)
                CustomFree(first, 0);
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

bool DestructibleInfo::Hit()
{
    if (segment) {
        segment->Hit();
        segment->destructible = this;
        meshCount = 0;
        if (segment->hasFlag(SSegmentExt::STREAMED)) {
            SegmentLODStreaming *streaming = getCurrentLodStreamingAlgo();
            if (!streaming)
                return false;
            streamedMesh = segment->mesh;
            AutoLockSegment lock(streamedMesh);
            SegmentLODStreaming::SGroup *group = streaming->findGroup(segment->state);
            if (group && group->levels.count != 0) {
                for (unsigned int level = 0; level < group->levels.count; ++level) {
                    SegmentLODStreaming::SLevel &segments = group->levels[level];
                    for (unsigned int i = 0; i < segments.size(); ++i) {
                        if (streamedMesh->isLoaded(segments.first[i].id)) {
                            if (meshCount < 8)
                                meshes[meshCount++].segment = segments.first[i].id;
                            streaming->forceLevel(segment->state, level);
                        }
                    }
                    if (meshCount != 0)
                        break;
                }
            }
        } else {
            const unsigned int id = segment->segmentId;
            meshCount = 1;
            meshes[0].segment = id;
        }
        if (meshCount != 0)
            BackupGeometry();
        else
            Deinit();
    }
    return meshCount != 0;
}
