// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=2
// DestructibleInfo::update does not match: the size (1848 bytes) is equal, 451 of 462 words are in place. One difference is left:
// 1. The block that reports "px != 0" for the mesh stands at +0x540 in retail, behind the report for the buffer. Here it stands in
//    front of it, with the frequency 133. Round 35 says which frequencies both need.
// Older notes name a difference 2 (operands of the centre, s27 and s28; solved in round 35) and 3 (order of the cold reports; round 17).
// The flag is fitted; RestoreGeometry() is kept with the value 1, but also matches with 2. Here the limit has to be 2: the second test of `locked`
// has one statement before it and is threaded in retail. The null test in SegmentLock must not be threaded from the one
// in the temporary intrusive_ptr. The number of the segment is therefore signed in Mesh: its conversion to unsigned is the
// second statement before that test. This replaces -fno-tree-dominator-opts. A scratch
// copy of DestructibleInfo.cpp with the signed number and the value 2 still matches all its functions.
// __attribute__((used)) on the constructor of quaternion, on normalize() and on crossProduct() delays their expansion,
// as copies in other files of retail would. Their temporaries then get higher SSA numbers than the vertex, which gives
// the operand order of retail in the products. The first sum in PointMover must go into the vertex itself for that.
// Round 9, six attempts: frequencies of the block of difference 1 were 30 (check before the reference), 66 (if/else) and
// 133 (reference before the check).
// Round 10, four attempts: an empty asm before the second test, for diagnosis only, showed that one jump, threaded by the
// first dominator pass between the two null tests, is the decision behind the difference in layout.
// Round 11, six attempts (limit reached): explicit instances of the members of intrusive_ptr; getters, predicates and a
// lock() member; -O2 and other flags; the lock class of RestoreGeometry(); the signed segment number (this form); seven
// forms of the check with five of getCenter(). Reading MaxEdge first in getCenter() is worse (422 words), copying a
// corner and adding to it as well (400), and an explicit instance of operator-> gives the same code as this form.
// Round 12, four attempts, no gain: nine forms of the lock test (an early "continue" gives 477 instructions instead of
// 462); getters with an early return for the segment and the batch (24 forms, at most 395 equal instructions instead
// of 439); two separate returns in the vertex helper (12 forms, the report of difference 1 falls to 78 at best); 14
// forms of getCenter(), move() and the axis, none of which exchanges the operands of difference 2 without new ones.
// Round 15: a merged scratch file with all ten functions of the class in the order of retail, -fno-unit-at-a-time and no
// marks gives 1888, 1804 or 1856 bytes, depending on which of the three lock classes all functions share. With the marks
// and the lock class below it is 1848 bytes, but 348 words differ. The neighbours do not replace the marks.
// Round 17, three attempts. The two extern templates in front of the function repair difference 3, and the lock now uses the
// real operator-> in place of a written report, with the same code. Differences 1 and 2 are left. No effect or worse:
// extern templates of nine vector and box members, alone and in pairs (45 variants); five forms of getCenter() with them
// (45 variants with the pointer members); five forms of the lock with nine sets (45 variants).
// Round 18, five attempts, no gain; 20 words are left and the code is unchanged.
// Difference 2: GCC gives the operands of the sums in the order of the SSA names that hold the corners behind normalize().
// It creates those names in the order in which getCenter() reads the corners, and the same numbers decide s27 and s28.
// Reading MaxEdge first turns the sums round, but also loads the corners in another order. Operator+ as a member, as a free
// function, with the constructor and with a local result, five forms of getCenter() and two of operator* (50 variants), 48
// forms of the centre alone, and 40 larger sets of extern templates never repair it without new differences.
// Difference 1: the frequency is 440 (one pass of the loop) times 0.302. With a pointer as the result of lockSegment() the
// pass should fall to about 182 and the report to about 55, but the locked side then becomes the likely one and the whole
// loop changes its order (298 instead of 426 equal instructions). Four forms of the null test in the lock, six of the
// segment test in changeVertices() and two predicates (48 variants) give 426 at best.
// Round 20, two attempts, no gain; the code is unchanged. For difference 1 the null side needs 12.5 to 13.6 percent of a
// pass at the present frequencies, or a pass of 182 to 199 instead of 440. A scale of the whole function cannot give that,
// because the two reports stand in the same outer loop.
// - The null check as if/else, in both orders, with six forms of the lock test (24 variants): the report then gets
//   frequency 9 and goes to the end of the function, 423 equal instructions. Early returns in isLocked() give 1840 bytes.
// - The conversion to bool of the Boost library, a pointer to a data member, as the null test (40 variants): at most 423.
// Round 24, five attempts (w16), no gain; the code is unchanged. The report of difference 1 kept the frequency 133 in all forms.
// - Late helpers: changeVertices() (1988 bytes), the work on one mesh as a member (1868), the lock as a template with late
//   constructor (1840) or late destructor (same code).
// - The lock with a real intrusive_ptr as its member, or calling through the reference (16 variants): only the form that
//   calls through the reference gives the same code, the others 1784 to 1872 bytes.
// - Late members of that intrusive_ptr and its release in the lock (19 sets): same code or worse.
// - The centre computed in PointMover or in the call, before the rotation, or the rotation built in one statement (8 variants):
//   same code or worse. Difference 2 stays.
// - isLocked() with constant returns (1840 bytes) or with a null test of its own (same code), early and late.
// The branch has 30.2 percent, from the pointer heuristic (15) and the call heuristic against it.
// Round 25, five attempts (w16), no gain; the code is unchanged. Only difference 2 was examined, with the names that partial
// redundancy elimination (PRE) creates. In all three sums retail has the operands of MaxEdge first. GCC puts the lower number first,
// so MaxEdge must have the lower numbers although MinEdge is loaded first. Here PRE has used up all released names before it
// names the corners (new names from 877 on), and new names always rise. Reused names could give retail's order; not proved.
// - Operators with a named result, copies through operator=, accessors, and the visitor passed on once more (12 forms): the
//   pool stays empty or the code changes.
// - Late operator*=, with operator* written through it, keeps the code and gives one corner a reused name (428). Late operator+=
//   gives two, but 60 words then differ. Pairs and triples with the other ten members (21 sets) add nothing useful.
// - Late findSegment(), findBatch(), addJob() and find() release nothing for PRE.
// - Diagnosis only: 6 to 24 late identity calls on a float also leave the pool empty; they only raise the numbers.
// Round 33, five attempts (w16), no gain; the code is unchanged. Of the 20 words, 14 belong to difference 1 and 6 to difference 2.
// Difference 2: PRE makes a load and a PHI for each coordinate (read from the dumps). The loads give the order of s12 to s15 (MinEdge first
// in retail), the PHIs give the operands (MaxEdge first in retail). Both are made in one order, so new names cannot give both. Retail
// probably took released names, which come in falling order (not proved). That needs at least 12 more of them than here.
// - MaxEdge first in the sum: the operands of all three sums are right, but s12 to s15 rotate (39 words by this count, against 21).
// - vector3d with its components in an array: 1840 bytes. Copy constructor by assignment: same code.
// - normalize() written in five other ways: same code, or 63 and 69 words.
// - 31 members expanded late one by one, and 24 sets: only a few more released names, used up at MinEdge.X at the latest.
// Round 34 (w16), code unchanged. Difference 2: a test confirms that released names for the corners give the sums of retail.
// - An explicit quaternion::operator= (four assignments, early or late) leaves more released names, and with getCenter() or operator*(T)
//   expanded late ("used") all six corners get released names. Then the three sums and the copies to s27 to s30 are exactly as in retail.
// - But that form is not finished: 33 words by the count of round 33 (21 for the code below). Besides the 15 of difference 1, 18 words
//   exchange s23 with s25 (offset.X and offset.Z) and s16 with s18 (two parts of the rotation). With operator*(T) late it is 37 words,
//   and s19 and s21 are exchanged too.
// - operator-(vector3d) late instead: all six names released too, but only the sums of Y and Z are right. Not enough: late +=, +, move(),
//   operator->, the constructor of the lock, and sets of them; a copy constructor of quaternion.
// - The rotation built by the constructor directly, or by fromAngleAxis() late: same code. fromAngleAxis() or the constructor early: 39
//   and 33 words.
// Difference 1, two attempts: the reference taken in a late helper, with the test or an early return in it, lowers the report from 133 to
// 95 (55 to 60 is needed), but the second null test then stays (1852 or 1856 bytes). Together with operator-> in that helper, or with a
// late operator->: same code. Other limits than 2 for the duplicated statements (1, 3, 4, 6 and the default) give 1860 to 1892 bytes with
// all these forms.
// Round 35 (w16): new base. Difference 2 is gone; only the 15 words of difference 1 are left, and 451 of 462 words are equal by position.
// What changed, each found from the dumps of the compiler:
// - quaternion::operator= written out and getCenter() expanded late release enough SSA names for retail's three sums (see round 34).
// - The constructor of quaternion calls fromAngleAxis(), as Irrlicht does. Two values with equal weight get their registers in the order
//   of their pseudo registers, and that order turns round with each level of inlining. The products need one level more: s16 and s18.
// - The offset is push * strength with its own Z set afterwards. X and Y then come from an inlined operator and stand before the value
//   of Z: s23 and s25.
// Difference 1, four attempts (limit reached), none kept. New facts:
// - The report of the mesh may have any frequency from 55 to 127, if the report of the buffer in the loop is hotter (replay of the heap).
// - With two returns in operator->, expanded late, the buffer's report rises from 60 to 91 (1848 bytes, but the sums change again).
// - The report of the mesh at 45 and 95 (late helper with a second condition) or at 66 (if/else with the report in the else part): 1856
//   bytes. The block of the second reference then rises from 307 to 340 or more, so the address of the counter weighs 1950 to 1980 and
//   takes the register of the mesh pointer (1920). It may reach 1910, or 1920 if the tie goes the right way.
// - Both conditions together leave nearly one answer: the check stands before the reference and has 29 percent, the call heuristic
//   without the pointer heuristic. That gives 127 for the mesh and 261 for the buffer, which the replay accepts. Not compiled yet: a
//   check whose condition is no longer a pointer test when GCC estimates the branches, for instance a late predicate.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp. Rio keeps up to eight
// meshes per destructible instead of one block of saved points.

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
        X = sine * axis.X;
        Y = sine * axis.Y;
        Z = sine * axis.Z;
        W = cosf(half);
        return *this;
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

    // The attribute is a stand-in: GCC then expands the member only after the first passes, and retail's sums need that.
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

// Keeps a segment in memory while its vertices are read or changed.
class SegmentLock { // name inferred
public:
    SegmentLock(const boost::intrusive_ptr<SegmentBatchMesh> &reference, unsigned int segment, bool write)
        : mesh(reference.get()), segment(segment), write(write)
    {
        if (mesh)
            __sync_add_and_fetch(&mesh->referenceCount, 1);
        reference.operator->();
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

// Stand-ins for the copies that retail keeps in this unit at 0x3f4c30 (CMeshBuffer) and 0x3f4b54 (CVertexStreams).
// GCC then expands both members only after the branch estimates, and the cold reports get the order of retail.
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
