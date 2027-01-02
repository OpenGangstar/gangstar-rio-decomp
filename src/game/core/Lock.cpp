// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/core/Lock.cpp. Rio adds a second marker, a distance scale and a filling
// disc to the lock-on marker.
extern "C" {
float sqrtf(float value);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void operator delete(void *memory);
int subtractAndFetch(volatile int *value, int amount); // unnamed in retail

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace boost {
template <bool Condition, class T = void> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {};
template <class Condition, class T = void> struct enable_if : enable_if_c<Condition::value, T> {};

template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr copy(other);
        T *const previous = px;
        px = copy.px;
        copy.px = previous;
        return *this;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

    mutable int referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};
void intrusive_ptr_release(const IReferenceCounted *object);

inline void intrusive_ptr_add_ref(const ReferenceCounter *object)
{
    object->grab();
}

template <class T> class ISharedMemoryBlockHeader {};

namespace core {
template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }

    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;

template <class T> inline T clamp(T value, T low, T high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}
}

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_COLOR = 6 };

struct SColor {
    SColor(unsigned char alpha, unsigned char red, unsigned char green, unsigned char blue)
        : red(red), green(green), blue(blue), alpha(alpha)
    {
    }

    unsigned char red;
    unsigned char green;
    unsigned char blue;
    unsigned char alpha;
} __attribute__((aligned(4)));

struct SRenderPass {
    void setUnknownState0(unsigned int mask, int shift, unsigned int value)
    {
        const unsigned int previous = state0;
        state0 = (previous & ~mask) | ((value << shift) & mask);
        if ((previous & mask) != (value << shift))
            dirty = true;
    }
    void setUnknownFlag0(unsigned int flag)
    {
        const unsigned int previous = state0;
        state0 = previous | flag;
        if (!(previous & flag))
            dirty = true;
    }
    void clearUnknownFlag1(unsigned int flag)
    {
        const unsigned int previous = state1;
        state1 = previous & ~flag;
        if (previous & flag)
            dirty = true;
    }

    unsigned int state0;
    unsigned int state1;
    unsigned char unknown_08[40];
    bool dirty;
};

struct STechnique {
    unsigned char unknown_00[8];
    SRenderPass *passes;
};

class CMaterialRenderer {
public:
    ~CMaterialRenderer();
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;

    int referenceCount;
    unsigned char unknown_04[20];
    STechnique *techniques;
};

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    enum { value = true };
};

template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameterCvt(unsigned short id, unsigned int index, const T &value);
};
}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    unsigned char getTechnique() const;
    void removeFromRootSceneNode() const;

    int referenceCount;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_add_ref(CMaterial *material)
{
    __sync_add_and_fetch(&material->referenceCount, 1);
}

inline void intrusive_ptr_add_ref(CMaterialRenderer *renderer)
{
    __sync_add_and_fetch(&renderer->referenceCount, 1);
}

inline void intrusive_ptr_release(CMaterial *material)
{
    if (material->referenceCount == 2)
        material->removeFromRootSceneNode();
    if (subtractAndFetch(&material->referenceCount, 1) == 0) {
        material->~CMaterial();
        operator delete(material);
    }
}

inline void intrusive_ptr_release(CMaterialRenderer *renderer)
{
    if (subtractAndFetch(&renderer->referenceCount, 1) == 0) {
        renderer->~CMaterialRenderer();
        operator delete(renderer);
    }
}
}

namespace scene {
class IMesh : public IReferenceCounted {
public:
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
};

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual ~ISceneNode();
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void unknownSlot03c();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void setVisible(bool visible);
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
    virtual void unknownSlot06c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void unknownSlot074();
    virtual void unknownSlot078();
    virtual void remove();
    virtual void unknownSlot080();
    virtual void unknownSlot084();
    virtual void unknownSlot088();
    virtual void unknownSlot08c();
    virtual void unknownSlot090();
    virtual void unknownSlot094();
    virtual void setScale(const core::vector3df &scale);
    virtual void unknownSlot09c();
    virtual void unknownSlot0a0();
    virtual void unknownSlot0a4();
    virtual void setPosition(const core::vector3df &position);
    virtual void unknownSlot0ac();
    virtual void unknownSlot0b0();
    virtual void unknownSlot0b4();
    virtual void unknownSlot0b8();
    virtual void unknownSlot0bc();
    virtual void unknownSlot0c0();
    virtual void unknownSlot0c4();
    virtual void unknownSlot0c8();
    virtual void unknownSlot0cc();
    virtual void unknownSlot0d0();
    virtual void setVisibilityLevel(int level); // the name is inferred
    virtual void unknownSlot0d8();
    virtual void unknownSlot0dc();
    virtual void unknownSlot0e0();
    virtual void unknownSlot0e4();
    virtual void unknownSlot0e8();
    virtual void unknownSlot0ec();
    virtual void unknownSlot0f0();
    virtual void unknownSlot0f4();
    virtual boost::intrusive_ptr<IMesh> getMesh(); // the name is inferred

