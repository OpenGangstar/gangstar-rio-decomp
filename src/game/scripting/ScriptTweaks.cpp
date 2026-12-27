// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include <stddef.h>

void *CustomAlloc(unsigned int size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {
template <class T> struct char_traits;
template <class T> class allocator {};
template <class T, class Traits, class Allocator> class basic_string {
public:
    ~basic_string() { rep()->dispose(Allocator()); }
    const T *c_str() const { return data; }
    basic_string &operator=(const T *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &assign(const T *text, unsigned int length);

private:
    struct Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        void dispose(const Allocator &allocator);
    };

    Rep *rep() const { return reinterpret_cast<Rep *>(data) - 1; }

    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

// The part of the library's string stream that the constructor needs.
class stringbuf {
public:
    string str() const;

private:
    void *unknown_00[11];
};

class stringstream {
public:
    stringstream();
    ~stringstream();
    string str() const { return buffer.str(); }

private:
    void *unknown_00[3];
    stringbuf buffer;
    void *unknown_38[33];
};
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
    void registerVariable(const char *name, std::string &value);
    void setRangeDesc(const char *name, const char *range, const char *unit);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
} }

class ScriptManager {
public:
    static ScriptManager *getInstance();
    int getScriptNameNum() const;
    void loadScriptNames();
};

extern bool gScriptAddTabOnEnable;
extern bool gDebugAllScripts;
extern bool gDebugOnScreen;
extern std::string btn;

class ScriptTweaks : public glitch::debugger::CTweakable {
public:
    static ScriptTweaks *Create(glitch::IDevice *device);
    __attribute__((noinline)) ScriptTweaks(glitch::IDevice *device);
    __attribute__((used)) virtual ~ScriptTweaks() {}
    virtual void onSetValue(const std::string &name);

private:
    int script;
    bool debug;
    bool detailed;
};

ScriptTweaks *ScriptTweaks::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1508, 1) ScriptTweaks(device);
}

ScriptTweaks::ScriptTweaks(glitch::IDevice *device)
    : CTweakable(device), script(0), debug(false), detailed(false)
{
    instanceName = "Scripts";
    pushGroup("Scripts");
    registerVariable("Add tab on actor enable", gScriptAddTabOnEnable);
    registerVariable("Debug", debug);
    registerVariable("Debug All Scripts", gDebugAllScripts);
    registerVariable("DebugOnScreen", gDebugOnScreen);
    pushGroup("Script");
    registerVariable("Script", script);
    if (ScriptManager::getInstance()->getScriptNameNum() == 0)
        ScriptManager::getInstance()->loadScriptNames();
    {
        std::stringstream range;
        setRangeDesc("Script", range.str().c_str(), "Warning: some scripts will crash the game.");
        registerVariable("Run", btn);
        registerVariable("Lock", btn);
        registerVariable("Rewind", btn);
        registerVariable("Print", btn);
    }
    popGroup();
    pushGroup("Print");
    registerVariable("Detailed", detailed);
    registerVariable("Print All Running", btn);
    registerVariable("Print All Locked", btn);
    registerVariable("Print All Frozen", btn);
    registerVariable("Print All Blocked", btn);
    registerVariable("Print All Suspended", btn);
    registerVariable("Print All Paused", btn);
    popGroup();
    pushGroup("Misc");
    registerVariable("CineEnd", btn);
    registerVariable("Add skip points", btn);
    popGroup();
    registerVariable("Reload", btn);
    registerVariable("Print Vars", btn);
    popGroup();
}

void ScriptTweaks::onSetValue(const std::string &)
{
}
