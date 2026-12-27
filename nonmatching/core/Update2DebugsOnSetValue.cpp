// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 352 bytes as in retail, and every instruction agrees except for the registers of this and the
// object: retail has r6 and r5, but here they are r5 and r6 (19 words, with the pair that takes the free register).
// The named result of the driver test gives the block order of retail. Tried for the registers: the work in an inline
// member with a result, a named result of the last test, an early return, and no early inlining.
// Round 8, no new attempt; what the compiler decides, from -fdump-rtl-ira: "this" (pseudo 142) and the object (137)
// conflict with each other and have the same free registers, and IRA colours "this" directly before the object, so that it
// takes r5. In retail the object is coloured first. The rest follows: in retail r6 is free again after the last read of
// "this", so the 64-bit value of the type test takes r6 and r7; here the object still holds r6 and the value goes to r8.
// Round 9, two attempts: the work in an inline member without a result, with the two flags as values (20 words, the flags
// are then read before the call) or as references (the same 19 words). The coordinator's test with 6 to 180 PIC labels
// in front or behind changed nothing either.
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
    int compare(const T *text) const;

private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) == 0;
}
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
    void registerVariable(const char *name, std::string &value);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
} }

class Behavior;
class NPC;
class Vehicle;

class BehaviorManager {
public:
    static const Behavior *SHUTDOWN;
};

class AIController {
public:
    void setBehavior(const Behavior *behavior);
};

// The kind of a level object. The names are inferred.
class Metatype {
public:
    enum { TYPE_CHARACTER = 2 };

    bool isType(long long type) const { return (types & type) != 0; }

    unsigned char unknown_00[24];
    long long types;
    bool hasDriver;
};

class LevelObject {
public:
    enum { FLAG_KEEP = 0x80 }; // name inferred

    void setKeep(bool keep)
    {
        if (keep)
            flags |= FLAG_KEEP;
        else
            flags &= ~FLAG_KEEP;
    }

    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual void slot_0a4();
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void addToDebugger();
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

    int unknown_04;
    int flags;
    unsigned char unknown_0c[64];
    Metatype *metatype;
};

class Character : public LevelObject {
public:
    virtual AIController *getAIController() const;
};

class Vehicle : public LevelObject {
};

class SpawnPoint {
public:
    static LevelObject *spawn(int metatype);
};

class GameObjectManager {
public:
    Character *spawnNPCInVehicle(Vehicle *vehicle, int metatype, NPC *npc);

    static GameObjectManager sGom;
};

class Update2Debugs : public glitch::debugger::CTweakable {
public:
    static Update2Debugs *Create(glitch::IDevice *device);
    Update2Debugs(glitch::IDevice *device);
    virtual ~Update2Debugs() {}
    virtual void onSetValue(const std::string &name);

private:
    // The names of the first and the last member are inferred from their use.
    bool shutDownCharacter;
    bool debugJetpack;
    bool canDespawnJetpack;
    bool spawnDriver;
};

void Update2Debugs::onSetValue(const std::string &name)
{
    if (name == "Spawn Jetpack") {
        LevelObject *object = SpawnPoint::spawn(285);
        const bool debug = debugJetpack;
        const bool keep = canDespawnJetpack;
        if (object) {
            object->setKeep(keep);
            const bool withDriver = object->metatype->hasDriver && spawnDriver;
            if (withDriver) {
                Character *driver = GameObjectManager::sGom.spawnNPCInVehicle(static_cast<Vehicle *>(object), -1, 0);
                driver->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
                driver->setKeep(keep);
                if (debug)
                    driver->addToDebugger();
            }
            if (debug)
                object->addToDebugger();
            if (shutDownCharacter && object->metatype->isType(Metatype::TYPE_CHARACTER))
                static_cast<Character *>(object)->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
        }
    }
}
