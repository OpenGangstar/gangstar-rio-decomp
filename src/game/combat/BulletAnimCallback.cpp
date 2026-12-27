// FLAGS: -fno-strict-aliasing
namespace glitch {
namespace scene {
class ITimelineController;
}
}

// Partial interface of the object passed as callback data; the slot's purpose
// (probably setVisible) is inferred from its single false argument.
class BulletAnimNode {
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
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);
};

void BulletAnimCallback(glitch::scene::ITimelineController *, void *data)
{
    static_cast<BulletAnimNode *>(data)->setVisible(false);
}
