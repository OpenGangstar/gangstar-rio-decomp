// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
#define assert(expression) \
    ((expression) ? static_cast<void>(0) : __assert2(DYNAMIC_BITSET_FILE, __LINE__, __PRETTY_FUNCTION__, #expression))
#define DYNAMIC_BITSET_FILE "../../lib/glitch/include/boost/dynamic_bitset/dynamic_bitset.hpp"

void GlitchFree(void *pointer);


namespace std {

template <class T>
class allocator {
public:
    template <class U>
    struct rebind {
        typedef allocator<U> other;
    };

    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
    __SIZE_TYPE__ max_size() const throw() { return static_cast<__SIZE_TYPE__>(-1) / sizeof(T); }
    T *allocate(__SIZE_TYPE__ count);
    void deallocate(T *memory, __SIZE_TYPE__) { ::operator delete(memory); }
};

template <class T>
inline void _Destroy(T *, T *, allocator<T> &) {}

}

#include "../core/LibraryContainers.h"

namespace glitch {

class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {

template <typename T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT>
class SAllocator {
public:
    void deallocate(T *pointer, size_t) { GlitchFree(pointer); }
    void destroy(T *) {}
};

template <typename T>
struct vector2d {
    T X, Y;
};

}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

namespace std {

// Retail calls the shared copy of this function.
template <>
size_t vector<unsigned int, allocator<unsigned int> >::size() const;

}

namespace boost {

// Partial copy of the retail version of boost::dynamic_bitset.
template <typename Block, typename Allocator>
class dynamic_bitset {
public:
    dynamic_bitset() : m_num_bits(0) {}
    ~dynamic_bitset();

    unsigned int size() const { return m_num_bits; }
    unsigned int num_blocks() const { return m_bits.size(); }

private:
    static const unsigned int bits_per_block = 32;

    unsigned int count_extra_bits() const { return size() % bits_per_block; }
    static unsigned int calc_num_blocks(unsigned int num_bits)
    {
        return num_bits / bits_per_block + (num_bits % bits_per_block != 0);
    }
    const Block &m_highest_block() const;
    bool m_check_invariants() const;

    std::vector<Block, Allocator> m_bits;
    unsigned int m_num_bits;
};

template <typename Block, typename Allocator>
inline dynamic_bitset<Block, Allocator>::~dynamic_bitset()
{
#line 617
    assert(m_check_invariants());
}

template <typename Block, typename Allocator>
inline const Block &dynamic_bitset<Block, Allocator>::m_highest_block() const
{
#line 1725
    assert(size() > 0 && num_blocks() > 0);
    return m_bits.back();
}

template <typename Block, typename Allocator>
inline bool dynamic_bitset<Block, Allocator>::m_check_invariants() const
{
    const unsigned int extra_bits = count_extra_bits();
    if (extra_bits > 0) {
        Block mask = ~static_cast<Block>(0) << extra_bits;
        if ((m_highest_block() & mask) != 0)
            return false;
    }
    if (m_bits.capacity() < m_bits.inlineSize() || num_blocks() != calc_num_blocks(size()))
        return false;
    return true;
}

}

namespace glitch {
namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    unsigned char unknown_04[0xd4];
    void *unknown_d8;
};

// Partial layout.
class CSceneManager {
public:
    const boost::intrusive_ptr<ISceneNode> &getRootSceneNode() const { return root; }

    void *unknown_00;
    boost::intrusive_ptr<ISceneNode> root;
};

struct SBlockRange {
    int row, first, last;
};

typedef std::vector<boost::intrusive_ptr<ISceneNode>, core::SAllocator<boost::intrusive_ptr<ISceneNode> > > NodeList;

// Names and parameters of the virtual functions come from retail's vtables; their return types are inferred, also int for
// the four counters.
class ICuller : public IReferenceCounted {
public:
    virtual void update(CSceneManager *manager, bool unknown) = 0;
    virtual void start(CSceneManager *manager, const boost::intrusive_ptr<ISceneNode> &root) = 0;
    virtual void start(CSceneManager *manager, const NodeList &roots) = 0;
    virtual void notifyHierarchyChanged(ISceneNode *node, ISceneNode *parent) = 0;
    virtual void notifyVisibilityChanged(ISceneNode *node) = 0;
    virtual void notifyCameraChanged(CSceneManager *manager) = 0;
    virtual void notifySceneManagerChanged(CSceneManager *manager, ISceneNode *node) = 0;
    virtual int getTraversedNodeCount() const = 0;
    virtual int getCullTestCount() const = 0;
    virtual int getCulledCount() const = 0;
    virtual int getUpdatedNodeCount() const = 0;
};

class ICullerBase : public ICuller {
public:
    ICullerBase();
    virtual void update(CSceneManager *manager, bool unknown);
    virtual void notifyHierarchyChanged(ISceneNode *node, ISceneNode *parent);
    virtual void notifyVisibilityChanged(ISceneNode *node);
    virtual void notifyCameraChanged(CSceneManager *manager);
    virtual void notifySceneManagerChanged(CSceneManager *manager, ISceneNode *node);
    virtual int getTraversedNodeCount() const;
    virtual int getCullTestCount() const;
    virtual int getCulledCount() const;
    virtual int getUpdatedNodeCount() const;

protected:
    int unknown_08; // Sums of the counters of the culler.
    int unknown_0c;
    int unknown_counter_10;
};

}
}

class CCustomCuller : public glitch::scene::ICullerBase {
public:
    CCustomCuller();
    virtual ~CCustomCuller();
    virtual void start(glitch::scene::CSceneManager *manager, const glitch::scene::NodeList &roots);
    virtual void start(glitch::scene::CSceneManager *manager, const boost::intrusive_ptr<glitch::scene::ISceneNode> &root);
    virtual void notifyHierarchyChanged(glitch::scene::ISceneNode *node, glitch::scene::ISceneNode *parent);
    virtual void notifyCameraChanged(glitch::scene::CSceneManager *manager);
    void cullStart(glitch::scene::CSceneManager *manager);

private:
    boost::intrusive_ptr<glitch::scene::ICuller> culler;
    void *grid;
    void *lod_streaming;
    void *batch_mesh;
    glitch::scene::ISceneNode *batch_node;
    bool changed;
    int visible_segments;
    std::vector<glitch::core::vector2d<int>, std::allocator<glitch::core::vector2d<int> > > cells;
    std::vector<glitch::scene::SBlockRange, std::allocator<glitch::scene::SBlockRange> > ranges;
    std::vector<int, glitch::core::SAllocator<int> > unknown_48;
    boost::dynamic_bitset<unsigned int, std::allocator<unsigned int> > visited;
};

// Releases the culler and the lists; the bit set checks its invariants first.
CCustomCuller::~CCustomCuller() {}
