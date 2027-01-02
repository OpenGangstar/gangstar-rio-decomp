// FLAGS: -O3 -fno-strict-aliasing --param inline-unit-growth=0 --param large-unit-insns=617
// WorldPart::UpdateStreaming. The class views are partial; members named unknown_ have no confirmed use and most
// other member names are inferred.
// Both --param options are fitted stand-ins: they limit the expansion of inline functions as the size of the original
// unit does in retail. With 617 GCC expands the operator->() of interrupt(), but neither of the two behind it.
typedef __SIZE_TYPE__ size_t;
typedef __PTRDIFF_TYPE__ ptrdiff_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

inline void *operator new(size_t, void *memory) throw() { return memory; }
void *operator new(size_t size);
void operator delete(void *memory);

void yieldToLoader(); // Not named in retail; purpose inferred.

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

namespace std {
template <typename T>
class allocator {
public:
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};

template <typename T>
struct less {
    bool operator()(const T &a, const T &b) const { return a < b; }
};

template <typename T>
struct _Identity {
    const T &operator()(const T &value) const { return value; }
};

template <typename A, typename B>
struct pair {
    pair(const A &a, const B &b) : first(a), second(b) {}

    A first;
    B second;
};

struct _Rb_tree_node_base {
    int _M_color;
    _Rb_tree_node_base *_M_parent;
    _Rb_tree_node_base *_M_left;
    _Rb_tree_node_base *_M_right;
};

template <typename T>
struct _Rb_tree_node : public _Rb_tree_node_base {
    _Rb_tree_node(const T &value) : value(value) {}

    T value;
};

_Rb_tree_node_base *_Rb_tree_decrement(_Rb_tree_node_base *node);
void _Rb_tree_insert_and_rebalance(bool insertLeft, _Rb_tree_node_base *node, _Rb_tree_node_base *parent,
                                   _Rb_tree_node_base &header);

template <typename T>
struct _Rb_tree_iterator {
    explicit _Rb_tree_iterator(_Rb_tree_node_base *node) : _M_node(node) {}
    _Rb_tree_iterator &operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }

    _Rb_tree_node_base *_M_node;
};

template <typename Key, typename Value, typename KeyOfValue, typename Compare, typename Alloc>
class _Rb_tree {
    typedef _Rb_tree_node<Value> Node;

public:
    typedef _Rb_tree_iterator<Value> iterator;

    pair<iterator, bool> _M_insert_unique(const Value &value)
    {
        Node *x = begin();
        Node *y = end();
        bool less = true;
        while (x != 0) {
            y = x;
            less = Compare()(KeyOfValue()(value), key(x));
            x = less ? left(x) : right(x);
        }
        iterator position(y);
        if (less && position == first())
            return pair<iterator, bool>(_M_insert_(x, y, value), true);
        if (less)
            --position;
        if (Compare()(key(position._M_node), KeyOfValue()(value)))
            return pair<iterator, bool>(_M_insert_(x, y, value), true);
        return pair<iterator, bool>(position, false);
    }

private:
    static const Key &key(const _Rb_tree_node_base *node) { return KeyOfValue()(static_cast<const Node *>(node)->value); }
    static Node *left(_Rb_tree_node_base *node) { return static_cast<Node *>(node->_M_left); }
    static Node *right(_Rb_tree_node_base *node) { return static_cast<Node *>(node->_M_right); }
    Node *begin() { return static_cast<Node *>(header._M_parent); }
    iterator first() { return iterator(header._M_left); }
    const Node *constEnd() const { return static_cast<const Node *>(&header); }
    Node *end() { return static_cast<Node *>(&header); }
    Node *createNode(const Value &value)
    {
        Node *node = static_cast<Node *>(::operator new(sizeof(Node)));
        ::new (&node->value) Value(value);
        return node;
    }
    iterator _M_insert_(const _Rb_tree_node_base *x, const _Rb_tree_node_base *p, const Value &value)
    {
        bool insertLeft = x != 0 || p == constEnd() || Compare()(KeyOfValue()(value), key(p));
        Node *z = createNode(value);
        _Rb_tree_insert_and_rebalance(insertLeft, z, const_cast<_Rb_tree_node_base *>(p), header);
        ++count;
        return iterator(z);
    }

    Compare compare;
    _Rb_tree_node_base header;
    size_t count;
};

