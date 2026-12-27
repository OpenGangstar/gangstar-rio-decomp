// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace scene {

struct ChildLink {
    ChildLink *next;
    ChildLink *previous;
};

class ISceneNodeBase {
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
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual const char *getName() const; // +0x68
};

// The children form a circular list through each node's own link.
class ISceneNode : public ISceneNodeBase, public ChildLink {
public:
    unsigned char unknown_0c[0xd0];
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

const char *stristr(const char *text, const char *pattern);

// Searches a node and its descendants for a name that contains the pattern.
ISceneNode *FindNodeByName(ISceneNode *node, const char *name)
{
    if (!node)
        return node;
    if (stristr(node->getName(), name))
        return node;
    for (ChildIterator child(node->children.next); child != ChildIterator(&node->children); ++child) {
        ISceneNode *found = FindNodeByName(*child, name);
        if (found)
            return found;
    }
    return 0;
}
