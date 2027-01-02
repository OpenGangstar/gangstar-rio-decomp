// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// NON_MATCHING: SCustomSegmentCompileCallback::PostBatchCompilationStep (0x52a3f0, 1020 bytes). The size
// agrees and 249 of 255 words agree. In the second loop r6 and r8 are exchanged (end of
// gSegExtToNodeGroups and the entry of gNodeToSegmentCollisions); the first word is at +0x5c.
//
// The inline function for the quantize loop is what gives the operand order of retail in the compares
// of the first and the last loop. Tried for the registers: a plain and a layered map and tree like the
// library's, inline functions around each loop and the lookup, references to the maps, forms of the
// iterators and the loops, and 45 optimization switches.
//
// Round 8, reason from -fdump-rtl-ira-details: both values live through the whole second loop. The allocator colours the
// value that it pushed last first, and that one takes r6. Here the end of the loop (pseudo 291, memory cost 4150) is
// pushed after the map entry (pseudo 292, cost 2700). Retail must have had the two the other way round, so there the
// entry was used more often or the end less often. No variant was compiled in round 8.
//
// Round 9, two attempts of 29 and 13 variants: explicit instances of find(), end(), begin() and _M_lower_bound(), the
// forms of the compares, nested tests instead of continue, a while loop, and inline functions for the lookup and the
// body. The two costs stay 4150 and 2700 in every variant that was dumped, and the words do not change or get worse.
//
// The last step of the batch compiler: hands the extra data to the batch, connects the collisions and
// the neon lights of the segments and quantizes the vertices.

typedef __SIZE_TYPE__ size_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace std {

// The parts of the library's vector and map that this file uses.
template <class T>
class allocator {
};

template <class T>
struct char_traits;

template <class Char, class Traits, class Allocator>
class basic_string {
private:
    Char *data;
};

template <class T, class Allocator = allocator<T> >
class vector {
public:
    size_t size() const { return size_t(last - first); }
    T &operator[](size_t index) { return *(first + index); }
    const T &operator[](size_t index) const { return *(first + index); }

private:
    T *first;
    T *last;
    T *limit;
};

template <class First, class Second>
struct pair {
    typedef First first_type;

    First first;
    Second second;
};

template <class T>
struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class Pair>
struct _Select1st {
    const typename Pair::first_type &operator()(const Pair &pair) const { return pair.first; }
};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

_Rb_tree_node_base *_Rb_tree_increment(_Rb_tree_node_base *node) throw();
const _Rb_tree_node_base *_Rb_tree_increment(const _Rb_tree_node_base *node) throw();

template <class Value>
struct _Rb_tree_node : public _Rb_tree_node_base {
    Value value;
};

template <class Value>
struct _Rb_tree_iterator {
    typedef _Rb_tree_iterator Self;

    explicit _Rb_tree_iterator(_Rb_tree_node<Value> *node) : _M_node(node) {}
    Value &operator*() const { return static_cast<_Rb_tree_node<Value> *>(_M_node)->value; }
    Value *operator->() const { return &static_cast<_Rb_tree_node<Value> *>(_M_node)->value; }
    Self &operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    bool operator==(const Self &other) const { return _M_node == other._M_node; }
    bool operator!=(const Self &other) const { return _M_node != other._M_node; }

    _Rb_tree_node_base *_M_node;
};

template <class Value>
struct _Rb_tree_const_iterator {
    typedef _Rb_tree_const_iterator Self;

    explicit _Rb_tree_const_iterator(const _Rb_tree_node<Value> *node) : _M_node(node) {}
    _Rb_tree_const_iterator(const _Rb_tree_iterator<Value> &other) : _M_node(other._M_node) {}
    const Value *operator->() const { return &static_cast<const _Rb_tree_node<Value> *>(_M_node)->value; }
    Self &operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    bool operator!=(const Self &other) const { return _M_node != other._M_node; }

    const _Rb_tree_node_base *_M_node;
};

template <class Key, class T, class Compare = less<Key>, class Allocator = allocator<pair<const Key, T> > >
class map {
    typedef pair<const Key, T> Value;
    typedef _Rb_tree_node<Value> *_Link_type;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    typedef _Rb_tree_const_iterator<Value> const_iterator;

    iterator begin() { return iterator(static_cast<_Link_type>(header.left)); }
    iterator end() { return iterator(static_cast<_Link_type>(&header)); }
    const_iterator begin() const { return const_iterator(static_cast<const _Rb_tree_node<Value> *>(header.left)); }
    const_iterator end() const { return const_iterator(static_cast<const _Rb_tree_node<Value> *>(&header)); }
    iterator find(const Key &key)
    {
        _Link_type node = static_cast<_Link_type>(header.parent);
        _Link_type bound = static_cast<_Link_type>(&header);
        while (node != 0)
            if (!compare(node->value.first, key)) {
                bound = node;
                node = static_cast<_Link_type>(node->left);
            } else {
                node = static_cast<_Link_type>(node->right);
            }
        iterator position(bound);
        return (position == end() || compare(key, position->first)) ? end() : position;
    }

private:
    iterator _M_lower_bound(_Link_type node, _Link_type bound, const Key &key)
    {
        while (node != 0)
            if (!compare(node->value.first, key)) {
                bound = node;
                node = static_cast<_Link_type>(node->left);
            } else {
                node = static_cast<_Link_type>(node->right);
            }
        return iterator(bound);
    }

    Compare compare;
    _Rb_tree_node_base header;
    size_t count;
};

}

