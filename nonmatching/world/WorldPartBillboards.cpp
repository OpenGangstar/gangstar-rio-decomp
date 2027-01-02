// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// WorldPart::updateBillboards. The function follows CCustomBatchGridSceneNode::updateBillboards of gangstar-mv-decomp,
// src/game/rendering/CCustomBatchGridSceneNode.cpp. In Rio the billboards wait in a set, and their vertices are changed
// through the jobs of the streamed mesh, as in DestructibleInfo.cpp. The class views are partial; members named
// unknown_ have no confirmed use and most other member names are inferred.
// NONMATCHING: 2712 bytes, as in retail; 18 words differ (63 up to round 31). All instructions agree when register numbers are
// ignored; 34 of both sides differ in registers. The cause is one: maxDistance is in s25 here and in s30 in retail, and the
// components of the new normal and two constants move with it. See round 32 at the end of this comment; the table of the
// sections and the list of differences below it describe older texts.
// Sections (offsets in retail; "same" = share of instructions that agree in order, "shape" = the same without register
// numbers and stack offsets, both by a sequence comparison against the whole function). Round 14:
//   +0x0000 tests at the start                     same 100%, shape 100%
//   +0x0058 direction of the camera                same 100%, shape 100%
//   +0x00c0 test for a turned camera               same  97%, shape 100%
//   +0x014c lock, start of the loop                same 100%, shape 100%
//   +0x01ac flags of one billboard                 same  87%, shape 100%
//   +0x01ec centre and distance                    same  97%, shape 100%
//   +0x0290 buffer, streams and segment            same  95%, shape 100%
//   +0x0330 corners, unlock, static direction      same  76%, shape  96%
//   +0x04dc normal and angle                       same 100%, shape 100%
//   +0x05a0 rotation, stream offsets               same  93%, shape 100%
//   +0x06c0 jobs, byte normals                     same  73%, shape  92%
//   +0x07a0 positions, float normals, cleanup      same  90%, shape 100%
//   +0x089c second cleanup, short normals          same  93%, shape 100%
//   +0x099c unlikely blocks                        same 100%, shape 100%
// Differences left:
// - (Settled in round 28: GCC loaded the constant -12 before the loop over the corners, retail inside it.) Now GCC steps the offset of
//   the vertex and adds the start of the buffer once more behind it; retail steps the address of the vertex.
// - (Settled: the copy of the range pointer, mov r9, r5, in round 27, and the order of the loads and stores of the job in round 28,
//   which followed from the place of -12.)
// - Registers of the floating-point values, and the order of the unlikely blocks.
// The notes up to round 13 describe older texts.
// What helped in this version: the switch over the type of the normals, a normal stored as one vector, safeAcos() in
// place of clamp(), one test at the start, the direction built from differences, and the explicit instance of the
// mesh's operator->, which leaves the calls in the loop and expands the first and the last use.
// Tried without effect on the loop header: an increment before each continue (GCC then keeps five calls), a loop
// without condition and a break, a flag for the first turn, nested ifs, a separate function with early returns, and
// the expansion of BOOST_FOREACH. Attempts in round 10: 6 on the whole function.
// Round 11, one attempt: the original <set> of libstdc++ 4.4.3 also gives 2764 bytes, and so do two partial sets with
// the iterator conversions of the library. The form of the set is therefore not the cause of the copied loop header.
// Round 12, three attempts. The first difference is the return at +0x048 (retail has its own epilogue there, GCC here jumps
// to the one behind the loop), so it has the same cause as the loop layout.
// - Explicit instances of begin(), end(), operator!= and the iterator's constructor, 20 forms, and 24 limits for three of
//   these sets: the header is still copied. Sizes from 2596 to 2944, none 2712.
// - Four forms of the direction, five of the loop: -fno-tree-ch, used only as a diagnosis, gives 2592 bytes and the test of
//   the loop still stands twice. The copy is therefore not made by the pass for loop headers alone.
// Round 13, six attempts. The counts are unmatched instructions of both sides, with registers / without them; the text of
// round 12 had 444 / 198, this text has 445 / 173.
//   1. 24 forms of the early return with the camera read through operator->: none better.
//   2. The camera read once through get() in front of getAbsolutePosition(). With two returns, as here, the entry agrees and
//      'this' stays in r7. With one joined test the size is 2712, but the return is not in line (404 / 180).
//   3. 13 forms of the distance and side tests: no change, or 2864 bytes with a named bool.
//   4. 24 forms of the tests for a turned camera and for the segment. With unknown_108 tested first, GCC puts the increment in
//      front of the test of the loop as retail does (2744 bytes, 387 / 133), but retail tests the turned camera first, so that
//      order is not kept.
//   5. The flag test without "== flag", with seven forms of safeAcos() and 20 limits: 2560 to 3376 bytes, none better.
//   6. 12 forms with nested tests in front of "continue": 2804 to 2912 bytes, none better.
// Round 14. The loop now has retail's layout without any --param option: the limits of GCC's defaults are enough.
// - Loop head, 13 searches of up to 48 forms and limits (seven over the limit of six): needsUpdate() and isBehind(), which are
//   expanded late, and the explicit instance of the camera's operator->. Together they give the increment in front of the
//   test and retail's order of the tests.
// - Direction, distance and angle, 5 searches: vector2d for the direction and the offset, and safeAcos() that limits the
//   value. Instances instead of hints: getCenter() as an explicit instance is as good as with "used".
// - Corners and jobs, 3 searches of 20 to 24 forms: no form of the loop over the corners keeps -12 inside it.
// Round 16, one search of 48 forms: the corners read by a helper (expanded early or late, with and without a count, with a
// return in place of the break), combined with six forms of changeVertices(). None is better than 110 / 16.
// Round 17, one search of 32 sets of explicit instances that retail's unit has (tools/instances.py); 16 of them did not
// compile. The operators of vector3d as instances change nothing. Without the instances of the camera's operator-> and of
// getCenter(), which the tool does not show, the counts rise to 138 / 44 and 425 / 247.
// Round 18, three searches (117 forms). -fno-unit-at-a-time changes nothing here.
//   1. Two more functions that call the camera's operator-> and two that call getCenter() replace the two explicit
//      instances completely; with one each the counts are 425 / 247. So the instances stand for other callers in retail's
//      file. Retail keeps no separate copy there: the linker's copies are at 0x48c7b8 and 0x6a476c, in later files.
//   2. 36 forms of isBehind() with the members of vector2d: all are expanded early and give 425 / 247.
//   3. 48 forms of the store into corners[] and of the types of its counters: none keeps -12 inside the loop.
// Round 20, one search on the jobs section (48 forms): six ways to build and pass the job, four loops over the vertices, and
// the visitor by value or by reference. Thirty of them give exactly this code, a loop against an end pointer gives 2732 bytes,
// and a member that returns the changed data gives 2728. The copy of the range pointer stays.
// Round 22, one search on the loop over the corners (44 forms): three outer loops, four inner loops (signed size, steps in the
// header, a joined condition) and five ways to address the corner. Most give this code; a pointer to the corner gives 2708
// bytes (206 / 102) and the joined condition 2680 (222 / 106). -12 is never loaded inside the loop.
// Round 26, five attempts (171 builds). The two instructions too many are "mov r9, r5" at +0x754 and "mov r5, r9" at +0x8a0 (here):
// across the loop over the vertices of a job GCC keeps the range pointer in r9 and spills the address of the job lock, retail
// spills the range pointer to [sp, #24] and keeps the lock in r9. Nothing else is missing or extra.
//   About -12: GCC moves the constant in front of the loop (loop2_invariant) and gives it fp. In one test below the same
//   happens, but reload then takes fp for "sp + 256" and loads -12 again next to its use, as retail's code looks. So the
//   cause is probably the registers that are in use at the first store into corners[]: retail has 4 - missing in lr there.
//   1. 24 constant loops at the start (test only), for the scale of the frequencies: 649 instructions from 13 passes on, but
//      more registers differ. -12 stays outside.
//   2. 36 forms of the constructors and of the assignment of vector3d. The copy constructor through operator= gives 102 / 16
//      and is kept. An assignment that copies in a loop has -12 inside, and retail's "add fp, sp, #256", but is 2740 bytes.
//   3. 31 combinations of: a shared pointer cast in add_ref and release, get() in operator->, a null test before addJob(), the
//      size in two steps, a reference to the lock. Only the null test changes the code (one instruction more).
//   4. 40 constant loops inside the loops (test only). Ten and more passes per range correct the two loads at +0x700 (96 / 10).
//   5. 40 forms of the address and the size in the loop over the corners: the same code, or 104 / 20.
// Round 27, six attempts (154 builds). The text now has retail's 648 instructions, each as often as in retail; what is left
// is the place of -12, two loads and two stores of the job, and registers.
//   1. 16 forms of a lock object around jobs.push_back(): the same code, or 2740 bytes with a null test.
//   2. 13 ways to read the range. With an iterator object for the ranges of a job GCC spills the range pointer and keeps the
//      address of the lock in r9, as retail does. Kept. A range that is declared behind the buffer has the same number
//      of instructions, but more differ (106 / 20).
//   3. The iterator in the loop over the corners too (265 / 123 and more), or declared later in changeVertices() (98 / 16).
//   4. 32 ways to fill the job (constructors, an initialiser list, all orders of the members): 94 / 12 or a little worse.
//   5. 48 forms of the declarations in front of the corners (order, type of stride, size and start of a range): no change.
//   6. 36 forms of the store into corners[], of the count and of the visitor: -12 stays in front of the loop.
// Round 28, six attempts (224 builds). The dump shows the cause of the constant: GCC always moves -12 in front of the loop and gives it
// fp. If no other register is free when "sp + 256" is needed, reload takes fp and builds -12 again at its use, as in retail.
// The registers that reload takes later go round in a circle, so the order of the job's loads depends on this too.
//   1. 36 forms with an iterator object for the vertices: 141 / 15, -12 outside.
//   2. 36 forms of a helper that stores a corner and counts: -12 disappears with a pointer, stays outside with an array.
//   3. 48 combinations of the two with the range iterator: none better.
//   4. 16 ways to copy the corner through pointers to float. -12 is inside, but the addresses are no longer shared (654 and more
//      instructions).
//   5. 40 forms of the three stores: operator[] on the corner gives the same as 4, members the same as before.
//   6. 48 forms of the vertex: an offset that is stepped in place of a pointer gives this text. Two steps (the skipped bytes first,
//      then the offset) give 649 instructions as well, 115 / 11, with -12 inside.
// The text of round 27 has 2712 bytes and 63 different words: a pointer "vertex" that starts at vertices + offset, and
// "vertex += stride".
// Round 29, six attempts (192 builds), no form better than the text of round 27, which is back in place. Causes from the dumps:
// - The extra "add" of round 28 comes from ivopts: it starts the stepped address at vertices + (stride + offset). Retail steps the
//   address itself, so the corner is read through a pointer.
// - With the pointer, the offset and "4 - missing" have the same weight in the register allocation (2520). The offset comes first
//   and gets lr, lr is free again at "sp + 256", and reload takes it in place of fp. In retail "4 - missing" has lr. As fp is then
//   never a reload register here, the later reloads (+0x1d4, +0x2d8, +0x6bc, +0x700) differ too.
// - maxDistance has more weight (124) than the new normal and the two constants (118 to 82) and gets s25; in retail it comes last
//   and gets s30. So everything behind the distance test is estimated to run more often in retail, by about half or more.
//   1. 48 forms that read the corner into a value or a reference first: 634 or 647 instructions.
//   2. 40 forms of the start address (member functions, a typed pointer, operand order): the same code, or 647 instructions.
//   3. 32 forms of the tests in front of the buffer: the present ones are the best.
//   4. 24 loops over the three components of the normal: GCC unrolls them before its estimates; for the float normals 2740 bytes.
//   5. 24 declarations of isBehind(). As a pure function it no longer counts as an unlikely call, which was the aim, but then
//      GCC expands calls of operator->() that retail keeps (743 instructions).
//   6. 24 limits for that form: 577 or 743 instructions.
// Round 32. What decided: vector3d and vector2d keep their components in an array, and every member indexes it. The address of
// v[1] is then formed on its own, "4 - missing" gets lr in the loop over the corners, -12 is loaded inside the loop, and the
// reloads behind it follow (63 to 20 words). The array in vector2d alone changes nothing. The side of the normal is the dot
// product of a vector (-Y, X, 0) with the direction; written out as a sum it loads direction.X one place too early (18 words).
// What is left is the order of the register allocation: maxDistance has weight 124, the components of the normal 118, 85 and 82;
// retail takes maxDistance after all of them. Six attempts on it, 127 builds, none better:
//   1. 7 forms: distance and side in one function, expanded early or late, and isBehind() without its stand-in: 741 or 775
//      instructions.
//   2. 15 sets of functions of the writer that are expanded late: the same code, or 468, 666 and 669 instructions.
//   3. 33 forms with nested tests in place of "continue" and with other loops over the vertices: the same code or more.
//   4. 18 forms of the test for normals and of the switch over their type: the same code or worse.
//   5. 28 branch hints, as a test only: every one changes the number of instructions or the layout. The estimates of the draft are
//      therefore probably right, and the weight of maxDistance itself is what differs.
//   6. 26 ways to compute or to compare maxDistance: the same code, except f * f * 1.5 (644 instructions).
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
    vector3d(const vector3d &other) { *this = other; }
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

