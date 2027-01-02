// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ExplosiveCar::OnEvent is kept apart from ExplosiveCar.cpp because it needs the reference counting
// operations and the node vectors to be expanded.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *pointer, int pool);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace boost {
template <class T> class intrusive_ptr;
}

namespace glitch {
// File-local clones at 0x386c40 and 0x386c78; the names are invented.
void atomicAdd(int *value, int amount);
int atomicSubtract(int *value, int amount);

// The retail code adds the offset of the counter while it converts to the virtual base, so the
// counter is a base class of its own here.
class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void finalize();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->finalize();
            delete this;
        }
    }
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
struct AnimatorList;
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
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    AnimatorList &getAnimators() const;
    void setRelativeTransformation(const core::CMatrix4<float> &transformation);
};
}
}

namespace boost {
template <class T> class intrusive_ptr {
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
            px->drop();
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
    ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    unsigned char unknown_00[40];
};
}

namespace glitch { namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : x(x), y(y), z(z) {}
    vector3d(const vector3d &other) : x(other.x), y(other.y), z(other.z) {}
    vector3d() {}
    vector3d operator+(const vector3d &other) const { vector3d t; t.x = x + other.x; t.y = y + other.y; t.z = z + other.z; return t; }
    vector3d operator-(const vector3d &other) const { vector3d t; t.x = x - other.x; t.y = y - other.y; t.z = z - other.z; return t; }
    vector3d operator*(T factor) const { vector3d t; t.x = x * factor; t.y = y * factor; t.z = z * factor; return t; }

    T x;
    T y;
    T z;
};
} }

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
    virtual void setLoop(bool loop);
    virtual void unknown_048();
    virtual void setSpeed(float speed);

    unsigned char unknown_04[12];
    float start;
    float end;
};

namespace glitch { namespace scene {
// The retail assertion text names this class. Its slots are otherwise unknown.
class ISceneNodeAnimator {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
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
    virtual ObjectAnimator *const &getTimeline();
};

struct AnimatorList {
    struct Node {
        Node *next;
        Node *previous;
        boost::intrusive_ptr<ISceneNodeAnimator> value;
    };
    boost::intrusive_ptr<ISceneNodeAnimator> &front() { return first->value; }

    Node *first;
    Node *last;
};
} }

class Explosion {
public:
    static void drawExplosion(int type, const glitch::core::vector3d<float> &position, glitch::core::vector3d<float> direction, bool unknown);
    static void loadExplosion(int type);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class SoundManager {
public:
    static SoundManager *getInstance();
    // File-local clone at 0x51d268 of a play function; its name and the meaning of the flags are unknown.
    vox::EmitterHandle playAt(const char *name, const glitch::core::vector3d<float> &position, bool unknown_1, bool unknown_2, float unknown_3);
    void stop(vox::EmitterHandle &emitter, float fadeTime);
    void resetEmitterHandle(vox::EmitterHandle &emitter);
    void setSourcePos(vox::EmitterHandle &emitter, const glitch::core::vector3d<float> &position);
    bool isSoundPlaying(vox::EmitterHandle &emitter);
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


template <class T> class GameVector {
public:
    typedef T *iterator;
    iterator begin() { return first; }
    iterator end() { return last; }
    T &operator[](unsigned int index) { return first[index]; }
    unsigned int size() const { return last - first; }

private:
    T *first;
    T *last;
    T *capacityEnd;
};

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
}

namespace collada {
class CColladaFactory;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObject;
}

class Character;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The object classes are partial. The names and the parameters of the virtual functions are those of the retail virtual
// table; their return types are inferred.
class LevelObject : public ILevelObject, public IEventTarget {
public:
    LevelObject(bool unknown);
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
    virtual int getTargetingOffset() const;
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
    enum Event { EVENT_DESTROYED = 4 };  // name inferred

    GameObject(bool unknown);
    virtual ~GameObject();
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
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
    int unknown_b4;  // Cleared by repair(); bit 16 marks a car tagged for a mission kill.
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
    virtual void enable();
    virtual void init();
    virtual void createBody();
    virtual b2Body *getBody();
    virtual void updatePostPhysics(const glitch::core::line3d<float> &, const glitch::core::vector3d<float> &);

private:
    unsigned char unknown_108[16];

protected:
    float halfLength;  // name inferred

private:
    unsigned char unknown_11c[60];
};

class ExplosiveCar : public TrainCar {
public:
    ExplosiveCar(bool unknown);
    virtual ~ExplosiveCar();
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


private:
    boost::intrusive_ptr<glitch::scene::ISceneNode> effectNode;  // name inferred
    CCarMorphingMesh *morphingMesh;
    vox::EmitterHandle fireEmitter;
    bool firePlaying;   // name inferred
    int explosionType;  // name inferred
    GameVector<glitch::scene::ISceneNode *> burningNodes;   // names inferred
    GameVector<glitch::scene::ISceneNode *> destroyedNodes;
    GameVector<glitch::scene::ISceneNode *> burningParents;
    GameVector<glitch::scene::ISceneNode *> unknown_1b4;
    GameVector<glitch::scene::ISceneNode *> destroyedParents;
    int unknown_1cc;
};

void ExplosiveCar::OnEvent(Event event, void *)
{
    if (event != EVENT_DESTROYED)
        return;

    if (animator) {
        Explosion::drawExplosion(explosionType, GetPosition(), glitch::core::vector3d<float>(50.0f, 50.0f, 50.0f), true);
        Explosion::drawExplosion(explosionType, GetPosition() + GetFront() * halfLength * 0.3f, glitch::core::vector3d<float>(50.0f, 50.0f, 50.0f), true);
        Explosion::drawExplosion(explosionType, GetPosition() - GetFront() * halfLength * 0.3f, glitch::core::vector3d<float>(50.0f, 50.0f, 50.0f), true);

        SoundManager *manager = SoundManager::getInstance();
        manager->playAt("sfx_propane_explosion", GetPosition(), false, true, 0.0f);
        manager->playAt("sfx_propane_explosion", GetPosition() + GetFront() * halfLength * 0.3f, false, true, 0.0f);
        manager->playAt("sfx_propane_explosion", GetPosition() - GetFront() * halfLength * 0.3f, false, true, 0.0f);

        animator->setLoop(false);
        animator->setTime(animator->end);

        for (int i = 0; static_cast<unsigned int>(i) < burningParents.size(); ++i)
            burningParents[i]->removeChild(burningNodes[i]);
        const int count = unknown_1b4.size();
        for (int i = 0; i < count; ++i)
            unknown_1b4[i]->addChild(burningNodes[i]);
        for (int i = 0; static_cast<unsigned int>(i) < destroyedParents.size(); ++i)
            destroyedParents[i]->addChild(burningNodes[count + i]);
    }

    if (unknown_b4 & 0x10000) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
    }
}
