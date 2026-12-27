// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ExplosiveCar::_handleDestruction (0x4fe9a8, 1420 bytes): the size agrees and every block agrees, but
// retail falls through to the setSourcePos block and places the block that starts "car_fire" after the
// assertion calls, while this version falls through to the block that starts the sound. GCC predicts the arm that goes
// straight to the return as unlikely (39%); in retail both arms must have the same probability, or the other one.
// The stack slots (sp+68 for the start, sp+56 for the update) show that the start comes first in the source.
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

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void finalize();
    void grab() const { atomicAdd(&references, 1); }
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->finalize();
            delete this;
        }
    }

private:
    mutable int references;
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
    vector3d operator+(const vector3d &other) const { return vector3d(x + other.x, y + other.y, z + other.z); }
    vector3d operator-(const vector3d &other) const { return vector3d(x - other.x, y - other.y, z - other.z); }
    vector3d operator*(T factor) const { return vector3d(x * factor, y * factor, z * factor); }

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
    static void drawExplosion(int type, const glitch::core::vector3d<float> &position, const glitch::core::vector3d<float> &direction, bool unknown);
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

// The object classes are partial; the slots follow the retail virtual table.
class LevelObject : public ILevelObject, public IEventTarget {
public:
    LevelObject(bool unknown);
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void notify(int event, LevelObject *source);
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void WarmUp();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual glitch::core::vector3d<float> getPosition() const;
    virtual void unknown_070();
    virtual void unknown_074();
    virtual glitch::core::vector3d<float> getDirection() const;
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual void unknown_090();
    virtual void unknown_094();
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void unknown_0c4();
    virtual void init();
    virtual void clean();
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual bool onSetLod(unsigned char level);
    virtual void unknown_0f4();
    virtual void unknown_0f8();
    virtual void unknown_0fc();
    virtual void unknown_100();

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
    virtual ~GameObject();
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual float unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void OnEvent(Event event, void *source);
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void show();
    virtual void hide();
    virtual void repair(bool force);
    virtual void unknown_140();
    virtual void tagForKill(bool tag, bool moveAway);
    virtual void unknown_148();
    virtual void unknown_14c();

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
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();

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

void ExplosiveCar::_handleDestruction(int)
{
    if (unknown_118() != 0.0f) {
        GameVector<glitch::scene::ISceneNode *>::iterator node1 = destroyedNodes.begin();
        while (destroyedNodes.end() != node1) {
            (*node1)->setVisible(true);
            ObjectAnimator *timeline = (*node1)->getAnimators().front()->getTimeline();
            ++node1;
            if (!timeline)
                continue;
                timeline->setTime((timeline->start + timeline->end) * 0.5f);
                timeline->setSpeed(1.0f);

        }
        GameVector<glitch::scene::ISceneNode *>::iterator node2 = burningNodes.begin();
        while (burningNodes.end() != node2) {
            (*node2)->setVisible(true);
            ObjectAnimator *timeline = (*node2)->getAnimators().front()->getTimeline();
            ++node2;
            if (!timeline)
                continue;
                timeline->setTime((timeline->start + timeline->end) * 0.5f);
                timeline->setSpeed(1.0f);

        }
        if (firePlaying) {
            SoundManager::getInstance()->setSourcePos(fireEmitter, getPosition());
        } else {
            SoundManager *manager = SoundManager::getInstance();
            fireEmitter = manager->playAt("car_fire", getPosition(), true, true, 0.0f);
            if (SoundManager::getInstance()->isSoundPlaying(fireEmitter))
                firePlaying = true;
        }
        return;
    }

    const float ratio = static_cast<float>(health) / static_cast<float>(maximumHealth);
    if (ratio < 0.3 && ratio > 0.0f) {
        GameVector<glitch::scene::ISceneNode *>::iterator node3 = burningNodes.begin();
        while (burningNodes.end() != node3) {
            (*node3)->setVisible(true);
            ObjectAnimator *timeline = (*node3)->getAnimators().front()->getTimeline();
            ++node3;
            if (!timeline)
                continue;
                timeline->setTime((timeline->start + timeline->end) * 0.5f);
                timeline->setSpeed(1.0f);

        }
    } else {
        GameVector<glitch::scene::ISceneNode *>::iterator node4 = burningNodes.begin();
        while (burningNodes.end() != node4) {
            ObjectAnimator *timeline = (*node4)->getAnimators().front()->getTimeline();
            ++node4;
            if (!timeline)
                continue;
                timeline->setTime(timeline->start);
                timeline->setSpeed(0.0f);

        }
        GameVector<glitch::scene::ISceneNode *>::iterator node5 = destroyedNodes.begin();
        while (destroyedNodes.end() != node5) {
            ObjectAnimator *timeline = (*node5)->getAnimators().front()->getTimeline();
            ++node5;
            if (!timeline)
                continue;
                timeline->setTime(timeline->start);
                timeline->setSpeed(0.0f);

        }
        if (firePlaying) {
            SoundManager *manager = SoundManager::getInstance();
            manager->stop(fireEmitter, 0.0f);
            manager->resetEmitterHandle(fireEmitter);
            firePlaying = false;
        }
    }
}
