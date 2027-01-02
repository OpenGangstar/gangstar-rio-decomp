// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time -fstack-protector -finline-limit=300 --param inline-unit-growth=0 --param large-unit-insns=1205
// Experiment of round 14: GS3DStuff::UpdateWaterShaders, 0x3b84c4, 2812 bytes, matches behind real neighbours.
// Every function of this file matches. The functions stand in retail's order: PreloadTextures, CreateMaterial,
// ChangeMaterialTexture, FindAMesh, onEvent, wakeup, checkPickableProximity, PerfTweak (destructors and onSetValue),
// chooseProfileForSpecialDevice, UpdateWaterShaders. The others also match in src/game and are only copied here.
//
// The order of the spilled literal addresses in UpdateWaterShaders follows a hash of the numbers of the string literals
// and labels in the translation unit. Here its first own literal is .LC18 and 135 labels stand before it. The set was
// found by a search for such a position, so it shows that real neighbours are enough; it does not prove that retail's
// file had these numbers.
// Three things stand for the much larger unit of retail:
// - The limits of the unit's growth (--param). In retail the limit is used up, so only frequent calls are expanded.
//   PreloadTextures and CreateMaterial need it, UpdateWaterShaders does not. 1195 to 1215 instructions give the match.
// - The destructors of the scene node pointer and of the node list are only declared; retail calls them.
// - The two explicit instances: other functions of retail use these copies. Without them the cold blocks of
//   UpdateWaterShaders have another order.
// The class views are partial; members named unknown_ and slots named slot_ have no confirmed use.
#include "../../src/game/core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace Structs {

// Replaces the distances of the level of detail record with the same name.

struct ALodOverride {
};

struct PerfProfile {
    unsigned char unknown_000[120];
    std::vector<ALodOverride> lodOverrides;
    unsigned char unknown_084[80];
    int farPlaneDistance;
    unsigned char unknown_0d8[12];
    int fogEndDistance;
    unsigned char unknown_0e8[34];
    bool useHDWaterShaders;
    unsigned char unknown_10b[2];
    bool usePostEffects;
    bool useRenderTarget;
    unsigned char unknown_10f[21];
};

}

extern "C" {
char *strstr(const char *text, const char *part);
void __assert2(const char *file, int line, const char *function, const char *expression);
}
void GlitchFree(void *memory);

typedef Structs::PerfProfile PhonePerf;

namespace std {
template <class T>

class allocator {
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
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

template <bool Condition, class T = void> struct enable_if_c {
    typedef T type;
};
template <class Condition, class T = void> struct enable_if : public enable_if_c<Condition::value, T> {
};
}

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
int atomicAdd(volatile int *value, int amount);
int atomicSubtract(volatile int *value, int amount);

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&referenceCount, 1); }
    mutable int volatile referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }

template <class T> class ISharedMemoryBlockHeader {
};

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT>

class SAllocator {
public:
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
};

template <class T> class vector3d {
public:
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

template <class T> class aabbox3d {
};

template <class T> class CMatrix4 {
};

namespace detail {

namespace sidedcollection {

struct SValueTraits;
}

template <class T, class Id, bool Flag, class Properties, class Traits> class SIDedCollection {
};
}
}

namespace collada {

class CColladaFactory {
};
}

namespace video {
enum E_MATERIAL_TYPE { EMT_SOLID = 0 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2, ESPT_COLOR = 6 };
enum E_TEXTURE_FILTER_TYPE { ETFT_LINEAR = 1, ETFT_1 = 1, ETFT_LINEAR_MIPMAP_LINEAR = 5 };

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};
namespace materialrenderermanager {

struct SProperties;
}
template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}

class ITexture : public IReferenceCounted {
public:
    void setAnisotropy(float anisotropy);
    void setMagFilter(E_TEXTURE_FILTER_TYPE filter);
    void setMinFilter(E_TEXTURE_FILTER_TYPE filter);
    void removeFromTextureManager() const;
    bool hasMipmaps() const { return mipmapLevels > 1; }

    unsigned char unknown_08[51];
    unsigned char mipmapLevels;
    unsigned char unknown_3c[20];
    ITexture *unknown_50;
};

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (atomicSubtract(&texture->referenceCount, 1) == 0) {
        delete texture;
    } else if (texture->referenceCount == 1) {
        boost::intrusive_ptr<ITexture> keep(texture->unknown_50);
        texture->removeFromTextureManager();
    }
}

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
    unsigned short getParameterID(const char *name, unsigned short index = 0) const;
};

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    mutable int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (__sync_sub_and_fetch(&material->references, 1) == 0) {
        material->~CMaterial();
        ::operator delete(const_cast<CMaterial *>(material));
    }
}

