// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// 0x5171f8: 1172 bytes as in retail, 31 of 293 words differ. Retail puts the block of the first
// failed check of "weights" behind the three checks of the animator, GCC in front of them, and
// retail holds the track in r6 and the size of the list in r7 where GCC has them the other way
// round. Nothing else differs. The three blocks have the same estimated frequency, so their order is
// a tie in the block ordering of GCC. Tried without effect: 9 ways to take a reference, the vector
// destructor with 1 and 2 helpers, 7 forms of the loops and of the creation of "weights".
//
// AnimatorTreeNodeTrackBlender::compile. The tree nodes are reused from AnimatorTreeNodeBlender.cpp;
// only the parts of the animators that compile needs are declared.
typedef __SIZE_TYPE__ size_t;

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
char *strstr(const char *text, const char *part);
}

void CustomFree(void *memory, int hint);
void *operator new(size_t size, int hint, int alignment, const char *file, int line);

template <class T> class GameAllocator {
};

namespace std {
template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), storageEnd(0) {}
    ~vector()
    {
        if (first)
            CustomFree(first, 0);
    }
    void push_back(const T &value);
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *storageEnd;
};
}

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
    template <typename U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    T *get() const { return px; }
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

namespace glitch {
namespace collada {

// One track of an animation set.
struct SAnimationTrack {
    int unknown_00;
    const char *name;
};

class CAnimationSet : public IReferenceCounted {
public:
    virtual void unknown_08();
    virtual const SAnimationTrack *getTrack(int track) const; // name inferred

    int unknown_08_[7];
    int trackCount;
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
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
    virtual const boost::intrusive_ptr<CAnimationSet> &getAnimationSet() const;
};

class CAnimationTrackWeights : public IReferenceCounted {
public:
    CAnimationTrackWeights(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    void setWeight(float weight);
    void setWeight(int track, float weight);

private:
    int unknown_08[7];
};

class CSceneNodeAnimatorTrackBlender : public ISceneNodeAnimator {
public:
    void setTrackWeights(boost::intrusive_ptr<CAnimationTrackWeights> &weights);
};

class CSceneNodeAnimatorSnapShot : public virtual IReferenceCounted {
};
}
}

class CustomSceneNodeAnimatorSet : public virtual glitch::IReferenceCounted {
};

class CustomSceneNodeAnimatorBlender : public virtual glitch::IReferenceCounted {
};

class CustomSceneNodeAnimatorTrackBlender : public glitch::collada::CSceneNodeAnimatorTrackBlender {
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

// Gives the tracks of the upper body the full weight and all others none.
template <typename First, typename Second>
void AnimatorTreeNodeTrackBlender<First, Second>::compile()
{
    std::vector<const char *, GameAllocator<const char *> > names;
    names.push_back("Bip01_Head-node");
    names.push_back("Bip01_L_Clavicle-node");
    names.push_back("Bip01_L_Forearm-node");
    names.push_back("Bip01_L_Hand-node");
    names.push_back("Bip01_L_UpperArm-node");
    names.push_back("Bip01_Neck-node");
    names.push_back("Bip01_R_Clavicle-node");
    names.push_back("Bip01_R_Forearm-node");
    names.push_back("Bip01_R_Hand-node");
    names.push_back("Bip01_R_UpperArm-node");

    boost::intrusive_ptr<glitch::collada::CAnimationTrackWeights> weights(
        new (0, 0, "../../sources/Game\\Gangstar\\/AnimatorTree.h", 111)
            glitch::collada::CAnimationTrackWeights(this->animator));
    weights->setWeight(0.0f);
    const int trackCount = this->animator->getAnimationSet()->trackCount;
    for (int track = 0; track < trackCount; ++track)
        for (int i = 0; i < names.size(); ++i)
            if (strstr(this->animator->getAnimationSet()->getTrack(track)->name, names[i]))
                weights->setWeight(track, 1.0f);
    this->animator->setTrackWeights(weights);
}

template void AnimatorTreeNodeTrackBlender<SetBlender, NestedSetBlender>::compile();
