// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted in part from the Miami Vindication reconstruction of the same class. Partial layouts;
// members and enumerators named unknown_ and most other member names are inferred.
#include "LevelObject.h"

template <typename Char, typename Traits, typename Alloc>
inline void std::basic_string<Char, Traits, Alloc>::_Rep::_M_dispose(const Alloc &)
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
    if (lowerReferences(material, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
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
// Partial; reaches the number of materials through three unnamed structures.
struct CResFile {
    struct Library {
        unsigned char unknown_00[100];
        int materialCount;
    };
    struct Document {
        unsigned char unknown_00[32];
        Library *library;
    };
    unsigned char unknown_00[16];
    Document *document;
};

class CRootSceneNode : public scene::ISceneNode {
public:
    int getMaterialTotal() const { return resFile->document->library->materialCount; }

private:
    unsigned char unknown_fc[0x124 - 0xfc];
    boost::intrusive_ptr<CResFile> resFile;
};
}

}

namespace boost {
}

using glitch::core::aabbox3d;
using glitch::core::quaternion;
namespace std {
// Retail calls this function once in updateLod and expands it once.
template <>
size_t vector<float, GameAllocator<float> >::size() const;
}

namespace boost {
// Shared by all users of the pointer; not inlined in this class.
template <>
intrusive_ptr<glitch::scene::ISceneNode> &intrusive_ptr<glitch::scene::ISceneNode>::operator=(glitch::scene::ISceneNode *node);
}

typedef glitch::core::vector3d<float> Vector3;

struct MetatypeInfo {
    int unknown_00[4];
    int spawnType;
    int unknown_14;
    unsigned long long typeFlags;
    bool isVehicle; // Name inferred.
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
    LevelObject *GetFirst(int list) const;
    const char *GetAlias(const LevelObject *object) const;
    GameObjectList *getObjectList(int list);
    bool HasAlias(const LevelObject *object) const;

    static GameObjectManager sGom;