class CMaterialRendererManager
    : public core::detail::SIDedCollection<boost::intrusive_ptr<CMaterialRenderer>, unsigned short, false,
                                           detail::materialrenderermanager::SProperties,
                                           core::detail::sidedcollection::SValueTraits> {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *path, const char *alias = 0);
};

class IVideoDriver {
public:
    virtual void slot_00();

    unsigned char unknown_04[192];
    CMaterialRendererManager *materials;
    CTextureManager *textures;
};
}

namespace scene {
enum E_SCENE_NODE_TYPE {
    ESNT_ANY = 0x5f796e61,
    ESNT_COLLADA_MESH = 0x6d656164,
    ESNT_DAEM = 0x6d656164,
    ESNT_COLLADA_MODULAR = 0x4d656164,
    ESNT_COLLADA_SKINNED = 0x73656164,
    ESNT_COLLADA_ROOT = 0x72656164,
    ESNT_EMPTY = 0x79746d65,
    ESNT_COLLADA_NODE = 0x6e656164,
    ESNT_MESH_GROUP = 0x72676d73
};

struct SListHook {
    SListHook *next;
    SListHook *previous;
};

class ISceneNode : virtual public IReferenceCounted, public SListHook {
public:
    typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                        core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > NodeVector;
    struct ChildIterator {
        explicit ChildIterator(SListHook *hook) : hook(hook) {}
        ISceneNode *operator*() const { return static_cast<ISceneNode *>(hook); }
        ChildIterator &operator++()
        {
            hook = hook->next;
            return *this;
        }
        bool operator!=(const ChildIterator &other) const { return hook != other.hook; }

        SListHook *hook;
    };

    struct ChildList : public SListHook {
        ChildIterator begin() { return ChildIterator(next); }
        ChildIterator end() { return ChildIterator(this); }
    };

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
    virtual const char *getDebugName() const;
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual const core::aabbox3d<float> &getTransformedBoundingBox() const;
    virtual void slot_4c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual const char *getName() const;
    virtual void slot_6c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void slot_74();
    virtual void slot_78();
    virtual void remove();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual E_SCENE_NODE_TYPE getType() const;

    void updateAbsolutePosition(bool recursive);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *name);
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type, NodeVector &nodes);

    unsigned char unknown_0c[204];
    ISceneNode *parent;
    ChildList children;
};
}

class IDevice;

class ITimer {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual unsigned int getTime();
    virtual unsigned int getVirtualTime();
};
}

typedef glitch::core::vector3d<float> vector3df;
typedef vector3df Vector3;
typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePtr;
typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePtr;

class StateMachine;

class EventManager;

class IEvent {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual int getEventID() const;
};

class GlitchDevice {
public:
    unsigned char unknown_00[28];
    glitch::ITimer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    static unsigned int getTime();
    void InitRenderTarget();

    static Application *s_application;

    unsigned char unknown_00000[96956];
    GlitchDevice *device;
};

glitch::video::IVideoDriver *GetVideoDriver();
float GetHiResFarPlaneDistance();
void appendPreloadedTexture(const TexturePtr &texture);

class ObjectInfo {
public:
    unsigned char unknown_00[16];
    int type;
};

class LevelObject {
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
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    int getType() const { return info->type; }

    int unknown_04;
    unsigned int flags;
    unsigned char unknown_0c[8];
    LevelObject *next;
    unsigned char unknown_18[52];
    ObjectInfo *info;
    int metatype;
};

class Item : public LevelObject {
public:
    int getWeaponType() const;
    void pickup(bool unknown);
};

class Vehicle : public LevelObject {
};

class Character : public LevelObject {
public:
    bool hasFlag(unsigned long long flag) const { return (vehicleFlags & flag) == flag; }
    bool isInAVehicle() const { return vehicle && hasFlag(0x100); }

    unsigned char unknown_054[2096];
    Vehicle *vehicle;
    unsigned char unknown_888[48];
    unsigned long long vehicleFlags;
};

class Player : public Character {
public:
    static Player *s_player;
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int type) const;
    void OverrideLodDesc(const std::vector<Structs::ALodOverride> &overrides);

    static GameObjectManager sGom;
};

class TouchScreenBase {
public:
    void clear();
    static TouchScreenBase *s_touchScreenBase;
};

class IEventReceiver {
public:
    virtual void onEvent(const IEvent *event, const EventManager *manager) = 0;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void InitPostEffect();

    unsigned char unknown_00[144];
    void *postEffect;
};

