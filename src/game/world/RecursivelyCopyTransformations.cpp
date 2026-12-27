// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace core {
template <typename T>
class vector3d;
template <typename T>
class quaternion;
template <typename T>
class CMatrix4;
typedef vector3d<float> vector3df;
}

namespace scene {

struct ChildLink {
    ChildLink *next;
    ChildLink *previous;
};

class ISceneNode;

// The children form a circular list through each node's own link.
class ChildList {
public:
    class iterator {
    public:
        explicit iterator(const ChildLink *link) : link(link) {}
        bool operator==(const iterator &other) const { return link == other.link; }
        bool operator!=(const iterator &other) const { return link != other.link; }
        iterator &operator++()
        {
            link = link->next;
            return *this;
        }
        inline ISceneNode *operator*() const;

    private:
        const ChildLink *link;
    };

    iterator begin() const { return iterator(root.next); }
    iterator end() const { return iterator(&root); }
    // As in boost::intrusive::list, which counts the root as well and subtracts it.
    unsigned int size() const { return count(&root) - 1; }

private:
    static unsigned int count(const ChildLink *start)
    {
        unsigned int result = 0;
        const ChildLink *link = start;
        do {
            link = link->next;
            ++result;
        } while (link != start);
        return result;
    }

    ChildLink root;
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
    virtual int getId() const;  // +0x38; name and type inferred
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
    virtual const char *getName() const;  // +0x68
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual const core::vector3df &getScale() const;  // +0x94
    virtual void setScale(const core::vector3df &scale);
    virtual const core::quaternion<float> &getRotation() const;
    virtual void setRotation(const core::quaternion<float> &rotation);
    virtual const core::vector3df &getPosition() const;
    virtual void setPosition(const core::vector3df &position);  // +0xa8
};

// Partial layout.
class ISceneNode : public ISceneNodeBase, public ChildLink {
public:
    const ChildList &getChildren() const;
    const core::CMatrix4<float> &getRelativeTransformation() const;
    void setRelativeTransformation(const core::CMatrix4<float> &transformation);

    unsigned char unknown_0c[0xd0];
    ChildList children;
};

inline ISceneNode *ChildList::iterator::operator*() const
{
    return const_cast<ISceneNode *>(static_cast<const ISceneNode *>(link));
}

}
}

using glitch::scene::ChildList;
using glitch::scene::ISceneNode;

// Copies the placement of a node and its descendants to a second tree of the same shape. Retail reads the names
// and numbers of the nodes without using them, probably for messages that this build leaves out.
void RecursivelyCopyTransformations(ISceneNode *targetRoot, ISceneNode *sourceRoot, ISceneNode *target,
                                    ISceneNode *source, bool report)
{
    target->setPosition(source->getPosition());
    target->setRotation(source->getRotation());
    target->setScale(source->getScale());

    ChildList::iterator sourceChild = source->children.begin();
    for (ChildList::iterator child = target->children.begin(); child != target->children.end(); ++child) {
        ISceneNode *to = *child;
        ISceneNode *from = *sourceChild;
        from->getId();
        from->getName();
        to->getId();
        to->getName();
        to->setRelativeTransformation(from->getRelativeTransformation());
        const int count = to->getChildren().size();
        const int difference = count - from->getChildren().size();
        if (difference == 0) {
            RecursivelyCopyTransformations(targetRoot, sourceRoot, to, from, report);
        } else if (report) {
            sourceRoot->getId();
            targetRoot->getId();
            to->getId();
        }
        ++sourceChild;
    }
}
