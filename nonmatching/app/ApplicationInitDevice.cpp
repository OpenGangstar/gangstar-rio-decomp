// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// FLAGS: --param inline-unit-growth=0 --param large-unit-insns=1324
//
// Application::Init for the device, apart from Application.cpp because AddEvent is expanded in it.
// Member names are inferred from use; unknown_ members are named after their offset.
//
// Not matching: 1334 words against 1365. Known differences:
// - Retail expands _M_dispose for three of the temporary strings of the event (stack slots 1004, 1024
//   and 1032) and calls it for the others. GCC breaks the tie between equal calls by their order in its
//   queue, and here the ones it expands are others. The two limits above are fitted to come closest.
//   Marking other inline functions used moves the choice, but the retail one was not found.
//   Putting copies of the AddEvent calls of suspendGame, resumeGame and OnEventDisplay in the same file
//   changes the choice too, again without giving the retail one.
//   Round 6: with the string temporaries of PostPostInit, suspendGame and resumeGame in the same file GCC
//   still expands neighbouring temporaries in one run, never the separate three that retail has.
//   Round 7: which of the equal calls GCC expands depends on the other functions in the file. With suspendGame,
//   resumeGame, OnEventDisplay, RegisterForUpdate, RegisterForDrawingOnHUD, RegisterForDrawingInScene and
//   UnRegisterForDrawingOnHUD in one file, large-unit-insns=5637 and an explicit instance of ~basic_string(), Init has
//   5460 bytes and no different instruction. It still does not match: the instance defines ~basic_string() in the
//   file, and its code differs from the library's at 0xc6ec74, which also breaks the three functions that match now.
//   Without the instance the retail choice was not found. That grouping comes from random searches of about 900
//   variants, far past the limit of attempts, so it is no evidence for the original contents of the file.
//   Round 8, two attempts, both with that grouping, "extern template" for the string and the functions in the order of
//   their retail addresses; the other functions of the file match in both.
//   (1) The string members in the library's words (_M_rep through _M_data, __exchange_and_add_dispatch), limit 5630: 5460
//   bytes, 26 words differ from +0xe90. Of the 11 string destructors GCC expands numbers 2, 3 and 4, retail 3, 4 and 6.
//   (2) With UnRegisterForUpdate, UnRegisterForDrawingInScene, RegisterForIrrlichtEvents and UnRegisterForIrrlichtEvents
//   added, limit 5710: 5464 bytes, numbers 10, 1 and 2.
//   So the choice follows from the number of entries in the inliner's queue, where equal calls are tied, and not from
//   the form of the calls. The limit for a group can be calculated from "N insns turned to M insns" and the "net change"
//   lines of -fdump-ipa-inline-details.
//   Round 10: read again, no new form. All string destructors have priority 1400 in the inliner's queue; the first
//   place goes to the instance of ~basic_string() itself, so only the order of equal entries is left to explain.
// Sections, in the order of the code:
//   device, folders, colour matrix ........... exact
//   driver options, screen size, files ....... exact
//   event: temporaries, find, 20 values ...... exact
//   event: CollectedEvent, "batchable" ....... same shape; retail keeps the GOT offset of _S_empty_rep in r9
//   event: log values ........................ same shape, other registers and stack slots for that reason
//   event: queue, release of temporaries ..... different: the three expanded _M_dispose
//   save game, managers, sound, end .......... exact but for registers and the place of the constant pool
//
// g_ColorMatrix is volatile because only that gives the retail copy through s15 alone.

#define APPLICATION_INLINE_STRING_RELEASE
#include "../../src/game/app/ApplicationTracking.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" char *strstr(const char *text, const char *part);

void *CustomAlloc(size_t size, const char *file, int line, int kind);

