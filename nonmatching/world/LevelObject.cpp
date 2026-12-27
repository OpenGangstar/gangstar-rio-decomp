// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; members and enumerators named unknown_ and most other member names are inferred.
#include "../../src/game/world/LevelObject.h"

namespace boost {
template <bool Condition, typename T>
struct enable_if_c {
    typedef T type;
};
template <typename Condition, typename T>
struct enable_if : enable_if_c<Condition::value, T> {
};
}

namespace glitch {

template <typename T>
struct ISharedMemoryBlockHeader;

namespace video {

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned short getParameterID(const char *name, unsigned short start = 0) const;
};

namespace detail {

template <typename T>
struct SIsValidSetMaterialParamaterOverload {
    enum { value = 1 };
};

template <typename Owner, typename Header>
class IMaterialParameters {
public:
    template <typename T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T &value) const;

    int references;
};

}

class CMaterial;

// Raise or lower a counter and return its new value. Unnamed in retail.
int raiseReferences(const CMaterial *material, int amount);
int lowerReferences(const CMaterial *material, int amount);

// The first word counts the references.
class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void grab() const { raiseReferences(this, 1); }
    void removeFromRootSceneNode() const;
    int getReferences() const { return references; }
    const boost::intrusive_ptr<CMaterialRenderer> &getRenderer() const { return renderer; }

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->getReferences() == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}

}
}

extern bool gCullParticles;

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    bool drop(int id, glitch::scene::ISceneNode *node);
};

typedef glitch::scene::ISceneNode Node;

// Hides the parts of a visible effect whose material is fully transparent.
static inline void updateVisibility(Node *root)
{
    if (root && root->isTrulyVisible()) {
        Node::ChildList &children = root->children;
        for (Node::ChildIterator child = children.begin(), end = children.end(); child != end; ++child) {
            Node *node = &*child;
            if (node->getChildren().size() == 0)
                continue;
            boost::intrusive_ptr<glitch::video::CMaterial> material = node->children.front().getMaterial(0);
            if (!material && node->children.front().getChildren().size() != 0) {
                boost::intrusive_ptr<glitch::video::CMaterial> second =
                    node->children.front().children.front().getMaterial(0);
                material = second;
            }
            if (material) {
                const unsigned char id = material->getRenderer()->getParameterID("Object_Alpha");
                if (id != 255) {
                    float alpha;
                    material->getParameter(id, 0, alpha);
                    node->setVisible(alpha > 0.0f);
                }
            }
        }
    }
}

// Not matching: 4 of 230 words. The stack slots that hold the addresses of gCullParticles and "Object_Alpha" are
// exchanged (+0x34, +0x44, +0xa8, +0x160). The slots follow the estimated frequency of the uses.
void LevelObject::updateParticles()
{
    for (int i = 0; static_cast<size_t>(i) < particleSystems.size(); ++i) {
        AttachedParticleSystem *system = particleSystems[i];
        if (gCullParticles)
            updateVisibility(system->node);
        if (system->previousNode) {
            SceneNodeManager::getInstance()->drop(system->id, system->previousNode);
            system->previousNode = 0;
        }
    }
}
