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
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
} }

extern bool gRoundRobinManagerActivated;
extern bool gTestSkippableAnimation;
extern int gNumberOfNPCPerFrame;
extern float gAnimationSkippingFarDistance;

class RoundRobinTweaks : public glitch::debugger::CTweakable {
public:
    static RoundRobinTweaks *Create(glitch::IDevice *device);
    RoundRobinTweaks(glitch::IDevice *device);
    __attribute__((used)) virtual ~RoundRobinTweaks() {}
};

inline RoundRobinTweaks::RoundRobinTweaks(glitch::IDevice *device) : CTweakable(device)
{
    instanceName = "Round Robin";
    pushGroup("Round Robin Manager tweaking (for current phone profile only)");
    registerVariable("Round Robin Manager Activated", gRoundRobinManagerActivated);
    registerVariable("Test Skippable Animation", gTestSkippableAnimation);
    registerVariable("Number of NPCs to update per frame", gNumberOfNPCPerFrame);
    registerVariable("Distance (in meters) For Animation skipping", gAnimationSkippingFarDistance);
    popGroup();
}

RoundRobinTweaks *RoundRobinTweaks::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1794, 1) RoundRobinTweaks(device);
}