    boost::intrusive_ptr<ISceneNode> getSceneNodeFromName(const char *name);

    unsigned char unknown_004[244];
    unsigned int flags;
};
}

namespace collada {
class CColladaFactory;
}
}

boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *path,
                                                               glitch::collada::CColladaFactory *factory = 0);

class GS3DStuff {
public:
    static glitch::scene::ISceneNode *FindNodeByName(glitch::scene::ISceneNode *root, const char *name);
};

class ITimer {
public:
    virtual void unknownSlot000();
    virtual void unknownSlot004();
    virtual void unknownSlot008();
    virtual unsigned int getRealTime();
};

struct Device {
    unsigned char unknown_00[28];
    ITimer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

struct ObjectAttributes {
    unsigned char unknown_00[24];
    unsigned long long flags;
    bool isVehicle; // the name is inferred
};

class LevelObject {
public:
    virtual void unknownSlot000();
    virtual void unknownSlot004();
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void unknownSlot03c();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void unknownSlot054();
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
    virtual glitch::core::vector3df GetPosition() const;
    virtual void unknownSlot070();
    virtual void unknownSlot074();
    virtual void unknownSlot078();
    virtual void unknownSlot07c();
    virtual void unknownSlot080();
    virtual void unknownSlot084();
    virtual void unknownSlot088();
    virtual void unknownSlot08c();
    virtual int getMaxHealth() const; // the names are inferred
    virtual int getHealth() const;
    virtual void unknownSlot098();
    virtual void unknownSlot09c();
    virtual void unknownSlot0a0();
    virtual void unknownSlot0a4();
    virtual void unknownSlot0a8();
    virtual float getLockScale() const; // the names are inferred
    virtual float getLockHeight() const;
    virtual void unknownSlot0b4();
    virtual void unknownSlot0b8();
    virtual void unknownSlot0bc();
    virtual void unknownSlot0c0();
    virtual void unknownSlot0c4();
    virtual void unknownSlot0c8();
    virtual void unknownSlot0cc();
    virtual void unknownSlot0d0();
    virtual void unknownSlot0d4();
    virtual void unknownSlot0d8();
    virtual void unknownSlot0dc();
    virtual void unknownSlot0e0();
    virtual void unknownSlot0e4();
    virtual void unknownSlot0e8();
    virtual void unknownSlot0ec();
    virtual void unknownSlot0f0();
    virtual void unknownSlot0f4();
    virtual void unknownSlot0f8();
    virtual void unknownSlot0fc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
    virtual void unknownSlot140();
    virtual void unknownSlot144();
    virtual void unknownSlot148();
    virtual void unknownSlot14c();
    virtual void unknownSlot150();
    virtual void unknownSlot154();
    virtual void unknownSlot158();
    virtual void unknownSlot15c();
    virtual void unknownSlot160();
    virtual struct CharacterData *getData() const; // the name is inferred
    virtual void unknownSlot168();
    virtual void unknownSlot16c();
    virtual void unknownSlot170();
    virtual void unknownSlot174();
    virtual void unknownSlot178();
    virtual void unknownSlot17c();
    virtual void unknownSlot180();
    virtual bool isInVehicle() const; // the name is inferred

    unsigned char unknown_004[32];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknown_028[36];
    ObjectAttributes *attributes;
};

struct CharacterData {
    unsigned char unknown_00[168];
    float lockRadius; // the name is inferred
};

class Character : public LevelObject {
public:
    bool isKnockedOut() const;

    unsigned char unknown_050[1004];
    glitch::scene::ISceneNode *unknown_43c;
    unsigned char unknown_440[4];
    glitch::scene::ISceneNode *attachNode;
    unsigned char unknown_448[268];
    bool unknown_554;
};

class Vehicle : public LevelObject {
public:
    unsigned char unknown_050[1716];
    float unknown_704;
};

class Player : public Character {
public:
    static Player *s_player;

