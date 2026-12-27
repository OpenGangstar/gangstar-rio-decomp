// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// dropAllInOne(). The declarations are partial; most member names are inferred.

extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);
extern "C" char *strstr(const char *text, const char *part);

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

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    // As in Boost: the block order of retail needs this form of the test.
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

struct SceneNodeLink {
    SceneNodeLink *next;
    SceneNodeLink *previous;
};

class ISceneNode;

// Partial layout; the order of the virtual functions follows the retail vtable.
class ISceneNodeBase : public virtual IReferenceCounted {
};

class SceneNodeIterator;

class ISceneNode : public virtual IReferenceCounted, public SceneNodeLink {
public:
    virtual void serializeAttributes();
    virtual void deserializeAttributes();
    virtual ~ISceneNode();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual const char *getName() const;
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void setVisible(bool visible);
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void slot_74();
    virtual void removeAll();
    virtual void remove();

    SceneNodeIterator begin();
    SceneNodeIterator end();
    IUserData *getUserData() const { return userData; }
    void setUserData(IUserData *data)
    {
        IUserData *old = userData;
        userData = data;
        if (old)
            old->drop();
    }

private:
    unsigned char unknown_0c[208];
    SceneNodeLink children;
    unsigned char unknown_e4[24];
    IUserData *userData;
};

// The children form a circular list whose header is the end.
class SceneNodeIterator {
public:
    SceneNodeIterator(SceneNodeLink *const &link) : link(link) {}
    ISceneNode &operator*() const { return *static_cast<ISceneNode *>(link); }
    SceneNodeIterator &operator++()
    {
        link = link->next;
        return *this;
    }
    bool operator!=(const SceneNodeIterator &other) const { return base() != other.base(); }
    SceneNodeLink *const &base() const { return link; }

private:
    SceneNodeLink *link;
};

inline SceneNodeIterator ISceneNode::begin()
{
    return SceneNodeIterator(children.next);
}

inline SceneNodeIterator ISceneNode::end()
{
    return SceneNodeIterator(&children);
}

}
}

// Partial layout; the names of the members are inferred.
class AllInOneInfo : public glitch::IUserData {
public:
    virtual ~AllInOneInfo();
    virtual void grab();
    virtual void drop();

    bool inUse;
    glitch::scene::ISceneNode *characterNode;
    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
};

// Gives the all-in-one children of a node back to their owner and hides its character meshes. Returns whether there was
// at least one such child.
bool dropAllInOne(const boost::intrusive_ptr<glitch::scene::ISceneNode> &node)
{
    bool dropped = false;
    if (node && node->getUserData()) {
        glitch::scene::SceneNodeIterator it = node->begin();
        while (it != node->end()) {
            glitch::scene::ISceneNode &child = *it;
            ++it;
            AllInOneInfo *info = static_cast<AllInOneInfo *>(child.getUserData());
            if (info) {
                child.setUserData(0);
                info->inUse = false;
                info->node->addChild(info->characterNode);
                dropped = true;
            }
            if (strstr(child.getName(), "char_")) {
                child.setVisible(false);
                child.remove();
            }
        }
    }
    return dropped;
}
