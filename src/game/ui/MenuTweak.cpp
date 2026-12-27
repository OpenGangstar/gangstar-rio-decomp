// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// A debug panel for the bounds of the native menus.

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void operator delete(void *memory);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace std {
template <class T> class allocator;
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    ~basic_string();
    basic_string &assign(const T *text, unsigned int length); // unnamed in retail

private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

namespace glf {
namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const;
    virtual void GetXML() const;
    virtual void WriteValues(std::string &text);
    virtual void OnSetValue(const std::string &name);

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
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

private:
    IDevice *device;
};
}
}

template <class T>
void RegisterVariable(glitch::debugger::CTweakable *tweakable, const char *name, T &value, const char *range);

struct NativeBounds {
    int x;
    int y;
    int width;
    int height;
};
extern NativeBounds gNativeBounds;

class MenuTweak : public glitch::debugger::CTweakable {
public:
    explicit MenuTweak(glitch::IDevice *device) : CTweakable(device) { name.assign("Menu", 4); }
    __attribute__((used)) virtual ~MenuTweak() {}
    static MenuTweak *Create(glitch::IDevice *device);
};

MenuTweak *MenuTweak::Create(glitch::IDevice *device)
{
    MenuTweak *const tweak =
        new ("../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp", 183, 1) MenuTweak(device);
    RegisterVariable<int>(tweak, "x", gNativeBounds.x, "[0,1024]");
    RegisterVariable<int>(tweak, "y", gNativeBounds.y, "[0,1024]");
    RegisterVariable<int>(tweak, "w", gNativeBounds.width, "[320,2048]");
    RegisterVariable<int>(tweak, "h", gNativeBounds.height, "[320,2048]");
    return tweak;
}
