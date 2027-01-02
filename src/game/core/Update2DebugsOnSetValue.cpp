// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Update2Debugs::onSetValue, apart from Update2Debugs.cpp because the class there marks its destructor "used".
// Names of slots and of flags are inferred from use; unknown_ members are named after their offset.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// LevelObject also holds slots that retail adds in the derived classes.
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

class Character;
class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
class quaternion;
template <class T> class aabbox3d;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class LevelObject {
public:
    enum { FLAG_KEEP = 0x80 }; // name inferred

    bool isCharacter() const { return metatype->isType(Metatype::TYPE_CHARACTER); }
    void setKeep(bool keep)
    {
        if (keep)
            flags |= FLAG_KEEP;
        else
            flags &= ~FLAG_KEEP;
    }

    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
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
    bool shutsDown(const LevelObject *object) const
    {
        if (shutDownCharacter)
            return object->isCharacter();
        return false;
    }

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
            // The hint is inferred: it gives the object more weight than "this", and with that retail's registers.
            if (__builtin_expect(shutsDown(object), true))
                static_cast<Character *>(object)->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
        }
    }
}
