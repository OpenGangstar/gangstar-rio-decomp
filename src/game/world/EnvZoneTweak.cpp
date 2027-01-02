// FLAGS: -fno-strict-aliasing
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

namespace glitch { namespace video {
struct SColor;
} }

namespace glf { namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

private:
    unsigned char unknown_04[60];

protected:
    std::string instanceName;
    unsigned char unknown_44[16];
};
} }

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
    void registerVariable(const char *name, video::SColor &value);

    void *instance;
};
} }

class EnvZoneManager;

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96956];
    EnvZoneManager *envZoneManager;  // name inferred
};

extern int gEnvZoneTransitionTime;
extern float gEnvZoneNightStart;
extern float gEnvZoneDayStart;
extern bool gEnvZoneOverride;
extern float gTopBottomRatio;
extern glitch::video::SColor gTopColor;
extern glitch::video::SColor gMiddleColor;
extern glitch::video::SColor gBottomColor;

class EnvZoneTweak : public glitch::debugger::CTweakable {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) EnvZoneTweak()
        : CTweakable(Application::s_application->envZoneManager)
    {
        instanceName = "EnvZone";
        registerVariable("transitionTimeInMs", gEnvZoneTransitionTime);
        registerVariable("nightStart", gEnvZoneNightStart);
        registerVariable("dayStart", gEnvZoneDayStart);
        registerVariable("overrideColors", gEnvZoneOverride);
        registerVariable("topBottomRatio", gTopBottomRatio);
        registerVariable("top", gTopColor);
        registerVariable("middle", gMiddleColor);
        registerVariable("bottom", gBottomColor);
    }
    virtual ~EnvZoneTweak() {}
};
