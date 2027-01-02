// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching yet: 3108 bytes, retail has 3100. Without the literal pools and apart from registers and spill slots 732
// instructions agree (727 before round 18), among them the first 204; ours has two instructions more.
// No fitted flag is left.
// What is known about retail (round 12):
//   - The table of planes is named SViewFrustum::intersectsExWithoutBoxTest3()::planes in .dynsym, which gives the name
//     of the inlined function. Retail also has SViewFrustum::intersectsEx() (0x6b09f0) and
//     aabbox3d::intersectsWithBoxEx() (0x6e2b3c) as functions of their own; the bodies here follow them.
//   - A group has 10 levels: they start at 0x30 and DestructibleInfo.cpp shows that the next member is at 0xd0. With an
//     array of one GCC expects the loop over the levels to end at once, and the outer loops become too cold.
//   - Retail's file also holds the destructor of the bit set. It calls m_highest_block() a second time, so that GCC
//     does not inline it early, and the block that clears the unused bits moves to the end as in retail.
//   These replace -fno-early-inlining, which rounds 10 and 11 needed.
// Open:
//   - Three instructions, one for each plane: retail reads Normal.X and Normal.Y at +12 and +16 from "frustum + 16 *
//     index", ours adds 8 first. The cause is the first if-conversion: it turns the choice of nearest.X into a
//     conditional move, which puts both reads into one block, and the second CSE pass then shares "+ 8". With -fno-if-
//     conversion two of the three additions go away, but the function grows to 3156 bytes. In retail the two arms
//     cannot have been single moves at that time. Round 18, what the dumps show: the three choices are alike in the
//     source, but at the first if-conversion each arm of Y and Z is a copy made by GCSE. MinEdge.X is read on every way
//     to the planes, and partial-partial PRE then merges MaxEdge.X in front of the first plane, so both arms of X are
//     plain copies already. Retail's address form also appears in our standalone intersectsEx(), where "farthest" is
//     still used. So "farthest" was probably alive in retail until after that pass: the test of the result was not
//     folded on the trees. Which form of the test does that is not known.
//   - The order of three pairs of cold blocks.
// Attempts in round 12: 12 (two sections of 2,000 bytes). Index types, result forms of the three-plane test, lengths of
// the levels, 13 + 10 + 48 small tests of the plane address, the vector of the real headers, the block count, the
// members of the bit set, its destructor, a shared member for the levels (worse: 711 words), forms of the corners.
// Round 15, three attempts: -finline-limit=300 and -fno-toplevel-reorder change nothing; 48 further forms of the
// result, and 36 of the access to the plane and of the corners. The additions go away only when "result & 3" or the
// like tests a counted result (3,132 bytes, 726 words); then each plane has one shift more, and the address of the
// table is loaded again. Round 18, seven attempts: the call of intersectsEx() with "> EI_NONE" and a bool for the
// clipped planes give retail's register for the counter of the levels and one pair of cold blocks. No effect on the
// additions: the constructor form X = Y = Z = 0, 39 sets of explicit instances or "used" on the box and vector members,
// arguments by value, 32 forms of the loop over the planes, 36 and 45 forms of the result and its test, 24 forms of the
// first loop and the bit set.
// Round 19, five attempts:
//   - A copy of the box in the three-plane test saves two instructions. The copy is inferred; the name of the table of
//     planes shows that the function takes the box by reference.
//   - Where the 8 comes from: "planes" lies at offset 12, which GCC keeps as 8 bytes plus 32 bits. So the address of
//     Normal.X is (index * 2 + 1) * 8 + 4 and that of Normal.Y the same plus 8. The combine pass folds both into +12
//     and +16 only while each has its own base. So X and Y must still be in different blocks at the second CSE pass.
//   - For the third plane retail compares Normal.X with the quiet fcmpzs. The if-conversion writes that when it
//     reverses a condition, so there it saw an arm without "else" for X.
//   - No effect on the additions: planes in a base class, as Normal and D, by value, or as a class derived from the
//     vector; copies of the boxes at each level; the order and direction of the two corners; one increment of
//     unknown_0c between the call and the test of its result; members defined outside the class (without "inline" they
//     stay calls); the instance of size() left out (worse: 709) or extern.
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

template <typename Iterator, typename Container>
inline int operator-(const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}

}

namespace std {

template <typename T>
class allocator {
public:
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};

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