class DayTime {
public:
    static DayTime *Get();
    void UpdateLightZone();
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void nearWeapon(Item *item);
    void notNearWeapon();
};

class NPCRoundRobinManager {
public:
    static NPCRoundRobinManager *getInstance();
    void UpdateProperties();
};

class StateBase {
public:
    virtual ~StateBase() {}
};

extern PhonePerf *gPhonePerf;
extern std::vector<Structs::PerfProfile> gPerfProfiles;
extern SceneNodePtr gWaterScene, gOceanScene;
extern std::vector<TexturePtr, GameAllocator<TexturePtr> > gPreloadedTextures;
extern int s_useTexFormat;
extern void *g_colorTex;
extern bool g_updateVehicleMaterials;
extern bool g_isHTCFlyer, g_isLGGpad83, g_isLGNexus4, g_isLGK530F;
extern float g_WaveUSpeed, g_WaveUSpeedLow, g_WaveVSpeed, g_WaveVSpeedLow, g_NormalTiling, g_NormalTilingLow;
extern float g_WaveUSpeed2, g_WaveUSpeed2Low, g_WaveVSpeed2, g_WaveVSpeed2Low, g_NormalTiling2, g_NormalTiling2Low;
extern float g_DistortionFactor, g_SpecPower;

class GS3DStuff : public StateBase, public IEventReceiver {
public:
    virtual void draw(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual void onEvent(const IEvent *event, const EventManager *manager);
    void checkPickableProximity();
    static glitch::scene::ISceneNode *FindAMesh(glitch::scene::ISceneNode *node);
    static void UpdateSpecFactors();
    static boost::intrusive_ptr<glitch::video::CMaterial> CreateMaterial(const char *textureName,
                                                                         glitch::video::E_MATERIAL_TYPE type);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      boost::intrusive_ptr<glitch::video::ITexture> &texture);
    static void UpdateWaterShaders();
    static unsigned int s_lastTime;

public:
    static unsigned int now() { return Application::GetInstance()->device->timer->getTime(); }
    static unsigned int virtualNow() { return Application::GetInstance()->device->timer->getVirtualTime(); }
};

namespace boost {
template <> intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
}
namespace std {
template <>
vector<boost::intrusive_ptr<glitch::scene::ISceneNode>,
       glitch::core::SAllocator<boost::intrusive_ptr<glitch::scene::ISceneNode>, glitch::memory::EMH_DEFAULT> >::~vector();
}
template boost::intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

const unsigned int PRELOADED_TEXTURE_COUNT = 11;
const unsigned int PRELOADED_ATLAS_COUNT = 5;

void PreloadTextures()
{
    glitch::video::CTextureManager *manager = GetVideoDriver()->textures;
    const char *names[PRELOADED_TEXTURE_COUNT] = {
        "car_body_reflection.tga",       "car_cops_texture_d.tga",
        "car_cops_texture_damage_d.tga", "car_poor_texture_d.tga",
        "car_poor_texture_damage_d.tga", "car_update_texture_d.tga",
        "car_update_texture_damage_d.tga", "car_interior_d.tga",
        "char_pedestrians.tga",          "heli_jetpack_texture.tga",
        "heli_jetpack_texture_damage_d.tga",
    };
    for (int i = 0; i < PRELOADED_TEXTURE_COUNT; ++i) {
        appendPreloadedTexture(manager->getTexture(names[i]));
        gPreloadedTextures.back()->setAnisotropy(4.0f);
        gPreloadedTextures.back()->setMagFilter(glitch::video::ETFT_LINEAR);
        gPreloadedTextures.back()->setMinFilter(gPreloadedTextures.back()->hasMipmaps()
                                                    ? glitch::video::ETFT_LINEAR_MIPMAP_LINEAR
                                                    : glitch::video::ETFT_LINEAR);
    }
    if (s_useTexFormat == 3) {
        const char *atlases[PRELOADED_ATLAS_COUNT] = {
            "copacabana_merge_atlas_alpha_atlas2_alpha.tga", "copacabana_merge_atlas_alpha_atlas3_alpha.tga",
            "downtown_00_merge_atlas_alpha_atlas2_alpha.tga", "downtown_01_merge_atlas_alpha_atlas2_alpha.tga",
            "rich_01_merged_atlas_alpha_atlas2_alpha.tga",
        };
        for (int i = 0; i < PRELOADED_ATLAS_COUNT; ++i) {
            appendPreloadedTexture(manager->getTexture(atlases[i]));
            gPreloadedTextures.back()->setAnisotropy(4.0f);
            gPreloadedTextures.back()->setMagFilter(glitch::video::ETFT_LINEAR);
            gPreloadedTextures.back()->setMinFilter(gPreloadedTextures.back()->hasMipmaps()
                                                        ? glitch::video::ETFT_LINEAR_MIPMAP_LINEAR
                                                        : glitch::video::ETFT_LINEAR);
        }
    }
}

