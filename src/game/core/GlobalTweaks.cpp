// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include <stddef.h>

void *CustomAlloc(unsigned int size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

void operator delete(void *memory);

// Unnamed in the retail symbol table: returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    ~GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;
template <class T> struct __is_char;
template <> struct __is_char<char> {
    enum { __value = 1 };
};

template <class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

// The parts of the copy-on-write string that are used here. The names with a
// leading underscore are fixed by retail symbols.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
            }
        }
    };

public:
    basic_string() : data(reinterpret_cast<T *>(&_Rep::_S_empty_rep() + 1)) {}
    ~basic_string() { (&reinterpret_cast<_Rep *>(data)[-1])->_M_dispose(get_allocator()); }
    Allocator get_allocator() const { return Allocator(); }
    basic_string &operator=(const T *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &assign(const T *text, unsigned int length);
    int compare(const T *text) const;
    const T *c_str() const { return data; }

private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

// The string of the game.
template <> class basic_string<char, char_traits<char>, GameAllocator<char> > {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        void _M_dispose(const GameAllocator<char> &allocator);
    };

public:
    basic_string(const char *text, const GameAllocator<char> &allocator = GameAllocator<char>());
    ~basic_string() { (&reinterpret_cast<_Rep *>(data)[-1])->_M_dispose(GameAllocator<char>()); }

private:
    char *data;
};

inline bool operator==(const string &left, const char *right)
{
    return left.compare(right) == 0;
}
}

namespace __gnu_cxx {
template <bool Condition, class T> struct __enable_if {};
template <class T> struct __enable_if<true, T> {
    typedef T __type;
};
}

namespace std {
template <class T>
typename __gnu_cxx::__enable_if<__is_char<T>::__value, bool>::__type
operator==(const basic_string<T, char_traits<T>, allocator<T> > &left,
           const basic_string<T, char_traits<T>, allocator<T> > &right);
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other);
    ~intrusive_ptr();
    T *get() const { return px; }

private:
    T *px;
};
}

namespace glitch {
class IDevice;
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};

struct CoreEvent {
    CoreEvent(unsigned short type) : type(type), unknown_02(0) {}

    unsigned short type;
    unsigned short unknown_02;
};

class EventManager {
public:
    void SendEvent(const CoreEvent &event);
};

class InputManager {
public:
    void UpdateFrame();
};

class App {
public:
    static App *GetInstance();
    EventManager *GetEventMgr();
    InputManager *GetInputMgr();
};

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

    void *instance;
};
} }

namespace glitch {
namespace video {
class ITexture {
public:
    void setAnisotropy(float anisotropy);
};

namespace detail {
namespace texturemanager {
struct STextureProperties;
}
}
}

namespace core {
namespace detail {
namespace sidedcollection {
struct SValueTraits;
}

template <class T, class Id, bool Flag, class Properties, class Traits>
class SIDedCollection {
public:
    Id size() const { return count; }
    const T &get(Id id) const { return id < unsigned(last - first) ? first[id].value : Invalid; }

    static T Invalid;

private:
    struct Entry {
        T value;
        void *unknown_04;
    };

    unsigned char unknown_00[24];
    Entry *first;
    Entry *last;
    unsigned char unknown_20[6];
    Id count; // +0x26
};
}
}
}

typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePtr;

class TextureManager {
    // Holds the mutex during the life of the object.
    class Guard {
    public:
        explicit Guard(glf::Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
        ~Guard() { mutex.Unlock(); }

    private:
        glf::Mutex &mutex;
    };

public:
    unsigned short getTextureCount() const { return textures.size(); }
    TexturePtr getTexture(unsigned short id)
    {
        const Guard guard(mutex);
        return textures.get(id);
    }

private:
    glitch::core::detail::SIDedCollection<TexturePtr, unsigned short, false,
        glitch::video::detail::texturemanager::STextureProperties,
        glitch::core::detail::sidedcollection::SValueTraits> textures;
    unsigned char unknown_28[168];
    glf::Mutex mutex; // +0xd0
};

TextureManager *GetTextureManager();

class Application : public glf::App {
public:
    static Application *s_application;
    static bool s_inInterrupt;

    void suspendGame();
    void resumeGame();
};

// Tells the application that an interruption begins or ends.
struct InterruptEvent : public glf::CoreEvent {
    enum { TYPE = 101, INTERRUPT_END = 1, INTERRUPT_BEGIN = 2 };

    explicit InterruptEvent(int state) : glf::CoreEvent(TYPE), state(state) {}

    int state;
};

class FactionsManager {
public:
    static FactionsManager *getInstance();
    void debug() const;
    void setReputationLevel(int faction, int other, int level);
};

class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    static LevelObject *findObject(const GameString &name);
};

void CheckVram(bool unknown);

extern std::string gCheckVram;
extern std::string gInterrupt;
extern std::string gSuspend;
extern std::string gResume;
extern bool gFlushMemoryMap;
extern int g_anisotropy;

class GlobalTweaks : public glitch::debugger::CTweakable {
public:
    static GlobalTweaks *Create(glitch::IDevice *device);
    GlobalTweaks(glitch::IDevice *device);
    virtual ~GlobalTweaks();
    virtual void onSetValue(const std::string &name);

private:
    int factionA;
    int factionB;
    std::string actorName; // "Name or alias"
    std::string unknown_64;
    std::string unknown_68;
    std::string unknown_6c;
    std::string unknown_70;
};

GlobalTweaks *GlobalTweaks::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 287, 1) GlobalTweaks(device);
}

void GlobalTweaks::onSetValue(const std::string &name)
{
    if (name == "Factions") {
        FactionsManager::getInstance()->debug();
    } else if (name == "Add actor tab") {
        LevelObject *const object = ScriptManager::getInstance()->findObject(actorName.c_str());
        if (object)
            object->unknown_fc();
    } else if (name == gCheckVram) {
        CheckVram(true);
    } else if (name == "flushMemoryMap") {
        gFlushMemoryMap = true;
    } else if (name == gInterrupt) {
        Application::s_application->suspendGame();
        Application::s_application->resumeGame();
    } else if (name == gSuspend) {
        if (!Application::s_inInterrupt)
            glf::App::GetInstance()->GetEventMgr()->SendEvent(InterruptEvent(InterruptEvent::INTERRUPT_BEGIN));
        Application::s_application->GetInputMgr()->UpdateFrame();
    } else if (name == gResume) {
        if (Application::s_inInterrupt)
            glf::App::GetInstance()->GetEventMgr()->SendEvent(InterruptEvent(InterruptEvent::INTERRUPT_END));
    } else if (name == "Set as hostile") {
        FactionsManager::getInstance()->setReputationLevel(factionA, factionB, -1);
        FactionsManager::getInstance()->setReputationLevel(factionB, factionA, -1);
    } else if (name == "Set as neutral") {
        FactionsManager::getInstance()->setReputationLevel(factionA, factionB, 0);
        FactionsManager::getInstance()->setReputationLevel(factionB, factionA, 0);
    } else if (name == "Set as friendly") {
        FactionsManager::getInstance()->setReputationLevel(factionA, factionB, 1);
        FactionsManager::getInstance()->setReputationLevel(factionB, factionA, 1);
    } else if (name == "Anisotropic Filtering") {
        const int count = GetTextureManager()->getTextureCount();
        for (int i = 0; i < count; ++i) {
            const TexturePtr texture = GetTextureManager()->getTexture(i);
            if (texture.get())
                texture.get()->setAnisotropy(g_anisotropy);
        }
    }
}
