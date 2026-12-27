// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::load, the steps of loading the 3D world. The outline follows gangstar-mv-decomp,
// src/game/rendering/GS3DStuff.cpp; Rio's steps differ. The class views declare only what the function uses, and
// members and slots named unknown_ have no confirmed use.
typedef __SIZE_TYPE__ size_t;

extern "C" {
char *strstr(const char *text, const char *part);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

#define GS3D_STUFF_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/States/GS3DStuff.cpp"

void *CustomAlloc(size_t size, const char *file, int line, int type);
inline void *operator new(size_t size, const char *file, int line, int type) { return CustomAlloc(size, file, line, type); }

// Slots of a virtual table whose functions are not needed here.
#define UNKNOWN_SLOTS_4(n) \
    virtual void unknown_##n##_0(); \
    virtual void unknown_##n##_4(); \
    virtual void unknown_##n##_8(); \
    virtual void unknown_##n##_c();
#define UNKNOWN_SLOTS_16(n) UNKNOWN_SLOTS_4(n##0) UNKNOWN_SLOTS_4(n##1) UNKNOWN_SLOTS_4(n##2) UNKNOWN_SLOTS_4(n##3)

template <class T> class GameAllocator {};

namespace std {
template <class T> struct char_traits {};

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string();

private:
    T *text;
};

template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector();
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr();
    intrusive_ptr(T *pointer);
    intrusive_ptr(const intrusive_ptr &other);
    ~intrusive_ptr();
    intrusive_ptr &operator=(const intrusive_ptr &other);
    void swap(intrusive_ptr &other)
    {
        T *const old = px;
        px = other.px;
        other.px = old;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T *px;
};

template <bool Condition, class T = void> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {
};
template <class Condition, class T = void> struct enable_if : public enable_if_c<Condition::value, T> {
};
}

namespace glitch {
class IReferenceCountedBase {
public:
    int references;
};
void intrusive_ptr_add_ref(const IReferenceCountedBase *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {};

template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X, Y, Z;
};

namespace detail {
template <class T, class Id, bool Flag, class Properties, class Traits> class SIDedCollection {
public:
    Id getId(const char *name) const;
};
}
}

namespace video {
struct SShaderParameterDef;

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace globalmaterialparametermanager {
struct SPropeties;
struct SValueTraits;
class SEmptyBase {
};
}

template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}

class CGlobalMaterialParameterManager
    : public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
                                           detail::globalmaterialparametermanager::SPropeties,
                                           detail::globalmaterialparametermanager::SValueTraits>,
      public detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                         detail::globalmaterialparametermanager::SEmptyBase> {
};

class ITexture;
class CMaterialRenderer : public IReferenceCountedBase {
};

} // namespace video
} // namespace glitch

// Only the pointers to a material renderer are copied in line.
namespace boost {
template <>
inline intrusive_ptr<glitch::video::CMaterialRenderer>::intrusive_ptr(const intrusive_ptr &other) : px(other.px)
{
    if (px != 0)
        intrusive_ptr_add_ref(px);
}

template <>
inline intrusive_ptr<glitch::video::CMaterialRenderer> &
intrusive_ptr<glitch::video::CMaterialRenderer>::operator=(const intrusive_ptr &other)
{
    intrusive_ptr(other).swap(*this);
    return *this;
}
}

namespace glitch {
namespace video {
class CMaterial : public IReferenceCountedBase {
public:
    int unknown_04;
    unsigned char technique;
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *path, const char *unknown);

    unsigned char unknown_00[200];
    unsigned int flags;
};

class IVideoDriver {
public:
    UNKNOWN_SLOTS_16(0) UNKNOWN_SLOTS_16(1)
    virtual void unknown_80();
    virtual void setOption(int option, bool enabled);

    unsigned char unknownData_04[196];
    CTextureManager *textures;
    int unknownData_cc;
    CGlobalMaterialParameterManager *globalParameters;
};
}

