// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it CCustomCuller::start() has 652 bytes in place of 660.
// The other functions of the class are in CCustomCuller.cpp. Without early inlining the compiler repeats the check of a
// pointer after a failed assertion, as in retail.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace std {

template <typename T, typename Alloc>
class vector;

}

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

namespace core {

template <typename T>
class SAllocator;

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

typedef std::vector<boost::intrusive_ptr<ISceneNode>, core::SAllocator<boost::intrusive_ptr<ISceneNode> > > NodeList;

class ICuller : public IReferenceCounted {
public:
    virtual void start(CSceneManager *manager, const NodeList &roots) = 0;
    virtual void start(CSceneManager *manager, const boost::intrusive_ptr<ISceneNode> &root) = 0;
    virtual void unknown_14() = 0;
    virtual void notifyHierarchyChanged(ISceneNode *node, ISceneNode *parent) = 0;
    virtual void unknown_1c() = 0;
    virtual void notifyCameraChanged(CSceneManager *manager) = 0;
    virtual void unknown_24() = 0;
    virtual int unknown_28() const = 0; // Three counters of the nodes that were handled.
    virtual int unknown_2c() const = 0;
    virtual int unknown_30() const = 0;
};

class ICullerBase : public ICuller {
public:
    ICullerBase();

protected:
    int unknown_08; // Sums of the counters of the culler.
    int unknown_0c;
    int unknown_counter_10;
};

class CSceneGraphCuller : public ICullerBase {
public:
    virtual void start(CSceneManager *manager, const NodeList &roots);
    virtual void start(CSceneManager *manager, const boost::intrusive_ptr<ISceneNode> &root);
    virtual void unknown_14();
    virtual void notifyHierarchyChanged(ISceneNode *node, ISceneNode *parent);
    virtual void unknown_1c();
    virtual void notifyCameraChanged(CSceneManager *manager);
    virtual void unknown_24();
    virtual int unknown_28() const;
    virtual int unknown_2c() const;
    virtual int unknown_30() const;
};

}
}

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

glitch::scene::ISceneNode *getCurrentStreamedBatchSceneNode();

class CCustomCuller : public glitch::scene::ICullerBase {
public:
    virtual void start(glitch::scene::CSceneManager *manager, const glitch::scene::NodeList &roots);
    virtual void start(glitch::scene::CSceneManager *manager, const boost::intrusive_ptr<glitch::scene::ISceneNode> &root);
    virtual void unknown_14();
    virtual void notifyHierarchyChanged(glitch::scene::ISceneNode *node, glitch::scene::ISceneNode *parent);
    virtual void unknown_1c();
    virtual void notifyCameraChanged(glitch::scene::CSceneManager *manager);
    virtual void unknown_24();
    virtual int unknown_28() const;
    virtual int unknown_2c() const;
    virtual int unknown_30() const;
    void cullStart(glitch::scene::CSceneManager *manager);

private:
    boost::intrusive_ptr<glitch::scene::ICuller> culler;
    void *grid;
    void *lod_streaming;
    void *batch_mesh;
    glitch::scene::ISceneNode *batch_node;
    bool changed;
    int visible_segments;
    // The cells, block ranges and visited flags follow.
};

// Without a root of its own the culler takes the objects of the whole world. Inferred, as are the two returns, which give
// the two failed assertions of start() their retail order.
static inline bool cullsWholeWorld(const boost::intrusive_ptr<glitch::scene::ISceneNode> &root)
{
    if (root)
        return false;
    return true;
}

void CCustomCuller::start(glitch::scene::CSceneManager *manager,
                          const boost::intrusive_ptr<glitch::scene::ISceneNode> &root)
{
    unknown_08 = 0;
    unknown_0c = 0;
    unknown_counter_10 = 0;
    visible_segments = 0;
    manager->getRootSceneNode().operator->(); // The game checks the root and does not use it.
    culler->start(manager, root ? root : World::sWorld.GetObjectRoot());
    unknown_08 += culler->unknown_28();
    unknown_0c += culler->unknown_2c();
    unknown_counter_10 += culler->unknown_30();
    if (cullsWholeWorld(root)) {
        batch_node = getCurrentStreamedBatchSceneNode();
        if (batch_node && batch_node->unknown_d8)
            cullStart(manager);
    }
}
