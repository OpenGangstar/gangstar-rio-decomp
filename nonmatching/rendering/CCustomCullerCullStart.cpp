// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// Not matching yet: 3116 bytes, retail has 3100. Same stack frame and calls, and
// the first loop has the retail instructions apart from registers and spill
// slots. The first difference is the slot of the GOT address at +0x24. In the
// second loop retail lets the test for a box that is completely inside fall
// through to the planes; here the overlap test comes first.
// Retail did not rotate the outer loops because they counted as cold. That needs
// the loops over the replaced parts written out in this function.
// Tried for the box test: a positive test around the loop, a negated "or" and the size comparison of resize() the
// other way round (the same code), nested tests and a flag for the result (worse).
// Also four forms of intersects() with helpers, three of the loop conditions and three sets of flags: never below 3116
// at -O3, and 2920 at -O2 with -finline-functions.
// Sections of retail (round 11); ours has the same calls and the same frame of 124 bytes:
//   +0x000..0x168 camera, locks, resize and reset of the set: exact but for registers and the order of two compares
//   +0x168..0x478 first loop over the ranges: same shape, other spill slots
//   +0x478..0x574 cold blocks between the loops: ours has the exit of the function here
//   +0x574..0x6c0 second loop, start: same shape, other registers
//   +0x6c0..0x8c0 test of the box and the three planes: different. Ours has 3 instructions more, one for each plane:
//                 retail reads Normal.X and Normal.Y at +12 and +16 from "frustum + 16 * index", ours adds 8 first.
//   +0x8c0..0xa40 visible segment: same shape, other registers
//   +0xa40..0xc1c overlap test and cold blocks: different order
// -fno-early-inlining is fitted. It keeps the outer loops cold, so that GCC does not copy their tests. Without it the
// function has 3,224 bytes and a frame of 132, also with "used" on each of 17 members, one or several at a time.
// Tried in round 11: 6 forms of the box test in a helper, 10 of the plane test (none changes the addition of 8), 7 of
// the loops. Testing the end first in the body of the first loop gives 3,108 bytes, but loses a load that retail has.
// Later in round 11, four searches with the vector of the real libstdc++ 4.4.3 headers. With _M_fill_insert as an explicit instance and
// -fno-early-inlining: 3,084 bytes and the retail frame of 124, but size() is expanded where retail calls it. With early inlining
// the sizes are 2,548 to 3,528 bytes at limits of the unit size from 400 to 2000, and the frame is 132 or 140 where it was read. The plane tests
// differ from retail in the same way as here, so the cause is in the code of the game and not in the vector.
typedef __SIZE_TYPE__ size_t;

namespace __gnu_cxx {

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    __normal_iterator() : current(0) {}
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    const Iterator &base() const { return current; }
    __typeof__(*Iterator()) &operator*() const { return *current; }
    Iterator operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator-(const int &count) const { return __normal_iterator(current - count); }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

}

namespace std {

template <typename T>
class allocator;

template <typename Iterator, typename T>
inline void fill(Iterator first, Iterator last, const T &value)
{
    const T copy = value;
    for (; first != last; ++first)
        *first = copy;
}

// The parts of the libstdc++ vector that this file uses.
template <typename T, typename Alloc = allocator<T> >
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    iterator begin() { return iterator(_M_start); }
    iterator end() { return iterator(_M_finish); }
    const_iterator begin() const { return const_iterator(_M_start); }
    const_iterator end() const { return const_iterator(_M_finish); }
    size_t size() const;
    // The same for the calls that retail inlined.
    size_t inlineSize() const { return size_t(_M_finish - _M_start); }
    T &operator[](size_t index) { return *(_M_start + index); }
    const T &operator[](size_t index) const { return *(_M_start + index); }
    const T &back() const { return *(end() - 1); }
    void clear() { _M_erase_at_end(_M_start); }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            _M_finish = _M_start + count;
        else
            insert(end(), count - size(), value);
    }
    void insert(iterator position, size_t count, const T &value) { _M_fill_insert(position, count, value); }

private:
    void _M_fill_insert(iterator position, size_t count, const T &value);
    void _M_erase_at_end(T *position) { _M_finish = position; }

    T *_M_start;
    T *_M_finish;
    T *_M_end_of_storage;
};

}

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