namespace scene {
enum E_CULLING_TYPE { ECT_UNKNOWN_1 = 1, ECT_UNKNOWN_2 = 2 };
enum E_SCENE_NODE_TYPE { ESNT_COLLADA_MESH = 0x6d656164 };

class ISceneNode {
public:
    typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                        core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > NodeVector;

    UNKNOWN_SLOTS_4(00) UNKNOWN_SLOTS_4(01) UNKNOWN_SLOTS_4(02)
    virtual void unknown_30();
    virtual void unknown_34();
    virtual const char *getDebugName() const;
    virtual void unknown_3c();
    UNKNOWN_SLOTS_4(04) UNKNOWN_SLOTS_4(05) UNKNOWN_SLOTS_4(06)
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
    UNKNOWN_SLOTS_4(09) UNKNOWN_SLOTS_4(0a) UNKNOWN_SLOTS_4(0b) UNKNOWN_SLOTS_4(0c)
    virtual void unknown_d0();
    virtual void setRenderOrder(int order); // name inferred

    void setAutomaticCulling(E_CULLING_TYPE type);
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type, NodeVector &nodes);

    unsigned char unknownData_04[212];
    ISceneNode *parent;
};
}

namespace collada {
class CRootSceneNode;

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *path, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer> constructEffect(
        video::IVideoDriver *driver, const char *name, const boost::intrusive_ptr<CRootSceneNode> &root) const;

private:
    int unknown_00[5];
};
}

class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual int getTime();
};
}

// Other parts of the original file use this operator too; naming it here keeps the compiler from treating it as
// called once.
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;

typedef glitch::core::vector3d<float> vector3df;
typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePtr;

glitch::video::IVideoDriver *GetVideoDriver();
glitch::video::CTextureManager *GetTextureManager();
SceneNodePtr ConstructScene(const char *path, glitch::collada::CColladaFactory *factory);
void PrintMemStats();
void PreloadTextures();
void UpdateFarPlaneDistance();
float GetHiResFarPlaneDistance();
float GetLowResFarPlane();

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool unknown);
};

class CHijackWithFadeFactoy : public CLightFactory {
public:
    CHijackWithFadeFactoy() : CLightFactory(false) {}
    virtual ~CHijackWithFadeFactoy();
    static CHijackWithFadeFactoy *getInstance()
    {
        static CHijackWithFadeFactoy sFactory;
        return &sFactory;
    }
};

class CLightFactoryVBO : public CLightFactory {
public:
    static CLightFactoryVBO *getInstance();
};

class CCustomLowResFactory : public glitch::collada::CColladaFactory {
public:
    CCustomLowResFactory() {}
    virtual ~CCustomLowResFactory();
};

class CLowResCitySceneManager {
public:
    void setFarPlane(float distance);

    int unknown_00;
    SceneNodePtr root;
};

class CCustomSceneManager {
public:
    void setLowResCity(const SceneNodePtr &city);
    CLowResCitySceneManager *getLowResCitySceneManager();
};

class GlitchDevice {
public:
    int unknown_00[2];
    glitch::video::IVideoDriver *driver;
    int unknown_0c[3];
    CCustomSceneManager *sceneManager;
    glitch::ITimer *timer;
};

class CControlManager {
public:
    void init();
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    static void setGameLoaded(bool loaded);
    void SetDrawAll(bool drawAll);

    unsigned char unknown_00[0x17abc];
    GlitchDevice *device;
    unsigned char unknown_17ac0[52];
    CControlManager *controlManager;
    unsigned char unknown_17af8[12];
    int targetFrameRate; // name from gangstar-mv-decomp

private:
    static Application *s_application;
};

class TimedScope {
public:
    TimedScope(const char *name, bool unknown);
    ~TimedScope();

private:
    int unknown_00[5];
};

class MemBlockScope {
public:
    MemBlockScope(const char *name, unsigned int size, char *memory);
    ~MemBlockScope();

private:
    int unknown_00[1];
};

class Behavior;
class AIController {
public:
    void setBehavior(const Behavior *behavior);
};

class ObjectInfo {
public:
    int unknown_00[4];
    int type;
};

