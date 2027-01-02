// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=116
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// AnimatorTreeNodeBlender::~AnimatorTreeNodeBlender() has 348 bytes in place of 176.
// Reused from gangstar-mv-decomp (src/game/characters/AnimatorTree.cpp) and adapted to Rio,
// where the tree nodes hold their animator through a boost::intrusive_ptr.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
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

namespace scene {
class ISceneNode;
}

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

// Only the virtual base of the animators matters to the destructors.
class CustomSceneNodeAnimatorSet : public virtual glitch::IReferenceCounted {
};

class CustomSceneNodeAnimatorBlender : public virtual glitch::IReferenceCounted {
};

class CustomSceneNodeAnimatorTrackBlender : public virtual glitch::IReferenceCounted {
};

namespace glitch {
namespace collada {
class CSceneNodeAnimatorSnapShot : public virtual IReferenceCounted {
};
}
}

class SceneAnimationSet;

class AnimatorTreeNode {
public:
    virtual ~AnimatorTreeNode() {}
};

template <typename T>
class TypedAnimatorTreeNode : public AnimatorTreeNode {
public:
    virtual ~TypedAnimatorTreeNode() {}
    virtual T *getAnimator();
    virtual void compile() {}

protected:
    boost::intrusive_ptr<T> animator;
};

class AnimatorTreeNodeSet : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet> {
public:
    AnimatorTreeNodeSet(glitch::scene::ISceneNode *node, SceneAnimationSet *set, int depth);
    virtual ~AnimatorTreeNodeSet() {}
};

class AnimatorTreeNodeSnapShot : public TypedAnimatorTreeNode<glitch::collada::CSceneNodeAnimatorSnapShot> {
public:
    virtual ~AnimatorTreeNodeSnapShot() {}
};

template <typename First, typename Second>
class AnimatorTreeNodeBlender : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender> {
public:
    virtual ~AnimatorTreeNodeBlender() {}
    virtual void compile()
    {
        first.compile();
        second.compile();
    }

private:
    First first;
    Second second;
};

template <typename First, typename Second>
class AnimatorTreeNodeTrackBlender : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorTrackBlender> {
public:
    virtual ~AnimatorTreeNodeTrackBlender() {}
    virtual void compile();

private:
    First first;
    Second second;
};

typedef AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet> SetBlender;
typedef AnimatorTreeNodeBlender<SetBlender, AnimatorTreeNodeSet> NestedSetBlender;
typedef AnimatorTreeNodeTrackBlender<SetBlender, NestedSetBlender> SetTrackBlender;

// Stand-ins for uses elsewhere in the retail file, here and below: without the first
// AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>::~AnimatorTreeNodeBlender has 228 bytes in place of 28.
template class AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>;
template class AnimatorTreeNodeBlender<SetTrackBlender, AnimatorTreeNodeSnapShot>;
