// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted in part from the Miami Vindication reconstruction of the same class. Partial layouts;
// members and enumerators named unknown_ and most other member names are inferred.
#include "LevelObject.h"

template <typename Char, typename Traits, typename Alloc>
__attribute__((always_inline)) inline void std::basic_string<Char, Traits, Alloc>::_Rep::_M_dispose(const Alloc &)
{
    if (__builtin_expect(this != &empty(), false))
        if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
            CustomFree(this, 0);
}

extern "C" {
float sqrtf(float value);
int sprintf(char *text, const char *format, ...);
char *strcpy(char *destination, const char *source);
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace boost {
template <bool Condition, typename T>
struct enable_if_c {
    typedef T type;
};
template <typename Condition, typename T>
struct enable_if : enable_if_c<Condition::value, T> {
};
}

namespace glitch {

template <typename T>
struct ISharedMemoryBlockHeader;

namespace video {

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned short getParameterID(const char *name, unsigned short start) const;
};

namespace detail {

template <typename T>
struct SIsValidSetMaterialParamaterOverload {
    enum { value = 1 };
};

template <typename Owner, typename Header>
class IMaterialParameters {
public:
    template <typename T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);

    int references;
};

}

// The first word counts the references.
class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void grab() const;
    void removeFromRootSceneNode() const;
    int getReferences() const { return references; }
    const boost::intrusive_ptr<CMaterialRenderer> &getRenderer() const { return renderer; }

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

// Lowers a counter and returns its new value. Unnamed in retail.
int lowerReferences(const CMaterial *material, int amount);

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->getReferences() == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0)
        delete material;
}

}

namespace scene {

class ITimelineController {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void setTime(int time); // Name inferred.
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual void setLoop(bool loop); // Name inferred.
    virtual void unknown_slot_48();
    virtual void setSpeed(float speed); // Name inferred.

    typedef void (*Callback)(ITimelineController *controller, void *data);

    int unknown_04;
    Callback callback;
    void *callbackData;
    int startTime; // Name inferred.
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual ITimelineController *&getTimelineController(); // Name inferred.
};

// The first entry of the animator list.
struct AnimatorEntry {
    AnimatorEntry *next;
    AnimatorEntry *previous;
    boost::intrusive_ptr<ISceneNodeAnimator> animator;
};

class SViewFrustum {
public:
    bool intersects(const core::aabbox3d<float> &box) const;
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void unknown_slot_ec();
    virtual void unknown_slot_f0();
    virtual void unknown_slot_f4();
    virtual void unknown_slot_f8();
    virtual void unknown_slot_fc();
    virtual void unknown_slot_100();
    virtual void unknown_slot_104();
    virtual void unknown_slot_108();
    virtual void unknown_slot_10c();
    virtual void unknown_slot_110();
    virtual void unknown_slot_114();
    virtual void unknown_slot_118();
    virtual void unknown_slot_11c();
    virtual void unknown_slot_120();
    virtual void unknown_slot_124();
    virtual void unknown_slot_128();
    virtual void unknown_slot_12c();
    virtual void unknown_slot_130();
    virtual const SViewFrustum *getViewFrustum() const;
};

}

namespace collada {
class CRootSceneNode : public scene::ISceneNode {
};
}

}

namespace boost {
// Retail calls this destructor where it is used once.
template <>
__attribute__((noinline)) intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr()
{
    if (px)
        intrusive_ptr_release(px);
}
}

using glitch::core::aabbox3d;
using glitch::core::quaternion;
namespace boost {
// Retail reached GCC's inlining limit in this class: these functions call operator->, while the
// ones in LevelObject.cpp contain it.
template <>
glitch::scene::ISceneNode *intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
}

typedef glitch::core::vector3d<float> Vector3;

struct MetatypeInfo {
    int unknown_00[4];
    int spawnType;
    int unknown_14;
    unsigned long long typeFlags;
    bool hiddenOnMap; // Name inferred.
    std::vector<int, GameAllocator<int> > icons; // Contents inferred.
    unsigned char nodePoolID;
    unsigned char nodePoolMinimumSize;
    int unknown_34;
};

class GameObjectManager {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual LevelObject *Remove(LevelObject *object);

    void Add(LevelObject *object, int list);
    GameObjectList *getObjectList(int list);
    bool HasAlias(const LevelObject *object) const;

    static GameObjectManager sGom;

    int unknown_04[3];
    MetatypeInfo *metatypes;
    unsigned char unknown_14[0xf0 - 0x14];
    bool unknown_f0;
};

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

// The address of the entry serves as the unique number of the triangle.
struct TriangleInfo {
    unsigned short triangle;
    union {
        unsigned short mesh;
        unsigned char material;
    } upper;
};

class PhysicAttributes {
public:
    void Init(const Vector3 &position, float height);

    unsigned char unknown_00[0x94];
    const TriangleInfo *triangle;
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject *object, bool unknown);
    void deregisterForMapTracking(LevelObject *object);
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[0xc8];
    MiniMap *miniMap;
};

struct LightZone {
    int unknown_00[2];
    bool inside; // Meaning inferred.
};

class EnvZone {
public:
    unsigned char unknown_00[0xe4];
    LightZone *lightZone;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();

    EnvZone *previousZone;
    EnvZone *currentZone;
};

class DayTime {
public:
    static DayTime *Get();

    int unknown_00;
    float ambientLevel; // Name inferred.
};

class SunOcclusionManager {
public:
    static SunOcclusionManager *GetInstance();
    float GetPoint(const Vector3 &position, const SunOcclusionVolume *&volume, float &unknown, bool refresh, int count,
                   bool other);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ICameraSceneNode *getCamera() const;
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    glitch::scene::ISceneNode *grab(int id, LevelObject *owner, int unknown, void ***parameters, bool other);
};

class Vehicle;

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class Player : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual LevelObject *getVehicle() const;

    static Player *s_player;
};

namespace glitch { class IDevice; }
glitch::IDevice *GetDevice();

void LevelObjectUnsetupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
void particlesFXCallback(glitch::scene::ITimelineController *controller, void *data);
void particlesFXCallbackSpecial(glitch::scene::ITimelineController *controller, void *data);

static inline Vector3 toRadians(const Vector3 &degrees)
{
    Vector3 radians(degrees);
    radians.X = degrees.X * 0.01745329238474369f;
    radians.Y = degrees.Y * 0.01745329238474369f;
    radians.Z = degrees.Z * 0.01745329238474369f;
    return radians;
}

void LevelObject::enable()
{
    flags &= ~FLAG_UNKNOWN_800;
    if (isEnabled())
        return;
    flags |= FLAG_VISIBLE | FLAG_ENABLED;
    if (hasNodePool() && !sceneNode) {
        grabSceneNode(0, 0, true);
        initSunOcclusion();
    }
    if (sceneNode) {
        World::sWorld.GetObjectRoot()->addChild(sceneNode);
        sceneNode->setVisible(true);
    }
    manager->Remove(this);
    manager->Add(this, 0);
}

void LevelObject::disable()
{
    if (!isEnabled())
        return;
    notifyLevelObjectOfDespawn();
    GameObjectManager *objects = manager;
    flags &= ~FLAG_UNKNOWN_800;
    flags &= ~(FLAG_VISIBLE | FLAG_ENABLED);
    if (sceneNode) {
        sceneNode->setVisible(false);
        sceneNode->remove();
        if (hasNodePool())
            dropSceneNode();
    }
    objects->Remove(this);
    objects->Add(this, 2);
    setSpawnType(metatypeInfo->spawnType);
}
