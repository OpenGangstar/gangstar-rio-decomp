// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

void GlitchFree(void *memory);

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    object->drop();
}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }

private:
    T *px;
};

}

namespace glitch {

namespace core {
template <typename T>
class SAllocator {
};
}

namespace collada {
class CModularSkinnedMeshSceneNode;
}

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
};
enum E_SCENE_NODE_TYPE { ESNT_MODULAR_SKINNED_MESH = 0x4d656164 }; // Four characters: 'daeM'; the name is inferred.
}

}

namespace std {

template <typename T, typename Alloc>
class vector {
public:
    vector() : first(0), last(0), endOfStorage(0) {}
    ~vector()
    {
        T *const end = last;
        for (T *element = first; element != end; ++element)
            element->~T();
        if (first)
            GlitchFree(first);
    }
    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *endOfStorage;
};

}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePointer;
typedef std::vector<SceneNodePointer, glitch::core::SAllocator<SceneNodePointer> > SceneNodeVector;

namespace glitch {
namespace scene {

class CSceneManager {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void getSceneNodesFromType(E_SCENE_NODE_TYPE type, SceneNodeVector &nodes, SceneNodePointer start);
};

}

struct IDevice {
    unsigned char unknown_00[24];
    scene::CSceneManager *sceneManager;
};

}

glitch::IDevice *GetDevice();

// Returns the first modular mesh below a node.
glitch::collada::CModularSkinnedMeshSceneNode *GetModularSkinMesh(glitch::scene::ISceneNode *node)
{
    SceneNodeVector nodes;
    GetDevice()->sceneManager->getSceneNodesFromType(glitch::scene::ESNT_MODULAR_SKINNED_MESH, nodes, node);
    glitch::scene::ISceneNode *mesh = 0;
    if (nodes.size())
        mesh = nodes[0].get();
    return reinterpret_cast<glitch::collada::CModularSkinnedMeshSceneNode *>(mesh);
}
