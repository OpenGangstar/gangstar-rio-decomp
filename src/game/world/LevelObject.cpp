// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr()
{
    if (px)
        intrusive_ptr_release(px);
}
template class intrusive_ptr<glitch::video::CMaterial>;
}

using glitch::core::aabbox3d;
using glitch::core::quaternion;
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
    virtual void Remove(LevelObject *object);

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

const glf::Rtti *LevelObject::GetRtti() const { return &sRtti; }

bool LevelObject::isTaggedForKill() const { return false; }

void LevelObject::notify(int, LevelObject *source)
{
    glf::Console::Println("HEY %s, %s despawned !!!\n", name.c_str(), source->name.c_str());
}

int LevelObject::getTargetingOffset() const { return 0; }

void LevelObject::setSpawnType(int) {}

int LevelObject::getSpawnType() { return metatypeInfo->spawnType; }

int LevelObject::getReputationReward() const { return 0; }

const void *LevelObject::getBody() const { return 0; }

int LevelObject::getMaxHealth() const { return 0; }

int LevelObject::getHealth() const { return 0; }

bool LevelObject::isDead() const { return true; }

float LevelObject::getSpeed() const { return 0.0f; }

Vector3 LevelObject::getLinearVelocity() const { return Vector3(0.0f, 0.0f, 0.0f); }

float LevelObject::getHeight() const { return GetPosition().Z; }

float LevelObject::getLockScale() const { return 1.0f; }

float LevelObject::getLockOffset() const { return 100.0f; }

void LevelObject::notifyTargeted(bool, Character *) {}

glitch::scene::ISceneNode *LevelObject::getSkinMesh() { return 0; }

const aabbox3d<float> &LevelObject::getBoundingBox()
{
    return sceneNode.get()->getTransformedBoundingBox();
}

int LevelObject::applyDamage(int, int, LevelObject *, int) { return 0; }

int LevelObject::playSFX(int) { return 0; }

void LevelObject::hide(bool) { sceneNode->setVisible(false); }

void LevelObject::show(bool) { sceneNode->setVisible(true); }

void LevelObject::notifyDespawned(LevelObject *) {}

LevelObject::SunOcclusion *LevelObject::getSunOcclusion() { return 0; }

bool LevelObject::hasLod() const { return lodNodes != 0; }

bool LevelObject::canDelete() const { return unknown_44 == 0; }

void LevelObject::addToDebugger() {}

void LevelObject::removeFromDebugger() {}

bool LevelObject::IsVisible() const { return sceneNode && sceneNode.get()->isTrulyVisible(); }

LevelObject *LevelObject::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) LevelObject(unknown);
}

