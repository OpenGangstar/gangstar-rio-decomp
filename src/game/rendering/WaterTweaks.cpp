// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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

class GS3DStuff {
public:
    static void UpdateWaterShaders();
};

class WaterTweaks : public glitch::debugger::CTweakable {
public:
    __attribute__((used)) virtual ~WaterTweaks() {}
    virtual void onSetValue(const std::string &name);
};

void WaterTweaks::onSetValue(const std::string &) { GS3DStuff::UpdateWaterShaders(); }