// Retail calls its own copies of these.
template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;
template glitch::video::IBuffer *boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;
template glitch::video::CVertexStreams *boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;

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

// Retail has a copy of each of these members too.
template glitch::scene::ICameraSceneNode *boost::intrusive_ptr<glitch::scene::ICameraSceneNode>::operator->() const;
template vector3df glitch::core::aabbox3d<float>::getCenter() const;
template SegmentBatchMesh *boost::intrusive_ptr<SegmentBatchMesh>::operator->() const;

// Reads the segment of a billboard, unless the camera has not turned and the billboard is up to date.
static inline bool needsUpdate(SSegmentExt *segment, bool turned, glitch::scene::SSegmentInfo &info)
{
    if (!turned && !segment->hasFlag(SSegmentExt::FLAG_UNKNOWN_100) && gPhonePerf->unknown_108)
        return false;
    return segment->handle.GetSegmentInfo(info);
}

// The name is inferred. "used" is a stand-in, not a branch hint: it makes GCC keep a copy and therefore expand this function
// later than the others. It stands for a second caller or a copy that the original file had.
static inline __attribute__((used)) bool isBehind(const vector3df &center, const vector3df &position,
                                                  const vector3df &direction)
{
    return (center.v[0] - position.v[0]) * direction.v[0] + (center.v[1] - position.v[1]) * direction.v[1] < 0.0f;
}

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
// "used" is a stand-in here too: it keeps the function in the object although nothing in this file calls it.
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
        if (!needsUpdate(segment, turned, info))
            continue;
        segment->flags &= ~SSegmentExt::FLAG_UNKNOWN_100;

        const vector3df center = info.box->getCenter();
        const glitch::core::vector2d<float> offset(center.v[0] - position.v[0], center.v[1] - position.v[1]);
        if (offset.getLengthSQ() >= maxDistance)
            continue;
        if (isBehind(center, position, direction))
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
