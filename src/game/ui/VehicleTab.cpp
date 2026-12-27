// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

extern "C" int sprintf(char *destination, const char *format, ...);

void GlitchFree(void *memory);
void operator delete(void *memory) throw();

int exchangeAndAdd(int *value, int change); // unnamed in retail

template<class T> struct StringMemory;

namespace std {

template<class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template<class T> struct char_traits;

template<class T> struct less;

template<class First, class Second> struct pair;

// The parts of the reference-counted libstdc++ string that this file uses.
template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *data() { return reinterpret_cast<C *>(this + 1); }
        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    basic_string() : text(_Rep::empty().data()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string() { (reinterpret_cast<_Rep *>(text) - 1)->_M_dispose(Allocator()); }
    basic_string &operator=(const C *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &assign(const C *text, unsigned int length);
    basic_string &assign(const basic_string &other);
    int compare(const C *text) const;
    const C *c_str() const { return text; }

private:
    C *text;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

inline bool operator==(const string &first, const char *second)
{
    return first.compare(second) == 0;
}

template<class Key, class Value, class Compare, class Allocator> class map {
public:
    Value &operator[](const Key &key);

private:
    int unknown_00[6];
};

}

namespace glitch {

class IDevice;

namespace memory {

enum E_MEMORY_HINT { EMH_DEFAULT };

}

namespace core {

template<class T, memory::E_MEMORY_HINT hint> class SAllocator {
};

}

}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, static_cast<glitch::memory::E_MEMORY_HINT>(0)> >
    GlitchString;

namespace std {

template<> inline void GlitchString::_Rep::_M_destroy(
    const glitch::core::SAllocator<char, static_cast<glitch::memory::E_MEMORY_HINT>(0)> &) throw()
{
    GlitchFree(this);
}

}

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

namespace debugger {

class Tweakable {
public:
    // Describes a variable that the debugger can change.
    struct Mapping {
        enum Type { INTEGER = 1 };

        Mapping(int *value) : type(INTEGER), value(value) {}

        Type type;
        void *value;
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

    void registerInteger(const char *name, int &value) // name inferred
    {
        RegisterVariableName(name);
        mappings[name] = Mapping(&value);
    }

    std::map<std::string, Mapping, std::less<std::string>, std::allocator<std::pair<const std::string, Mapping> > >
        mappings;
    unsigned char unknown_1c[32];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};

}

}

namespace glitch {

namespace debugger {

class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(IDevice *device) : device(device) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, std::string &value);
    void setRange(const char *name, const char *range); // unnamed in retail
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    IDevice *device;
};

}

}

class Application {
public:
    static Application *s_application;

unsigned char unknown_00[96956];
glitch::IDevice *device;;
};

class CCarMorphingMesh {
public:
    float getFrontWeight();
    float getBackWeight();
    void setFrontWeight(float weight);
    void setBackWeight(float weight);
};

class LevelObject {
    enum Flag { CAN_DESPAWN = 1 << 7 };

public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void damage(int amount, int type, int unknown_3, int unknown_4); // name inferred
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void addDebugTab(); // name inferred
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual void slot_164();
    virtual void slot_168();
    virtual void slot_16c();
    virtual void slot_170();
    virtual void slot_174();
    virtual void slot_178();
    virtual void slot_17c();
    virtual void slot_180();
    virtual void slot_184();
    virtual void slot_188();
    virtual void slot_18c();
    virtual void explode(bool unknown_1, bool unknown_2); // name inferred

    GlitchString getIdString() const;
    bool canDespawn() const { return (flags & CAN_DESPAWN) != 0; }
    void setCanDespawn(bool on)
    {
        if (on)
            flags |= CAN_DESPAWN;
        else
            flags &= ~CAN_DESPAWN;
    }
    bool isActor() const;

