// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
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
    void registerVariable(const char *name, std::string &value);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
} }

extern std::string btn;
extern float g_jetpackAirDrag;
extern float g_jetpackGroundDrag;
extern float g_jetpackMaxTilt;
extern float g_jetpackUpThrustScaler;
extern float g_jetpackThrustScalar;
extern float g_jetpackMinThrust;
extern float g_jetpackMaxDownSpeed;
extern float g_jetpackMaxUpSpeed;
extern float g_jetpackMaxHeight;
extern float g_jetpackMaxFullUpSpeedHeight;
extern float g_threshold_maxIntensityToBackwardMode;
extern float g_threshold_angleToBackwardMode;
extern float g_threshold_maxIntensityToForwardMode;
extern float g_threshold_angleToForwardMode;
extern float g_jetpackMinDamageSpeed;
extern float g_jetpackMaxDamage;
extern float g_jetpackMediumImpactSpeed;
extern float g_jetpackHardImpactSpeed;
extern float g_jetpackFireDamage;
extern float g_jetpackFireRange;
extern float g_jetpackFireAngle;
extern float g_jetpackBoostDamage;
extern float g_jetpackBoostRange;
extern float g_jetpackBoostAngle;
extern float g_jetpackGroundBoostMod;
extern float g_jetpackGroundBoostMaxTilt;
extern float g_lookAtHorizontalOffset;
extern float g_lookAtUpOffset;
extern float g_lookAtDownOffset;

class Update2Debugs : public glitch::debugger::CTweakable {
public:
    static Update2Debugs *Create(glitch::IDevice *device);
    Update2Debugs(glitch::IDevice *device);
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~Update2Debugs() {}
    virtual void onSetValue(const std::string &name);

private:
    // The names of the first and the last member are inferred from their use.
    bool shutDownCharacter;
    bool debugJetpack;
    bool canDespawnJetpack;
    bool spawnDriver;
};

Update2Debugs::Update2Debugs(glitch::IDevice *device)
    : CTweakable(device), shutDownCharacter(false), debugJetpack(true), canDespawnJetpack(true), spawnDriver(false)
{
    instanceName = "Update2";
    pushGroup("Jetpack Spawn");
    registerVariable("Debug  Jetpack", debugJetpack);
    registerVariable("Can despawn Jetpack", canDespawnJetpack);
    registerVariable("Spawn Jetpack", btn);
    popGroup();
    pushGroup("Jetpack Physics");
    registerVariable("Air Drag", g_jetpackAirDrag);
    registerVariable("Ground Drag", g_jetpackGroundDrag);
    registerVariable("Max Tilt", g_jetpackMaxTilt);
    registerVariable("Up Thrust Scalar", g_jetpackUpThrustScaler);
    registerVariable("Thrust Scalar 2D", g_jetpackThrustScalar);
    registerVariable("Min Thrust", g_jetpackMinThrust);
    registerVariable("Max Down Speed", g_jetpackMaxDownSpeed);
    registerVariable("Max Up Speed", g_jetpackMaxUpSpeed);
    registerVariable("Max Z", g_jetpackMaxHeight);
    registerVariable("Max Z FullSpeed", g_jetpackMaxFullUpSpeedHeight);
    pushGroup("Backward/Forward Mode");
    registerVariable("Backward Thresdhold (max intensity)", g_threshold_maxIntensityToBackwardMode);
    registerVariable("Backward Threshold (angle)", g_threshold_angleToBackwardMode);
    registerVariable("Forward Threshold (max intensity)", g_threshold_maxIntensityToForwardMode);
    registerVariable("Forward Threshold (angle)", g_threshold_angleToForwardMode);
    popGroup();
    pushGroup("Jetpack Damage");
    registerVariable("Min dmg speed", g_jetpackMinDamageSpeed);
    registerVariable("dmg at full speed", g_jetpackMaxDamage);
    registerVariable("Medium Impact Speed", g_jetpackMediumImpactSpeed);
    registerVariable("Hard Impact Speed", g_jetpackHardImpactSpeed);
    registerVariable("Fire Damage", g_jetpackFireDamage);
    registerVariable("Fire Range", g_jetpackFireRange);
    registerVariable("Fire Angle", g_jetpackFireAngle);
    registerVariable("Boost Damage", g_jetpackBoostDamage);
    registerVariable("Boost Range", g_jetpackBoostRange);
    registerVariable("Boost Angle", g_jetpackBoostAngle);
    popGroup();
    pushGroup("Ground Boosts");
    registerVariable("GroundBoost BasePower", g_jetpackGroundBoostMod);
    registerVariable("GroundBoost MaxTilt (0 == no tilt, 1 == full tilt)", g_jetpackGroundBoostMaxTilt);
    popGroup();
    popGroup();
    pushGroup("Jetpack Camera");
    registerVariable("lookAt HorizOffset", g_lookAtHorizontalOffset);
    registerVariable("lookAt UpOffset", g_lookAtUpOffset);
    registerVariable("lookAt DownOffset", g_lookAtDownOffset);
    popGroup();
}

Update2Debugs *Update2Debugs::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 956, 1) Update2Debugs(device);
}
