// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; member names are inferred.
#include <stddef.h>

void *CustomAlloc(size_t size, const char *file, int line, int category);
void operator delete(void *memory) throw();

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

extern "C" size_t strlen(const char *text);

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *text() { return reinterpret_cast<Char *>(this + 1); }
        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { rep()->_M_dispose(Alloc()); }
    basic_string &assign(const Char *text, size_t length);
    basic_string &operator=(const Char *text) { return assign(text, strlen(text)); }
    int compare(const Char *text) const;

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

inline bool operator==(const string &left, const char *right) { return left.compare(right) == 0; }

}

namespace glf {
namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual void GetInstanceName() const; // Return types are not part of the names and are not known.
    virtual void GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &variable);

    unsigned char unknown_04[60];
    std::string name;
    unsigned char unknown_44[16];
};
}
}

namespace glitch {
class IDevice;
namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    explicit CTweakable(IDevice *device) : device(device) {}
    virtual ~CTweakable() {}
    virtual void GetInstanceName() const;
    virtual void OnSetValue(const std::string &variable);
    virtual void getInstanceName() const;
    virtual void onSetValue(const std::string &variable);

    void registerVariable(const char *name, std::string &variable);
    void registerVariable(const char *name, int &variable);
    void setRangeDesc(const char *name, const char *range, const char *description);

private:
    IDevice *device;
};
}
}

class Vehicle {
public:
    static int accelerometerLeanCenter;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    bool isVisible() const;
    bool isScreenActive() const;
    void show();
    void hide();
    void activateScreen();
    void deactivateScreen();
};

extern std::string btn;

class HUDDebugs : public glitch::debugger::CTweakable {
public:
    explicit HUDDebugs(glitch::IDevice *device) : CTweakable(device) { name = "HUD"; }
    virtual ~HUDDebugs() {}
    virtual void onSetValue(const std::string &variable);

    static HUDDebugs *Create(glitch::IDevice *device);

private:
    std::string unknown_58;
    std::string unknown_5c;
};

HUDDebugs *HUDDebugs::Create(glitch::IDevice *device)
{
    HUDDebugs *debugs = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1283, 1) HUDDebugs(device);
    debugs->registerVariable("Toggle HUD", btn);
    debugs->registerVariable("Toggle screen", btn);
    debugs->registerVariable("Calibration", Vehicle::accelerometerLeanCenter);
    debugs->setRangeDesc("Calibration", "[0,360]", "");
    return debugs;
}

void HUDDebugs::onSetValue(const std::string &variable)
{
    if (variable == "Toggle HUD") {
        if (CHudManager::getInstance()->isVisible())
            CHudManager::getInstance()->hide();
        else
            CHudManager::getInstance()->show();
    } else if (variable == "Toggle screen") {
        if (CHudManager::getInstance()->isScreenActive())
            CHudManager::getInstance()->deactivateScreen();
        else
            CHudManager::getInstance()->activateScreen();
    }
}