    int unknown_04[3];
    MetatypeInfo *metatypes;
    unsigned char unknown_14[0xb4 - 0x14];
    struct LodGroup {
        unsigned char unknown_00[20];
        std::vector<float, GameAllocator<float> > distances;
        unsigned char unknown_20[96 - 32];
    } *lodGroups;
    unsigned char unknown_b8[0xf0 - 0xb8];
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
    ~PhysicAttributes();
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
    bool drop(int id, glitch::scene::ISceneNode *node);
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

class SideMissionManager {
public:
    static void notifyDespawned(LevelObject *object);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

// Only the seats are used.
class Vehicle : public LevelObject {
public:
    LevelObject *getDriver() const { return seatCount > 0 ? seats[0] : 0; }

private:
    unsigned char unknown_06c[0x7d0 - 0x6c];
    int seatCount;
    int unknown_7d4[2];
    LevelObject **seats;
};

// Removes the node and frees it. Meaning inferred from the name.
void dropAllInOne(const boost::intrusive_ptr<glitch::scene::ISceneNode> &node);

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

// Gives the nodes back to their pools or destroys them.
void LevelObject::Release()
{
    if (highlightPoolID != 255 && highlightNode)
        SceneNodeManager::getInstance()->drop(highlightPoolID, highlightNode.get());
    if (sceneNode) {
        if (hasNodePool()) {
            dropSceneNode();
        } else {
            sceneNode->remove();
            dropAllInOne(sceneNode);
        }
        if (lodNodes) {
            delete[] lodNodes;
            lodNodes = 0;
        }
    }
    if (physics) {
        delete physics;
        physics = 0;
    }
    removeFromDebugger();
    if (unknown_68)
        delete this;
}

glitch::scene::ISceneNode *LevelObject::grabSceneNode(int id, void ***parameters, bool unknown)
{
    if (hasNodePool() && !sceneNode) {
        sceneNode = SceneNodeManager::getInstance()->grab(getNodePoolID(), this, id, parameters, unknown);
        sceneNode->setPosition(Vector3());
        sceneNode->updateAbsolutePosition(false);
        sceneNode->setVisible(true);
        setLodNodes();
    }
    return sceneNode.get();
}

void LevelObject::dropSceneNode()
{
    if (!hasNodePool() || !sceneNode)
        return;
    if (highlightNode && highlightPoolID != 255)
        showHighlight(-1);
    sceneNode->setVisible(false);
    if (SceneNodeManager::getInstance()->drop(getNodePoolID(), sceneNode.get())) {
        sceneNode = 0;
        if (lodNodes) {
            delete[] lodNodes;
            lodNodes = 0;
        }
    }
}

GlitchString LevelObject::getIdString() const { return GlitchString(); }

void LevelObject::notifyLevelObjectOfDespawn()
{
    for (LevelObject *object = manager->GetFirst(0); object; object = reinterpret_cast<LevelObject *>(object->unknown_14))
        object->notifyDespawned(this);
    for (LevelObject *object = manager->GetFirst(2); object; object = reinterpret_cast<LevelObject *>(object->unknown_14))
        object->notifyDespawned(this);
    for (LevelObject *object = manager->GetFirst(4); object; object = reinterpret_cast<LevelObject *>(object->unknown_14))
        object->notifyDespawned(this);
    for (LevelObject *object = manager->GetFirst(1); object; object = reinterpret_cast<LevelObject *>(object->unknown_14))
        object->notifyDespawned(this);
    for (LevelObject *object = manager->GetFirst(3); object; object = reinterpret_cast<LevelObject *>(object->unknown_14))
        object->notifyDespawned(this);
    Player::s_player->notifyDespawned(this);
    SideMissionManager::notifyDespawned(this);
}

// Selects the level of detail from the distance to the camera.
void LevelObject::updateLod()
{
    if (sceneNode && hasLod()) {
        const glitch::scene::ICameraSceneNode *camera = CameraManager::getInstance()->getCamera();
        cameraDistance = GetPosition().subtract(camera->getPosition()).getLength() / 100.0f;
        if (!(cameraDistance < 0.0f)) {
            const std::vector<float, GameAllocator<float> > &distances = manager->lodGroups[lodGroup].distances;
            int level = distances.size() - 1;
            for (int i = 0; i < size_t(distances.end() - distances.begin()); ++i) {
                if (cameraDistance < distances[i]) {
                    level = i;
                    break;
                }
            }
            if (ScriptManager::getInstance()->isInCinematic()
                || (metatypeInfo->isVehicle && Player::s_player == static_cast<Vehicle *>(this)->getDriver()))
                level = 0;
            if (lod != level)
                setLod(level);
        }
    }
}

// Collects the materials that the shade of a building can dim.
void LevelObject::SunOcclusion::init(glitch::collada::CRootSceneNode *root)
{
    count = 0;
    if (!root)
        return;
    for (int i = 0; i < root->getMaterialTotal(); ++i) {
        boost::intrusive_ptr<glitch::video::CMaterial> material = root->getMaterial(i);
        if (material) {
            const unsigned short parameter = material.get()->getRenderer()->getParameterID("SunOcclusionFactor", 0);
            if (parameter != 65535) {
                materials.push_back(material);
                parameters.push_back(parameter);
                ++count;
            }
        }
    }
}

void LevelObject::Print()
{
    const char *title = name.c_str() ? name.c_str() : "";
    const char *alias = GameObjectManager::sGom.HasAlias(this) ? GameObjectManager::sGom.GetAlias(this) : "";
    char position[256];
    if (sceneNode) {
        const Vector3 point = GetPosition();
        sprintf(position, "(%f, %f, %f)", point.X, point.Y, point.Z);
    } else {
        strcpy(position, "N/A");
    }
    char state[4];
    sprintf(state, "%s%s", isEnabled() ? "E" : "", flags & FLAG_UNKNOWN_800 ? "R" : "", isEnabled() ? "" : "D");
    char type[1024];
    GetStringType(metatypeInfo->spawnType, type);
    char spawnType[1024];
    GetStringType(getSpawnType(), spawnType);
    glf::Console::Println("LO: Name: %s, Alias: %s, Meta: %i, Type: %s, SpawnType: %s, Flags: %s, Position: %s\n",
                          title, alias, metatype, type, spawnType, state, position);
}