inline void *operator new(size_t size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace glitch {

int atomicAdd(int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    void grab() const { atomicAdd(&m_references, 1); }

private:
    mutable int m_references;
};

void intrusive_ptr_release(const IReferenceCounted *object);
inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }

enum E_LOG_LEVEL { ELL_WARNING = 2 };

namespace os {
class Printer {
public:
    static void setLogLevel(E_LOG_LEVEL level);
};
}

namespace task {
class CCpuTaskHandler {
public:
    static void init(int threads, int stackSize);
};
}

namespace core {

template <class T>
struct vector3d {
    vector3d(T x_, T y_, T z_) : X(x_), Y(y_), Z(z_) {}

    T X;
    T Y;
    T Z;
};

template <class T>
class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    CMatrix4 &makeIdentity();
    T &operator[](int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }
    void setTranslation(const vector3d<T> &translation)
    {
        M[12] = translation.X;
        M[13] = translation.Y;
        M[14] = translation.Z;
        definitelyIdentityMatrix = false;
    }

    T M[16];
    bool definitelyIdentityMatrix;
};

}

namespace video {

enum E_VIDEO_DRIVER_FEATURE { EVDF_2 = 2 };

class CGlobalMaterialParameterManager;

namespace detail {
namespace globalmaterialparametermanager {
class SEmptyBase;
}

template <class Manager, class Base>
class IMaterialParameters {
public:
    bool setParameter(unsigned short id, unsigned int index, const core::CMatrix4<float> &value);
};
}

typedef detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                    detail::globalmaterialparametermanager::SEmptyBase> GlobalParameters;

class IVideoDriver : public IReferenceCounted {
public:
    virtual void unknown_v008(); virtual void unknown_v00c(); virtual void unknown_v010();
    virtual void unknown_v014(); virtual void unknown_v018(); virtual void unknown_v01c();
    virtual void unknown_v020(); virtual void unknown_v024(); virtual void unknown_v028();
    virtual void unknown_v02c(); virtual void unknown_v030(); virtual void unknown_v034();
    virtual void unknown_v038(); virtual void unknown_v03c(); virtual void unknown_v040();
    virtual void unknown_v044(); virtual void unknown_v048(); virtual void unknown_v04c();
    virtual void unknown_v050(); virtual void unknown_v054(); virtual void unknown_v058();
    virtual void unknown_v05c(); virtual void unknown_v060(); virtual void unknown_v064();
    virtual void unknown_v068(); virtual void unknown_v06c(); virtual void unknown_v070();
    virtual void unknown_v074(); virtual void unknown_v078(); virtual void unknown_v07c();
    virtual void unknown_v080();
    virtual void setOption(int option, bool enabled);

    void disableFeature(E_VIDEO_DRIVER_FEATURE feature);

    unsigned char unknown_008[200];
    GlobalParameters *m_globalParameters;
    unsigned char unknown_0d4[80];
    unsigned short m_colorMatrixParameter;
};

}

class ITimer {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual unsigned int getTime();
};

class IDevice : public IReferenceCounted {
public:
    bool run();
    video::IVideoDriver *getVideoDriver() const { return m_videoDriver; }
    ITimer *getTimer() const { return m_timer; }

private:
    video::IVideoDriver *m_videoDriver;
    unsigned char unknown_0c[16];
    ITimer *m_timer;
};

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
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
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }
    T *get() const { return px; }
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

enum Orientation { ORIENTATION_UNKNOWN = 0 };

class App {
public:
    virtual ~App();

    Orientation GetOrientation() const;

private:
    unsigned char unknown_00004[96916];
};

template <class T>
class Singleton {
public:
    static T *GetInstance();
};

}

namespace vox {

class CustomFileSystemInterface {
public:
    CustomFileSystemInterface();

private:
    unsigned char unknown_00[32];
};

class VoxEngine {
public:
    virtual void unknown_v000(); virtual void unknown_v004();
    virtual void unknown_v008();

    static VoxEngine &GetVoxEngine();
};

}

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();

private:
    bool m_isOpen;
};

class ResStream : public Stream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_08[1048];
};

class DataStream : public Stream {
public:
    enum endian { LITTLE, BIG };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}

