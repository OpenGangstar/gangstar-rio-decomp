// FLAGS: -O3 -fno-strict-aliasing -fstack-protector
// Adapted from gangstar-mv-decomp src/game/combat/Explosion.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

extern "C" {
long lrand48();
char *strcpy(char *destination, const char *source);
void __assert2(const char *file, int line, const char *function, const char *expression);
int __sync_add_and_fetch_4(volatile int *value, int amount);
}

namespace glitch {
class IReferenceCounted {
public:
    virtual void slot_00();

    void grab() const { __sync_add_and_fetch_4(&referenceCount, 1); }

private:
    mutable int referenceCount;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            glitch::intrusive_ptr_add_ref(px);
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
    virtual void setTime(int time);
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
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
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineController();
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

void Explosion::applyExplosionDamage(LevelObject *source, LevelObject *attacker,
                                     glitch::core::vector3d<float> position, float radius, int damage,
                                     int damageType)
{
    b2AABB bounds;
    bounds.lowerBound.x = (position.X - radius) / 100.0f;
    bounds.lowerBound.y = (position.Y - radius) / 100.0f;
    bounds.lowerZ = (position.Z - radius) / 100.0f;
    bounds.upperBound.x = (position.X + radius) / 100.0f;
    bounds.upperBound.y = (position.Y + radius) / 100.0f;
    bounds.upperZ = (position.Z + radius) / 100.0f;
    AABBQueryCallback callback(AABB_QUERY_EXPLOSION);
    callback.source = source;
    callback.attacker = attacker;
    callback.radius = radius;
    callback.damage = damage;
    callback.damageType = damageType;
    PhysicAttributes::s_world->QueryAABB(reinterpret_cast<b2QueryCallback *>(&callback), bounds);
}

void Explosion::drawExplosion(int type, const glitch::core::vector3d<float> &position,
                              glitch::core::vector3d<float>, bool shake)
{
    loadExplosion(type);
    ISceneNode *node = s_explosion[type][s_curExplosion[type]].get();
    node->setVisible(true);
    node->setPosition(position);
    node->updateAbsolutePosition(true);
    glitch::scene::ITimelineController *controller =
        node->getAnimators().first->value->getTimelineController().get();
    if (controller) {
        controller->setLoop(false);
        controller->setTime(controller->getStartTime());
        controller->setCallback(ExplosionAnimCallback, node);
    }
    if (shake)
        s_cameraShakeTimer = 1000.0f;
}

glitch::core::vector3d<float> Explosion::updateShakeFx(int elapsed)
{
    glitch::core::vector3d<float> shake(0.0f, 0.0f, 0.0f);
    if (s_cameraShakeTimer > 0.0f) {
        s_cameraShakeTimer = s_cameraShakeTimer - (float)elapsed;
        if (s_cameraShakeTimer < 0.0f)
            s_cameraShakeTimer = 0.0f;
        float x = (float)(lrand48() % 201 - 100) * 0.01f;
        float y = (float)(lrand48() % 201 - 100) * 0.01f;
        float z = (float)(lrand48() % 201 - 100) * 0.01f;
        const float scale = s_cameraShakeTimer * 0.025f;
        x *= scale;
        y *= scale;
        z *= scale;
        shake.X = x;
        shake.Y = y;
        shake.Z = z;
    }
    return shake;
}
