// FLAGS: -fno-strict-aliasing -fsigned-char
extern "C" char *strstr(const char *text, const char *pattern);

namespace glitch {
namespace scene {

// Links of the intrusive child list.
struct ChildLink {
    ChildLink *next;
    ChildLink *previous;
};

class ISceneNodeBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual const char *getName() const;
};

// Partial view; only the members used below are known.
class ISceneNode : public ISceneNodeBase, public ChildLink {
public:
    unsigned char unknown_00c[208];
    ChildLink children;
};

}
}

using glitch::scene::ChildLink;
using glitch::scene::ISceneNode;

// Iterates the children as nodes, like the engine's intrusive list iterator.
class ChildIterator {
public:
    explicit ChildIterator(ChildLink *link) : link(link) {}
    bool operator!=(const ChildIterator &other) const { return link != other.link; }
    ChildIterator &operator++()
    {
        link = link->next;
        return *this;
    }
    ISceneNode *operator*() const { return static_cast<ISceneNode *>(link); }

private:
    ChildLink *link;
};

// Finds the first node of a tree whose name marks it as part of a biped skeleton.
ISceneNode *FindBipNode(ISceneNode *node)
{
    if (strstr(node->getName(), "Bip01_"))
        return node;
    for (ChildIterator child(node->children.next); child != ChildIterator(&node->children); ++child) {
        ISceneNode *found = FindBipNode(*child);
        if (found)
            return found;
    }
    return 0;
}
