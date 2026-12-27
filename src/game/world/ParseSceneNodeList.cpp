// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/world/DayTime.cpp.
extern "C" char *strstr(const char *text, const char *part);

namespace glitch {
namespace scene {
class ISceneNode;

// Link in the parent's list of children.
struct ChildLink {
    ChildLink *next;
    ChildLink *previous;
};

class SceneNodeIterator {
public:
    explicit SceneNodeIterator(ChildLink *link) : node(link) {}
    ISceneNode &operator*() const;
    SceneNodeIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const SceneNodeIterator &other) const { return node != other.node; }

private:
    ChildLink *node;
};

class SceneNodeList {
public:
    SceneNodeIterator begin() { return SceneNodeIterator(root.next); }
    SceneNodeIterator end() { return SceneNodeIterator(&root); }

private:
    ChildLink root;
};

class NodeInterface {
public:
    virtual void serializeAttributes() const;
    virtual void deserializeAttributes();
    virtual ~NodeInterface();
    virtual void onRegisterSceneNode(const void *);
    virtual void onRegisterSceneNodeCompile(const void *);
    virtual void onAnimate(float);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *) = 0;
    virtual void renderCompile(void *);
    virtual void getRenderTree(void *);
    virtual int getRenderVertexCount(void *) const;
    virtual const char *getName() const;
    virtual void setName(const char *);
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);
};

// Partial layout.
class ISceneNode : public NodeInterface, public ChildLink {
public:
    unsigned char unknown_0c[208];
    SceneNodeList children;
};

inline ISceneNode &SceneNodeIterator::operator*() const
{
    return *static_cast<ISceneNode *>(node);
}
}
}

bool IsNeonVisible(int &mode);

// Shows or hides every "neon_" child node according to the neon pattern and
// searches the other children recursively.
void ParseSceneNodeList(glitch::scene::ISceneNode &node, int &neonState)
{
    for (glitch::scene::SceneNodeIterator it = node.children.begin(); it != node.children.end(); ++it) {
        glitch::scene::ISceneNode *child = &*it;
        if (strstr(child->getName(), "neon_"))
            child->setVisible(IsNeonVisible(neonState));
        else
            ParseSceneNodeList(*child, neonState);
    }
}
