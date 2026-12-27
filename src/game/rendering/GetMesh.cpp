// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {

int atomicAdd(int *value, int amount);
int atomicSubtract(int *value, int amount);

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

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
template <typename T>
inline void intrusive_ptr_add_ref(const T *object) { object->grab(); }

}

namespace boost {

template <typename T>
class intrusive_ptr {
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
    T *get() const { return px; }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

enum E_SCENE_NODE_TYPE {
    ESNT_UNKNOWN_DAEM = 0x6d656164  // "daem"
};

class ISceneNode : public virtual IReferenceCounted {
public:
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromType(E_SCENE_NODE_TYPE type);
};

}
}

using glitch::scene::ISceneNode;

// Finds the first mesh node below a node. Retail repeats the same search, perhaps for types that were distinct
// in another version of the engine.
ISceneNode *GetMesh(ISceneNode *node)
{
    ISceneNode *mesh;
    {
        const boost::intrusive_ptr<ISceneNode> found = node->getSceneNodeFromType(glitch::scene::ESNT_UNKNOWN_DAEM);
        mesh = found.get();
    }
    if (!mesh) {
        const boost::intrusive_ptr<ISceneNode> found = node->getSceneNodeFromType(glitch::scene::ESNT_UNKNOWN_DAEM);
        mesh = found.get();
    }
    if (!mesh) {
        const boost::intrusive_ptr<ISceneNode> found = node->getSceneNodeFromType(glitch::scene::ESNT_UNKNOWN_DAEM);
        mesh = found.get();
    }
    return mesh;
}
