// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/CustomSceneNodeAnimator.cpp.

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

private:
    mutable int references;
};

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *out, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *in, SAttributeReadWriteOptions *options);
    virtual ~IAttributeExchangingObject();
};
}

}

#include "CSceneNodeAnimator.h"

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~CustomSceneNodeAnimatorSet() {}

    virtual void computeAnimationValues(unsigned int time,
                                        boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie, void *output,
                                        int first, int last);
    virtual void applyAnimationValues(unsigned int time,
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