boost::intrusive_ptr<glitch::video::CMaterial> GS3DStuff::CreateMaterial(const char *textureName,
                                                                         glitch::video::E_MATERIAL_TYPE type)
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    boost::intrusive_ptr<glitch::video::CMaterial> material = driver->materials->createMaterialInstance(type, 0);
    boost::intrusive_ptr<glitch::video::ITexture> texture = driver->textures->getTexture(textureName, 0);
    if (texture.get()) {
        const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false);
        material->setParameter(id, 0, texture);
    }
    return material;
}

void GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      boost::intrusive_ptr<glitch::video::ITexture> &texture)
{
    const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false);
    if (id != 0xffff)
        material->setParameter(id, 0, texture);
}

glitch::scene::ISceneNode *GS3DStuff::FindAMesh(glitch::scene::ISceneNode *node)
{
    node->updateAbsolutePosition(false);
    const glitch::scene::E_SCENE_NODE_TYPE type = node->getType();
    const bool isMesh = type == glitch::scene::ESNT_COLLADA_MESH || type == glitch::scene::ESNT_COLLADA_SKINNED ||
                        type == glitch::scene::ESNT_COLLADA_MODULAR;
    if (isMesh && !strstr(node->getName(), "Plane") && !strstr(node->getName(), "Jump") &&
        !strstr(node->getName(), "plane") && !strstr(node->getName(), "jump") &&
        !node->getSceneNodeFromUID("shadow-mesh").get())
        return node;

    for (glitch::scene::ISceneNode::ChildIterator it = node->children.begin(); it != node->children.end(); ++it) {
        glitch::scene::ISceneNode *mesh = FindAMesh(*it);
        if (mesh && mesh != node->getSceneNodeFromUID("shadow-mesh").get())
            return mesh;
    }
    return 0;
}

void GS3DStuff::onEvent(const IEvent *event, const EventManager *)
{
    glf::Console::Println("%i\n", event->getEventID());
    if (event->getEventID() == 4)
        glf::Console::Println("TOUCHSCREEN_PRESS\n");
}

void GS3DStuff::wakeup(const StateMachine *)
{
    s_lastTime = now() - 1;
    TouchScreenBase::s_touchScreenBase->clear();
}

static inline float getPickupRangeSQ(const LevelObject *object)
{
    if (Player::s_player->isInAVehicle())
        return 300.0f * 300.0f;
    if (object->flags & 0x200)
        return 100.0f * 100.0f;
    return 200.0f * 200.0f;
}

void GS3DStuff::checkPickableProximity()
{
    static unsigned int s_lastCheck = Application::getTime();
    if (virtualNow() < s_lastCheck + 250)
        return;
    s_lastCheck = virtualNow();

    Item *nearest = 0;
    float nearestDistance = -1.0f;
    LevelObject *object = GameObjectManager::sGom.GetFirst(0);
    while (object) {
        LevelObject *next = object->next;
        if (object->getType() == 24 && (object->flags & 8)) {
            const float heightOffset = !(object->flags & 0x200) ? 0.0f : 75.0f;
            const float range = getPickupRangeSQ(object);
            const glitch::core::vector3d<float> playerPosition = Player::s_player->GetPosition();
            const glitch::core::vector3d<float> &itemPosition = object->GetPosition();
            const float x = playerPosition.X - itemPosition.X;
            const float y = playerPosition.Y - itemPosition.Y;
            const float z = playerPosition.Z - (itemPosition.Z - heightOffset);
            const float distance = x * x + y * y + z * z;
            if (distance < range) {
                Item *item = static_cast<Item *>(object);
                if (item->getWeaponType() >= 0) {
                    bool isNearer = nearestDistance > distance;
                    if (!isNearer)
                        isNearer = nearestDistance < 0.0f;
                    if (isNearer) {
                        nearest = item;
                        nearestDistance = distance;
                    }
                } else {
                    item->pickup(false);
                }
            }
        }
        object = next;
    }
    if (nearest)
        WeaponManager::getInstance()->nearWeapon(nearest);
    else
        WeaponManager::getInstance()->notNearWeapon();
}

namespace glf {
namespace debugger {

class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;
    void SendValues();

protected:
    // A node of the tree that groups the tweaks.
    struct Group {
        unsigned char unknown_00[28];
        Group *parent;
    };

    unsigned char unknown_04[56];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};
}
}

