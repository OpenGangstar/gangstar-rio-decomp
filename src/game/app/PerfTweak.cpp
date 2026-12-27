// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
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
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
} }

namespace std {
template <class T, class Allocator> class vector {
public:
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *capacityEnd;
};
}

template <class T> class GameAllocator;

namespace Structs {
struct ALodOverride;
}

// One of the performance profiles that the phone can use.
struct PhonePerf {
    unsigned char unknown_000[76];
    int civilianDespawnRadius;
    unsigned char unknown_050[4];
    bool enableStreamingClearOnSuspend;
    unsigned char unknown_055[7];
    int farPlaneHighResDist;
    int farPlaneLowResDist;
    float frameBufferScale;
    unsigned char unknown_068[4];
    int hiResMipMapToSkip;
    unsigned char unknown_070[4];
    int loResMipMapToSkip;
    std::vector<Structs::ALodOverride, GameAllocator<Structs::ALodOverride> > lodOverrides;
    int maxFemalePedestrianPreloadedInstances;
    int maxMalePedestrianPreloadedInstances;
    int maxSpawn;
    int maxSpawnCivilians;
    int maxSpawnParkedVehicles;
    int maxSpawnVehicles;
    int maxVehicleInstances;
    unsigned char unknown_0a0[44];
    int snipingViewRangeMod;
    float streamingLookAheadFactor;
    int farPlaneDistance;
    float streamingReduxMinRadiusFactor;
    int streamingReduxSpeed1;
    int streamingReduxSpeed2;
    int fogEndDistance; // name uncertain
    int streamingTexMemThreshold1;
    int streamingTexMemThreshold2;
    unsigned char unknown_0f0[16];
    float transparentFadeDist1;
    float transparentFadeDist2;
    bool useBillboardOptim;
    bool useHDCarShaders;
    bool useHDWaterShaders;
    unsigned char unknown_10b[2];
    bool usePostEffects;
    bool useRenderTarget;
    bool useWaterFade;
    unsigned char unknown_110[4];
    int vehicleDespawnRadius;
    float waterFadeRange;
    float waveFadeDist1;
    float waveFadeDist2;
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class GameObjectManager {
public:
    void OverrideLodDesc(const std::vector<Structs::ALodOverride, GameAllocator<Structs::ALodOverride> > &overrides);

    static GameObjectManager sGom;
};

class NPCRoundRobinManager {
public:
    static NPCRoundRobinManager *getInstance();
    void UpdateProperties();
};

class GS3DStuff {
public:
    static void UpdateWaterShaders();
    static void UpdateSpecFactors();
};

class DayTime {
public:
    static DayTime *Get();
    void UpdateLightZone();
};

class Application {
public:
    void InitRenderTarget();

    static Application *s_application;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void InitPostEffect();

    unsigned char unknown_00[144];
    void *postEffect; // name uncertain
};

extern "C" int sprintf(char *buffer, const char *format, ...);

float GetHiResFarPlaneDistance();

extern PhonePerf *gPhonePerf;
extern std::vector<PhonePerf, GameAllocator<PhonePerf> > gPerfProfiles;
extern void *g_colorTex;
extern bool g_updateVehicleMaterials;

class PerfTweak : public glitch::debugger::CTweakable {
public:
    __attribute__((used)) virtual ~PerfTweak() {}
    virtual void onSetValue(const std::string &name);
    void registerValues();

private:
    template <class T> void registerWithRange(const char *name, T &value, int minimum, int maximum)
    {
        char range[64];
        sprintf(range, "[%d,%d]", minimum, maximum);
        registerVariable(name, value);
        setRangeDesc(name, range, "");
    }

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

void PerfTweak::registerValues()
{
    registerVariable("snipingViewRangeMod", gPhonePerf->snipingViewRangeMod);
    registerWithRange("farPlaneHighResDist", gPhonePerf->farPlaneHighResDist, 0, 100000);
    registerWithRange("farPlaneLowResDist", gPhonePerf->farPlaneLowResDist, 0, 200000);
    registerWithRange("maxSpawnVehicles", gPhonePerf->maxSpawnVehicles, 0, 100);
    registerWithRange("maxSpawnCivilians", gPhonePerf->maxSpawnCivilians, 0, 100);
    registerWithRange("maxSpawnParkedVehicles", gPhonePerf->maxSpawnParkedVehicles, 0, 100);
    registerWithRange("maxSpawn", gPhonePerf->maxSpawn, 0, 100);
    registerWithRange("maxVehicleInstances", gPhonePerf->maxVehicleInstances, 0, 100);
    registerVariable("useRenderTarget", gPhonePerf->useRenderTarget);
    registerVariable("useHDCarShaders", gPhonePerf->useHDCarShaders);
    registerVariable("useHDWaterShaders", gPhonePerf->useHDWaterShaders);
    registerVariable("usePostEffects", gPhonePerf->usePostEffects);
    registerVariable("enableStreamingClearOnSuspend", gPhonePerf->enableStreamingClearOnSuspend);
    registerVariable("frameBufferScale", gPhonePerf->frameBufferScale);
    registerVariable("vehicleDespawnRadius", gPhonePerf->vehicleDespawnRadius);
    registerVariable("civilianDespawnRadius", gPhonePerf->civilianDespawnRadius);
    registerWithRange("loResMipMapToSkip", gPhonePerf->loResMipMapToSkip, 0, 10);
    registerWithRange("hiResMipMapToSkip", gPhonePerf->hiResMipMapToSkip, 0, 10);
    registerWithRange("maxFemalePedestrianPreloadedInstances", gPhonePerf->maxFemalePedestrianPreloadedInstances, 0, 30);
    registerWithRange("maxMalePedestrianPreloadedInstances", gPhonePerf->maxMalePedestrianPreloadedInstances, 0, 30);
    registerWithRange("streamingLookAheadFactor", gPhonePerf->streamingLookAheadFactor, 0, 1000);
    registerWithRange("streamingReduxMinRadiusFactor", gPhonePerf->streamingReduxMinRadiusFactor, 0, 1);
    registerWithRange("streamingReduxSpeed1", gPhonePerf->streamingReduxSpeed1, 0, 50);
    registerWithRange("streamingReduxSpeed2", gPhonePerf->streamingReduxSpeed2, 0, 50);
    registerVariable("useBillboardOptim", gPhonePerf->useBillboardOptim);
    registerWithRange("transparentFadeDist1", gPhonePerf->transparentFadeDist1, 0, 1);
    registerWithRange("transparentFadeDist2", gPhonePerf->transparentFadeDist2, 0, 1);
    registerWithRange("waveFadeDist1", gPhonePerf->waveFadeDist1, 0, 1);
    registerWithRange("waveFadeDist2", gPhonePerf->waveFadeDist2, 0, 1);
    registerWithRange("waterFadeRange", gPhonePerf->waterFadeRange, 0, 1);
    registerVariable("useWaterFade", gPhonePerf->useWaterFade);
    registerVariable("streamingTexMemThreshold1", gPhonePerf->streamingTexMemThreshold1);
    registerVariable("streamingTexMemThreshold2", gPhonePerf->streamingTexMemThreshold2);
}
