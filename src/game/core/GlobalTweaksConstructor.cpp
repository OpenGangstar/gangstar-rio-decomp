// FLAGS: -O2 -fno-early-inlining -fno-strict-aliasing -fsigned-char
//
// The constructor of GlobalTweaks. It is kept apart from GlobalTweaks.cpp because it needs the
// string streams and creates the FactionsManager in line. With -O3 GCC unrolls the loop over the
// factions, which retail does not. -fno-early-inlining is fitted: only the matching bytes support
// it, and without it three temporaries of the colour mapping change places on the stack.
//
// A mapping keeps the address of its variable as an integer. The conversion before the call of
// RegisterVariableName makes GCC read the address there, as retail does.
typedef unsigned int size_t;

extern "C" {
size_t strlen(const char *text);
}

void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
};

template <class T> class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <class T> struct less;
template <class First, class Second> struct pair;

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(reinterpret_cast<T *>(&_Rep::_S_empty_rep() + 1)) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &assign(const T *text, size_t size);
    basic_string &assign(const basic_string &other);
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const T *text) { return assign(text, Traits::length(text)); }
    const T *c_str() const { return data; }

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        void _M_dispose(const Allocator &allocator);
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class Key, class Value, class Compare, class Allocator> class map {
public:
    Value &operator[](const Key &key);

private:
    int unknown_00[6];
};

class ios_base {
public:
    enum iostate { badbit = 1 };

protected:
    unsigned char unknown_00[20];
    int state;
    unsigned char unknown_18[112];
};

inline ios_base::iostate operator|(ios_base::iostate left, ios_base::iostate right)
{
    return ios_base::iostate(int(left) | int(right));
}

class ios : public ios_base {
public:
    void clear(iostate newState);
    void setstate(iostate newState) { clear(iostate(state | newState)); }
};

class ostream : virtual public ios {
public:
    ostream &operator<<(int value);
};

ostream &__ostream_insert(ostream &stream, const char *text, int size);

inline ostream &operator<<(ostream &stream, const char *text)
{
    if (!text)
        stream.setstate(ios_base::badbit);
    else
        __ostream_insert(stream, text, char_traits<char>::length(text));
    return stream;
}

class stringbuf {
public:
    string str() const;

private:
    int unknown_00[10];
};

class istream : virtual public ios {
    int count; // characters read by the last unformatted input
};

class iostream : public istream, public ostream {
};

// Offsets follow the retail call sites; the stream has no names in retail.
class stringstream : public iostream {
public:
    stringstream();
    ~stringstream();
    string str() const { return buffer.str(); }

private:
    stringbuf buffer;
};

}

namespace glitch {
class IDevice;

namespace video {
struct SColor {
    unsigned char red;
    unsigned char green;
    unsigned char blue;
    unsigned char alpha;
};

struct SColorf {
    float red;
    float green;
    float blue;
    float alpha;
};
}
}

namespace glf {
class App {
public:
    void EnableProfilerEvents(bool enable);
};

namespace debugger {
class Tweakable {
public:
    // Describes a variable that the debugger can change.
    struct Mapping {
        enum Type { COLOR = 9 }; // name inferred

        Mapping(unsigned long value) : type(COLOR), value(value) {}

        Type type;
        unsigned long value; // the address of the variable
        std::string range; // both names inferred
        std::string unit;
    };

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

    void RegisterVariableName(const char *name);

    void registerColor(const char *name, glitch::video::SColorf &value) // name inferred
    {
        const unsigned long address = reinterpret_cast<unsigned long>(&value);
        RegisterVariableName(name);
        mappings[name] = Mapping(address);
    }
    void popGroup() { currentGroup = currentGroup->parent; } // name inferred

    std::map<std::string, Mapping, std::less<std::string>, std::allocator<std::pair<const std::string, Mapping> > >
        mappings;
    unsigned char unknown_1c[32];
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
    void pushGroup(const char *name);
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, std::string &value);
    void registerVariable(const char *name, video::SColor &value);
    void setRangeDesc(const char *name, const char *range, const char *unit);

    void *instance;
};
} }

class Application : public glf::App {
public:
    static Application *s_application;
};

class FactionsManager {
public:
    static FactionsManager *getInstance()
    {
        if (!s_factionsManager) {
            s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54, 1) FactionsManager;
            s_factionsManager->init();
        }
        return s_factionsManager;
    }

    FactionsManager();
    void init();
    const char *getFactionName(int faction) const;

private:
    static FactionsManager *s_factionsManager;

    unsigned char unknown_00;
};