#define BOOST_ASSERT_AT(condition, file, line)                              \
    if (!(condition))                                                       \
    __assert2("../../lib/glitch/include/boost/" file, line, __PRETTY_FUNCTION__, #condition)

namespace glf {

class Mutex {
public:
    void Lock();
    void Unlock();
};

class ReadWriteSpinLock {
public:
    void readLock() { readLockImpl(0xffffffffu); }
    void readLockImpl(unsigned int spins);
    void readUnlock();
};

}

namespace glitch {

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {

template <typename T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT>
class SAllocator;

template <typename T>
struct vector2d {
    T X, Y;
};

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    bool operator<=(const vector3d &other) const { return X <= other.X && Y <= other.Y && Z <= other.Z; }
    bool operator>=(const vector3d &other) const { return X >= other.X && Y >= other.Y && Z >= other.Z; }

    T X, Y, Z;
};

template <typename T>
class aabbox3d {
public:
    bool isFullInside(const aabbox3d &other) const { return MinEdge >= other.MinEdge && MaxEdge <= other.MaxEdge; }
    bool intersectsWithBox(const aabbox3d &other) const
    {
        return MinEdge.X <= other.MaxEdge.X && MinEdge.Y <= other.MaxEdge.Y && MinEdge.Z <= other.MaxEdge.Z
            && MaxEdge.X >= other.MinEdge.X && MaxEdge.Y >= other.MinEdge.Y && MaxEdge.Z >= other.MinEdge.Z;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <typename T>
class plane3d {
public:
    // The corner of the box that lies farthest against the normal.
    bool isInFront(const aabbox3d<T> &box) const
    {
        const vector3d<T> nearest(Normal.X >= 0 ? box.MinEdge.X : box.MaxEdge.X,
                                  Normal.Y >= 0 ? box.MinEdge.Y : box.MaxEdge.Y,
                                  Normal.Z >= 0 ? box.MinEdge.Z : box.MaxEdge.Z);
        return Normal.X * nearest.X + Normal.Y * nearest.Y + Normal.Z * nearest.Z + D > 0;
    }

    vector3d<T> Normal;
    T D;
};

}

extern void atomicAdd(int *value, int amount);

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace util {

// A set of numbers. Each number is stored as the distance from the one before it.
template <typename T, typename Allocator>
class CRLEBitSet {
public:
    class CRLEBitSetIterator {
    public:
        CRLEBitSetIterator() : position(0), base(0) {}
        bool operator!=(const CRLEBitSetIterator &other) const { return other.position != position; }
        T operator*() const
        {
            const unsigned char *data = position;
            return base + read(data);
        }
        CRLEBitSetIterator &operator++()
        {
            base += read(position) + 1;
            return *this;
        }

    private:
        // A distance takes one, three or seven bytes.
        static T read(const unsigned char *&data)
        {
            if (*data == 255) {
                T value;
                ++data;
                if (data[0] == 255 && data[1] == 255) {
                    data += 2;
                    value = data[0] << 24 | data[1] << 16 | data[2] << 8 | data[3];
                    data += 4;
                    return value;
                }
                value = data[0] << 8 | data[1];
                data += 2;
                return value;
            }
            return *data++;
        }

        const unsigned char *position;
        T base;
    };
};

}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        BOOST_ASSERT_AT(px != 0, "smart_ptr/intrusive_ptr.hpp", 166);
        return px;
    }
    T *get() const { return px; }
    bool operator!() const { return px == 0; }

private:
    T *px;
};

// Partial copy of the retail version of boost::dynamic_bitset.
template <typename Block, typename Allocator>
class dynamic_bitset {
public:
    typedef size_t size_type;

    bool test(size_type pos) const { return (m_bits[pos / 32] & bit_mask(pos)) != 0; }
    dynamic_bitset &set(size_type pos, bool value = true)
    {
        BOOST_ASSERT_AT(pos < m_num_bits, "dynamic_bitset/dynamic_bitset.hpp", 895);
        if (value)
            m_bits[pos / 32] |= bit_mask(pos);
        else
            m_bits[pos / 32] &= ~bit_mask(pos);
        return *this;
    }
    dynamic_bitset &reset()
    {
        std::fill(m_bits.begin(), m_bits.end(), Block(0));
        return *this;
    }
    size_type size() const { return m_num_bits; }
    size_type num_blocks() const { return m_bits.inlineSize(); }
    void resize(size_type num_bits, bool value = false)
    {
        const size_type old_num_blocks = num_blocks();
        const size_type required_blocks = calc_num_blocks(num_bits);
        const Block v = value ? ~Block(0) : Block(0);
        if (required_blocks != old_num_blocks)
            m_bits.resize(required_blocks, v);
        m_num_bits = num_bits;
        m_zero_unused_bits();
    }

private:
    static Block bit_mask(size_type pos) { return Block(1) << (pos % 32); }
    static size_type calc_num_blocks(size_type num_bits) { return num_bits / 32 + (num_bits % 32 != 0); }
    Block &m_highest_block() { return const_cast<Block &>(static_cast<const dynamic_bitset *>(this)->m_highest_block()); }
    const Block &m_highest_block() const
    {
        BOOST_ASSERT_AT(size() > 0 && num_blocks() > 0, "dynamic_bitset/dynamic_bitset.hpp", 1725);
        return m_bits.back();
    }
    void m_zero_unused_bits()
    {
        BOOST_ASSERT_AT(num_blocks() == calc_num_blocks(m_num_bits), "dynamic_bitset/dynamic_bitset.hpp", 1738);
        const size_type extra_bits = m_num_bits % 32;
        if (extra_bits != 0)
            m_highest_block() &= ~(~static_cast<Block>(0) << extra_bits);
    }

    std::vector<Block, Allocator> m_bits;
    size_type m_num_bits;
};

namespace unordered_detail {

template <class Alloc, class T>
struct rebind_wrap {
    typedef typename Alloc::template rebind<T>::other type;
};

template <typename Alloc>
struct allocator_pointer {
    typedef typename Alloc::pointer type;
};

// Partial copy of the table that is behind boost::unordered_map.
template <typename Alloc>
class hash_table_data_unique_keys {
public:
    typedef typename Alloc::value_type value_type;
    typedef typename value_type::first_type key_type;

    struct bucket {
        bucket *next;
    };
    typedef bucket *link_ptr;
    struct value_base {
        value_type value;
    };
    struct node : value_base, bucket {};

    static node &get_node(typename allocator_pointer<typename rebind_wrap<Alloc, bucket>::type>::type p)
    {
        BOOST_ASSERT_AT(p, "unordered/detail/hash_table_impl.hpp", 321);
        return *static_cast<node *>(p);
    }

    class iterator {
    public:
        explicit iterator(link_ptr position) : node_(position) {}
        value_type &operator*() const { return get_node(node_).value; }
        value_type *operator->() const { return &get_node(node_).value; }
        bool operator==(const iterator &other) const { return node_ == other.node_; }
        bool operator!=(const iterator &other) const { return node_ != other.node_; }

        const link_ptr &base() const { return node_; }

    private:
        link_ptr node_;
    };

    iterator end() const { return iterator(buckets_[bucket_count_].next); }
    iterator find(const key_type &key) const
    {
        for (link_ptr it = buckets_[key % bucket_count_].next; it; it = it->next) {
            if (key == get_node(it).value.first)
                return iterator(it);
        }
        return end();
    }

private:
    unsigned char unknown_00[8];
    bucket *buckets_;
    unsigned int bucket_count_;
};

}

}

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;
class GroupExtraDataHandlingPolicy;
class LodExtraDataHandlingPolicy;

