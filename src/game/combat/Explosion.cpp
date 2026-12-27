// FLAGS: -O3 -fno-strict-aliasing -fstack-protector
// Adapted from gangstar-mv-decomp src/game/combat/Explosion.cpp.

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
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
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
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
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
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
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
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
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
    virtual void slot_38();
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
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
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
