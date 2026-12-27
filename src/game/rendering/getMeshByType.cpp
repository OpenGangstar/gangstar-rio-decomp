// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    mutable int references;
};
void intrusive_ptr_release(const IReferenceCounted *object);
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

private:
    T *px;
};

}

namespace glitch {
namespace scene {

// Four characters each; the names are inferred.
enum E_SCENE_NODE_TYPE {
    ESNT_COLLADA_MODULAR = 0x4d656164, // "daeM"
    ESNT_COLLADA_SKINNED = 0x73656164, // "daes"
    ESNT_COLLADA_MESH = 0x6d656164     // "daem"
};

class ISceneNode : public virtual IReferenceCounted {
public:
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromType(E_SCENE_NODE_TYPE type);
};

}
}

namespace glitch {
namespace collada {
class CMeshSceneNode : public scene::ISceneNode {
};
}
}

using glitch::scene::ISceneNode;

// Finds the first mesh below a node: a modular one, else a skinned one, else a plain one.
glitch::collada::CMeshSceneNode *getMesh(ISceneNode *node)
{
    const glitch::scene::E_SCENE_NODE_TYPE types[] = {
        glitch::scene::ESNT_COLLADA_MODULAR, glitch::scene::ESNT_COLLADA_SKINNED, glitch::scene::ESNT_COLLADA_MESH
    };
    if (!node)
        return 0;
    for (int i = 0; i < 3; ++i) {
        ISceneNode *mesh = node->getSceneNodeFromType(types[i]).get();
        if (mesh)
            return static_cast<glitch::collada::CMeshSceneNode *>(mesh);
    }
    return 0;
}