namespace std {

template <typename First, typename Second>
struct pair {
    typedef First first_type;
    First first;
    Second second;
};

}

namespace glitch {

namespace core {

template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    typedef T value_type;
    typedef T *pointer;
    template <typename Other>
    struct rebind {
        typedef SAllocator<Other, Hint> other;
    };
};

}

namespace scene {

class SViewFrustum {
public:
    bool intersects(const core::aabbox3d<float> &box) const
    {
        if (!isBoxVisible(box))
            return false;
        for (int i = 0; i < 3; ++i) {
            if (planes[testedPlanes[i]].isInFront(box))
                return false;
        }
        return true;
    }

    bool isBoxVisible(const core::aabbox3d<float> &box) const
    {
        if (box.isFullInside(boundingBox))
            return true;
        return box.intersectsWithBox(boundingBox);
    }

private:
    static const int testedPlanes[3];

    core::vector3d<float> cameraPosition;
    core::plane3d<float> planes[6];
    core::aabbox3d<float> boundingBox;
};

class ICameraSceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_000();
    virtual void unknown_001();
    virtual void unknown_002();
    virtual void unknown_003();
    virtual void unknown_004();
    virtual void unknown_005();
    virtual void unknown_006();
    virtual void unknown_007();
    virtual void unknown_008();
#define UNKNOWN(n) virtual void unknown_##n##0(); virtual void unknown_##n##1(); virtual void unknown_##n##2(); \
    virtual void unknown_##n##3(); virtual void unknown_##n##4(); virtual void unknown_##n##5();                \
    virtual void unknown_##n##6(); virtual void unknown_##n##7(); virtual void unknown_##n##8(); virtual void unknown_##n##9();
    UNKNOWN(1) UNKNOWN(2) UNKNOWN(3) UNKNOWN(4) UNKNOWN(5) UNKNOWN(6) UNKNOWN(7)
#undef UNKNOWN
    virtual const SViewFrustum *getViewFrustum() const;
};