template <typename T, typename Compare = less<T>, typename Alloc = allocator<T> >
class set {
public:
    typedef typename _Rb_tree<T, T, _Identity<T>, Compare, Alloc>::iterator iterator;

    pair<iterator, bool> insert(const T &value) { return tree._M_insert_unique(value); }

private:
    _Rb_tree<T, T, _Identity<T>, Compare, Alloc> tree;
};

size_t __deque_buf_size(size_t size);

template <typename T, typename Reference, typename Pointer>
struct _Deque_iterator {
    typedef _Deque_iterator<T, T &, T *> iterator;

    static size_t _S_buffer_size() { return __deque_buf_size(sizeof(T)); }

    _Deque_iterator(const iterator &other)
        : _M_cur(other._M_cur), _M_first(other._M_first), _M_last(other._M_last), _M_node(other._M_node)
    {
    }
    Reference operator*() const { return *_M_cur; }
    _Deque_iterator &operator++()
    {
        if (++_M_cur == _M_last) {
            T **const next = _M_node + 1;
            _M_set_node(next);
            _M_cur = _M_first;
        }
        return *this;
    }
    void _M_set_node(T **node);
    bool operator==(const _Deque_iterator &other) const { return _M_cur == other._M_cur; }
    bool operator!=(const _Deque_iterator &other) const { return !(*this == other); }

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    T **_M_node;
};

template <typename T, typename Reference, typename Pointer>
inline ptrdiff_t operator-(const _Deque_iterator<T, Reference, Pointer> &x,
                           const _Deque_iterator<T, Reference, Pointer> &y)
{
    return ptrdiff_t(_Deque_iterator<T, Reference, Pointer>::_S_buffer_size()) * (x._M_node - y._M_node - 1)
           + (x._M_cur - x._M_first) + (y._M_last - y._M_cur);
}

struct random_access_iterator_tag {
};

template <typename Iterator>
inline random_access_iterator_tag __iterator_category(const Iterator &)
{
    return random_access_iterator_tag();
}

template <typename Iterator, typename T>
inline Iterator __find(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    ptrdiff_t trips = (last - first) >> 2;
    for (; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last - first) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <typename Iterator, typename T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    return std::__find(first, last, value, std::__iterator_category(first));
}

template <typename T, typename Alloc = allocator<T> >
class deque : private Alloc {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;

    iterator begin() { return start; }
    iterator end() { return finish; }
    T &front() { return *begin(); }
    bool empty() const { return finish == start; }
    void push_back(const T &value);
    void pop_front()
    {
        if (start._M_cur != start._M_last - 1)
            ++start._M_cur;
        else
            _M_pop_front_aux();
    }

private:
    void _M_deallocate_node(T *node) { this->deallocate(node, __deque_buf_size(sizeof(T))); }
    void _M_pop_front_aux()
    {
        _M_deallocate_node(start._M_first);
        start._M_set_node(start._M_node + 1);
        start._M_cur = start._M_first;
    }

    T **map;
    size_t mapSize;
    iterator start;
    iterator finish;
};

template <typename T, typename Sequence = deque<T> >
class queue {
public:
    bool empty() const { return c.empty(); }
    T &front() { return c.front(); }
    void push(const T &value) { c.push_back(value); }
    void pop() { c.pop_front(); }

private:
    Sequence c;
};
}

namespace glitch {
class IReferenceCountedBase {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
};

template <typename T>
inline void intrusive_ptr_add_ref(const T *object)
{
    object->grab();
}
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z)
    {
        v[0] = x;
        v[1] = y;
        v[2] = z;
    }
    vector3d(const vector3d &other)
    {
        v[0] = other.v[0];
        v[1] = other.v[1];
        v[2] = other.v[2];
    }
    vector3d operator-(const vector3d &other) const { return vector3d(v[0] - other.v[0], v[1] - other.v[1], v[2] - other.v[2]); }
    vector3d &operator=(const vector3d &other)
    {
        v[0] = other.v[0];
        v[1] = other.v[1];
        v[2] = other.v[2];
        return *this;
    }
    T getLengthSQ() const { return v[0] * v[0] + v[1] * v[1] + v[2] * v[2]; }
    T getLength() const { return __builtin_sqrtf(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]); }

    T v[3];
};
}
}

