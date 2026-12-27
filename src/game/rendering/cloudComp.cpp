// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {
namespace video {
class CMaterial;
void intrusive_ptr_add_ref(const CMaterial *material);
void intrusive_ptr_release(const CMaterial *material);
}
}

namespace boost {

template <class T> class intrusive_ptr {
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

template <class T> inline bool operator<(const intrusive_ptr<T> &a, const intrusive_ptr<T> &b)
{
    return a.get() < b.get();
}

}

namespace glitch {
namespace collada {

// Partial declaration. Virtual functions without a known name are named after their slot.
class CMeshSceneNode {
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
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index); // +0x8c
};

}
}

// Orders the clouds by material, so that clouds with the same one are drawn together.
bool cloudComp(glitch::collada::CMeshSceneNode *a, glitch::collada::CMeshSceneNode *b)
{
    return a->getMaterial(0) < b->getMaterial(0);
}