    unsigned char unknown_555[1119];
    bool lockAssist;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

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

// Both operators keep an out-of-line copy. That stops the compiler from moving the original body into its last caller,
// which would change the order of the assertion blocks there.
namespace boost {
// Stand-ins for uses elsewhere in the retail file: without them Lock::setTarget and 2 more do not match.
template glitch::scene::ISceneNode *intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template glitch::scene::IMesh *intrusive_ptr<glitch::scene::IMesh>::operator->() const;
}

Lock::Lock(const char *path, glitch::scene::ISceneNode *, bool)
    : target(0), baseScale(1.0f), scaleFactor(1.0f)
{
    Device *device = Application::s_application->device;
    billboard = ConstructScene(path);
    unknown_0c = billboard->getSceneNodeFromName("target_soft");
    unknown_10 = billboard->getSceneNodeFromName("target_hard");
    disc = billboard->getSceneNodeFromName("target_shoot");
    glitch::scene::ISceneNode *mesh = GS3DStuff::FindNodeByName(billboard.get(), "mesh");
    mesh->setVisibilityLevel(-2);
    material = mesh->getMesh()->getMaterial(0);

    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer(material->renderer);
    const unsigned char technique = material->getTechnique();
    material->renderer->techniques[technique].passes->setUnknownFlag0(0x80000000u);
    renderer->techniques[0].passes->setUnknownState0(0x0f000000u, 24, 15);
    renderer->techniques[0].passes->setUnknownState0(0xffu, 0, 17);
    const unsigned char current = material->getTechnique();
    material->renderer->techniques[current].passes->clearUnknownFlag1(0x00800000u);
    blinkStart = device->timer->getRealTime();
}

Lock *Lock::getInstance()
{
    if (!s_lock)
        s_lock = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/Lock.cpp", 21, 1)
            Lock("./sfx_lock.bdae", 0, true);
    return s_lock;
}

// Lock::clean is in LockCleanup.cpp, because it needs the out-of-line CMaterial release.

void Lock::setTarget(LevelObject *object, bool unknown)
{
    target = object;
    if (object) {
        if (unknown)
            unknown_10->setVisible(true);
        else
            unknown_10->setVisible(false);
        LevelObject *current = target;
        if (current->attributes->isVehicle) {
            baseScale = 2.0f;
            scaleFactor = 1.0f;
            billboard->setScale(glitch::core::vector3df(baseScale, baseScale, baseScale));
            target->sceneNode->addChild(billboard);
            const Vehicle *vehicle = static_cast<Vehicle *>(target);
            billboard->setPosition(glitch::core::vector3df(0.0f, 0.0f, 100.0f - vehicle->unknown_704));
        } else if (current->attributes->flags & 2) {
            baseScale = 1.0f;
            scaleFactor = 1.0f;
            billboard->setScale(glitch::core::vector3df(baseScale, baseScale, baseScale));
            static_cast<Character *>(object)->attachNode->addChild(billboard);
            billboard->setPosition(glitch::core::vector3df(0.0f, 0.0f, 0.0f));
        } else if (current->attributes->flags & 8) {
            baseScale = current->getLockScale();
            scaleFactor = 1.0f;
            billboard->setScale(glitch::core::vector3df(baseScale, baseScale, baseScale));
            target->sceneNode->addChild(billboard);
            billboard->setPosition(glitch::core::vector3df(0.0f, 0.0f, current->getLockHeight()));
        }
        blinkStart = Application::s_application->device->timer->getRealTime();
        setColor(false);
    } else if ((billboard->flags & 0x18) == 0x18) {
        billboard->setVisible(false);
        billboard->remove();
    }
}

void Lock::setColor(bool locked)
{
    if (locked) {
        const unsigned char alpha = Player::s_player->lockAssist ? 255 : 80;
        material->setParameterCvt(material->renderer->getParameterID(glitch::video::ESPT_COLOR, 0, false), 0,
                                  glitch::video::SColor(alpha, 255, 255, 255));
    } else {
        const unsigned char alpha = Player::s_player->lockAssist ? 255 : 80;
        unsigned char red;
        unsigned char green;
        if ((target->attributes->flags & 2) && static_cast<Character *>(target)->isKnockedOut()) {
            red = 255;
            green = 0;
        } else {
            const float health = target->getHealth();
            red = static_cast<int>((1.0f - health / target->getMaxHealth()) * 255.0f);
            green = ~red;
        }
        material->setParameterCvt(material->renderer->getParameterID(glitch::video::ESPT_COLOR, 0, false), 0,
                                  glitch::video::SColor(alpha, red, green, 0));
    }
}

void Lock::update(unsigned int)
{
    if (ScriptManager::getInstance()->isInCinematic())
        setTarget(0, true);
    if (!target)
        return;
    if (target->getHealth() <= 0) {
        setTarget(0, true);
        billboard->setVisible(false);
        return;
    }
    const float distance = (target->GetPosition() - Player::s_player->GetPosition()).getLength();
    float scale;
    if (distance > 15000.0f)
        scale = 4.0f;
    else if (distance < 0.0f)
        scale = 1.0f;
    else
        scale = distance / 15000.0f * 3.0f + 1.0f;
    billboard->setScale(glitch::core::vector3df(scale, scale, scale));
    discScale = baseScale + scaleFactor * Player::s_player->getData()->lockRadius;
    disc->setScale(glitch::core::vector3df(discScale, discScale, discScale));
    if (target->attributes->flags & 2) {
        Character *character = static_cast<Character *>(target);
        if (character->unknown_554)
            character->unknown_43c->addChild(billboard);
        else
            character->attachNode->addChild(billboard);
        billboard->setPosition(glitch::core::vector3df(0.0f, 0.0f, 0.0f));
    }
    Device *device = Application::s_application->device;
    const unsigned int now = device->timer->getRealTime();
    if (now >= blinkStart + 250 && now < blinkStart + 375)
        setColor(true);
    else if (now < blinkStart + 375)
        setColor(false);
    else
        blinkStart = device->timer->getRealTime();
    billboard->setVisible(!Player::s_player->isInVehicle());
}