extern std::string gInterrupt;
extern std::string gSuspend;
extern std::string gResume;
extern std::string gCheckVram;
extern glitch::video::SColorf g_LightMapFactor;
extern int g_frameLimiter;
extern int g_fixedTimeStep;
extern float g_dtDivider;
extern std::string btn;
extern int gFlushMemoryMapFrameInterval;
extern float g_collisionFrontDistance;
extern float g_collisionUpperDistance;
extern float gAddSleepTime;
extern int g_enterCarThreshold;
extern bool gTrackMem;
extern bool g_showPath;
extern bool g_printFps;
extern bool g_printMem;
extern bool g_printLists;
extern float g_texLODBias;
extern int g_anisotropy;
extern bool g_tweakLightMapFactor;
extern bool gDebugSpriteFps;
extern bool gDebugTexStreaming;
extern bool g_useProfilerScope;
extern bool g_useVoxProfiler;
extern glitch::video::SColor g_bulletTraceHead;
extern glitch::video::SColor g_bulletTraceTail;
extern bool gCoverFromTarget;
extern bool gDisableMissionStart;
extern bool g_disablePathFinding;
extern bool gDebugTestRay;
extern bool gAutoDestinationCancelDebug;
extern float gAutoDestinationCancelDot;
extern int gAutoDestinationCancelTimer;
extern bool gDebugPlayerReputation;
extern bool gAddNPCsToDebuggerOnSpawn;
extern std::string gDebugNPCWithID;
extern bool gDebugAllNPCsAI;
extern bool gDebugAllNPCsAnimation;
extern bool gDebugAllNPCsSound;
extern bool gDebugNPCToken;
extern int g_NPCCurrentTargetThreatFactor;
extern bool gDebugCopPosition;
extern int g_projectileProximityRange;
extern int g_guidedMissileRotationUpdateInterval;
extern int g_guidedMissileProximityRange;
extern float g_guidedMissileFrontVectorWeight;
extern bool gDebugRemoveAndDestroy;
extern bool gDebugLevelObjectEnableAndDisable;
extern bool gDebugAliasAssignment;
extern bool gPathFindingInfo;
extern bool gDebugScriptWarnings;
extern bool gPhysicWarnings;
extern bool gDebugSoundWarning;
extern bool gDebugSoundErrors;

class GlobalTweaks : public glitch::debugger::CTweakable {
public:
    GlobalTweaks(glitch::IDevice *device);
    virtual ~GlobalTweaks();
    virtual void onSetValue(const std::string &name);

private:
    enum { FACTION_COUNT = 7 };

    int factionA;
    int factionB;
    std::string actorName; // "Name or alias"
    std::string unknown_64;
    std::string unknown_68;
    std::string unknown_6c;
    std::string unknown_70;
};

