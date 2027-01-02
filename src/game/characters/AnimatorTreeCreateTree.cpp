// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=624
// AnimatorTree::createTree builds the whole tree of animator nodes; GCC expands the constructors of the upper nodes
// here. The node classes are shared with AnimatorTreeNodeBlenderConstructor.cpp.
//
// The fitted parameter sets where GCC stops to expand small functions, which depends on the size of retail's whole file:
// it expands four of the six setWeight() calls here. All six have the same priority, so the order in which they wait
// decides, and the call in setBlenderWeight() is needed for retail's order. The split of the constructor of
// AnimatorTreeNodeBlender into two helpers, whose names are inferred, gives the stack slots of the temporary pointers.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

class IReferenceCountedBase {
public:
    IReferenceCountedBase() : references(0) {}
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

// Stand-in for callers elsewhere in the retail file: without used AnimatorTree::createTree has 2816 bytes in place of 2808.
__attribute__((used)) inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object) { object->grab(); }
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
    template <typename U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    // Unlike operator=, this reaches the counter without intrusive_ptr_add_ref().
    void reset(T *pointer)
    {
        if (pointer)
            pointer->grab();
        T *previous = px;
        px = pointer;
        if (previous)
            intrusive_ptr_release(previous);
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
        if (previous == 0.0f && weight != 0.0f)
            ++active_count;
        else if (previous != 0.0f && weight == 0.0f)
            --active_count;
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

class CSceneNodeAnimatorTrackBlender : public CSceneNodeAnimatorBlender {
public:
    CSceneNodeAnimatorTrackBlender();
    virtual ~CSceneNodeAnimatorTrackBlender();

private:
    int unknown_54[2];
};

class CSceneNodeAnimatorSnapShot : public ISceneNodeAnimator {
};

}
}

class CustomSceneNodeAnimatorTrackBlender : public glitch::collada::CSceneNodeAnimatorTrackBlender {
public:
    CustomSceneNodeAnimatorTrackBlender() {}
    virtual ~CustomSceneNodeAnimatorTrackBlender();
};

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

class SceneAnimationSet {
public:
    glitch::collada::CSceneNodeAnimatorSnapShot *createSceneNodeAnimatorSnapShot();
};

class AnimatorTreeNode {
public:
    virtual ~AnimatorTreeNode() {}
};

template <typename T>
class TypedAnimatorTreeNode : public AnimatorTreeNode {
public:
    virtual ~TypedAnimatorTreeNode() {}
    virtual T *getAnimator() { return animator.get(); }
    T *getPointer() { return animator.get(); }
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
    AnimatorTreeNodeBlender(glitch::scene::ISceneNode *node, SceneAnimationSet *set, int depth)
        : first(node, set, depth + 1), second(node, set, depth + 1)
    {
        createAnimator(node);
    }
    void createAnimator(glitch::scene::ISceneNode *node)
    {
        animator = new ("../../sources/Game\\Gangstar\\/AnimatorTree.h", 166, 1) CustomSceneNodeAnimatorBlender();
        connect(node);
    }
    void connect(glitch::scene::ISceneNode *node)
    {
        animator->addAnimator(first.getPointer());
        animator->addAnimator(second.getPointer());
        animator->compile();
        animator->setWeight(0, 0.5f);
        animator->setWeight(1, 0.5f);
        animator->onBind(node);
    }
    virtual ~AnimatorTreeNodeBlender();
    virtual void compile();

private:
    First first;
    Second second;
};

// The node above the leaves is a separate function in retail.
template <>
AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>::AnimatorTreeNodeBlender(
    glitch::scene::ISceneNode *node, SceneAnimationSet *set, int depth);

template <typename First, typename Second>
class AnimatorTreeNodeTrackBlender : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorTrackBlender> {
public:
    AnimatorTreeNodeTrackBlender(glitch::scene::ISceneNode *node, SceneAnimationSet *set, int depth)
        : first(node, set, depth + 1), second(node, set, depth + 1)
    {
        animator.reset(
            new ("../../sources/Game\\Gangstar\\/AnimatorTree.h", 79, 1) CustomSceneNodeAnimatorTrackBlender());
        animator->addAnimator(second.getPointer());
        animator->addAnimator(first.getPointer());
        animator->compile();
        animator->setWeight(0, 0.5f);
        animator->setWeight(1, 0.5f);
    }
    virtual ~AnimatorTreeNodeTrackBlender();
    virtual void compile();

private:
    First first;
    Second second;
};

class AnimatorTreeNodeSnapShot : public TypedAnimatorTreeNode<glitch::collada::CSceneNodeAnimatorSnapShot> {
public:
    AnimatorTreeNodeSnapShot(glitch::scene::ISceneNode *, SceneAnimationSet *set, int)
    {
        animator = set->createSceneNodeAnimatorSnapShot();
    }
    const boost::intrusive_ptr<glitch::collada::CSceneNodeAnimatorSnapShot> &getPointer() const { return animator; }
    virtual ~AnimatorTreeNodeSnapShot();
};

typedef AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet> BlendNode;
typedef AnimatorTreeNodeTrackBlender<BlendNode, AnimatorTreeNodeBlender<BlendNode, AnimatorTreeNodeSet> > TrackNode;
typedef AnimatorTreeNodeBlender<TrackNode, AnimatorTreeNodeSnapShot> RootNode;

class AnimatorTree {
public:
    virtual ~AnimatorTree();
    void createTree(glitch::scene::ISceneNode *node, SceneAnimationSet *set);
    CustomSceneNodeAnimatorBlender *getBlender(int index) const;
    void setBlenderWeight(int blender, int index, float weight);

private:
    RootNode *root;
};

void AnimatorTree::setBlenderWeight(int blender, int index, float weight)
{
    getBlender(blender)->setWeight(index, weight);
}

void AnimatorTree::createTree(glitch::scene::ISceneNode *node, SceneAnimationSet *set)
{
    if (root)
        return;
    root = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/AnimatorTree.cpp", 38, 1)
        RootNode(node, set, 0);
    root->compile();
}
