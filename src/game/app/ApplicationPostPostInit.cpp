// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::PostPostInit. Member names, virtual functions and the class of the device
// services are inferred from their use; unknown_ members are named after their offset.

#define GAME_INLINE_STRING_RELEASE
#include "../core/LibraryContainers.h"

extern "C" {
char *strstr(const char *text, const char *part);
int strcmp(const char *left, const char *right);
void srand48(long seed);
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Core/Application.cpp"

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {

class IReferenceCountedBase {
public:
    int references;
};

// The counter follows the virtual table.
class IReferenceCountedVirtual {
public:
    virtual ~IReferenceCountedVirtual();
    virtual void onDelete();
};

class IReferenceCounted : public IReferenceCountedVirtual, public IReferenceCountedBase {
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    intrusive_ptr &operator=(T *object)
    {
        intrusive_ptr(object).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }
    T *operator->() const;

private:
    T *px;
};

}

namespace glitch {

namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X, Y, Z;
};
}

namespace video {

class ITexture : public IReferenceCounted {
};

class IRenderTarget : public IReferenceCounted {
};

class IVideoDriver : public IReferenceCounted {
public:
    bool canUseRenderTarget() const { return (m_features & 1) != 0; }

private:
    unsigned char unknown_08[120];
    unsigned int m_features;
};

}

namespace io {
class IFileSystem : public IReferenceCounted {
public:
    virtual void unknown_v00c(); virtual void unknown_v010();
    virtual void unknown_v014(); virtual void unknown_v018(); virtual void unknown_v01c();
    virtual bool addFolderFileArchive(const char *path, bool ignoreCase, bool ignorePaths);
};
}

namespace gui {
class ICursorControl : public IReferenceCounted {
};
class IGUIEnvironment : public IReferenceCounted {
};
}

class ITimer {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual unsigned int getTime();
};

namespace scene {

class IMeshCache : public IReferenceCounted {
};
class ISceneNode;

}

}

namespace boost {
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::IRenderTarget> &
intrusive_ptr<glitch::video::IRenderTarget>::operator=(glitch::video::IRenderTarget *object);
template <>
intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(glitch::scene::ISceneNode *object);
template <>
intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
}

namespace glitch {

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
};

class ICameraSceneNode : public ISceneNode {
};

class CCameraSceneNode : public ICameraSceneNode {
public:
    CCameraSceneNode(int id, const core::vector3d<float> &position, const core::vector3d<float> &target,
                     bool addToManager);

private:
    unsigned char unknown_004[860];
};

class CSceneManager {
public:
    void setActiveCamera(const boost::intrusive_ptr<ICameraSceneNode> &camera);
    const boost::intrusive_ptr<ISceneNode> &getRootSceneNode() const { return m_root; }

private:
    int unknown_00;
    boost::intrusive_ptr<ISceneNode> m_root;
};

}

class IDevice {
public:
    unsigned char unknown_00[16];
    gui::IGUIEnvironment *guiEnvironment;
    unsigned char unknown_14[8];
    ITimer *timer;
    gui::ICursorControl *cursorControl;
    unsigned char unknown_24[8];
    io::IFileSystem *fileSystem;
};

}

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    CCustomSceneManager(const boost::intrusive_ptr<glitch::video::IVideoDriver> &driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem> &fileSystem,
                        const boost::intrusive_ptr<glitch::gui::ICursorControl> &cursorControl,
                        const boost::intrusive_ptr<glitch::scene::IMeshCache> &meshCache,
                        const boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &guiEnvironment);

private:
    unsigned char unknown_008[368];
};

namespace glf {

class App {
public:
    virtual ~App();

private:
    unsigned char unknown_00004[96916];
};

void AndroidgetLangIngame(int language);

}

class IUpdatable {
public:
    virtual ~IUpdatable();
};

class IDrawable {
public:
    virtual ~IDrawable();
};

class StateMachine : public IUpdatable, public IDrawable {
};

class EventManager : public IUpdatable {
public:
    static EventManager *getInstance();
};

class CHudManager : public IUpdatable {
public:
    static CHudManager *getInstance();
    void load();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void setup();
    void loadChapterStartupScriptIDs();
};

class StoryManager {
public:
    static void setup();
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void load(const char *path);
    void init();

private:
    int unknown_00;
};

class StringManager {
public:
    static int GetLanguagePackId(const String &languages, bool exact);
    // The ignored results are visible in the order of the instructions in PostPostInit.
    bool loadPack(unsigned int pack);
    bool switchPack(unsigned int pack);
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    int getTextureFormat() const { return m_textureFormat; }

private:
    unsigned char unknown_00[208];
    int m_textureFormat;
};

struct PhonePerf {
    unsigned char unknown_000[270];
    bool useRenderTarget;
};

