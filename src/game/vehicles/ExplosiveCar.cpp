// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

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
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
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
    virtual ~GameObject() {}
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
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
    virtual void enable();
    virtual void init();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();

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