private:
    Stream *m_stream;
    int unknown_0c;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void LoadValueFromFile(const char *name, int &first, int &second);

private:
    int unknown_00[2];
};

class CControlManager {
public:
    CControlManager();

private:
    unsigned char unknown_00[48];
};

enum Language { LANGUAGE_0 };

class StringManager {
public:
    StringManager();
    static Language Str2Lang(const char *name);

private:
    unsigned char unknown_00[32];
};

class ShopItemManager {
public:
    ShopItemManager();

private:
    unsigned char unknown_00[128];
};

class ShopManager {
public:
    ShopManager();

private:
    unsigned char unknown_00[20];
};

class InGameAppStore {
public:
    InGameAppStore();

private:
    unsigned char unknown_00[28];
};

class GameDataFilesMgr {
public:
    bool init();
};

class StateBase {
public:
    virtual ~StateBase();
};

class GSSpaceCheckAtStartup : public StateBase {
public:
    GSSpaceCheckAtStartup();

private:
    unsigned char unknown_04[20];
};

class StateMachine {
public:
    static StateMachine *getInstance();

    template <class T>
    void switchState()
    {
        _switchState(new ("../../sources_spec/StateMachine/StateMachine.h", 89) T);
    }

private:
    void _switchState(StateBase *state);
};

class ASprite {
public:
    static glitch::core::CMatrix4<float> s_global_transform;
};

struct DeviceInfo {
    std::string model;
    std::string unknown_04;
    std::string unknown_08;
    std::string languages;
    std::string firmware;
};

DeviceInfo RetrieveDeviceInfo();
int AndroidIsPowerAConnected();
void androidGetVersion(char *version);
const char *AndroidGetDeviceModel();
glitch::video::IVideoDriver *GetVideoDriver();

extern volatile float g_ColorMatrix[16];
extern int i_HScreen;
extern unsigned int g_trakingRespectLevel;
extern unsigned int timeStartGame;
extern const char *gOverrideLang;
extern Language gLang;
extern int g_frameLimiter;

class Application : public glf::App {
public:
    void Init(const boost::intrusive_ptr<glitch::IDevice> &device);
    void setPowerAConnected(int connected);
    void SetupFolders(const boost::intrusive_ptr<glitch::IDevice> &device);
    int LoadProfile(const char *name);
    void GetScreenDimensions(int &width, int &height) const;
    char *loadXML(const char *name, int &size);
    void PostPostInit(const boost::intrusive_ptr<glitch::IDevice> &device);
    void SetGameOrientation(int orientation);

    static Application *s_application;

private:
    bool m_dataFilesReady;
    unsigned char unknown_17a99[35];
    boost::intrusive_ptr<glitch::IDevice> m_device;
    unsigned char unknown_17ac0[36];
    StateMachine *m_stateMachine;
    StringManager *m_stringManager;
    ShopItemManager *m_shopItemManager;
    ShopManager *m_shopManager;
    CControlManager *m_controlManager;
    unsigned char unknown_17af8[4];
    InGameAppStore *m_appStore;
};

#define APPLICATION_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Core/Application.cpp"

// Reports the start of the game with the description of the device.
template <class T0, class T1, class T2, class T3, class T4>
inline void addEvent(glot::TrackingManager *manager, int event, T0 a0, T1 a1, T2 a2, T3 a3, T4 a4)
{
    manager->AddEvent(event, glot::eventPriorityNormal, a0, a1, a2, a3, a4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0);
}