class LevelObject {
public:
    UNKNOWN_SLOTS_4(00)
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    UNKNOWN_SLOTS_4(02) UNKNOWN_SLOTS_4(03)
    UNKNOWN_SLOTS_16(4) UNKNOWN_SLOTS_4(08) UNKNOWN_SLOTS_4(09) UNKNOWN_SLOTS_4(0a) UNKNOWN_SLOTS_4(0b)
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    UNKNOWN_SLOTS_4(0d) UNKNOWN_SLOTS_4(0e)
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    UNKNOWN_SLOTS_16(10) UNKNOWN_SLOTS_4(14) UNKNOWN_SLOTS_4(15) UNKNOWN_SLOTS_4(16)
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void unknown_178();
    virtual AIController *getController();

    int getType() const { return info->type; }

    int unknownData_04[4];
    LevelObject *next;
    int unknownData_18[3];
    glitch::scene::ISceneNode *sceneNode;
    int unknownData_28[9];
    ObjectInfo *info;
    int subtype; // name inferred
};

class WeaponInfos;
class Player : public LevelObject {
public:
    WeaponInfos &getWeaponInfos() const { return *weaponInfos; }

    static Player *s_player;
    static Player *s_defaultPlayer;

private:
    unsigned char unknownData_54[1708];
    WeaponInfos *weaponInfos;
};

class Character {
public:
    static void loadAnimationFiles();
    static void loadParticles();
    static void updateShader();
};

class Vehicle {
public:
    static void InitPools();
};

class GameObjectManager {
public:
    void Load();
    void Remove(LevelObject *object);
    void loadHighlights(const char *path);
    LevelObject *GetFirst(int list) const;

    static GameObjectManager sGom;
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void setup();
};

class World {
public:
    void Load(const char *path);
    void LoadLocations();
    void LoadGameplay();
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

// The camera of the game; only the slot that sets how far it sees is needed.
class GameCameraNode {
public:
    UNKNOWN_SLOTS_16(0) UNKNOWN_SLOTS_16(1) UNKNOWN_SLOTS_16(2) UNKNOWN_SLOTS_16(3)
    UNKNOWN_SLOTS_4(100) UNKNOWN_SLOTS_4(110)
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void setFarValue(float distance);
};

class Camera {
public:
    void setPosition(const vector3df &position);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    GameCameraNode *getCamera() const;
    void enterMode(int mode, LevelObject *object, float time, int unknown);

    int unknown_00[7];
    Camera *current;
};

class LightsManager {
public:
    static LightsManager *GetInstance();
};

class SunOcclusionManager {
public:
    static SunOcclusionManager *GetInstance();
    void Load(const char *path);
};

class DayTime {
public:
    static void init();
};

class EnvZoneMgr {
public:
    EnvZoneMgr();
    static EnvZoneMgr *Get();
    void StartAmbientSound();

private:
    int unknown_00[14];
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void init();
    void initCarryingList(WeaponInfos &infos);
    void unlimitedAmmo(WeaponInfos &infos, bool unlimited);
};

class BehaviorManager {
public:
    static BehaviorManager *getInstance();
    static void setup();
    void resolveScripts();

    static const Behavior *PLAYER;
};

class SpawnMgr {
public:
    void CreateAllSpawnInstances();
    void PostLoadAll();
};

class SideMissionManager {
public:
    static void init();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void loadScriptNames();
    static LevelObject *findObject(const String &name);
    void loadScripts();
    void loadDialogSounds();
    void loadInterruptConditions();
    void loadProps();
    bool isInCinematic() const;

    static bool debugOn;
};

class RandomEncounterManager {
public:
    static RandomEncounterManager *getInstance();
    void init();
};

class JumpParentMarker {
public:
    static void Init();
};

class Map {
public:
    static Map *getMap(int location);
    static void initMap(Map *map);
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject *object, bool unknown);
    void setFollowedObject(LevelObject *object) { followed = object; }

private:
    int unknown_00[33];
    LevelObject *followed;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void activateScreen();
    void deactivateScreen();
    void enable();

    int unknown_00[50];
    MiniMap *miniMap;
};