template <class T>
class GameAllocator {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    mutable int referenceCount;
    friend void intrusive_ptr_add_ref(const IReferenceCounted *object);
};

void atomicAdd(int *value, int amount); // Unnamed in retail.
inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { atomicAdd(&object->referenceCount, 1); }
void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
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
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        // The file name and line are those retail passes to the assertion.
        if (px == 0)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    void swap(intrusive_ptr &other)
    {
        T *const pointer = px;
        px = other.px;
        other.px = pointer;
    }

private:
    T *px;
};

}

namespace glitch {

namespace video {
class IVideoDriver;

// Partial layout; the names of the members are inferred.
class CVertexStreams {
public:
    unsigned int getPositionStream() const { return position; }

private:
    unsigned char unknown_00[20];
    unsigned int position;
};
}

namespace scene {

class ISceneNode;

class CMeshBuffer : public IReferenceCounted {
public:
    const boost::intrusive_ptr<video::CVertexStreams> &getVertexStreams() const { return vertexStreams; }

private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

class SProactiveMemoryAllocator;

// The members and their names are inferred.
struct SBatchSegment {
    unsigned char unknown_00[44];
};

struct SBatch {
    boost::intrusive_ptr<CMeshBuffer> buffer;
    unsigned char unknown_04[8];
    std::vector<SBatchSegment> segments;
    unsigned short solidSegmentCount;
};

template <class ExtraData, class Policy>
class CBatchMesh {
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
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual ExtraData &getSegmentExtraData(unsigned int segment);

    unsigned int getBatchCount() const { return batches.size(); }
    SBatch &getBatch(unsigned int index) { return batches[index]; }
    const SBatch &getBatch(unsigned int index) const { return batches[index]; }

private:
    unsigned char unknown_data[68];
    std::vector<SBatch> batches;
};

template <class ExtraData, class Policy, class Allocator>
class CStreamedBatchMesh;

// Partial layout.
class CSceneManager {
public:
    video::IVideoDriver *getVideoDriver() const { return videoDriver; }

private:
    unsigned char unknown_00[16];
    video::IVideoDriver *videoDriver;
};

}

namespace core {

// The names of the members are inferred.
struct SQuantizeInfo {
    int unknown_00;
    int unknown_04;
    int unknown_08;
    int unknown_0c[9];
};

boost::intrusive_ptr<scene::CMeshBuffer> createQuantizedBuffer(
    const boost::intrusive_ptr<const scene::CMeshBuffer> &buffer, const SQuantizeInfo &info,
    video::IVideoDriver *driver);

}

}


extern template class boost::intrusive_ptr<glitch::scene::CMeshBuffer>;
extern template class boost::intrusive_ptr<glitch::video::CVertexStreams>;

// The extra data of one batch segment.
struct SSegmentExt {
    enum { TYPE_NONE = -1, TYPE_WALL = 0, TYPE_BILLBOARD = 1, TYPE_PROP = 2, TYPE_COVER = 3 }; // Names inferred.

