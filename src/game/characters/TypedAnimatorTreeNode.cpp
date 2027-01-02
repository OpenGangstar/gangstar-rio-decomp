// FLAGS: -fno-strict-aliasing -fsigned-char
void operator delete(void *memory) throw();

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace collada {
class CSceneNodeAnimatorSnapShot : public virtual IReferenceCounted {
};
}

}

class CustomSceneNodeAnimatorSet : public virtual glitch::IReferenceCounted {
};

class CustomSceneNodeAnimatorBlender : public virtual glitch::IReferenceCounted {
};

class CustomSceneNodeAnimatorTrackBlender : public virtual glitch::IReferenceCounted {
};

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (object)
            intrusive_ptr_release(object);
    }
    T *get() const { return object; }

private:
    T *object;
};

}

// A node of an animator tree that owns an animator of one concrete type.
template <typename T>
class TypedAnimatorTreeNode {
public:
    virtual ~TypedAnimatorTreeNode() {}
    virtual T *getAnimator() { return animator.get(); }
    virtual void compile() {}

private:
    boost::intrusive_ptr<T> animator;
};

// Retail has these instances as separate functions.
template class TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet>;
template class TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender>;
template class TypedAnimatorTreeNode<CustomSceneNodeAnimatorTrackBlender>;
template class TypedAnimatorTreeNode<glitch::collada::CSceneNodeAnimatorSnapShot>;