class Mission {
public:
    void load(const char *path);
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void loadReputationLevels(const char *path);

    int unknown_00;
    Mission *mission;
};

class BulletTraceManager : public glitch::scene::ISceneNode {
public:
    BulletTraceManager();

private:
    unsigned char unknownData_dc[612];
};

class TrailMgr {
public:
    TrailMgr();
    int Init(int unknown_0, int unknown_1, int unknown_2, int unknown_3, float unknown_4, float unknown_5);

private:
    int unknown_00[93];
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
};

class TrainManager {
public:
    static TrainManager *getInstance();
    void init();
};

struct PhonePerf {
    unsigned char unknown_00[266];
    unsigned char oceanTechnique; // name inferred
};

extern int LoadingPercents[];
extern bool gWaitCoarseHide;
extern bool g_useTrain;
extern PhonePerf *gPhonePerf;
extern SpawnMgr gSpawnMgr;
extern SceneNodePtr gWaterScene;
extern SceneNodePtr gOceanScene;

class GS3DStuff {
public:
    static int load(int step, int &percent);
    static void SwitchLocation(int location);
    static void CleanNode(glitch::scene::ISceneNode *node);
    static void UpdateWaterShaders();
    static void UpdateGroundShader();
    static void UpdateSpecFactors();
    static void generateSpecLUT(boost::intrusive_ptr<glitch::video::ITexture> &texture, int size, float power,
                                const char *name, bool unknown);

private:
    static boost::intrusive_ptr<glitch::video::CMaterialRenderer> s_materialRendererMultilight;
    static boost::intrusive_ptr<glitch::video::CMaterialRenderer> s_materialRendererScaleOffset;
    static boost::intrusive_ptr<glitch::video::ITexture> s_roadSpecLut;
    static boost::intrusive_ptr<glitch::video::ITexture> s_carSpecLut;
    static SceneNodePtr city;
    static SceneNodePtr city_jesus;
    static EnvZoneMgr *m_envZoneMgr;
    static GameObjectManager *gom;
    static BulletTraceManager *s_bulletManager;
    static TrailMgr *s_TrailMgr;
    static int s_lastTime;
};