void Application::Init(const boost::intrusive_ptr<glitch::IDevice> &device)
{
    setPowerAConnected(AndroidIsPowerAConnected());
    m_device = device;
    m_device->run();
    SetupFolders(device);

    glitch::core::CMatrix4<float> colorMatrix;
    switch (LoadProfile("cc.conf")) {
    case 0:
        break;
    default: {
        colorMatrix[12] = g_ColorMatrix[12];
        colorMatrix[0] = g_ColorMatrix[0];
        colorMatrix[1] = g_ColorMatrix[1];
        colorMatrix[2] = g_ColorMatrix[2];
        colorMatrix[3] = g_ColorMatrix[3];
        colorMatrix[5] = g_ColorMatrix[5];
        colorMatrix[6] = g_ColorMatrix[6];
        colorMatrix[7] = g_ColorMatrix[7];
        colorMatrix[4] = g_ColorMatrix[4];
        colorMatrix[9] = g_ColorMatrix[9];
        colorMatrix[10] = g_ColorMatrix[10];
        colorMatrix[11] = g_ColorMatrix[11];
        colorMatrix[8] = g_ColorMatrix[8];
        colorMatrix[13] = g_ColorMatrix[13];
        colorMatrix[14] = g_ColorMatrix[14];
        colorMatrix[15] = g_ColorMatrix[15];
        glitch::video::IVideoDriver *driver = m_device.get()->getVideoDriver();
        driver->m_globalParameters->setParameter(driver->m_colorMatrixParameter, 0, colorMatrix);
    }
    }

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->disableFeature(glitch::video::EVDF_2);
    driver->setOption(1, true);

    int width;
    int height;
    GetScreenDimensions(width, height);
    i_HScreen = height < width ? height : width;

    ResStream versionFile("version.txt", 1);
    DataStream versionStream(versionFile, DataStream::LITTLE);
    char version[32];
    androidGetVersion(version);
    int eventsSize = 0;
    char *events = loadXML("eventParameters.xml", eventsSize);
    new glot::TrackingManager(version, 27118, glot::trackingServerConfig1, events, eventsSize);

    DeviceInfo deviceInfo = RetrieveDeviceInfo();
    addEvent(glot::TrackingManager::GetInstance(), 48435, deviceInfo.model, deviceInfo.firmware, 56563,
        deviceInfo.languages, g_trakingRespectLevel);

    SaveGame save;
    int firstValue;
    int secondValue;
    save.LoadValueFromFile(SaveGame::GetDefaultFilename(), firstValue, secondValue);
    timeStartGame = m_device.get()->getTimer()->getTime();
    if (firstValue == 0)
        firstValue = 25000;
    if (secondValue == -1)
        secondValue = 0;

    m_controlManager = new (APPLICATION_SOURCE, 1687) CControlManager;
    m_stateMachine = StateMachine::getInstance();
    m_stringManager = new (APPLICATION_SOURCE, 1689) StringManager;
    m_shopItemManager = new (APPLICATION_SOURCE, 1690) ShopItemManager;
    m_shopManager = new (APPLICATION_SOURCE, 1691) ShopManager;
    m_device.get()->getTimer()->getTime();
    if (gOverrideLang)
        gLang = StringManager::Str2Lang(gOverrideLang);
    m_appStore = new (APPLICATION_SOURCE, 1698) InGameAppStore;
    new (APPLICATION_SOURCE, 1700) vox::CustomFileSystemInterface;
    vox::VoxEngine::GetVoxEngine().unknown_v008();
    m_dataFilesReady = glf::Singleton<GameDataFilesMgr>::GetInstance()->init();
    PostPostInit(device);
    glitch::os::Printer::setLogLevel(glitch::ELL_WARNING);

    glitch::core::CMatrix4<float> transform;
    transform.setTranslation(glitch::core::vector3d<float>(-0.375f, -0.375f, 0.0f));
    ASprite::s_global_transform = transform;
    glitch::task::CCpuTaskHandler::init(1, 0xc000);
    if (strstr(AndroidGetDeviceModel(), "gt-p5210") || strstr(AndroidGetDeviceModel(), "redhookbay")
        || strstr(AndroidGetDeviceModel(), "gt-p5200"))
        g_frameLimiter = 20;
    SetGameOrientation(s_application->GetOrientation());
    m_stateMachine->switchState<GSSpaceCheckAtStartup>();
}