namespace boost {
template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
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
    void swap(intrusive_ptr &other)
    {
        T *const old = px;
        px = other.px;
        other.px = old;
    }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};
}

typedef glitch::core::vector3d<float> vector3df;

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;

namespace glitch {
namespace scene {
class SProactiveMemoryAllocator;

class ICameraSceneNode : public virtual IReferenceCounted {
};

class ISceneNode : public virtual IReferenceCounted {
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
    virtual void setVisible(bool visible);
};

template <typename Segment, typename Policy, typename Allocator>
class CStreamedBatchMesh : public IReferenceCounted {
public:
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
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    void interrupt();
    void process();
    bool isLoaded() const
    {
        const bool loaded = geometryLoaded;
        yieldToLoader();
        return loaded;
    }

    unsigned char unknownData_08[8];
    glf::Mutex mutex;
    unsigned char unknownData_11[588];
    bool geometryLoaded;
};

// Only the base that setVisible() comes from is described.
template <typename Mesh>
class CStreamedBatchSceneNode : public ISceneNode {
};

template <typename T>
class CRegularGridStreaming {
public:
    void setRadiusAdd(float radius);
    void setRadiusSafe(float radius);
    // The body returns 0. The type is inferred; the value is not used here, but it makes the load of the object come last.
    bool setPos(const core::vector3d<float> &position);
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

glitch::CGlitchDevice *GetDevice();

class SegmentHandle {
public:
    bool IsValid() const;

    unsigned char unknown_00[12];
    void *unknown_0c;
};

class SSegmentExt {
public:
    enum { STATE_UNKNOWN_0, STATE_UNKNOWN_1, STATE_LOADED, STATE_UNKNOWN_3 };
    enum { FLAG_UNKNOWN_80 = 0x80, FLAG_UNKNOWN_100 = 0x100 };

    bool isState(int other) const { return state == other; }
    bool hasFlag(int flag) const { return (flags & flag) == flag; }

    short state;
    short flags;
    int unknown_04[3];
    SegmentHandle handle;
};

// Name unknown: chooses what the batches show from the position of the camera.
class PartVisibility {
public:
    unsigned char unknown_00[116];
    boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera;
    float distance;
};

extern bool gShowCity;
extern bool gReprocess;
extern float gStreamingKillDistance;
extern float gMinDistanceToRestartStreaming;
extern vector3df gLastStreamedPos;

// The batched part of a world map.
class WorldPart {
public:
    void UpdateStreaming(glitch::core::vector3d<float> &position, float radiusAdd, float radiusSafe, float distance);
    void Remove();
    void buildCollisions(std::queue<SSegmentExt *> &segments, bool unknown);

private:
    typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                              glitch::scene::SProactiveMemoryAllocator> Mesh;

    // Inferred: the three comparisons as a function of their own fit the registers better.
    // Fitted, as for needsRestart(): "used" keeps a copy, so GCC estimates the branches while this is still a call.
    __attribute__((used)) bool settingsChanged(const float &radiusAdd, const float &radiusSafe, const float &distance) const
    {
        return streamedRadiusAdd != radiusAdd || streamedRadiusSafe != radiusSafe || streamedDistance != distance || unknown_138;
    }
    // Inferred. "used" is a stand-in for other callers in the original unit. The flag comes by reference because GCC makes a copy of
    // a function for an argument that is constant, and expands that copy late.
    __attribute__((used)) bool needsRestart(const float &radiusAdd, const float &radiusSafe, const float &distance,
                                            const bool &reprocess) const
    {
        if (vector3df(lastPosition.v[0] - streamedPosition.v[0], lastPosition.v[1] - streamedPosition.v[1], 0).getLength()
            >= gMinDistanceToRestartStreaming)
            return true;
        return settingsChanged(radiusAdd, radiusSafe, distance) || reprocess;
    }
    float distanceToStreamed(const vector3df &position) const
    {
        return vector3df(streamedPosition.v[0] - position.v[0], streamedPosition.v[1] - position.v[1], 0).getLength();
    }