    ~vector()
    {
        if (_M_start)
            Alloc().deallocate(_M_start, size_t(_M_end_of_storage - _M_start));
    }
    iterator begin() { return iterator(_M_start); }
    iterator end() { return iterator(_M_finish); }
    const_iterator begin() const { return const_iterator(_M_start); }
    const_iterator end() const { return const_iterator(_M_finish); }
    size_t size() const { return size_t(end() - begin()); }
    size_t capacity() const { return size_t(const_iterator(_M_end_of_storage) - begin()); }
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

// Retail calls the shared copy of this function, which the linker took from another file.
template size_t vector<unsigned int>::size() const;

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
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    bool operator<=(const vector3d &other) const { return X <= other.X && Y <= other.Y && Z <= other.Z; }
    bool operator>=(const vector3d &other) const { return X >= other.X && Y >= other.Y && Z >= other.Z; }

    T X, Y, Z;
};

enum EIntersectionRelation3D { ISREL3D_FRONT = 0, ISREL3D_BACK, ISREL3D_PLANAR, ISREL3D_SPANNING, ISREL3D_CLIPPED };
enum E_INTERSECTION { EI_NONE = 0, EI_INSIDE = 1, EI_PARTIAL = 2 };

template <typename T>
class plane3d;

template <typename T>
class aabbox3d {
public:
    bool isFullInside(const aabbox3d &other) const { return MinEdge >= other.MinEdge && MaxEdge <= other.MaxEdge; }
    bool intersectsWithBox(const aabbox3d &other) const
    {
        return MinEdge.X <= other.MaxEdge.X && MinEdge.Y <= other.MaxEdge.Y && MinEdge.Z <= other.MaxEdge.Z
            && MaxEdge.X >= other.MinEdge.X && MaxEdge.Y >= other.MinEdge.Y && MaxEdge.Z >= other.MinEdge.Z;
    }

    E_INTERSECTION intersectsWithBoxEx(const aabbox3d &other) const
    {
        if (isFullInside(other))
            return EI_INSIDE;
        return intersectsWithBox(other) ? EI_PARTIAL : EI_NONE;
    }
    EIntersectionRelation3D classifyPlaneRelation(const plane3d<T> &plane) const;

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <typename T>
class plane3d {
public:
    vector3d<T> Normal;
    T D;
};

template <typename T>
inline EIntersectionRelation3D aabbox3d<T>::classifyPlaneRelation(const plane3d<T> &plane) const
{
    vector3d<T> nearest;
    vector3d<T> farthest;
    if (plane.Normal.X >= 0) {
        nearest.X = MinEdge.X;
        farthest.X = MaxEdge.X;
    } else {
        nearest.X = MaxEdge.X;
        farthest.X = MinEdge.X;
    }
    if (plane.Normal.Y >= 0) {
        nearest.Y = MinEdge.Y;
        farthest.Y = MaxEdge.Y;
    } else {
        nearest.Y = MaxEdge.Y;
        farthest.Y = MinEdge.Y;
    }
    if (plane.Normal.Z >= 0) {
        nearest.Z = MinEdge.Z;
        farthest.Z = MaxEdge.Z;
    } else {
        nearest.Z = MaxEdge.Z;
        farthest.Z = MinEdge.Z;
    }
    if (plane.Normal.dotProduct(nearest) + plane.D > 0)
        return ISREL3D_FRONT;
    if (plane.Normal.dotProduct(farthest) + plane.D > 0)
        return ISREL3D_CLIPPED;
    return ISREL3D_BACK;
}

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