namespace glitch {
namespace debugger {

class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, std::string &value);
    void setRangeDesc(const char *name, const char *range, const char *description);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
}
}

class PerfTweak : public glitch::debugger::CTweakable {
public:
    static PerfTweak *Create(glitch::IDevice *device);
    virtual ~PerfTweak() {}
    virtual void onSetValue(const std::string &name);
    void registerValues();

private:
    int profile;
};
void PerfTweak::onSetValue(const std::string &name)
{
    if (name == "profile") {
        gPhonePerf = &gPerfProfiles[profile];
        GameObjectManager::sGom.OverrideLodDesc(gPhonePerf->lodOverrides);
        registerValues();
        SendValues();
        g_updateVehicleMaterials = true;
        if (gPhonePerf && gPhonePerf->useRenderTarget && !g_colorTex)
            Application::s_application->InitRenderTarget();
        GS3DStuff::UpdateWaterShaders();
        NPCRoundRobinManager::getInstance()->UpdateProperties();
    }
    if (name == "useHDCarShaders")
        g_updateVehicleMaterials = true;
    if (name == "useHDWaterShaders")
        GS3DStuff::UpdateWaterShaders();
    if (name == "useRenderTarget") {
        if (gPhonePerf && gPhonePerf->useRenderTarget) {
            if (!g_colorTex)
                Application::s_application->InitRenderTarget();
        }
        if (gPhonePerf && gPhonePerf->useRenderTarget) {
            if (!MenuMgr::getInstance()->postEffect)
                MenuMgr::getInstance()->InitPostEffect();
        }
    }
    if (name == "usePostEffects") {
        if (gPhonePerf && !gPhonePerf->useRenderTarget) {
            gPhonePerf->usePostEffects = false;
            glf::Console::Println("Can't have post effects without render target, set render target first.\n");
        } else {
            DayTime::Get()->UpdateLightZone();
            GS3DStuff::UpdateSpecFactors();
        }
    }
    if (name == "farPlaneHighResDist") {
        gPhonePerf->farPlaneDistance = GetHiResFarPlaneDistance() + 2000.0f;
        gPhonePerf->fogEndDistance = gPhonePerf->farPlaneDistance + 5000;
    }
}
void chooseProfileForSpecialDevice(String &profile)
{
    if (g_isHTCFlyer)
        profile = "TabletLow1";
    else if (g_isLGGpad83)
        profile = "TabletMed";
    else if (g_isLGNexus4)
        profile = "TabletMed";
    else if (g_isLGK530F)
        profile = "TabletMed";
}

void GS3DStuff::UpdateWaterShaders()
{
    std::vector<boost::intrusive_ptr<glitch::scene::ISceneNode>,
                glitch::core::SAllocator<boost::intrusive_ptr<glitch::scene::ISceneNode>, glitch::memory::EMH_DEFAULT> >
        nodes;
    gOceanScene->getSceneNodesFromType(glitch::scene::ESNT_DAEM, nodes);
    for (unsigned int i = 0; i < nodes.size(); ++i) {
        boost::intrusive_ptr<glitch::video::CMaterial> material = nodes[i]->getMaterial(0);
        material->technique = gPhonePerf->useHDWaterShaders;
        material->setParameter(material->renderer->getParameterID("WaveUSpeed"), 0,
                               gPhonePerf->useHDWaterShaders ? g_WaveUSpeed : g_WaveUSpeedLow);
        material->setParameter(material->renderer->getParameterID("WaveVSpeed"), 0,
                               gPhonePerf->useHDWaterShaders ? g_WaveVSpeed : g_WaveVSpeedLow);
        material->setParameter(material->renderer->getParameterID("WaterNormalTiling"), 0,
                               gPhonePerf->useHDWaterShaders ? g_NormalTiling : g_NormalTilingLow);
        material->setParameter(material->renderer->getParameterID("WaveUSpeed2"), 0,
                               gPhonePerf->useHDWaterShaders ? g_WaveUSpeed2 : g_WaveUSpeed2Low);
        material->setParameter(material->renderer->getParameterID("WaveVSpeed2"), 0,
                               gPhonePerf->useHDWaterShaders ? g_WaveVSpeed2 : g_WaveVSpeed2Low);
        material->setParameter(material->renderer->getParameterID("WaterNormalTiling2"), 0,
                               gPhonePerf->useHDWaterShaders ? g_NormalTiling2 : g_NormalTiling2Low);
        material->setParameter(material->renderer->getParameterID("DistortionFactor"), 0, g_DistortionFactor);
        material->setParameter(material->renderer->getParameterID("Glossiness"), 0, g_SpecPower);
    }
}