// Partial layout.
class CSceneManager {
public:
    ICameraSceneNode *getActiveCamera() const { return camera; }

private:
    unsigned char unknown_00[0xd8];
    ICameraSceneNode *camera;
};

struct SGrid;

struct SBlockRange {
    int row, first, last;
};

void getFrustumBoxes(const SViewFrustum &frustum, const SGrid &grid, std::vector<core::vector2d<int> > &cells,
                     std::vector<SBlockRange> &ranges);

struct SGrid {
    unsigned char unknown_00[0x28];
};

template <typename T>
class CRegularGridStreaming {
public:
    typedef typename util::CRLEBitSet<unsigned int, core::SAllocator<unsigned int> >::CRLEBitSetIterator iterator;

    void lock();
    void unlock();
    void getIteratorsForGridCell(const core::vector3d<int> &cell, iterator &begin, iterator &end) const;
    const SGrid &getGrid() const { return grid; }
    unsigned int getSegmentCount() const { return segment_count; }

private:
    unsigned char unknown_00[0x14];
    SGrid grid;
    unsigned int segment_count;
};

class SProactiveMemoryAllocator;

struct SSegment {
    unsigned char unknown_00[8];
    const core::aabbox3d<float> *box;
};

template <typename Extra, typename Policy, typename Allocator>
class CStreamedBatchMesh {
public:
    void flushSubData();
    const SSegment *getSegment(unsigned int id) const;

    unsigned char unknown_000[0x20c];
    glf::Mutex mutex;
};

class CStreamedBatchSceneNode {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void addVisibleSegment(unsigned int id);
};

template <typename Mesh, typename Segment, typename Group, typename GroupPolicy, typename LodPolicy>
class CLODStreaming {
public:
    struct SLODState {
        struct SItem {
            unsigned int segment;
            unsigned char unknown_04[48];
        };

        unsigned char unknown_00[0x2c];
        unsigned int level_count;
        struct SLevel {
            int unknown_00;
            std::vector<SItem> items;
        } levels[1];
    };

    typedef typename SLODState::SItem Item;
    typedef boost::unordered_detail::hash_table_data_unique_keys<
        core::SAllocator<std::pair<const unsigned int, SLODState *> > >
        Table;

    unsigned char unknown_00[0x14];
    unsigned int *groups;
    unsigned char unknown_18[0x20];
    Table states;
    unsigned char unknown_48[0x68];
    glf::ReadWriteSpinLock lock;
};

class ICullerBase {
public:
    virtual ~ICullerBase();

protected:
    int references;
    int unknown_08;
    int unknown_0c;
    int unknown_counter_10;
};

}
}

typedef glitch::scene::CRegularGridStreaming<unsigned short> StreamingGrid;
typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator>
    StreamedBatchMesh;
typedef glitch::scene::CLODStreaming<StreamedBatchMesh, SSegmentExtPtr, SSegmentExtPtr, GroupExtraDataHandlingPolicy,
                                     LodExtraDataHandlingPolicy>
    LodStreaming;

StreamingGrid *getCurrentStreamingAlgo();
LodStreaming *getCurrentLodStreamingAlgo();
StreamedBatchMesh *getCurrentStreamedBatchMesh();

class CCustomCuller : public glitch::scene::ICullerBase {
public:
    void cullStart(glitch::scene::CSceneManager *manager);

private:
    void *culler;
    StreamingGrid *grid;
    LodStreaming *lod_streaming;
    StreamedBatchMesh *batch_mesh;
    glitch::scene::CStreamedBatchSceneNode *batch_node;
    bool changed;
    int visible_segments;
    std::vector<glitch::core::vector2d<int> > cells;
    std::vector<glitch::scene::SBlockRange> ranges;
    unsigned char unknown_48[12];
    boost::dynamic_bitset<unsigned int, std::allocator<unsigned int> > visited;
};