    typedef size_type width_type;
    bool test(size_type pos) const
    {
        return m_unchecked_test(pos);
    }
    dynamic_bitset &set(size_type pos, bool value = true)
    {
        BOOST_ASSERT_AT(pos < m_num_bits, "dynamic_bitset/dynamic_bitset.hpp", 895);
        if (value)
            m_bits[block_index(pos)] |= bit_mask(pos);
        else
            reset(pos);
        return *this;
    }
    dynamic_bitset &reset(size_type pos)
    {
        BOOST_ASSERT_AT(pos < m_num_bits, "dynamic_bitset/dynamic_bitset.hpp", 920);
        m_bits[block_index(pos)] &= ~bit_mask(pos);
        return *this;
    }
    dynamic_bitset &reset()
    {
        std::fill(m_bits.begin(), m_bits.end(), Block(0));
        return *this;
    }
    ~dynamic_bitset() { BOOST_ASSERT_AT(m_check_invariants(), "dynamic_bitset/dynamic_bitset.hpp", 617); }
    size_type size() const { return m_num_bits; }
    size_type num_blocks() const { return m_bits.size(); }
    void resize(size_type num_bits, bool value = false)
    {
        const size_type old_num_blocks = num_blocks();
        const size_type required_blocks = calc_num_blocks(num_bits);
        const Block v = value ? ~Block(0) : Block(0);
        if (required_blocks != old_num_blocks)
            m_bits.resize(required_blocks, v);
        if (value && num_bits > m_num_bits) {
            const width_type extra_bits = count_extra_bits();
            if (extra_bits != 0) {
                // Folded away here, so the line number is not known.
                BOOST_ASSERT_AT(old_num_blocks >= 1 && old_num_blocks <= m_bits.size(), "dynamic_bitset/dynamic_bitset.hpp", 700);
                m_bits[old_num_blocks - 1] |= (v << extra_bits);
            }
        }
        m_num_bits = num_bits;
        m_zero_unused_bits();
    }

private:
    bool m_unchecked_test(size_type pos) const { return (m_bits[block_index(pos)] & bit_mask(pos)) != 0; }
    static size_type block_index(size_type pos) { return pos / 32; }
    static width_type bit_index(size_type pos) { return static_cast<width_type>(pos % 32); }
    static Block bit_mask(size_type pos) { return Block(1) << bit_index(pos); }
    static size_type calc_num_blocks(size_type num_bits) { return num_bits / 32 + static_cast<int>(num_bits % 32 != 0); }
    width_type count_extra_bits() const { return bit_index(size()); }
    Block &m_highest_block() { return const_cast<Block &>(static_cast<const dynamic_bitset *>(this)->m_highest_block()); }
    const Block &m_highest_block() const
    {
        BOOST_ASSERT_AT(size() > 0 && num_blocks() > 0, "dynamic_bitset/dynamic_bitset.hpp", 1725);
        return m_bits.back();
    }
    bool m_check_invariants() const
    {
        const size_type extra_bits = count_extra_bits();
        if (extra_bits > 0) {
            const Block mask = ~static_cast<Block>(0) << extra_bits;
            if ((m_highest_block() & mask) != 0)
                return false;
        }
        if (m_bits.size() > m_bits.capacity() || num_blocks() != calc_num_blocks(size()))
            return false;
        return true;
    }
    void m_zero_unused_bits()
    {
        BOOST_ASSERT_AT(num_blocks() == calc_num_blocks(m_num_bits), "dynamic_bitset/dynamic_bitset.hpp", 1738);
        const width_type extra_bits = count_extra_bits();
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

enum E_CULLING_TYPE { ECT_BOX = 1, ECT_BOX_AND_PLANES = 2, ECT_BOX_AND_THREE_PLANES = 4 };

class SViewFrustum {
public:
    core::E_INTERSECTION intersectsEx(E_CULLING_TYPE type, const core::aabbox3d<float> &box) const
    {
        switch (type) {
        case ECT_BOX:
            return box.intersectsWithBoxEx(boundingBox);
        case ECT_BOX_AND_THREE_PLANES:
            if (box.intersectsWithBoxEx(boundingBox) == core::EI_NONE)
                return core::EI_NONE;
            return intersectsExWithoutBoxTest3(box);
        default:
            return core::EI_PARTIAL;
        }
    }

    core::E_INTERSECTION intersectsExWithoutBoxTest3(const core::aabbox3d<float> &box) const
    {
        static const int planes[3] = {0, 2, 3};
        const core::aabbox3d<float> bounds(box);
        bool clipped = false;
        for (int i = 0; i < 3; ++i) {
            const core::EIntersectionRelation3D relation = bounds.classifyPlaneRelation(this->planes[planes[i]]);
            if (relation == core::ISREL3D_FRONT)
                return core::EI_NONE;
            clipped |= relation == core::ISREL3D_CLIPPED;
        }
        return clipped ? core::EI_PARTIAL : core::EI_INSIDE;
    }

public:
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
        } levels[10];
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
                    if (frustum->intersectsEx(glitch::scene::ECT_BOX_AND_THREE_PLANES, *segment->box) > glitch::core::EI_NONE) {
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

// Retail's file also holds the destructor of the bit set.
template boost::dynamic_bitset<unsigned int, std::allocator<unsigned int> >::~dynamic_bitset();