// Does one step of loading and returns the next one. The percentage of each step is counted once.
int GS3DStuff::load(int step, int &percent)
{
    Application *const application = Application::GetInstance();
    GlitchDevice *const device = application->device;
    glitch::video::IVideoDriver *const driver = device->driver;
    CCustomSceneManager *const scene = device->sceneManager;

    if (step == 0)
        PrintMemStats();
    if (step > 0) {
        percent += LoadingPercents[step - 1];
        LoadingPercents[step - 1] = 0;
    }

    switch (step) {
    case 0:
        {
            glitch::collada::CColladaDatabase effects("./CustomEffects.bdae", 0);
            s_materialRendererMultilight = effects.constructEffect(
                GetVideoDriver(), "Multiligh-fx", boost::intrusive_ptr<glitch::collada::CRootSceneNode>());
        }
        {
            glitch::collada::CColladaDatabase effects("./CustomEffectsWithScaleOffset.bdae", 0);
            s_materialRendererScaleOffset = effects.constructEffect(
                GetVideoDriver(), "MultilightWithScaleOffset-fx",
                boost::intrusive_ptr<glitch::collada::CRootSceneNode>());
        }
        UpdateFarPlaneDistance();
        SceneNodeManager::getInstance()->setup();
        GameObjectManager::sGom.Load();
        gWaitCoarseHide = true;
        return 1;
    case 1:
        driver->setOption(2, true);
        driver->setOption(1, true);
        driver->textures->flags &= ~1u;
        s_lastTime = device->timer->getTime();
        application->targetFrameRate = 100;
        return 2;
    case 2:
        World::sWorld.Load("world.gmap");
        return 3;
    case 3:
        Vehicle::InitPools();
        PreloadTextures();
        return 4;
    case 4:
        return 5;
    case 5:
        CameraManager::getInstance();
        CameraManager::getInstance()->getCamera()->setFarValue(GetHiResFarPlaneDistance());
        PrintMemStats();
        {
            gWaterScene = ConstructScene("./rio_water.bdae", CHijackWithFadeFactoy::getInstance());
            if (gWaterScene)
                World::sWorld.GetObjectRoot()->addChild(gWaterScene);
            glitch::scene::ISceneNode::NodeVector waterNodes;
            gWaterScene->getSceneNodesFromType(glitch::scene::ESNT_COLLADA_MESH, waterNodes);
            for (unsigned int i = 0; i < waterNodes.size(); ++i) {
                if (strstr(waterNodes[i]->parent->getDebugName(), "foam"))
                    waterNodes[i]->setRenderOrder(-151);
                else
                    waterNodes[i]->setRenderOrder(-150);
            }

            gOceanScene = ConstructScene("./ocean.bdae", CLightFactoryVBO::getInstance());
            gOceanScene->setAutomaticCulling(glitch::scene::ECT_UNKNOWN_2);
            glitch::scene::ISceneNode::NodeVector oceanNodes;
            gOceanScene->getSceneNodesFromType(glitch::scene::ESNT_COLLADA_MESH, oceanNodes);
            for (unsigned int i = 0; i < oceanNodes.size(); ++i) {
                oceanNodes[i]->setRenderOrder(1);
                oceanNodes[i]->getMaterial(0)->technique = gPhonePerf->oceanTechnique;
            }
            World::sWorld.GetObjectRoot()->addChild(gOceanScene);
            UpdateWaterShaders();
        }
        DayTime::init();
        return 6;
    case 6: {
        LightsManager::GetInstance();
        SunOcclusionManager::GetInstance()->Load("sunOcclusion.soc");
        boost::intrusive_ptr<glitch::video::ITexture> cubeMap = GetTextureManager()->getTexture("city_cube.tga", 0);
        GetVideoDriver()->globalParameters->setParameter(
            GetVideoDriver()->globalParameters->getId("CubeMapSampler"), 0, cubeMap);
        generateSpecLUT(s_roadSpecLut, 256, 5.0f, "roadSpecLUT", true);
        GetVideoDriver()->globalParameters->setParameter(
            GetVideoDriver()->globalParameters->getId("SpecularLUTSampler"), 0, s_roadSpecLut);
        UpdateGroundShader();
        UpdateSpecFactors();
        return 7;
    }
    case 7: {
        CCustomLowResFactory factory;
        city = ConstructScene("./ground_lowres.bdae", &factory);
        city_jesus = ConstructScene("./far_jesus.bdae", &factory);
        if (city) {
            scene->setLowResCity(city);
            scene->getLowResCitySceneManager()->setFarPlane(GetLowResFarPlane());
            if (city_jesus)
                scene->getLowResCitySceneManager()->root->addChild(city_jesus);
        }
        return 8;
    }
    case 8:
        {
            TimedScope timer("envzone", true);
            m_envZoneMgr = new (GS3D_STUFF_FILE, 1921, 1) EnvZoneMgr();
            EnvZoneMgr::Get()->StartAmbientSound();
        }
        {
            TimedScope timer("weapons", true);
            WeaponManager::getInstance()->init();
        }
        {
            TimedScope timer("behaviors & anims", true);
            BehaviorManager::setup();
            Character::loadAnimationFiles();
        }
        gom = &GameObjectManager::sGom;
        {
            TimedScope timer("load locations", true);
            World::sWorld.LoadLocations();
        }
        {
            TimedScope timer("load gameplay", true);
            World::sWorld.LoadGameplay();
        }
        {
            TimedScope timer("spawn instances", true);
            gSpawnMgr.CreateAllSpawnInstances();
        }
        {
            TimedScope timer("side missions", true);
            SideMissionManager::init();
        }
        {
            TimedScope timer("random encounters", true);
            ScriptManager::getInstance()->loadScriptNames();
            RandomEncounterManager::getInstance()->init();
            JumpParentMarker::Init();
        }
        {
            TimedScope timer("generate lut", true);
            generateSpecLUT(s_carSpecLut, 256, 6.0f, "carSpecLUT", false);
            GetVideoDriver()->globalParameters->setParameter(
                GetVideoDriver()->globalParameters->getId("CarSpecLUTSampler"), 0, s_carSpecLut);
        }
        return 9;
    case 9:
        gSpawnMgr.PostLoadAll();
        return 10;
    case 10:
        return 11;
    case 11:
        return 12;
    case 12: {
        CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
        SwitchLocation(2);
        Map::initMap(Map::getMap(2));
        Player *const player = static_cast<Player *>(ScriptManager::getInstance()->findObject("Angel_00"));
        player->unknown_10();
        player->getController()->setBehavior(BehaviorManager::PLAYER);
        Player::s_player = player;
        WeaponManager::getInstance()->initCarryingList(Player::s_player->getWeaponInfos());
        Player::s_defaultPlayer = Player::s_player;
        Player::s_defaultPlayer->unknown_fc();
        WeaponManager::getInstance()->unlimitedAmmo(Player::s_defaultPlayer->getWeaponInfos(), false);
        GameObjectManager::sGom.Remove(Player::s_player);
        CHudManager *const hud = CHudManager::getInstance();
        LevelObject *const followed = Player::s_player;
        MiniMap *const map = hud->miniMap;
        if (map)
            map->setFollowedObject(followed);
        Character::updateShader();
        return 13;
    }
    case 13:
        for (int list = 0; list < 3; ++list) {
            for (LevelObject *object = gom->GetFirst(list); object; object = object->next) {
                switch (object->getType()) {
                case 10:
                    object->unknown_c8();
                    break;
                case 24:
                    if (object->subtype == 367) {
                        MiniMap *const map = CHudManager::getInstance()->miniMap;
                        if (map)
                            map->registerForMapTracking(object, false);
                    }
                    break;
                }
                CleanNode(object->sceneNode);
            }
        }
        return 14;
    case 14: {
        Application::setGameLoaded(true);
        ScriptManager *const scripts = ScriptManager::getInstance();
        ScriptManager::debugOn = false;
        static bool sAlreadyLoaded = false;
        if (!sAlreadyLoaded) {
            {
                static char sStoryBuffer[0x180000];
                MemBlockScope memory("scripts", sizeof(sStoryBuffer), sStoryBuffer);
                StoryManager::getInstance()->mission->load("./Missions.gmap");
                StoryManager::getInstance()->loadReputationLevels("./ReputationLevels.array");
                scripts->loadScripts();
                scripts->loadDialogSounds();
                scripts->loadInterruptConditions();
            }
            scripts->loadProps();
            sAlreadyLoaded = true;
        }
        GameObjectManager::sGom.loadHighlights("./Highlights.array");
        Character::loadParticles();
        CameraManager::getInstance();
        BehaviorManager::getInstance()->resolveScripts();
        return 15;
    }
    case 15:
        s_bulletManager = new (GS3D_STUFF_FILE, 2145, 1) BulletTraceManager();
        s_bulletManager->setAutomaticCulling(glitch::scene::ECT_UNKNOWN_1);
        World::sWorld.GetObjectRoot()->addChild(SceneNodePtr(s_bulletManager));
        s_TrailMgr = new (GS3D_STUFF_FILE, 2148, 1) TrailMgr();
        s_TrailMgr->Init(4, 60, 0, 600, 25.0f, 0.15f);
        WantedLevelManager::getInstance();
        return 16;
    case 16: {
        if (!ScriptManager::getInstance()->isInCinematic())
            CHudManager::getInstance()->activateScreen();
        else
            CHudManager::getInstance()->deactivateScreen();
        application->SetDrawAll(true);
        Application::GetInstance()->controlManager->init();
        if (g_useTrain)
            TrainManager::getInstance()->init();
        CHudManager::getInstance()->enable();
        Camera *const camera = CameraManager::getInstance()->current;
        const vector3df farAway(3.4028235e38f, 3.4028235e38f, 3.4028235e38f);
        if (camera)
            camera->setPosition(farAway);
        return 17;
    }
    }
    return 17;
}
