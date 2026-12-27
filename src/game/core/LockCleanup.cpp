// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Lock::clean, apart from Lock.cpp because retail calls the out-of-line release of the material here and expands it in
// the constructor.
namespace glitch {
class ReferenceCounter {
public:
    mutable int referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};
void intrusive_ptr_release(const IReferenceCounted *object);

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual ~ISceneNode();
};
}

namespace video {
class CMaterial;
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};

template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

class LevelObject;

class Lock {
public:
    Lock(const char *path, glitch::scene::ISceneNode *parent, bool visible);
    static Lock *getInstance();
    static void clean();
    void update(unsigned int elapsed);
    void setColor(bool locked);
    void setTarget(LevelObject *object, bool unknown);

private:
    static Lock *s_lock;

    unsigned int blinkStart;
    LevelObject *target;
    boost::intrusive_ptr<glitch::scene::ISceneNode> billboard;
    boost::intrusive_ptr<glitch::scene::ISceneNode> unknown_0c;
    boost::intrusive_ptr<glitch::scene::ISceneNode> unknown_10;
    boost::intrusive_ptr<glitch::scene::ISceneNode> disc; // the name is inferred
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    float discScale;
    float baseScale;
    float scaleFactor;
};


void Lock::clean()
{
    if (s_lock) {
        delete s_lock;
        s_lock = 0;
    }
}
