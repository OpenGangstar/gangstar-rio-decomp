// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "../world/GameObjectType.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *pointer, int pool);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int references;
};
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {
template <class T> class CMatrix4 {
public:
    CMatrix4() : isDefinitelyIdentity(false) { makeIdentity(); }
    CMatrix4 &makeIdentity();
    void setTranslation(T x, T y, T z)
    {
        M[12] = x;
        M[13] = y;
        M[14] = z;
        isDefinitelyIdentity = false;
    }

private:
    T M[16];
    bool isDefinitelyIdentity;
};
}

namespace scene {
class ISceneNode : virtual public IReferenceCounted {
public:
    // The names of the slots are unknown.
    virtual void unknown_000();
    virtual void unknown_004();
    virtual ~ISceneNode();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void setVisible(bool visible);
    void setRelativeTransformation(const core::CMatrix4<float> &transformation);
};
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
    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace vox {
class EmitterHandle {
public:
    EmitterHandle() : identifier(-1) {}
    virtual ~EmitterHandle();

private:
    long long identifier;
};
}

class CCarMorphingMesh {
public:
    float getFrontWeight();
    void setFrontWeight(float weight);
    void addFrontWeight(float weight);
};

// Controls the switch between the intact and the destroyed model. Names inferred.
class ObjectAnimator {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void setTime(float time);
    virtual void unknown_014();
    virtual void setAnimation(const char *name);
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void setSpeed(float speed);

    unsigned char unknown_04[12];
    float start;
    float end;
};

struct Rtti;
class LevelObject;

class DataStream;

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(reinterpret_cast<T *>(_Rep::_S_empty_rep_storage) + 12) {}

private:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
    };

    T *data;
};
}

template <class T> class GameAllocator {};
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Structs {
class GameObjectBasic {
public:
    GameObjectBasic() : unknown_0c(0), unknown_10(0), unknown_14(0) {}
    ~GameObjectBasic();

private:
    int unknown_00;
    GameString name;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    int unknown_18[4];
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
    int unknown_38[11];
};

class GameObject : public GameObjectBasic {
public:
    void Read(DataStream &stream);

private:
    int unknown_64[24];
};

class ExplosiveCar : public GameObject {
};
}


class CollisionMesh {
public:
    ~CollisionMesh();

private:
    unsigned char unknown_00[60];
};

class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class IEventTarget {
public:
    virtual void notify(int event, LevelObject *source);
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
template <typename T> class line3d;
class quaternion;
template <typename T> class vector3d;
}

namespace collada {
class CColladaFactory;
}

namespace video {
class IVideoDriver;
}
}

class Character;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The object classes are partial; the slots follow the retail virtual table.
class LevelObject : public ILevelObject, public IEventTarget {
public:
    LevelObject(bool unknown);
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual bool onSetLod(unsigned char level);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    bool isEnabled() const;

protected:
    unsigned char unknown_08[32];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknown_2c[72];
};

class GameObject : public LevelObject {
public:
    enum Event { EVENT_UNKNOWN };

    GameObject(bool unknown);
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~GameObject() {}
    virtual void Release();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual int getHighlightOffset() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void init();
    virtual void clean();
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual void notifyDespawned(LevelObject *);
    virtual void CreateBody();
    virtual void Load(const Structs::GameObject &, glitch::collada::CColladaFactory *);
    virtual void setMaxHealth(int);
    virtual void setHealth(int);
    virtual void addHealth(int, bool);
    virtual float isDestroyed() const;
    virtual float isPersistent() const;
    virtual int getThreatFactor() const;
    virtual LevelObject *getAttacker() const;
    virtual void OnEvent(Event event, void *source);
    virtual bool use(Character *);
    virtual void clearGOFlags();
    virtual void show();
    virtual void hide();
    virtual void repair(bool force);
    virtual void setDestroyedState(bool);
    virtual void tagForKill(bool tag, bool moveAway);
    virtual bool isTaggedForKill();
    virtual bool isTargetable();

protected:
    CollisionMesh collisionMesh;
    int unknown_b0;
    int unknown_b4;  // Cleared by repair().
    int health;
    int unknown_bc;
    int maximumHealth;
    unsigned char unknown_c4[40];
    bool destroyed;
    unsigned char unknown_f0[16];
    ObjectAnimator *animator;
    LevelObject *attacker;
};