GlobalTweaks::GlobalTweaks(glitch::IDevice *device) : CTweakable(device), factionA(0), factionB(0)
{
    instanceName = "Globals";
    pushGroup("Globals");
    registerVariable("Frame Limiter", g_frameLimiter);
    setRangeDesc("Frame Limiter", "[0,60]", "");
    registerVariable("Fixed Time Step", g_fixedTimeStep);
    setRangeDesc("Fixed Time Step", "[0,60]", "");
    registerVariable("Dt divider", g_dtDivider);
    setRangeDesc("Dt divider", "[0.1f,10]", "");
    registerVariable("flushMemoryMap", btn);
    registerVariable("flushMemoryMapFrameInterval", gFlushMemoryMapFrameInterval);
    registerVariable("g_collisionFrontDistance", g_collisionFrontDistance);
    registerVariable("g_collisionUpperDistance", g_collisionUpperDistance);
    registerVariable("gAddSleepTime", gAddSleepTime);
    setRangeDesc("gAddSleepTime", "[0,60]", "");
    registerVariable("g_enterCarThreshold", g_enterCarThreshold);
    setRangeDesc("g_enterCarThreshold", "[0,1000]", "");
    registerVariable(gInterrupt.c_str(), btn);
    registerVariable(gSuspend.c_str(), btn);
    registerVariable(gResume.c_str(), btn);
    registerVariable("trackMem", gTrackMem);
    registerVariable("showPath", g_showPath);
    registerVariable(gCheckVram.c_str(), btn);
    registerVariable("printFps", g_printFps);
    registerVariable("printMem", g_printMem);
    registerVariable("printObjectFrameActionLists", g_printLists);
    registerVariable("texLODBias", g_texLODBias);
    registerVariable("Anisotropic Filtering", g_anisotropy);
    registerVariable("TweakLightMapFactor", g_tweakLightMapFactor);
    registerColor("LightMapFactor", g_LightMapFactor);
    registerVariable("Factions", btn);
    {
        std::stringstream rangeA;
        std::stringstream rangeB;
        for (int i = 0; i < FACTION_COUNT; ++i) {
            rangeA << i << "=" << FactionsManager::getInstance()->getFactionName(i) << ";";
            rangeB << i << "=" << FactionsManager::getInstance()->getFactionName(i) << ";";
        }
        registerVariable("Faction A", factionA);
        setRangeDesc("Faction A", rangeA.str().c_str(), "");
        registerVariable("Faction B", factionB);
        setRangeDesc("Faction B", rangeB.str().c_str(), "");
        registerVariable("Set as hostile", btn);
        registerVariable("Set as neutral", btn);
        registerVariable("Set as friendly", btn);
        registerVariable("display sprite fps", gDebugSpriteFps);
        g_useVoxProfiler = false;
        registerVariable("debugTexStreaming", gDebugTexStreaming);
        registerVariable("profile", g_useProfilerScope);
        Application::s_application->EnableProfilerEvents(g_useProfilerScope);
        registerVariable("profileVox", g_useVoxProfiler);
        registerVariable("bullet trace head colour", g_bulletTraceHead);
        registerVariable("bullet trace tail colour", g_bulletTraceTail);
    }
    popGroup();

    pushGroup("FPP");
    registerVariable("Cover from target", gCoverFromTarget);
    registerVariable("Disable mission start", gDisableMissionStart);
    registerVariable("Disable path finding", g_disablePathFinding);
    popGroup();

    pushGroup("Player");
    registerVariable("debugTestRay", gDebugTestRay);
    registerVariable("debugAutoDestination", gAutoDestinationCancelDebug);
    registerVariable("gAutoDestinationCancelDot", gAutoDestinationCancelDot);
    setRangeDesc("gAutoDestinationCancelDot", "[-1.0f, 1.0f]", "");
    registerVariable("gAutoDestinationCancelTimer", gAutoDestinationCancelTimer);
    setRangeDesc("gAutoDestinationCancelTimer", "[0, 1000]", "");
    registerVariable("debugPlayerReputation", gDebugPlayerReputation);
    popGroup();

    pushGroup("NPCs");
    registerVariable("Add tab on spawn", gAddNPCsToDebuggerOnSpawn);
    registerVariable("debugNPCWithID", gDebugNPCWithID);
    registerVariable("Debug all NPCs AI", gDebugAllNPCsAI);
    registerVariable("Debug all NPCs animation", gDebugAllNPCsAnimation);
    registerVariable("Debug all NPCs sound", gDebugAllNPCsSound);
    registerVariable("Token", gDebugNPCToken);
    registerVariable("NPCCurrentTargetThreatFactor", g_NPCCurrentTargetThreatFactor);
    setRangeDesc("NPCCurrentTargetThreatFactor", "[0,1000]", "");
    registerVariable("debugCopPosition", gDebugCopPosition);
    registerVariable("Name or alias", actorName);
    registerVariable("Add actor tab", btn);
    popGroup();

    pushGroup("Projectile");
    registerVariable("Projectile Proximity Range", g_projectileProximityRange);
    setRangeDesc("Projectile Proximity Range", "[0,1000]", "cm");

    pushGroup("Guided Missile");
    registerVariable("Rotation Update Interval", g_guidedMissileRotationUpdateInterval);
    setRangeDesc("Rotation Update Interval", "[0,1000]", "ms");
    registerVariable("Proximity Range", g_guidedMissileProximityRange);
    setRangeDesc("Proximity Range", "[0,1000]", "cm");
    registerVariable("Front Vector Weight", g_guidedMissileFrontVectorWeight);
    setRangeDesc("Front Vector Weight", "[0.0f,1.0f]", "1: missile goes straight in front, 0: missile goes straight to target");
    popGroup();
    popGroup();

    pushGroup("Info");
    registerVariable("Monitor Remove and Destroy", gDebugRemoveAndDestroy);
    registerVariable("Monitor Enable and Disable", gDebugLevelObjectEnableAndDisable);
    registerVariable("Monitor Alias Assignment", gDebugAliasAssignment);
    registerVariable("Path Finding", gPathFindingInfo);
    popGroup();

    pushGroup("Warnings");
    registerVariable("Monitor Script Warnings", gDebugScriptWarnings);
    registerVariable("Monitor Physic Warnings", gPhysicWarnings);
    registerVariable("Monitor Sound Warnings", gDebugSoundWarning);
    popGroup();

    pushGroup("Errors");
    registerVariable("Monitor Sound Errors", gDebugSoundErrors);
    popGroup();
}
