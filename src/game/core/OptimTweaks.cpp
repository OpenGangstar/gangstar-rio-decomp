// FLAGS: -fno-strict-aliasing -fsigned-char
#include <stddef.h>

void *CustomAlloc(unsigned int size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {
template <class T> struct char_traits;
template <class T> class allocator;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string &operator=(const T *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &assign(const T *text, unsigned int length);
    int compare(const T *text) const;
private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

inline bool operator==(const string &left, const char *right)
{
    return left.compare(right) == 0;
}
}

namespace glitch {
class IDevice;
}

namespace glf {
class App {
public:
    void EnableProfilerEvents(bool enable);
};

namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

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

namespace glitch { namespace debugger {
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
    void setRangeDesc(const char *name, const char *range, const char *unit);

    void *instance;
};
} }

class Application : public glf::App {
public:
    static Application *s_application;
};

extern bool g_useProfilerScope;

extern bool g_enableDraw2D;
extern bool g_enableViewportConfig;
extern int g_viewportConfigIdx;
extern bool g_sleepLittle;
extern int gMainThreadSleepEveryFrame;
extern bool gUseSpawn;
extern bool gRandomEncounterEnabled;
extern bool gEnableAi;
extern bool gEnableVehicles;
extern bool gEnableEnvironment;
extern bool gCullParticles;
extern bool gUseTexStreaming;
extern bool g_drawSkyBoxTexture;
extern bool g_drawSkyBoxSun;
extern bool g_drawSkyBoxMoon;
extern bool g_createCollisions;
extern int gRegisterSceneNodeResetDelay;
extern int gRegisterLowResSceneNodeResetDelay;
extern int gStreamedTextureCommitDelay;
extern bool gUseSounds;
extern bool gTweakEnableShadow;
extern bool g_useTrain;
extern bool gDisplayLowRes;
extern bool gDrawWaterNear;
extern bool gDrawWaterFar;
extern bool gDrawSkybox;
extern int g_renderTargetWidth;
extern int g_renderTargetHeight;
extern bool gUseDraw2dOptim;
extern bool gFastSunOcclusion;
extern bool g_MatrixPerfTest;
extern int g_MatrixPerfTestCount;
extern bool g_saveJumpSuccess;

class OptimTweaks : public glitch::debugger::CTweakable {
public:
    static OptimTweaks *Create(glitch::IDevice *device);
    __attribute__((noinline)) OptimTweaks(glitch::IDevice *device);
    __attribute__((used)) virtual ~OptimTweaks() {}
    virtual void onSetValue(const std::string &name);
};

OptimTweaks *OptimTweaks::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1102, 1) OptimTweaks(device);
}

OptimTweaks::OptimTweaks(glitch::IDevice *device) : CTweakable(device)
{
    instanceName = "Optims";
    registerVariable("enable 2D", g_enableDraw2D);
    registerVariable("enableViewportConfig", g_enableViewportConfig);
    registerVariable("viewportConfigIdx", g_viewportConfigIdx);
    setRangeDesc("viewportConfigIdx", "[0,3]", "");
    registerVariable("sleepLittle", g_sleepLittle);
    registerVariable("gMainThreadSleepEveryFrame", gMainThreadSleepEveryFrame);
    registerVariable("useSpawn", gUseSpawn);
    registerVariable("Random encounter", gRandomEncounterEnabled);
    registerVariable("enableAi", gEnableAi);
    registerVariable("Enable Vehicles", gEnableVehicles);
    registerVariable("Enable Environment", gEnableEnvironment);
    registerVariable("cull character particles", gCullParticles);
    registerVariable("useTexStreaming", gUseTexStreaming);
    registerVariable("draw skybox texture", g_drawSkyBoxTexture);
    registerVariable("draw skybox sun", g_drawSkyBoxSun);
    registerVariable("draw skybox moon", g_drawSkyBoxMoon);
    registerVariable("create collisions", g_createCollisions);
    registerVariable("gRegisterSceneNodeResetDelay", gRegisterSceneNodeResetDelay);
    registerVariable("gRegisterLowResSceneNodeResetDelay", gRegisterLowResSceneNodeResetDelay);
    registerVariable("gStreamedTextureCommitDelay", gStreamedTextureCommitDelay);
    registerVariable("useSounds", gUseSounds);
    registerVariable("gTweakEnableShadow", gTweakEnableShadow);
    registerVariable("useTrain", g_useTrain);
    registerVariable("displayLowRes", gDisplayLowRes);
    registerVariable("drawWaterNear", gDrawWaterNear);
    registerVariable("drawWaterFar", gDrawWaterFar);
    registerVariable("gDrawSkybox", gDrawSkybox);
    registerVariable("RenderTargetWidth", g_renderTargetWidth);
    setRangeDesc("RenderTargetWidth", "[256,1024]", "");
    registerVariable("RenderTargetHeight", g_renderTargetHeight);
    setRangeDesc("RenderTargetHeight", "[256,768]", "");
    registerVariable("gUseDraw2dOptim", gUseDraw2dOptim);
    registerVariable("fast sun occlusion", gFastSunOcclusion);
    registerVariable("g_MatrixPerfTest", g_MatrixPerfTest);
    registerVariable("g_MatrixPerfTestCount", g_MatrixPerfTestCount);
    setRangeDesc("g_MatrixPerfTestCount", "[1,100000]", "");
    registerVariable("g_saveJumpSuccess", g_saveJumpSuccess);
}

void OptimTweaks::onSetValue(const std::string &name)
{
    if (name == "profile")
        Application::s_application->EnableProfilerEvents(g_useProfilerScope);
}