class TrainCar : public GameObject {
public:
    TrainCar(bool unknown);
    virtual const Rtti *GetRtti() const;
    virtual void enable();
    virtual void disable();
    virtual void Release();
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void Update(int);
    virtual void init();
    virtual void clean();
    virtual bool canDelete() const;
    virtual void show();
    virtual void hide();
    virtual void repair(bool);
    virtual void createBody();
    virtual b2Body *getBody();
    virtual void updatePostPhysics(const glitch::core::line3d<float> &, const glitch::core::vector3d<float> &);
    virtual void _handleDestruction(int);

private:
    unsigned char unknown_108[80];
};

// A vector of plain values; the element types are unknown.
template <class T> class PlainVector {
public:
    PlainVector() : first(0), last(0), capacityEnd(0) {}
    ~PlainVector()
    {
        if (first)
            CustomFree(first, 0);
    }

private:
    T *first;
    T *last;
    T *capacityEnd;
};

class ExplosiveCar : public TrainCar {
public:
    ExplosiveCar(bool unknown);
    __attribute__((used, noinline)) virtual ~ExplosiveCar() {}
    virtual const Rtti *GetRtti() const;
    virtual void OnEvent(Event event, void *source);
    virtual void init();
    virtual void enable();
    virtual void repair(bool force);
    virtual void tagForKill(bool tag, bool moveAway);
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual bool onSetLod(unsigned char level);
    virtual void _handleDestruction(int unknown);

    static ExplosiveCar *New(bool unknown);
    static ExplosiveCar *NewAndLoad(DataStream &stream, bool unknown);
    static ExplosiveCar *NewAndLoad(const Structs::ExplosiveCar &data, bool unknown);
    void Load(const Structs::ExplosiveCar &data);

    static const Rtti sRtti;

private:
    boost::intrusive_ptr<glitch::scene::ISceneNode> effectNode;  // name inferred
    CCarMorphingMesh *morphingMesh;
    vox::EmitterHandle emitter;
    int unknown_170;
    int unknown_174;
    int unknown_178;
    int unknown_17c;
    int unknown_180;
    int unknown_184;
    bool unknown_188;
    int unknown_18c;
    PlainVector<int> unknown_190;
    PlainVector<int> unknown_19c;
    PlainVector<int> unknown_1a8;
    PlainVector<int> unknown_1b4;
    PlainVector<int> unknown_1c0;
    int unknown_1cc;
    static GameObjectType::Enum sType;
};

ExplosiveCar::ExplosiveCar(bool unknown)
    : TrainCar(unknown), morphingMesh(0), unknown_170(0), unknown_174(0), unknown_178(0), unknown_17c(0),
      unknown_180(0), unknown_188(false)
{
}

const Rtti *ExplosiveCar::GetRtti() const { return &sRtti; }

ExplosiveCar *ExplosiveCar::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227) ExplosiveCar(unknown);
}

ExplosiveCar *ExplosiveCar::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::ExplosiveCar data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

ExplosiveCar *ExplosiveCar::NewAndLoad(const Structs::ExplosiveCar &data, bool unknown)
{
    ExplosiveCar *car = New(unknown);
    car->Load(data);
    car->WarmUp();
    return car;
}

void ExplosiveCar::init() { TrainCar::init(); }

void ExplosiveCar::enable()
{
    if (!isEnabled()) {
        TrainCar::enable();
        onSetLod(0);
    }
    repair(false);
}

void ExplosiveCar::tagForKill(bool tag, bool moveAway)
{
    GameObject::tagForKill(tag, moveAway);
    if (moveAway && sceneNode.get()) {
        glitch::core::CMatrix4<float> transformation;
        transformation.setTranslation(0.0f, 0.0f, 200.0f);
        sceneNode->setRelativeTransformation(transformation);
    }
}

void ExplosiveCar::repair(bool)
{
    destroyed = false;
    health = maximumHealth;
    if (animator) {
        animator->setSpeed(0.0f);
        animator->setAnimation("switch");
        animator->setTime((animator->start + animator->end) * 0.5f);
    }
    if (morphingMesh)
        morphingMesh->setFrontWeight(0.0f);
    unknown_b4 = 0;
}

bool ExplosiveCar::applyDamage(int type, int amount, LevelObject *source, int unknown)
{
    if (type != 2 && GameObject::applyDamage(type, amount, source, unknown)) {
        if (morphingMesh) {
            const float weight = morphingMesh->getFrontWeight();
            morphingMesh->addFrontWeight(1.0f - static_cast<float>(health) / static_cast<float>(maximumHealth) - weight);
        }
        return true;
    }
    return false;
}

bool ExplosiveCar::onSetLod(unsigned char)
{
    effectNode->setVisible(false);
    return false;
}

GameObjectType::Enum ExplosiveCar::sType = GameObjectType::EXPLOSIVE_CAR;