    void setCollisions(glitch::scene::ISceneNode *node, bool circle);

    short type;
    unsigned short flags;
    unsigned char unknown_04[16];
    unsigned int segment;
};

struct SSegmentExtPtr {
    SSegmentExtPtr &operator=(SSegmentExt *other)
    {
        segment = other;
        return *this;
    }

    SSegmentExt *segment;
};

class ExtraDataHandlingPolicy;

typedef glitch::scene::CBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy> BatchMesh;
typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator>
    StreamedBatchMesh;

class SegmentHandle {
public:
    SegmentHandle(StreamedBatchMesh *mesh, unsigned int segment);

private:
    unsigned char unknown_00[48];
};

glitch::scene::ISceneNode *GetParentNode(glitch::scene::ISceneNode *node, const char *name);

// File-local in retail at 0x54eb48, so its real name is unknown. Finds or adds
// the segment index of a lamp, a light or a prop.
unsigned int &lightSegment(const String &name);

extern std::map<SSegmentExt *, glitch::scene::ISceneNode *> gSegExtToNodeGroups;
extern std::map<glitch::scene::ISceneNode *, unsigned int> gNodeToSegmentCollisions;
extern std::map<String, String> g_neonSourceTarget;
extern bool gUseQuantize;

class SCustomSegmentCompileCallback {
public:
    void PostBatchCompilationStep(BatchMesh &mesh);

private:
    void *unknown_00[4]; // The virtual tables of the four callback interfaces.
    glitch::scene::CSceneManager *sceneManager;
    std::map<unsigned int, SSegmentExt *> segments;
};

// Name inferred.
static inline void quantizeBatches(BatchMesh &mesh, const glitch::core::SQuantizeInfo &info,
                                   glitch::video::IVideoDriver *driver)
{
    const unsigned int count = mesh.getBatchCount();
    for (unsigned int i = 0; i < count; ++i) {
        const glitch::scene::SBatch &batch = mesh.getBatch(i);
        if (batch.solidSegmentCount != batch.segments.size())
            continue;
        if (batch.buffer->getVertexStreams()->getPositionStream() != 0)
            mesh.getBatch(i).buffer = glitch::core::createQuantizedBuffer(mesh.getBatch(i).buffer, info, driver);
    }
}

void SCustomSegmentCompileCallback::PostBatchCompilationStep(BatchMesh &mesh)
{
    for (std::map<unsigned int, SSegmentExt *>::const_iterator it = segments.begin(); it != segments.end(); ++it) {
        const unsigned int index = it->first;
        SSegmentExt *const segment = it->second;
        mesh.getSegmentExtraData(index) = segment;
    }
    for (std::map<SSegmentExt *, glitch::scene::ISceneNode *>::iterator it = gSegExtToNodeGroups.begin();
         it != gSegExtToNodeGroups.end(); ++it) {
        SSegmentExt *const segment = it->first;
        glitch::scene::ISceneNode *const node = it->second;
        if (!node || segment->type != SSegmentExt::TYPE_PROP)
            continue;
        std::map<glitch::scene::ISceneNode *, unsigned int>::iterator found = gNodeToSegmentCollisions.find(node);
        if (!(found != gNodeToSegmentCollisions.end()))
            continue;
        const unsigned int collisionSegment = found->second;
        if (glitch::scene::ISceneNode *const parent = GetParentNode(node, "coll_wall")) {
            segment->segment = collisionSegment;
            segment->setCollisions(parent, false);
        }
    }
    for (std::map<String, String>::iterator it = g_neonSourceTarget.begin(); it != g_neonSourceTarget.end(); ++it) {
        const unsigned int source = lightSegment(it->first);
        const unsigned int target = lightSegment(it->second);
        SSegmentExtPtr &sourceData = mesh.getSegmentExtraData(source);
        SSegmentExtPtr &targetData = mesh.getSegmentExtraData(target);
        // Retail creates the handle and drops it.
        if (sourceData.segment && targetData.segment)
            SegmentHandle handle(0, target);
    }
    if (gUseQuantize) {
        glitch::core::SQuantizeInfo info = {0, 7, 2};
        info.unknown_0c[0] = 7;
        glitch::video::IVideoDriver *const driver = sceneManager->getVideoDriver();
        quantizeBatches(mesh, info, driver);
    }
}
