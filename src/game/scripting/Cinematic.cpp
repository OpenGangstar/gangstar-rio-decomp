// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace std {
template <class T> struct char_traits;
template <class T> class allocator;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }
    int compare(const T *text) const;
    basic_string &operator=(const T *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &assign(const T *text, unsigned int length);

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int referenceCount;

        void _M_dispose(const Allocator &allocator);
    };

    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

inline bool operator==(const string &left, const char *right) { return left.compare(right) == 0; }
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

template <class T> class GameAllocator {};
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void playCinematic(const char *name, const char *marker, const GameString &argument);
};

extern const char *cinematicNames[];

// Debugger panel that plays one of the listed cinematics.
class Cinematic : public glitch::debugger::CTweakable {
public:
    __attribute__((used)) virtual ~Cinematic() {}
    virtual void onSetValue(const std::string &name);

private:
    int selected;
};

void Cinematic::onSetValue(const std::string &name)
{
    if (name == "Play")
        ScriptManager::getInstance()->playCinematic(cinematicNames[selected], "Marker_0000", GameString(""));
}
