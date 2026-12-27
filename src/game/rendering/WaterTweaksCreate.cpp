// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// WaterTweaks::Create, apart from WaterTweaks.cpp because the string and map declarations here are its own.

typedef unsigned int size_t;

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *left, const void *right, size_t size);
}

void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

#define TWEAK_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp"

namespace std {

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class T> class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <class T> inline const T &min(const T &left, const T &right) { return right < left ? right : left; }

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(empty().text()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    basic_string &assign(const basic_string &other);
    basic_string &operator=(const basic_string &other) { return assign(other); }
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &assign(const T *text, size_t size);
    basic_string &operator=(const T *text) { return assign(text, Traits::length(text)); }
    const T *c_str() const { return data; }
    size_t size() const { return rep()->length; }

    // Out of line in retail, except in the loop of lower_bound.
    int compare(const basic_string &other) const;
    int compareInline(const basic_string &other) const
    {
        const size_t ownSize = size();
        const size_t otherSize = other.size();
        int result = Traits::compare(data, other.data, min(ownSize, otherSize));
        if (!result)
            result = ownSize - otherSize;
        return result;
    }

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        T *text() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose(const Allocator &allocator);
    };

    static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage); }
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

template <class T> struct less;
template <class First, class Second> struct pair;

template <class Key, class Value, class Compare = less<Key>, class Allocator = allocator<pair<const Key, Value> > >
class map {
public:
    Value &operator[](const Key &key);

private:
    int compare;
    _Rb_tree_node_base header;
    int count;
};

}

namespace glitch {
class IDevice;
namespace video {
struct SColor;
}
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
    enum Type { TYPE_COLOR = 6 };  // name inferred

    // The nesting is inferred from the order in which retail releases and places the strings.
    struct Texts {
        std::string range;
        std::string description;
    };

    // What the menu knows about one registered variable.
    struct Mapping {
        Mapping(Type type, void *variable) : type(type), variable(variable) {}

        Type type;
        void *variable;
        Texts texts;
    };

    void RegisterVariableName(const char *name);

    std::map<std::string, Mapping> variables;
    unsigned char unknown_1c[36];
    std::string instanceName;
    unsigned char unknown_44[16];
};
}
}

namespace glitch {
namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, float &value);
    // The menu holds the color as one packed integer.
    void registerVariable(const char *name, video::SColor &value)
    {
        int &packed = reinterpret_cast<int &>(value);
        RegisterVariableName(name);
        variables[name] = Mapping(TYPE_COLOR, &packed);
    }

    void *instance;
};
}
}

extern float g_WaveUSpeed;
extern float g_WaveVSpeed;
extern float g_NormalTiling;
extern float g_WaveUSpeed2;
extern float g_WaveVSpeed2;
extern float g_NormalTiling2;
extern float g_DistortionFactor;
extern glitch::video::SColor g_DeepWaterColor;
extern float g_DeepWaterDistance;
extern float g_SpecPower;
extern float g_SpecFactor;
extern float g_WaveUSpeedLow;
extern float g_WaveVSpeedLow;
extern float g_NormalTilingLow;
extern float g_WaveUSpeed2Low;
extern float g_WaveVSpeed2Low;
extern float g_NormalTiling2Low;

// Debugger panel for the water shaders.
class WaterTweaks : public glitch::debugger::CTweakable {
public:
    static WaterTweaks *Create(glitch::IDevice *device);
    virtual ~WaterTweaks() {}
    virtual void onSetValue(const std::string &name);

private:
    WaterTweaks(glitch::IDevice *device) : CTweakable(device)
    {
        instanceName = "HD Water";
        registerVariable("first wave U speed", g_WaveUSpeed);
        registerVariable("first wave V speed", g_WaveVSpeed);
        registerVariable("first wave tiling", g_NormalTiling);
        registerVariable("second wave U speed", g_WaveUSpeed2);
        registerVariable("second wave V speed", g_WaveVSpeed2);
        registerVariable("second wave tiling", g_NormalTiling2);
        registerVariable("distortion factor", g_DistortionFactor);
        registerVariable("deep water color", g_DeepWaterColor);
        registerVariable("deep water distance", g_DeepWaterDistance);
        registerVariable("Specular Power", g_SpecPower);
        registerVariable("Specular Light Factor", g_SpecFactor);
        registerVariable("(lowres) first wave U speed", g_WaveUSpeedLow);
        registerVariable("(lowres) first wave V speed", g_WaveVSpeedLow);
        registerVariable("(lowres) first wave tiling", g_NormalTilingLow);
        registerVariable("(lowres) second wave U speed", g_WaveUSpeed2Low);
        registerVariable("(lowres) second wave V speed", g_WaveVSpeed2Low);
        registerVariable("(lowres) second wave tiling", g_NormalTiling2Low);
    }
};

WaterTweaks *WaterTweaks::Create(glitch::IDevice *device)
{
    return new (TWEAK_FILE, 1650, 1) WaterTweaks(device);
}