    unsigned char unknown_00[32];
    boost::intrusive_ptr<Mesh> mesh;
    boost::intrusive_ptr<glitch::scene::CStreamedBatchSceneNode<Mesh> > node;
    glitch::scene::CRegularGridStreaming<unsigned short> *grid;
    PartVisibility *visibility;
    unsigned char unknown_30[44];
    std::set<SSegmentExt *> waitingSegments;
    std::queue<SSegmentExt *> loadedSegments;
    std::queue<SSegmentExt *> unknown_9c;
    std::queue<SSegmentExt *> changedSegments;
    std::queue<SSegmentExt *> unknown_ec;
    vector3df lastPosition;
    vector3df streamedPosition;
    float streamedRadiusAdd;
    float streamedRadiusSafe;
    float streamedDistance;
    bool unknown_138;
};

// Stand-in for other users of pop() in retail's unit. It keeps GCC from expanding pop() early; both copies of the node
// insertion are then expanded where retail has them.
template void std::queue<SSegmentExt *>::pop();
// Stand-in: no shared copy is known in retail, but the later expansion gives the comparisons retail's operands.
template std::_Rb_tree_iterator<SSegmentExt *> &std::_Rb_tree_iterator<SSegmentExt *>::operator--();
// Stand-ins for other users of these members in retail's unit. updateBillboards() and LoadGraphicalMap() use
// operator->() of the mesh too, and retail has a shared copy of std::find() (0x4046b8), which Remove() uses. Without the
// first two, GCC expands the last two uses of operator->() before the node insertion; the third one takes up the room
// between the node insertion and these two uses, so that both stay calls as in retail.
template glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> *boost::intrusive_ptr<glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> >::operator->() const;
template glitch::scene::CStreamedBatchSceneNode<glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> > *boost::intrusive_ptr<glitch::scene::CStreamedBatchSceneNode<glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> > >::operator->() const;
template std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **> std::find(std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, SSegmentExt *const &);

// Hands over the segments that the loader has changed, then streams the surroundings of a new position unless the
// last one is still near enough.
void WorldPart::UpdateStreaming(vector3df &position, float radiusAdd, float radiusSafe, float distance)
{
    if (!node.get())
        return;
    if (visibility) {
        visibility->camera = GetDevice()->getSceneManager()->getActiveCamera();
        visibility->distance = distance;
    }

    mesh->mutex.Lock();
    Remove();
    while (!changedSegments.empty()) {
        SSegmentExt *const front = changedSegments.front();
        SSegmentExt *segment = front;
        changedSegments.pop();
        if (front->state == SSegmentExt::STATE_UNKNOWN_1) {
            if (front->handle.IsValid()) {
                segment->flags |= SSegmentExt::FLAG_UNKNOWN_100;
                waitingSegments.insert(segment);
            }
        } else if ((front->isState(SSegmentExt::STATE_LOADED) || front->isState(SSegmentExt::STATE_UNKNOWN_3)
                    || front->isState(SSegmentExt::STATE_UNKNOWN_0))
                   && front->handle.unknown_0c && !front->hasFlag(SSegmentExt::FLAG_UNKNOWN_80)) {
            loadedSegments.push(segment);
        }
    }
    buildCollisions(loadedSegments, false);
    buildCollisions(unknown_9c, true);
    mesh->mutex.Unlock();

    node->setVisible(gShowCity);
    const float away = distanceToStreamed(position);
    // Fitted: a state instead of a plain condition, inferred from the order of the blocks. It acts as a branch hint for
    // interrupt() (19.9 percent in place of 39) and is the only one in this function. The names are inferred too.
    enum { STREAMING_ALLOWED, STREAMING_TOO_FAR };
    const int state = (!mesh->isLoaded() && away > gStreamingKillDistance) ? STREAMING_TOO_FAR : STREAMING_ALLOWED;
    if (state == STREAMING_TOO_FAR) {
        mesh->interrupt();
        return;
    }
    if (!mesh->isLoaded())
        return;

    lastPosition = position;
    if (needsRestart(radiusAdd, radiusSafe, distance, gReprocess)) {
        grid->setRadiusAdd(radiusAdd);
        grid->setRadiusSafe(radiusSafe);
        grid->setPos(position);
        streamedPosition = position;
        gLastStreamedPos = streamedPosition;
        streamedRadiusAdd = radiusAdd;
        streamedRadiusSafe = radiusSafe;
        streamedDistance = distance;
        unknown_138 = false;
        mesh->process();
        return;
    }
    mesh->unknown_7c();
}
