// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void *operator new(__SIZE_TYPE__ size, int hint, int alignment, const char *file, int line);
void operator delete(void *pointer, int hint, int alignment, const char *file, int line);
void GlitchFree(void *pointer);

namespace std {

template <typename T>
class allocator {
public:
    static void deallocate(T *pointer) { operator delete(pointer); }
};

// The parts of the libstdc++ vector that this file uses.
template <typename T, typename Alloc = allocator<T> >
class vector {
public:
    vector() : first(0), last(0), storage_end(0) {}
    ~vector()
    {
        if (first != 0)
            Alloc::deallocate(first);
    }

private:
    T *first;
    T *last;
    T *storage_end;
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {

template <typename T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT>
class SAllocator {
public:
    static void deallocate(T *pointer) { GlitchFree(pointer); }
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
    operator bool() const { return px != 0; }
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

namespace boost {

// Partial copy of the retail version of boost::dynamic_bitset.
template <typename Block, typename Allocator>
class dynamic_bitset {
public:
    dynamic_bitset() : m_num_bits(0) {}
    ~dynamic_bitset();

private:
    std::vector<Block, Allocator> m_bits;
    unsigned int m_num_bits;
};

}

namespace glitch {
namespace scene {

class CSceneManager;
class ISceneNode;

struct SBlockRange {
    int row, first, last;
};

typedef std::vector<boost::intrusive_ptr<ISceneNode>, core::SAllocator<boost::intrusive_ptr<ISceneNode> > > NodeList;

class ICuller : public IReferenceCounted {
public:
    virtual void start(CSceneManager *manager, const boost::intrusive_ptr<ISceneNode> &root) = 0;
    virtual void start(CSceneManager *manager, const NodeList &roots) = 0;
    virtual void unknown_10() = 0;
    virtual void unknown_14() = 0;
    virtual void notifyHierarchyChanged(ISceneNode *node, ISceneNode *parent) = 0;
    virtual void unknown_1c() = 0;
    virtual void notifyCameraChanged(CSceneManager *manager) = 0;
};

class ICullerBase : public ICuller {
public:
    ICullerBase();

protected:
    unsigned char unknown_08[12];
};

class CSceneGraphCuller : public ICullerBase {
public:
    CSceneGraphCuller() {}
    virtual void start(CSceneManager *manager, const boost::intrusive_ptr<ISceneNode> &root);
    virtual void start(CSceneManager *manager, const NodeList &roots);
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void notifyHierarchyChanged(ISceneNode *node, ISceneNode *parent);
    virtual void unknown_1c();
    virtual void notifyCameraChanged(CSceneManager *manager);
};

}
}

class CCustomCuller : public glitch::scene::ICullerBase {
public:
    CCustomCuller();
    virtual ~CCustomCuller();
    virtual void start(glitch::scene::CSceneManager *manager, const boost::intrusive_ptr<glitch::scene::ISceneNode> &root);
    virtual void start(glitch::scene::CSceneManager *manager, const glitch::scene::NodeList &roots);
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void notifyHierarchyChanged(glitch::scene::ISceneNode *node, glitch::scene::ISceneNode *parent);
    virtual void unknown_1c();
    virtual void notifyCameraChanged(glitch::scene::CSceneManager *manager);

private:
    boost::intrusive_ptr<glitch::scene::ICuller> culler;
    void *grid;
    void *lod_streaming;
    void *batch_mesh;
    void *visitor;
    bool changed;
    int visible_segments;
    std::vector<glitch::core::vector2d<int> > cells;
    std::vector<glitch::scene::SBlockRange> ranges;
    std::vector<int, glitch::core::SAllocator<int> > unknown_48;
    boost::dynamic_bitset<unsigned int, std::allocator<unsigned int> > visited;
};

CCustomCuller::CCustomCuller() : changed(true)
{
    culler = new (0, 0, "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/GLitchExtensions/CCustomCuller.cpp", 21)
        glitch::scene::CSceneGraphCuller();
}

void CCustomCuller::start(glitch::scene::CSceneManager *, const glitch::scene::NodeList &)
{
}

void CCustomCuller::notifyHierarchyChanged(glitch::scene::ISceneNode *node, glitch::scene::ISceneNode *parent)
{
    changed = true;
    culler->notifyHierarchyChanged(node, parent);
}

void CCustomCuller::notifyCameraChanged(glitch::scene::CSceneManager *manager)
{
    changed = true;
    culler->notifyCameraChanged(manager);
}
