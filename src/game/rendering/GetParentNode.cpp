// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

extern "C" char *strstr(const char *text, const char *pattern);

namespace glitch {
namespace scene {

// Partial layout. Virtual functions without a known name are named after their slot.
class ISceneNode {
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

    unsigned char unknown_04[0xd4];
    ISceneNode *parent;
};

}
}

using glitch::scene::ISceneNode;

ISceneNode *FindNodeByName(ISceneNode *node, const char *name);

// Finds the mesh of a named part next to a node. A pivot node adds one level above it.
ISceneNode *GetParentNode(ISceneNode *node, const char *name)
{
    ISceneNode *parent = node->parent;
    if (strstr(parent->getName(), "_PIVOT")) {
        parent = parent->parent;
        if (!parent)
            return 0;
        return FindNodeByName(FindNodeByName(parent, name), "-mesh");
    }
    return FindNodeByName(FindNodeByName(parent, name), "-mesh");
}
