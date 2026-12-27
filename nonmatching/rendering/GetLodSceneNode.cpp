// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Not matching: 536 bytes, retail 556. Only the release of the three temporary pointers differs. Retail expands the
// first release completely, calls intrusive_ptr_release for the second and ~intrusive_ptr for the third, so GCC
// reached an inlining limit here. Tried: scans of large-unit-insns and large-function-insns with and without early
// inlining, an extern template declaration and an explicit instance of the destructor, and a release function that
// is not inline. Each gives either an expanded release or a call of the destructor for the second pointer.

extern "C" {
int sprintf(char *text, const char *format, ...);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

namespace glitch {

int atomicSubtract(int *value, int amount); // not named in retail

class ReferenceCounter {
protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
};

}
}

using glitch::scene::ISceneNode;

// Finds the node of a level of detail below a node, or the node without a level when it is negative.
ISceneNode *GetLodSceneNode(boost::intrusive_ptr<ISceneNode> node, const char *name, int level)
{
    char uid[256];
    if (!node.get())
        return 0;
    if (level < 0) {
        sprintf(uid, "%s-node", name);
        return node->getSceneNodeFromUID(uid).get();
    }
    sprintf(uid, "%s%d-node", name, level);
    ISceneNode *found = node->getSceneNodeFromUID(uid).get();
    if (!found) {
        sprintf(uid, "%s%02d-node", name, level);
        found = node->getSceneNodeFromUID(uid).get();
    }
    return found;
}
