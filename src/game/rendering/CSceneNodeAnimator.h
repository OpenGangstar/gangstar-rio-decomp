#ifndef GANGSTAR_RIO_CSCENE_NODE_ANIMATOR_H
#define GANGSTAR_RIO_CSCENE_NODE_ANIMATOR_H

// The engine's scene node animators with all virtual functions in the order of retail's vtables. Names and parameters
// come from the symbols that the vtables name, and the vtables of the bases show which class introduces a function.
// Return types are not part of the names: void stands where the type is unknown.
//
// The including file defines io::IAttributeExchangingObject.

namespace boost {
template <class T> class intrusive_ptr;
}

namespace glf {
struct CoreEvent;

class EventReceiver {
public:
    virtual ~EventReceiver();
    virtual bool OnEvent(const CoreEvent &event);
};
}

namespace glitch {

namespace scene {

class ISceneNode;
class ITimelineController;

class ISceneNodeAnimator : public io::IAttributeExchangingObject, public glf::EventReceiver {
public:
    virtual ~ISceneNodeAnimator();
    virtual void animateNode(ISceneNode *node, float time);
    virtual void animateNode(ISceneNode *node, int time);
    virtual void updateTime(float time);
    virtual void updateTime(int time);
    virtual void clone() const;
    virtual void isEventReceiverEnabled() const;
    virtual bool OnEvent(const glf::CoreEvent &event);
    virtual void onBind(ISceneNode *node);
    virtual void onUnbind(ISceneNode *node);
    virtual void setAnimationClip(int index);
    virtual void setAnimationClip(const char *name);
    virtual void getAnimationClipIndex(const char *name);
    virtual void setTimelineCtrl(const boost::intrusive_ptr<ITimelineController> &controller);
    virtual void getTimelineCtrl() const;
    virtual void getLength() const;
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);

private:
    unsigned char unknown_08[8];
};

}

namespace collada {

class CAnimationTreeCookie;
class CRootSceneNode;
struct SChannel;

namespace animation_track {
struct CApplicatorInfo;
}

class ISceneNodeAnimator : public scene::ISceneNodeAnimator {
public:
    virtual void serializeAttributes(io::IAttributes *out, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *in, io::SAttributeReadWriteOptions *options);
    virtual ~ISceneNodeAnimator();
    using scene::ISceneNodeAnimator::animateNode;
    using scene::ISceneNodeAnimator::applyAnimationValues;
    using scene::ISceneNodeAnimator::computeAnimationValues;
    using scene::ISceneNodeAnimator::updateTime;
    virtual void animateNode(scene::ISceneNode *node, float time);
    virtual void updateTime(float time);
    virtual void clone() const;
    virtual void onBind(scene::ISceneNode *node);
    virtual void onUnbind(scene::ISceneNode *node);
    virtual void getLength() const;
    virtual void getAnimationSet() = 0;
    virtual void onBindEx(scene::ISceneNode *node, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void onUnbindEx(CRootSceneNode *root, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void animateEx(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie) = 0;
    virtual void computeAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie, void *output,
                                        int first, int last) = 0;
    virtual void getMaxStackedAnimator() const;
    virtual void applyAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie) = 0;
    virtual void getTargetCount() const = 0;
    virtual void getTargetID(int index) const = 0;
    virtual void getTrackType(int index) const = 0;
    virtual void getAnimationValue(int index, float time, void *output) = 0;
    virtual void getAnimationTrackEx(int index);
    virtual void hasCompatibleTarget(const SChannel &channel);
    virtual void setCompatibleTarget(const SChannel &channel, void *target);
    virtual void setTarget(const char *uri, void *target);
    virtual void setTarget(int index, void *target, const animation_track::CApplicatorInfo *applicator);
    virtual void getBindURI(int index);
    virtual void getTargetSize(int index);
    virtual void getTargetsSize();
    virtual void getAnimationValue(int index, int time, void *output);
    virtual void isTrackEnabled(int index);
    virtual void onUnbindAll();

private:
    unsigned char unknown_10[24];
};

class CSceneNodeAnimatorSet : public ISceneNodeAnimator {
public:
    virtual ~CSceneNodeAnimatorSet();
    using ISceneNodeAnimator::applyAnimationValues;
    using ISceneNodeAnimator::computeAnimationValues;
    using ISceneNodeAnimator::getAnimationValue;
    virtual void setTimelineCtrl(const boost::intrusive_ptr<scene::ITimelineController> &controller);
    virtual void getAnimationSet();
    virtual void onBindEx(scene::ISceneNode *node, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void onUnbindEx(CRootSceneNode *root, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void animateEx(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void computeAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie, void *output,
                                        int first, int last);
    virtual void applyAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void getTargetCount() const;
    virtual void getTargetID(int index) const;
    virtual void getTrackType(int index) const;
    virtual void getAnimationValue(int index, float time, void *output);
    virtual void setCurrentAnimation(int index);
    virtual void getAnimationCount() const;
    virtual void getAnimationValues(float time, float unknown, boost::intrusive_ptr<CAnimationTreeCookie> &cookie,
                                    void *output, int first, int last);

private:
    unsigned char unknown_28[32];
};

class CSceneNodeAnimatorBlender : public ISceneNodeAnimator {
public:
    virtual ~CSceneNodeAnimatorBlender();
    using ISceneNodeAnimator::applyAnimationValues;
    using ISceneNodeAnimator::computeAnimationValues;
    using ISceneNodeAnimator::getAnimationValue;
    virtual void getLength() const;
    virtual void getAnimationSet();
    virtual void onBindEx(scene::ISceneNode *node, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void onUnbindEx(CRootSceneNode *root, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void animateEx(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void computeAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie, void *output,
                                        int first, int last);
    virtual void getMaxStackedAnimator() const;
    virtual void applyAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void getTargetCount() const;
    virtual void getTargetID(int index) const;
    virtual void getTrackType(int index) const;
    virtual void getAnimationValue(int index, float time, void *output);
    virtual void compile();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);

private:
    unsigned char unknown_28[44];
};

}
}

#endif
