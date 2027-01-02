// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// A blender whose time is an integer; the engine class takes a float. The
// virtual functions of the engine's bases are in CSceneNodeAnimator.h.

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

class CustomSceneNodeAnimatorBlender : public glitch::collada::CSceneNodeAnimatorBlender {
public:
    virtual __attribute__((used)) ~CustomSceneNodeAnimatorBlender() {}
    virtual void computeAnimationValues(unsigned int time,
                                        boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie,
                                        void *unknown1, int unknown2, int unknown3);
    virtual void applyAnimationValues(unsigned int time,
                                      boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie);
};

void CustomSceneNodeAnimatorBlender::applyAnimationValues(
    unsigned int time, boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie)
{
    glitch::collada::CSceneNodeAnimatorBlender::applyAnimationValues(static_cast<float>(time), cookie);
}

void CustomSceneNodeAnimatorBlender::computeAnimationValues(
    unsigned int time, boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie, void *unknown1,
    int unknown2, int unknown3)
{
    glitch::collada::CSceneNodeAnimatorBlender::computeAnimationValues(static_cast<float>(time), cookie, unknown1,
                                                                       unknown2, unknown3);
}
