// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/CustomSceneNodeAnimator.cpp.

namespace boost {

template<class T> class intrusive_ptr;

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}

private:
    mutable int references;
};

namespace scene {

// Base names below are inferred; their slot counts come from the retail vtable offsets.
class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual ~ISceneNodeAnimator();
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
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
};

}

namespace collada {

class CAnimationTreeCookie;

class IAnimatorTarget {
public:
    virtual ~IAnimatorTarget();
    virtual void slot_08();
    virtual void slot_0c();

private:
    unsigned char unknown_04[64];
};

class CSceneNodeAnimatorSet : public scene::ISceneNodeAnimator, public IAnimatorTarget {
public:
    virtual ~CSceneNodeAnimatorSet();

    void computeAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie, void *output,
                                int first, int last);
    void applyAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
};

}

}

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~CustomSceneNodeAnimatorSet() {}

    void computeAnimationValues(unsigned int time,
                                boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie, void *output,
                                int first, int last);
    void applyAnimationValues(unsigned int time,
                              boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie);
};

void CustomSceneNodeAnimatorSet::computeAnimationValues(
    unsigned int time, boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie, void *output, int first,
    int last)
{
    CSceneNodeAnimatorSet::computeAnimationValues(time, cookie, output, first, last);
}

void CustomSceneNodeAnimatorSet::applyAnimationValues(
    unsigned int time, boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie)
{
    CSceneNodeAnimatorSet::applyAnimationValues(time, cookie);
}
