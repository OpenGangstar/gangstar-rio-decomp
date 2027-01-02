// FLAGS: -O3 -fno-strict-aliasing -fstack-protector
// loadExplosion has a file of its own because retail calls it from drawExplosion. The order of the cases follows from the registers.
// Adapted from gangstar-mv-decomp src/game/combat/Explosion.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

extern "C" {
char *strcpy(char *destination, const char *source);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

namespace glitch {
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual void slot_00();
};

void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            glitch::intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}
namespace glf {
class CoreEvent;
}
namespace glitch {
namespace core {
class quaternion;
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class ICullingDataConsumer;
class ISceneNode;
class SRenderTree;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}

namespace scene {
class ITimelineController : virtual public IReferenceCounted {
public:
    virtual void update(float);
    virtual void willReachClipEnd(float);
    virtual ~ITimelineController();
    virtual void jumpTo(float);
    virtual void setClip(int clip);
    virtual void setClip(const char *name);
    virtual void getClipIndex(const char *) const;
    virtual void getClipCount() const;
    virtual void getClipStart(int) const;
    virtual void getClipEnd(int) const;
    virtual void getClipLength(int) const;
    virtual void getCurrentClipStart() const;
    virtual void getCurrentClipEnd() const;
    virtual void getCurrentClipLength() const;
    virtual void getCurrentClipIndex() const;
    virtual void getClipName(int) const;
    virtual void setLoop(bool loop);

    void setCallback(void (*function)(ITimelineController *, void *), void *data)
    {
        callback = function;
        callbackData = data;
    }
    int getStartTime() const { return startTime; }

private:
    int unknown_04;
    void (*callback)(ITimelineController *, void *);
    void *callbackData;
    int startTime;
};

class ISceneNodeAnimator : virtual public IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~ISceneNodeAnimator();
    virtual void animateNode(ISceneNode *, float);
    virtual void animateNode(ISceneNode *, int);
    virtual void updateTime(float);
    virtual void updateTime(int);
    virtual void clone() const;
    virtual void isEventReceiverEnabled() const;
    virtual bool OnEvent(const glf::CoreEvent &event);
    virtual void onBind(ISceneNode *);
    virtual void onUnbind(ISceneNode *);
    virtual void setAnimationClip(int);
    virtual void setAnimationClip(const char *);
    virtual void getAnimationClipIndex(const char *);
    virtual void setTimelineCtrl(const boost::intrusive_ptr<ITimelineController> &);
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineCtrl() const;
};

struct AnimatorListNode {
    AnimatorListNode *next;
    AnimatorListNode *previous;
    boost::intrusive_ptr<ISceneNodeAnimator> value;
};

struct AnimatorList {
    AnimatorListNode *first;
};

class ISceneNode : virtual public IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *pass);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *pass);
    virtual void renderCompile(void *pass);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(
        const std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > &);
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *, core::aabbox3d<float> &) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *pass) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimators();
    virtual void getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void getScale() const;
    virtual void setScale(const core::vector3d<float> &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(const core::vector3d<float> &position);

    void updateAbsolutePosition(bool recursive);
    const AnimatorList &getAnimators() const;
};
}

namespace collada {
class CColladaFactory;
}
}

using glitch::scene::ISceneNode;

boost::intrusive_ptr<ISceneNode> ConstructScene(const char *file, bool shared,
                                                glitch::collada::CColladaFactory *factory);
void ExplosionAnimCallback(glitch::scene::ITimelineController *controller, void *data);

class World {
public:
    ISceneNode *GetObjectRoot();

    static World sWorld;
};

struct b2Vec2 {
    float x, y;
};

class b2AABB {
public:
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float lowerZ;
    float upperZ;
};

class b2QueryCallback;

class b2World {
public:
    void QueryAABB(b2QueryCallback *callback, const b2AABB &bounds) const;
};

class PhysicAttributes {
public:
    static b2World *s_world;
};

class LevelObject;

enum EAABBQueryType { AABB_QUERY_EXPLOSION = 0 };

class AABBQueryCallback {
public:
    AABBQueryCallback(EAABBQueryType type);

    int unknown_00[2];
    LevelObject *source;
    LevelObject *attacker;
    float radius;
    int damage;
    int unknown_18;
    int damageType;
    int unknown_20[30];
};

class Explosion {
public:
    static void loadExplosion(int type);
    static void applyExplosionDamage(LevelObject *source, LevelObject *attacker,
                                     glitch::core::vector3d<float> position, float radius, int damage,
                                     int damageType);
    static void drawExplosion(int type, const glitch::core::vector3d<float> &position,
                              glitch::core::vector3d<float> direction, bool shake);
    static glitch::core::vector3d<float> updateShakeFx(int elapsed);

private:
    static boost::intrusive_ptr<ISceneNode> s_explosion[6][3];
    static int s_curExplosion[6];
    static float s_cameraShakeTimer;
};

void Explosion::loadExplosion(int type)
{
    s_curExplosion[type] = (s_curExplosion[type] + 1) % 3;
    if (s_explosion[type][s_curExplosion[type]].get())
        return;
    char path[64];
    switch (type) {
    case 1:
        strcpy(path, "./p_explosion_large_00.bdae");
        break;
    case 5:
        strcpy(path, "./p_explosion_rpg_00.bdae");
        break;
    case 2:
        strcpy(path, "./p_explosion_01.bdae");
        break;
    case 3:
        strcpy(path, "./p_explosion_grenade_00.bdae");
        break;
    case 4:
        strcpy(path, "./p_explosion_cannon_00.bdae");
        break;
    default:
        strcpy(path, "./p_explosion_regular_00.bdae");
        break;
    }
    s_explosion[type][s_curExplosion[type]] = ConstructScene(path, true, 0);
    s_explosion[type][s_curExplosion[type]]->setVisible(false);
    World::sWorld.GetObjectRoot()->addChild(s_explosion[type][s_curExplosion[type]]);
}
