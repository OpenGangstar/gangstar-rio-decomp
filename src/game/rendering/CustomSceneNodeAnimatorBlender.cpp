// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// A blender whose time is an integer; the engine class takes a float. The
// virtual functions are in the order of the retail vtable, declared in one
// class because the full split over the engine's bases does not change the layout.
// Return types are not part of the names and are not known.

namespace boost {
template <class T>
class intrusive_ptr;
}

namespace glf {
struct CoreEvent;
}

namespace glitch {
namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

private:
    mutable int references;
};

namespace scene {
class ISceneNode;
class ITimelineController;
}

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~IAttributeExchangingObject();
};

namespace collada {
class CAnimationTreeCookie;
class CRootSceneNode;
class ISceneNodeAnimator;
struct SChannel;

namespace animation_track {
struct CApplicatorInfo;
}

class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual void OnEvent(const ::glf::CoreEvent &event);
};

class CSceneNodeAnimatorBlender : public IAttributeExchangingObject, public IEventReceiver {
public:
    virtual ~CSceneNodeAnimatorBlender();
    virtual void animateNode(scene::ISceneNode *, float);
    virtual void animateNode(scene::ISceneNode *, int);
    virtual void updateTime(float);
    virtual void updateTime(int);
    virtual void clone() const;
    virtual void isEventReceiverEnabled() const;
    virtual void OnEvent(::glf::CoreEvent const &);
    virtual void onBind(scene::ISceneNode *);
    virtual void onUnbind(scene::ISceneNode *);
    virtual void setAnimationClip(int);
    virtual void setAnimationClip(char const *);
    virtual void getAnimationClipIndex(char const *);
    virtual void setTimelineCtrl(boost::intrusive_ptr<scene::ITimelineController> const &);
    virtual void getTimelineCtrl() const;
    virtual void getLength() const;
    virtual void computeAnimationValues(unsigned int);
    virtual void applyAnimationValues(unsigned int);
    virtual void getAnimationSet();
    virtual void onBindEx(scene::ISceneNode *, boost::intrusive_ptr<CAnimationTreeCookie>&);
    virtual void onUnbindEx(CRootSceneNode *, boost::intrusive_ptr<CAnimationTreeCookie>&);
    virtual void animateEx(float, boost::intrusive_ptr<CAnimationTreeCookie>&);
    virtual void computeAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie, void *unknown1, int unknown2, int unknown3);
    virtual void getMaxStackedAnimator() const;
    virtual void applyAnimationValues(float, boost::intrusive_ptr<CAnimationTreeCookie>&);
    virtual void getTargetCount() const;
    virtual void getTargetID(int) const;
    virtual void getTrackType(int) const;
    virtual void getAnimationValue(int, float, void *);
    virtual void getAnimationTrackEx(int);
    virtual void hasCompatibleTarget(SChannel const &);
    virtual void setCompatibleTarget(SChannel const &, void *);
    virtual void setTarget(char const *, void *);
    virtual void setTarget(int, void *, animation_track::CApplicatorInfo const *);
    virtual void getBindURI(int);
    virtual void getTargetSize(int);
    virtual void getTargetsSize();
    virtual void getAnimationValue(int, int, void *);
    virtual void isTrackEnabled(int);
    virtual void onUnbindAll();
    virtual void compile();
    virtual void addAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const &);

private:
    unsigned char unknown_08[84 - 8];
};
}
}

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