    int unknown_04;
    unsigned int flags;
    unsigned char unknown_0c[68];
    int metatype;
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

class Vehicle : public LevelObject {
public:
    void openDoor(int door);
    void closeDoor(int door);
    void resetDoorsAnimations();
    void debugDoors();
    void immobilize();
    void mobilize();
    void setFireSwitch(bool on);
    int getSeatCount() const { return seatCount; }
    int getDoorCount() const { return doorCount; }
    LevelObject *getSeatOccupant(int seat) const;

unsigned char unknown_54[1400];
CCarMorphingMesh *morphingMesh;;
unsigned char unknown_5d0[512];
int seatCount;;
int doorCount;;
unsigned char unknown_7d8[20];
bool debugDummies;;
bool debugSpeed;;
bool debugDamage;;
bool drawDoors;;
bool debugVelocity;;
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    static bool isJetpack(int metatype);
    void disable(LevelObject *object, bool unknown_1);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    bool isActiveCamera(int mode) const;
    void enterMode(int mode, LevelObject *target, float time, int unknown_4);
};

extern bool g_debug_jetpackLean;
extern bool g_update_h;
extern bool g_update_v;
extern bool g_apply_lean_from_jetpack;
extern bool g_smooth_h;
extern bool g_smooth_v;
extern bool g_smooth_ratio;
extern float g_max_velocity;
extern float g_max_dh_rate;
extern float g_max_dv_rate;
extern float g_max_dratio_rate;

class VehicleTab : public glitch::debugger::CTweakable {
public:
    VehicleTab(Vehicle *vehicle, const char *prefix, const char *suffix);
    __attribute__((used)) virtual ~VehicleTab() {}
    virtual void onSetValue(const std::string &name);

private:
    Vehicle *vehicle;
    std::string button;
    int damagePercent;
    bool onFire;
    bool canDespawn;
    float frontWeight;
    float backWeight;
};

VehicleTab::VehicleTab(Vehicle *vehicle, const char *prefix, const char *suffix)
    : CTweakable(Application::s_application->device), vehicle(vehicle), damagePercent(0)
{
    char title[64];
    sprintf(title, "%s%s%s", prefix, vehicle->getIdString().c_str(), suffix);
    instanceName = title;
    button = "{button}";

    if (GameObjectManager::isJetpack(this->vehicle->metatype)) {
        pushGroup("Lean");
        registerVariable("Debug lean", g_debug_jetpackLean);
        registerVariable("Update horizontal", g_update_h);
        registerVariable("Update vertical", g_update_v);
        registerVariable("Update lean from jetpack", g_apply_lean_from_jetpack);
        registerVariable("Max velocity", g_max_velocity);
        setRange("Max velocity", "[1.0f,10000.0f]");
        pushGroup("Smoothing");
        registerVariable("Horizontal", g_smooth_h);
        registerVariable("Vertical", g_smooth_v);
        registerVariable("Weights", g_smooth_ratio);
        registerVariable("Max horizontal rate", g_max_dh_rate);
        setRange("Max horizontal rate", "[0.0f,10.0f]");
        registerVariable("Max vertical rate", g_max_dv_rate);
        setRange("Max vertical rate", "[0.0f,10.0f]");
        registerVariable("Max weights rate", g_max_dratio_rate);
        setRange("Max weights rate", "[0.0f,10.0f]");
        popGroup();
        popGroup();
    }

    registerVariable("Debug velocity", this->vehicle->debugVelocity);
    registerVariable("Debug speed", this->vehicle->debugSpeed);
    registerVariable("Debug dummies", this->vehicle->debugDummies);
    registerVariable("Debug damage", this->vehicle->debugDamage);
    registerVariable("Debug doors", this->vehicle->drawDoors);
    registerVariable("Open all doors", button);
    registerVariable("Close all doors", button);
    registerVariable("Reset doors", button);
    registerInteger("Damage percent", damagePercent);
    setRange("Damage percent", "[0,100]");
    if (this->vehicle->morphingMesh) {
        frontWeight = this->vehicle->morphingMesh->getFrontWeight();
        registerVariable("Deform front", frontWeight);
        setRange("Deform front", "[0,1]");
        backWeight = this->vehicle->morphingMesh->getBackWeight();
        registerVariable("Deform back", backWeight);
        setRange("Deform back", "[0,1]");
    }
    registerVariable("Immobilize", button);
    registerVariable("Mobilize", button);
    onFire = false;
    registerVariable("Set on fire", onFire);
    registerVariable("Add occupant tabs", button);
    registerVariable("Debug occupants", button);
    registerVariable("Debug doors state", button);
    registerVariable("Explode", button);
    registerVariable("Destroy", button);
    registerVariable("Debug camera", button);
    canDespawn = this->vehicle->canDespawn();
    registerVariable("Can despawn", canDespawn);
    if (this->vehicle->isActor())
        registerVariable("Disable", button);
    else
        registerVariable("Despawn", button);
}

void VehicleTab::onSetValue(const std::string &name)
{
    if (name == "Can despawn") {
        vehicle->setCanDespawn(canDespawn);
    } else if (name == "Open all doors") {
        for (int i = 0; i < vehicle->getDoorCount(); ++i)
            vehicle->openDoor(i);
    } else if (name == "Close all doors") {
        for (int i = 0; i < vehicle->getDoorCount(); ++i)
            vehicle->closeDoor(i);
    } else if (name == "Reset doors") {
        vehicle->resetDoorsAnimations();
    } else if (name == "Damage percent") {
        vehicle->damage(damagePercent, 13, 0, -1);
    } else if (name == "Disable") {
        GameObjectManager::sGom.disable(vehicle, false);
    } else if (name == "Despawn") {
        GameObjectManager::sGom.disable(vehicle, false);
    } else if (name == "Explode") {
        vehicle->explode(true, true);
    } else if (name == "Destroy") {
        vehicle->explode(false, false);
    } else if (name == "Set on fire") {
        vehicle->setFireSwitch(onFire);
    } else if (name == "Add occupant tabs") {
        for (int i = 0; i < vehicle->getSeatCount(); ++i) {
            if (vehicle->getSeatOccupant(i))
                vehicle->getSeatOccupant(i)->addDebugTab();
        }
    } else if (name == "Debug occupants") {
        glf::Console::Println("Occupants:\n");
        for (int i = 0; i < vehicle->getSeatCount(); ++i) {
            glf::Console::Println("\t%i ", i);
            if (vehicle->getSeatOccupant(i))
                vehicle->getSeatOccupant(i);
            else
                glf::Console::Println("-empty-\n");
        }
    } else if (name == "Debug doors state") {
        vehicle->debugDoors();
    } else if (name == "Deform front") {
        vehicle->morphingMesh->setFrontWeight(frontWeight);
    } else if (name == "Deform back") {
        vehicle->morphingMesh->setBackWeight(backWeight);
    } else if (name == "Debug camera") {
        if (CameraManager::getInstance()->isActiveCamera(5))
            CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
        else
            CameraManager::getInstance()->enterMode(5, vehicle, 0.0f, 0);
    } else if (name == "Immobilize") {
        vehicle->immobilize();
    } else if (name == "Mobilize") {
        vehicle->mobilize();
    }
}