// Sends the segments of the streamed map that the camera can see to the scene node of the map.
void CCustomCuller::cullStart(glitch::scene::CSceneManager *manager)
{
    const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera(manager->getActiveCamera());
    if (!camera)
        return;
    getCurrentStreamingAlgo();
    const glitch::scene::SViewFrustum *const frustum = camera->getViewFrustum();
    grid = getCurrentStreamingAlgo();
    if (!grid)
        return;
    lod_streaming = getCurrentLodStreamingAlgo();
    batch_mesh = getCurrentStreamedBatchMesh();
    batch_mesh->mutex.Lock();
    batch_mesh->flushSubData();
    grid->lock();
    const StreamingGrid *const streaming = grid;
    const glitch::scene::SGrid &cell_grid = streaming->getGrid();
    visited.resize(streaming->getSegmentCount());
    visited.reset();
    cells.clear();
    ranges.clear();
    glitch::scene::getFrustumBoxes(*frustum, cell_grid, cells, ranges);

    StreamingGrid::iterator first;
    StreamingGrid::iterator last;
    glitch::core::vector3d<int> position;
    // The blocks that are completely in view.
    for (std::vector<glitch::scene::SBlockRange>::iterator range = ranges.begin(); range != ranges.end(); ++range) {
        for (int column = range->first; column <= range->last; ++column) {
            position.X = column;
            position.Y = range->row;
            position.Z = 0;
            grid->getIteratorsForGridCell(position, first, last);
            for (StreamingGrid::iterator it = first; it != last; ++it) {
                const unsigned int id = *it;
                if (!visited.test(id) && batch_mesh->getSegment(id)) {
                    batch_node->addVisibleSegment(id);
                    ++visible_segments;
                    LodStreaming *const lod = lod_streaming;
                    if (lod) {
                        glitch::scene::CStreamedBatchSceneNode *const node = batch_node;
                        if (node) {
                            const unsigned int group = lod->groups[id];
                            lod->lock.readLock();
                            const LodStreaming::Table::iterator found = lod->states.find(group);
                            if (found.base() != lod->states.end().base()) {
                                const LodStreaming::SLODState *const state = found->second;
                                for (unsigned int i = 0; i < state->level_count; ++i) {
                                    std::vector<LodStreaming::Item>::const_iterator item = state->levels[i].items.begin();
                                    const std::vector<LodStreaming::Item>::const_iterator end = state->levels[i].items.end();
                                    for (; item != end; ++item)
                                        node->addVisibleSegment(item->segment);
                                }
                            }
                            lod->lock.readUnlock();
                        }
                    }
                    visited.set(id);
                }
            }
        }
    }
    // The cells at the edge of the view, where each segment is tested.
    for (std::vector<glitch::core::vector2d<int> >::iterator cell = cells.begin(); cell != cells.end(); ++cell) {
        position.X = cell->X;
        position.Y = cell->Y;
        position.Z = 0;
        grid->getIteratorsForGridCell(position, first, last);
        for (StreamingGrid::iterator it = first; it != last; ++it) {
            const unsigned int id = *it;
            if (!visited.test(id)) {
                const glitch::scene::SSegment *const segment = batch_mesh->getSegment(id);
                if (segment) {
                    if (frustum->intersects(*segment->box)) {
                        ++unknown_0c;
                        ++visible_segments;
                        batch_node->addVisibleSegment(id);
                        LodStreaming *const lod = lod_streaming;
                        if (lod) {
                            glitch::scene::CStreamedBatchSceneNode *const node = batch_node;
                            if (node) {
                                const unsigned int group = lod->groups[id];
                                lod->lock.readLock();
                                const LodStreaming::Table::iterator found = lod->states.find(group);
                                if (found.base() != lod->states.end().base()) {
                                    const LodStreaming::SLODState *const state = found->second;
                                    for (unsigned int i = 0; i < state->level_count; ++i) {
                                        std::vector<LodStreaming::Item>::const_iterator item = state->levels[i].items.begin();
                                        const std::vector<LodStreaming::Item>::const_iterator end = state->levels[i].items.end();
                                        for (; item != end; ++item)
                                            node->addVisibleSegment(item->segment);
                                    }
                                }
                                lod->lock.readUnlock();
                            }
                        }
                    } else {
                        ++unknown_0c;
                    }
                    visited.set(id);
                }
            }
        }
    }
    grid->unlock();
    batch_mesh->mutex.Unlock();
}
