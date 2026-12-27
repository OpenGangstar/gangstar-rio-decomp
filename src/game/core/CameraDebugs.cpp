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

private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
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

extern bool gDisableCameraSwitch;
extern bool gDisableCameraUpdate;
extern bool g_cameraSmoothHardlocking;
extern float g_cameraSmoothHardlockingSwitchTime;
extern float g_cameraSmoothHardlockingFreelookTime;
extern float g_cameraDistance;
extern float g_cameraElevation;
extern float g_lookAtHeight;
extern float g_lookAtDepth;
extern float g_minCameraAngle;
extern float g_maxCameraAngle;
extern bool g_debugLookAt;
extern bool g_lockFreelook;
extern int g_cameraKeyboardPanSpeed;
extern bool g_invertHorizontal;
extern bool g_invertVertical;
extern float g_horizontalFactor;
extern float g_verticalFactor;
extern float g_wobbleFactor;
extern float g_inertiaFactor;
extern float g_recoilReturnInertiaFactor;
extern float g_recoilReturnCutoff;
extern float g_recoilX;
extern float g_recoilReturnRatioX;
extern float g_recoilY;
extern float g_recoilReturnRatioY;

class CameraDebugs : public glitch::debugger::CTweakable {
public:
    static CameraDebugs *Create(glitch::IDevice *device);
    __attribute__((noinline)) CameraDebugs(glitch::IDevice *device);
    __attribute__((used)) virtual ~CameraDebugs() {}

};

CameraDebugs *CameraDebugs::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1198, 1) CameraDebugs(device);
}

CameraDebugs::CameraDebugs(glitch::IDevice *device) : CTweakable(device)
{
    instanceName = "Camera";
    pushGroup("Camera");
    registerVariable("Disable camera switch", gDisableCameraSwitch);
    registerVariable("Disable camera update", gDisableCameraUpdate);
    pushGroup("Hardlock Smoothing");
    registerVariable("Use smoothing", g_cameraSmoothHardlocking);
    registerVariable("Switch target time", g_cameraSmoothHardlockingSwitchTime);
    setRangeDesc("Switch target time", "[0.0f,1.0f]", "seconds");
    registerVariable("Freelook end time", g_cameraSmoothHardlockingFreelookTime);
    setRangeDesc("Freelook end time", "[0.0f,1.0f]", "seconds");
    popGroup();
    registerVariable("camera distance", g_cameraDistance);
    registerVariable("camera elevation", g_cameraElevation);
    registerVariable("look-at height", g_lookAtHeight);
    registerVariable("look-at depth", g_lookAtDepth);
    registerVariable("min angle", g_minCameraAngle);
    registerVariable("max angle", g_maxCameraAngle);
    registerVariable("debug look-at", g_debugLookAt);
    registerVariable("lock freelook mode", g_lockFreelook);
    registerVariable("keyboard pan speed", g_cameraKeyboardPanSpeed);
    popGroup();
    pushGroup("FreeLook");
    registerVariable("Invert horizontal", g_invertHorizontal);
    registerVariable("Invert vertical", g_invertVertical);
    registerVariable("Horizontal factor", g_horizontalFactor);
    setRangeDesc("Horizontal factor", "[0.0f,100.0f]", "");
    registerVariable("Vertical factor", g_verticalFactor);
    setRangeDesc("Vertical factor", "[0.0f,100.0f]", "");
    registerVariable("Min vertical angle", g_minCameraAngle);
    setRangeDesc("Min vertical angle", "[-90.0f,90.0f]", "");
    registerVariable("Max vertical angle", g_maxCameraAngle);
    setRangeDesc("Max vertical angle", "[-90.0f,90.0f]", "");
    popGroup();
    pushGroup("FPSCamera");
    registerVariable("g_wobbleFactor", g_wobbleFactor);
    setRangeDesc("g_wobbleFactor", "[0.0f,100.0f]", "");
    registerVariable("g_inertiaFactor", g_inertiaFactor);
    setRangeDesc("g_inertiaFactor", "[0.0f,1.0f]", "");
    registerVariable("g_recoilReturnInertiaFactor", g_recoilReturnInertiaFactor);
    setRangeDesc("g_recoilReturnInertiaFactor", "[0.0f,1.0f]", "");
    registerVariable("g_recoilReturnCutoff", g_recoilReturnCutoff);
    setRangeDesc("g_recoilReturnCutoff", "[0.0f,100.0f]", "");
    registerVariable("g_recoilX", g_recoilX);
    setRangeDesc("g_recoilX", "[0.0f,100.0f]", "");
    registerVariable("g_recoilReturnRatioX", g_recoilReturnRatioX);
    setRangeDesc("g_recoilReturnRatioX", "[0.0f,1.0f]", "");
    registerVariable("g_recoilY", g_recoilY);
    setRangeDesc("g_recoilY", "[0.0f,100.0f]", "");
    registerVariable("g_recoilReturnRatioY", g_recoilReturnRatioY);
    setRangeDesc("g_recoilReturnRatioY", "[0.0f,1.0f]", "");
    popGroup();
}