extern PhonePerf *gPhonePerf;
extern bool gIsSamSungS4;
extern boost::intrusive_ptr<glitch::video::ITexture> g_colorTex[2];
extern boost::intrusive_ptr<glitch::video::IRenderTarget> g_target[2];

// Name unknown.
class DepthBuffer : public glitch::IReferenceCounted {
};
extern boost::intrusive_ptr<DepthBuffer> g_depthBuffer[2];

String GetPreferredLanguages();
const char *AndroidGetDeviceModel();
const char *AndroidGetPhoneManufacturer();
glitch::video::IVideoDriver *GetVideoDriver();
void AddZipFileArchives(glitch::io::IFileSystem *fileSystem);

class Application : public glf::App {
public:
    void PostPostInit(const boost::intrusive_ptr<glitch::IDevice> &device);
    void InitRenderTarget();
    void RegisterForUpdate(IUpdatable *updatable);
    void RegisterForDrawingInScene(IDrawable *drawable);

    static CCustomSceneManager *s_sceneManagerMenu;
    static glitch::scene::CCameraSceneNode *s_sceneManagerMenuCamera;

private:
    unsigned char unknown_17a98[36];
    glitch::IDevice *m_device;
    unsigned char unknown_17ac0[36];
    StateMachine *m_stateMachine;
    StringManager *m_strings;
    unsigned char unknown_17aec[24];
    int unknown_17b04;
    unsigned int m_lastUpdateTime;
};

void Application::PostPostInit(const boost::intrusive_ptr<glitch::IDevice> &)
{
    const String languages = GetPreferredLanguages();
    const int language = StringManager::GetLanguagePackId(languages, false);
    glf::AndroidgetLangIngame(language);
    m_strings->loadPack(language);
    m_strings->switchPack(language);

    // The shaders depend on the texture format and on the device.
    glitch::io::IFileSystem *fileSystem = m_device->fileSystem;
    if (strcmp(AndroidGetDeviceModel(), "saltbay") == 0) {
        m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shaderssaltbay", true, false);
    } else if (CStreamTextureManager::Get()->getTextureFormat() == 3) {
        if (gIsSamSungS4)
            m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shadersi9505", true, false);
        else if (strstr(AndroidGetDeviceModel(), "i9300") || gIsSamSungS4)
            m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shadersi9300", true, false);
        else
            m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shadersEtc", true, false);
    } else if (CStreamTextureManager::Get()->getTextureFormat() == 1) {
        const char *manufacturer = AndroidGetPhoneManufacturer();
        if (strcmp(manufacturer, "samsung") == 0) {
            if (gIsSamSungS4)
                m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shadersi9500", true, false);
            else if (strstr(AndroidGetDeviceModel(), "gt-p1000"))
                m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shadersP1000", true, false);
            else
                m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shadersi9000", true, false);
        } else if (strcmp(manufacturer, "motorola") == 0) {
            m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shadersDroidX", true, false);
        } else {
            m_device->fileSystem->addFolderFileArchive("_packRes/shaders/shadersMid", true, false);
        }
    }
    AddZipFileArchives(fileSystem);

    CHudManager::getInstance()->load();
    ScriptManager::getInstance()->setup();
    RegisterForUpdate(EventManager::getInstance());
    RegisterForUpdate(CHudManager::getInstance());
    RegisterForDrawingInScene(m_stateMachine);
    m_lastUpdateTime = m_device->timer->getTime();
    srand48(m_lastUpdateTime);
    unknown_17b04 = 20;
    AchievementManager *achievements = AchievementManager::getInstance();
    achievements->load("./Achievements.gmap");
    achievements->init();
    ScriptManager::getInstance()->loadChapterStartupScriptIDs();
    StoryManager::setup();

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    if (gPhonePerf->useRenderTarget && driver->canUseRenderTarget()) {
        InitRenderTarget();
    } else {
        g_colorTex[0] = 0;
        g_colorTex[1] = 0;
        g_target[0] = 0;
        g_target[1] = 0;
        g_depthBuffer[0] = 0;
        g_depthBuffer[1] = 0;
    }

    if (s_sceneManagerMenu)
        return;
    s_sceneManagerMenu = new (SOURCE_FILE, 1963, 1)
        CCustomSceneManager(GetVideoDriver(), m_device->fileSystem, m_device->cursorControl, 0,
                            m_device->guiEnvironment);
    s_sceneManagerMenuCamera = new (SOURCE_FILE, 1964, 1)
        glitch::scene::CCameraSceneNode(0, glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f),
                                        glitch::core::vector3d<float>(0.0f, 0.0f, 100.0f), false);
    s_sceneManagerMenu->getRootSceneNode()->addChild(s_sceneManagerMenuCamera);
    s_sceneManagerMenu->setActiveCamera(s_sceneManagerMenuCamera);
}
