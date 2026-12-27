// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

void CustomFree(void *memory, int type);
void operator delete(void *memory) throw();

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    object->drop();
}

class IUserData {
public:
    virtual ~IUserData() {}
    virtual void grab() = 0;
    virtual void drop() = 0;
};

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
};
}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};

}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePointer;

template <typename T>
class GameAllocator {
};

namespace std {

// The storage has a destructor of its own, as in libstdc++.
template <typename T, typename Alloc>
class _Vector_base {
public:
    ~_Vector_base()
    {
        if (first)
            CustomFree(first, 0);
    }

protected:
    T *first;
    T *last;
    T *endOfStorage;
};

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
public:
    ~vector() { destroy(this->first, this->last); }

private:
    static void destroy(T *element, T *end)
    {
        for (; element != end; ++element)
            element->~T();
    }
};

}

class SceneAnimationSet {
public:
    ~SceneAnimationSet();

private:
    int unknown_00[17];
};

class AnimatorTree {
public:
    ~AnimatorTree();

private:
    int unknown_00[4];
};

// Six scene nodes with a value each; the meaning of the value is unknown.
struct AllInOneParts {
    struct Part {
        SceneNodePointer node;
        int unknown_04;
    };

    Part parts[6];
};

class AnimationInfo : public glitch::IUserData {
public:
    virtual void grab();
    virtual void drop();
};

// Partial layout; most names of the members are inferred. In retail the class probably derives from glitch::IUserData.
class AllInOneInfo {
public:
    virtual ~AllInOneInfo();
    virtual void grab();
    virtual void drop();

private:
    bool inUse;
    glitch::scene::ISceneNode *parentNode;
    SceneNodePointer node;
    SceneAnimationSet animations;
    AnimatorTree animators;
    std::vector<AllInOneParts, GameAllocator<AllInOneParts> > parts;
    AnimationInfo animationInfo;
};

AllInOneInfo::~AllInOneInfo()
{
}

void AllInOneInfo::grab()
{
}

void AllInOneInfo::drop()
{
}
