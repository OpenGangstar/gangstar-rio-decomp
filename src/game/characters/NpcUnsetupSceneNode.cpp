// FLAGS: -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same function.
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
};

void intrusive_ptr_release(const IReferenceCounted *object);

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object) : object(object)
    {
        if (object)
            object->grab();
    }
    ~intrusive_ptr()
    {
        if (object)
            intrusive_ptr_release(object);
    }

private:
    T *object;
};

namespace collada {
class ISceneNodeAnimator : public virtual IReferenceCounted {
};
}

namespace scene {

struct Animation {
    unsigned char unknown_00[12];
    collada::ISceneNodeAnimator *animator; // Kind of object inferred.
};

// Only the slot used below is known.
class ISceneNode {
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
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void removeAnimator(const intrusive_ptr<collada::ISceneNodeAnimator> &animator);

    unsigned char unknown_member_04[0xfc - 4];
    Animation *animation;
};

}
}

class AnimationObject {
public:
    virtual ~AnimationObject();
};

void NpcUnsetupSceneNode(int, glitch::scene::ISceneNode *node, int, void **parameters)
{
    AnimationObject *first = static_cast<AnimationObject *>(parameters[6]);
    AnimationObject *second = static_cast<AnimationObject *>(parameters[7]);
    if (node->animation) {
        node->removeAnimator(node->animation->animator);
    } else {
        delete second;
        delete first;
    }
}
