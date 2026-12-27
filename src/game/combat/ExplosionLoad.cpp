// FLAGS: -O3 -fno-strict-aliasing -fstack-protector
// loadExplosion has a file of its own because retail calls it from drawExplosion. The order of the cases follows from the registers.
// Adapted from gangstar-mv-decomp src/game/combat/Explosion.cpp.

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
