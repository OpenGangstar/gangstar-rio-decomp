// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/characters/AnimatorTree.cpp) and adapted to Rio. The constructor is
// separate from the rest of the class because it needs the bases of the engine's animators.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    ReferenceCounter() : references(0) {}
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

template <typename T>
inline void intrusive_ptr_add_ref(const T *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

}

void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

namespace glf {
struct CoreEvent;
}

namespace glitch {
namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~IAttributeExchangingObject();
};
}

class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual void OnEvent(const ::glf::CoreEvent &event);
};

namespace scene {
class ISceneNode;
class ITimelineController;

class ISceneNodeAnimator : public io::IAttributeExchangingObject, public IEventReceiver {
public:
    virtual ~ISceneNodeAnimator();
};
}

namespace collada {
class CAnimationTreeCookie;
class CRootSceneNode;
struct SChannel;

namespace animation_track {
struct CApplicatorInfo;
}

// The virtual functions are in the order of the retail vtable. The engine declares some of them in the base.
class ISceneNodeAnimator : public scene::ISceneNodeAnimator {
public:
    ISceneNodeAnimator();
    virtual ~ISceneNodeAnimator();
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

private:
    int unknown_08[8];
};

class CSceneNodeAnimatorBlenderBase {
public:
    CSceneNodeAnimatorBlenderBase();
    void setWeight(int index, float weight)
    {
        const float previous = weights[index];
        weights[index] = weight;
        if (previous == 0.0f)
            ++active_count;
    }

protected:
    float *weights;
    int unknown_04[5];
    int active_count; // The name is inferred.
    int unknown_1c;
};

class CSceneNodeAnimatorBlender : public ISceneNodeAnimator, public CSceneNodeAnimatorBlenderBase {
public:
    CSceneNodeAnimatorBlender() : unknown_48(0), unknown_4c(0), unknown_50(0) {}
    virtual ~CSceneNodeAnimatorBlender();
    virtual void compile();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);

private:
    int unknown_48;
    int unknown_4c;
    int unknown_50;
};

}
}

class CustomSceneNodeAnimatorSet : public glitch::collada::ISceneNodeAnimator {
};

class CustomSceneNodeAnimatorBlender : public glitch::collada::CSceneNodeAnimatorBlender {
public:
    CustomSceneNodeAnimatorBlender() {}
    virtual ~CustomSceneNodeAnimatorBlender();
    virtual void computeAnimationValues(unsigned int time,
                                        boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie,
                                        void *unknown1, int unknown2, int unknown3);
    virtual void applyAnimationValues(unsigned int time,
                                      boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> &cookie);
};

class SceneAnimationSet;

class AnimatorTreeNode {
public:
    virtual ~AnimatorTreeNode() {}
};

template <typename T>
class TypedAnimatorTreeNode : public AnimatorTreeNode {
public:
    virtual ~TypedAnimatorTreeNode() {}
    virtual T *getAnimator() { return animator.get(); }
    virtual void compile() {}

protected:
    boost::intrusive_ptr<T> animator;
};

class AnimatorTreeNodeSet : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet> {
public:
    AnimatorTreeNodeSet(glitch::scene::ISceneNode *node, SceneAnimationSet *set, int depth);
    virtual ~AnimatorTreeNodeSet() {}
};

template <typename First, typename Second>
class AnimatorTreeNodeBlender : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender> {
public:
    AnimatorTreeNodeBlender(glitch::scene::ISceneNode *node, SceneAnimationSet *set, int depth);
    virtual ~AnimatorTreeNodeBlender();
    virtual void compile();

private:
    First first;
    Second second;
};

template <typename First, typename Second>
AnimatorTreeNodeBlender<First, Second>::AnimatorTreeNodeBlender(glitch::scene::ISceneNode *node,
                                                                SceneAnimationSet *set, int depth)
    : first(node, set, depth + 1), second(node, set, depth + 1)
{
    animator = new ("../../sources/Game\\Gangstar\\/AnimatorTree.h", 166, 1) CustomSceneNodeAnimatorBlender();
    animator->addAnimator(first.getAnimator());
    animator->addAnimator(second.getAnimator());
    animator->compile();
    animator->setWeight(0, 0.5f);
    animator->setWeight(1, 0.5f);
    animator->onBind(node);
}

template AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>::AnimatorTreeNodeBlender(
    glitch::scene::ISceneNode *, SceneAnimationSet *, int);