LevelObject *LevelObject::NewAndLoad(const Structs::GameObjectBasic &data, bool unknown)
{
    LevelObject *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

LevelObject::LevelObject(bool unknown)
    : flags(0), manager(&GameObjectManager::sGom), unknown_10(0), unknown_14(0), sunOcclusionVolume(0),
      sunOcclusionCountdown(8), physics(0), objectList(0), frameActions(-1), mapIcon(-1), highlightPoolID(-1),
      unknown_3b(-1), unknown_44(0), unknown_48(0), metatype(-1), lod(255), lodNodes(0), unknown_68(unknown)
{
}

LevelObject::~LevelObject() {}

int LevelObject::getProperty(int) const { return 0; }

void LevelObject::setLod(unsigned char value)
{
    if (lod != value)
        lod = onSetLod(value);
}

void LevelObject::setProperty(int, int) {}

void LevelObject::setMapIcon(int icon) { mapIcon = icon; }

int LevelObject::getMapIcon() const { return mapIcon; }

int LevelObject::getFrameActions() const { return frameActions; }

void LevelObject::setFrameActions(int actions)
{
    frameActions = actions;
    objectList = manager->getObjectList(frameActions);
}

void LevelObject::switchFrameActions(int actions)
{
    manager->Remove(this);
    manager->Add(this, actions);
}

void LevelObject::moveTo(LevelObject *other)
{
    if (isEnabled()) {
        SetRotation(other->GetRotation());
        SetPosition(other->GetPosition());
        PhysicAttributes *attributes = physics;
        const Vector3 position = GetPosition();
        const aabbox3d<float> &box = getBoundingBox();
        attributes->Init(position, box.MaxEdge.Z - box.MinEdge.Z);
    }
}

void LevelObject::WarmUp() {}

void LevelObject::loadSceneNode(bool) {}

void LevelObject::OnSpawn()
{
    sunOcclusionVolume = 0;
    flags |= FLAG_SPAWNED | FLAG_ENABLED;
    flags &= ~FLAG_UNKNOWN_1000;
    const MetatypeInfo &info = GameObjectManager::sGom.metatypes[metatype];
    if (!info.icons.empty() && info.icons[0] >= 0 && !metatypeInfo->hiddenOnMap) {
        flags |= FLAG_ON_MAP;
        MiniMap *map = CHudManager::getInstance()->miniMap;
        if (map)
            map->registerForMapTracking(this, true);
    }
    updateShaderTechnique(EnvZoneMgr::Get()->currentZone->lightZone->inside);
}

void LevelObject::OnDespawn()
{
    const MetatypeInfo &info = GameObjectManager::sGom.metatypes[metatype];
    if (!info.icons.empty() && info.icons[0] >= 0 && !metatypeInfo->hiddenOnMap) {
        flags &= ~FLAG_ON_MAP;
        MiniMap *map = CHudManager::getInstance()->miniMap;
        if (map)
            map->deregisterForMapTracking(this);
    }
    flags &= ~FLAG_ENABLED;
    if (!GameObjectManager::sGom.unknown_f0)
        notifyLevelObjectOfDespawn();
}

int LevelObject::getHighlightOffset() const { return 0; }

void LevelObject::hideHighlight()
{
    if (highlightNode)
        highlightNode.get()->setVisible(false);
}

void LevelObject::setHighlightVisible(bool visible)
{
    if (highlightNode)
        highlightNode.get()->setVisible(visible);
}

unsigned short LevelObject::GetMeshID() const { return physics->triangle->upper.mesh >> 3; }

unsigned short LevelObject::GetMatID() const { return physics->triangle->upper.material & 7; }

unsigned short LevelObject::GetTriID() const { return physics->triangle->triangle >> 1; }

int LevelObject::GetTriUID() const { return reinterpret_cast<int>(physics->triangle); }

void LevelObject::setMetatype(int value)
{
    metatype = value;
    metatypeInfo = &manager->metatypes[value];
}

bool LevelObject::hasNodePool() const { return manager->metatypes[metatype].nodePoolID != 255; }

unsigned char LevelObject::getNodePoolID() const { return manager->metatypes[metatype].nodePoolID; }

unsigned char LevelObject::getNodePoolMinimumSize() const { return manager->metatypes[metatype].nodePoolMinimumSize; }

bool LevelObject::isActor() const { return !name.empty() || GameObjectManager::sGom.HasAlias(this); }

bool LevelObject::isSpawned() const { return (flags & FLAG_SPAWNED) != 0; }

void LevelObject::initSunOcclusion()
{
    SunOcclusion *occlusion = getSunOcclusion();
    if (occlusion)
        occlusion->init(static_cast<glitch::collada::CRootSceneNode *>(sceneNode.get()));
}

float LevelObject::SunOcclusion::update(Vector3 position, bool isPlayer, const SunOcclusionVolume *&volume,
                                        float &unknown, bool refresh)
{
    float level = 1.0f;
    if (count > 0) {
        level = SunOcclusionManager::GetInstance()->GetPoint(position, volume, unknown, refresh, -1, !isPlayer);
        const float ambient = DayTime::Get()->ambientLevel;
        if (level < ambient)
            level = ambient;
        for (int i = 0; i < count; ++i) 
            materials[i]->setParameter(parameters[i], 0, level);
    }
    return level;
}

float LevelObject::updateSunOcclusion()
{
    SunOcclusion *occlusion = getSunOcclusion();
    if (!occlusion)
        return 1.0f;
    const bool isPlayer = Player::s_player == this || this == Player::s_player->getVehicle();
    bool refresh = false;
    if (--sunOcclusionCountdown == 0) {
        sunOcclusionCountdown = 8;
        refresh = true;
    }
    return occlusion->update(GetPosition(), isPlayer, sunOcclusionVolume, unknown_1c, refresh);
}

void LevelObject::Update(int)
{
    if (hasNodePool()) {
        if (sceneNode) {
            if (!(flags & FLAG_VISIBLE))
                dropSceneNode();
        } else if (flags & FLAG_VISIBLE) {
            grabSceneNode(0, 0, true);
            initSunOcclusion();
        }
    }
    updateLod();
    updateSunOcclusion();
}

void LevelObject::Stop() {}

bool LevelObject::isEnabled() const { return (flags & FLAG_ENABLED) != 0; }

SceneNodeCleanup LevelObject::setupSceneNode(int, glitch::scene::ISceneNode *, int, void **)
{
    return LevelObjectUnsetupSceneNode;
}

void LevelObject::debug(glitch::video::IVideoDriver *) {}

bool LevelObject::canSeeLevelObject(LevelObject *other, Vector3 &)
{
    return (GetPosition() - other->GetPosition()).getLengthSQ() < 25000000.0f;
}

bool LevelObject::isVisibleOnScreen()
{
    glitch::scene::ISceneNode *mesh = getSkinMesh();
    if (mesh)
        return CameraManager::getInstance()->getCamera()->getViewFrustum()->intersects(mesh->getTransformedBoundingBox());
    if (!sceneNode)
        return false;
    const aabbox3d<float> box = getBoundingBox();
    return CameraManager::getInstance()->getCamera()->getViewFrustum()->intersects(box);
}

bool LevelObject::isWithinRange(float range)
{
    const Vector3 &camera = CameraManager::getInstance()->getCamera()->getPosition();
    const Vector3 position = GetPosition();
    const float limit = range;
    return limit >= sqrtf((camera - position).getLengthSQ());
}

Vector3 LevelObject::GetPosition() const
{
    if (sceneNode)
        return sceneNode.get()->getAbsolutePosition();
    return Vector3(0.0f, 0.0f, 0.0f);
}

void LevelObject::SetPosition(const Vector3 &position)
{
    if (sceneNode) {
        sceneNode->setPosition(position);
        sceneNode->updateAbsolutePosition(false);
    }
}

void LevelObject::SetRotation(const Vector3 &rotation)
{
    if (sceneNode)
        sceneNode.get()->setRotation(quaternion(toRadians(rotation)));
}

void LevelObject::SetRotation(const quaternion &rotation)
{
    if (sceneNode)
        sceneNode.get()->setRotation(rotation);
}

const quaternion &LevelObject::GetRotation() const
{
    static const quaternion identity(0.0f, 0.0f, 0.0f, 1.0f);
    if (sceneNode)
        return sceneNode.get()->getRotation();
    return identity;
}

Vector3 LevelObject::GetRight() const
{
    const glitch::core::CMatrix4<float> &matrix = sceneNode->getAbsoluteTransformation();
    return -Vector3(matrix[0], matrix[1], matrix[2]);
}

Vector3 LevelObject::GetFront() const
{
    const glitch::core::CMatrix4<float> &matrix = sceneNode->getAbsoluteTransformation();
    return -Vector3(matrix[4], matrix[5], matrix[6]);
}

void LevelObject::SetName(const char *text) { name = text; }

void LevelObject::init() {}

void LevelObject::clean() {}

void LevelObject::GetStringType(int type, char *text)
{
    switch (type) {
    case 4:
        strcpy(text, "Car");
        break;
    case 10:
        strcpy(text, "NPC");
        break;
    case 19:
        strcpy(text, "ParkedCar");
        break;
    default:
        sprintf(text, "%i", type);
        break;
    }
}

unsigned char LevelObject::onSetLod(unsigned char value)
{
    GetDevice();
    if (lodNodes) {
        while (lodNodes[value].size() == 0 && value > 0)
            --value;
        for (int level = 0; level < 6; ++level) {
            for (unsigned int i = 0; i < lodNodes[level].size(); ++i)
                lodNodes[level][i]->setVisible(level == value);
        }
    }
    return value;
}

void LevelObject::setTypeFlag(int flag) { manager->metatypes[metatype].typeFlags |= 1ull << flag; }

void LevelObject::updateShaderTechnique(bool inside)
{
    updateShaderTechnique(static_cast<glitch::collada::CRootSceneNode *>(sceneNode.get()), inside);
}

bool LevelObject::isAlive() const { return isEnabled(); }

void LevelObject::AttachedParticleSystem::grab(int newId)
{
    id = newId;
    node = SceneNodeManager::getInstance()->grab(id, 0, 0, 0, true);
}

void LevelObject::AttachedParticleSystem::drop()
{
    if (node)
        node->setVisible(false);
    previousNode = node;
    node = 0;
}

void LevelObject::startParticlesFX(AttachedParticleSystem &system, bool loop, bool special)
{
    if (!system.node)
        return;
    system.node->setVisible(true);
    const glitch::scene::AnimatorEntry *entry =
        *reinterpret_cast<glitch::scene::AnimatorEntry *const *>(&system.node->getAnimators());
    glitch::scene::ITimelineController *controller = entry->animator->getTimelineController();
    if (!controller)
        return;
    controller->setTime(controller->startTime);
    controller->setLoop(loop);
    if (special) {
        controller->callback = particlesFXCallbackSpecial;
        controller->callbackData = &system;
        controller->setSpeed(0.5f);
    } else {
        controller->callback = particlesFXCallback;
        controller->callbackData = &system;
        controller->setSpeed(1.0f);
    }
}

void LevelObject::stopParticlesFX(AttachedParticleSystem &system)
{
    if (!system.node)
        return;
    const glitch::scene::AnimatorEntry *entry =
        *reinterpret_cast<glitch::scene::AnimatorEntry *const *>(&system.node->getAnimators());
    glitch::scene::ITimelineController *controller = entry->animator->getTimelineController();
    if (controller)
        controller->setLoop(false);
}

bool LevelObject::hasHighlight() const { return highlightNode && highlightNode.get()->isTrulyVisible(); }
