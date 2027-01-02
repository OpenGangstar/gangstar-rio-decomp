// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The base classes follow RoundRobinTweaks.cpp. Member names are inferred from the
// names that the constructor registers.

namespace std {
template <class T> struct char_traits;
template <class T> class allocator {
public:
    allocator() {}
    ~allocator() {}
};
template <class T, class Traits, class Allocator> class basic_string {
public:
    int compare(const T *text) const;
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        void _M_dispose(const Allocator &allocator);
    };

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
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
struct quaternion {
    float X, Y, Z, W;
};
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
    void *instance;
};
} }

class LevelObject {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual void unknown_v074(); virtual void unknown_v078();
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void unknown_v080();
    virtual void SetRotation(const glitch::core::quaternion &value);
    virtual void moveTo(LevelObject *target);
};

class Character : public LevelObject {
public:
    void elevate(float height);
};

class Player : public Character {
public:
    static Player *s_player;

    // Uncertain: flips the first of the flags at 0x6cc before the player is lifted.
    void toggleFlag() { m_flag6cc = !m_flag6cc; }

    unsigned char unknown_004[1736];
    bool m_flag6cc;
};

class Script {
public:
    enum eType { TYPE_0 };

    void run();
    void update(int time);
    void rewind(int line, bool unknown);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScript(int id, Script::eType type) const;
    const char *getScriptNameFromID(int id) const;
};

class GameObjectManager {
public:
    void enable(LevelObject *object);
    void disable(LevelObject *object, bool unknown);

    static GameObjectManager sGom;
};

struct RandomEncounter {
    unsigned char unknown_00[20];
    int parentMarker;
    int spotType;
    int script;
};

class RandomEncounterManager {
public:
    static RandomEncounterManager *getInstance();
    LevelObject *findRandomEncounterSpot(glitch::core::vector3d<float> position, int type) const;
    LevelObject *findRandomEncounterParentMarker(int id) const;

    unsigned char unknown_00[8];
    int encounterCount;
    unsigned char unknown_0c[8];
    RandomEncounter *encounters;
    unsigned char unknown_18[8];
    LevelObject *activeSpot;
    LevelObject *parentMarker; // Name inferred.
    RandomEncounter *activeEncounter;
};

// Debug menu for the random encounters. A name written to one of the strings selects
// the encounter to act on.
class RandomEncountersTweaks : public glitch::debugger::CTweakable {
public:
    RandomEncountersTweaks();
    __attribute__((noinline)) virtual ~RandomEncountersTweaks() {}
    virtual void onSetValue(const std::string &name);

private:
    int encounter;
    bool debugScript;
    bool teleportToParentMarker;
    std::string run;
    std::string rewind;
    std::string print;
    std::string teleport;
    std::string rewindActive;
    std::string printActive;
    std::string teleportToActive;
    LevelObject *spot;
};

void RandomEncountersTweaks::onSetValue(const std::string &name)
{
    if (name == "Run encouter") {
        const int script = RandomEncounterManager::getInstance()->encounters[encounter].script;
        const int spotType = RandomEncounterManager::getInstance()->encounters[encounter].spotType;
        const int marker = RandomEncounterManager::getInstance()->encounters[encounter].parentMarker;
        spot = RandomEncounterManager::getInstance()->findRandomEncounterSpot(Player::s_player->GetPosition(), spotType);
        LevelObject *parentMarker = RandomEncounterManager::getInstance()->findRandomEncounterParentMarker(marker);
        if (spot && parentMarker) {
            glitch::core::vector3d<float> position = spot->GetPosition();
            glitch::core::quaternion rotation = spot->GetRotation();
            parentMarker->SetPosition(position);
            parentMarker->SetRotation(rotation);
            GameObjectManager::sGom.enable(parentMarker);
            if (teleportToParentMarker) {
                Player::s_player->moveTo(spot);
                Player::s_player->toggleFlag();
                Player::s_player->elevate(300.0f);
            }
            Script *instance = ScriptManager::getInstance()->getScript(script, Script::TYPE_0);
            if (debugScript)
                glf::Console::Println("Script [%s]:\n", ScriptManager::getInstance()->getScriptNameFromID(script));
            instance->run();
            instance->update(0);
            GameObjectManager::sGom.disable(parentMarker, false);
        }
    } else if (name == "Rewind encouter") {
        ScriptManager::getInstance()->getScript(RandomEncounterManager::getInstance()->encounters[encounter].script, Script::TYPE_0)->rewind(-1, false);
    } else if (name == "Print encouter") {
        ScriptManager::getInstance()->getScript(RandomEncounterManager::getInstance()->encounters[encounter].script, Script::TYPE_0);
        glf::Console::Println("Script [%s]:\n", ScriptManager::getInstance()->getScriptNameFromID(RandomEncounterManager::getInstance()->encounters[encounter].script));
    } else if (name == "Teleport to encouter") {
        if (spot) {
            Player::s_player->moveTo(spot);
            Player::s_player->toggleFlag();
            Player::s_player->elevate(300.0f);
        }
    } else if (name == "Rewind active encouter") {
        RandomEncounter *active = RandomEncounterManager::getInstance()->activeEncounter;
        if (active) {
            const int script = active->script;
            if (script != -1)
                ScriptManager::getInstance()->getScript(script, Script::TYPE_0)->rewind(-1, false);
        }
    } else if (name == "Print active encouter") {
        RandomEncounter *active = RandomEncounterManager::getInstance()->activeEncounter;
        if (active) {
            const int script = active->script;
            if (script != -1) {
                ScriptManager::getInstance()->getScript(script, Script::TYPE_0);
                glf::Console::Println("Script [%s]:\n", ScriptManager::getInstance()->getScriptNameFromID(script));
            }
        }
    } else if (name == "Teleport to active encouter") {
        if (RandomEncounterManager::getInstance()->activeEncounter) {
            Player::s_player->moveTo(RandomEncounterManager::getInstance()->activeSpot);
            Player::s_player->toggleFlag();
            Player::s_player->elevate(300.0f);
        }
    }
}
