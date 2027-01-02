// FLAGS: -O3 -fno-strict-aliasing
void operator delete(void *) throw();

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace collada {
class CSceneNodeAnimatorSnapShot : public virtual IReferenceCounted {
};
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};
}

template <class T>
class TypedAnimatorTreeNode {
public:
    virtual ~TypedAnimatorTreeNode() {}
    virtual T *getAnimator();
    virtual void compile();

private:
    boost::intrusive_ptr<T> animator;
};

class AnimatorTreeNodeSnapShot : public TypedAnimatorTreeNode<glitch::collada::CSceneNodeAnimatorSnapShot> {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~AnimatorTreeNodeSnapShot() {}
};
