// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::PostInit. Member names, virtual functions and enumerators are inferred from
// their use; unknown_ members are named after their offset.

typedef unsigned int size_t;

extern "C" char *strstr(const char *text, const char *part);
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Core/Application.cpp"

namespace boost {

template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glf {

class InputManager;

class App {
public:
    virtual ~App();

    InputManager *GetInputMgr();
    void SetAsMainThread();

private:
    unsigned char unknown_00004[96916];
};

namespace fs {
void SetAlternateDataDir(unsigned int index, const char *path);
}

}

namespace vox {
class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};
}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    int references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace video {

class CTextureManager {
public:
    class IPolicySelector {
    public:
        virtual ~IPolicySelector() {}
    };

    void setPolicySelector(IPolicySelector *selector)
    {
        if (selector != m_policySelector) {
            delete m_policySelector;
            m_policySelector = selector;
        }
    }

private:
    unsigned char unknown_00[204];
    IPolicySelector *m_policySelector;
};

class IVideoDriver {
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
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void setOption(int option, bool enabled);

    CTextureManager *getTextureManager() const { return m_textureManager; }

private:
    unsigned char unknown_04[196];
    CTextureManager *m_textureManager;
};

}

class IDevice : public IReferenceCounted {
public:
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void setResizable(bool resizable);

    video::IVideoDriver *getVideoDriver() const { return m_videoDriver; }
    void *getUnknown_2c() const { return unknown_2c; }

private:
    video::IVideoDriver *m_videoDriver;
    unsigned char unknown_0c[32];
    void *unknown_2c;
};

boost::intrusive_ptr<IDevice> createDeviceEx(glf::App *application);

namespace collada {
class CAnimationStreamingManager {
public:
    void setMemoryBudget(int size)
    {
        m_memoryBudget = size;
        checkMemoryUsage();
    }
    void checkMemoryUsage();

    static CAnimationStreamingManager *Instance;

private:
    unsigned char unknown_00[24];
    int m_memoryBudget;
};
}

}

class CustomTexturePolicySelector : public glitch::video::CTextureManager::IPolicySelector {
public:
    CustomTexturePolicySelector(glitch::video::CTextureManager *manager);
    virtual ~CustomTexturePolicySelector();

private:
    glitch::video::CTextureManager *m_manager;
};

class IUpdatable {
public:
    virtual ~IUpdatable();
};

class FileSystemGlf {
public:
    FileSystemGlf();
    virtual ~FileSystemGlf();
};

class AccelerometerGlf : public IUpdatable {
public:
    AccelerometerGlf(glf::InputManager &input);

private:
    unsigned char unknown_04[76];
};

class TouchScreenGlf : public IUpdatable {
public:
    TouchScreenGlf();

private:
    unsigned char unknown_04[468];
};

class GyroscopeBaseGlf : public IUpdatable {
public:
    GyroscopeBaseGlf(glf::InputManager &input);

private:
    unsigned char unknown_04[16];
};

class MediaPlayerAndroid {
public:
    virtual ~MediaPlayerAndroid();
};

extern bool gUseRotatedScreen;

const char *AndroidGetDeviceModel();

class Application : public glf::App {
public:
    void PostInit();
    void Init(const boost::intrusive_ptr<glitch::IDevice> &device);
    void RegisterForUpdate(IUpdatable *updatable);

    static int s_sensor_mode;

private:
    unsigned char unknown_17a98[52];
    void *unknown_17acc;
    FileSystemGlf *m_fileSystem;
    TouchScreenGlf *m_touchScreen;
    AccelerometerGlf *m_accelerometer;
    GyroscopeBaseGlf *m_gyroscope;
    MediaPlayerAndroid *m_moviePlayer;
};

// Creates the file system and the input devices, then the glitch device. Some device models
// need another orientation of the sensors.
void Application::PostInit()
{
    glf::InputManager &input = *GetInputMgr();
    m_fileSystem = new (SOURCE_FILE, 4622, 1) FileSystemGlf;
    m_accelerometer = new (SOURCE_FILE, 4623, 1) AccelerometerGlf(input);
    m_touchScreen = new (SOURCE_FILE, 4624, 1) TouchScreenGlf;
    m_gyroscope = new (SOURCE_FILE, 4625, 1) GyroscopeBaseGlf(input);
    RegisterForUpdate(m_accelerometer);
    RegisterForUpdate(m_gyroscope);
    RegisterForUpdate(m_touchScreen);
    SetAsMainThread();

    boost::intrusive_ptr<glitch::IDevice> device = glitch::createDeviceEx(this);
    unknown_17acc = device->getUnknown_2c();
    glitch::video::CTextureManager *textures = device->getVideoDriver()->getTextureManager();
    textures->setPolicySelector(new (SOURCE_FILE, 4636, 1) CustomTexturePolicySelector(textures));
    device->getVideoDriver()->setOption(1, false);

    s_sensor_mode = 1;
    if (strstr(AndroidGetDeviceModel(), "me302c") || strstr(AndroidGetDeviceModel(), "gt-p5210")
        || strstr(AndroidGetDeviceModel(), "byt_t_ffrd8") || strstr(AndroidGetDeviceModel(), "gt-p5200")
        || strstr(AndroidGetDeviceModel(), "at300se") || strstr(AndroidGetDeviceModel(), "sm-p600")
        || strstr(AndroidGetDeviceModel(), "kyy04") || strstr(AndroidGetDeviceModel(), "thinkpad tablet")
        || strstr(AndroidGetDeviceModel(), "sch-i815") || strstr(AndroidGetDeviceModel(), "a200"))
        s_sensor_mode = 2;
    else if (strstr(AndroidGetDeviceModel(), "sch-i705") || strstr(AndroidGetDeviceModel(), "gt-p3100"))
        s_sensor_mode = 3;
    else if (strstr(AndroidGetDeviceModel(), "sgpt12") || strstr(AndroidGetDeviceModel(), "sgp511")
             || strstr(AndroidGetDeviceModel(), "pixel c") || strstr(AndroidGetDeviceModel(), "sm-t530")
             || strstr(AndroidGetDeviceModel(), "pixelbook"))
        s_sensor_mode = 4;

    m_moviePlayer = new (SOURCE_FILE, 4684, 1) MediaPlayerAndroid;
    gUseRotatedScreen = true;
    glf::fs::SetAlternateDataDir(0, "../Documents");
    vox::VoxEngine::GetVoxEngine();
    Init(device);
    glitch::collada::CAnimationStreamingManager::Instance->setMemoryBudget(0x140000);
    device->setResizable(true);
}
