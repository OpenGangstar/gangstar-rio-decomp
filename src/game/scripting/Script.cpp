// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/scripting/Script.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// LevelObject also holds slots that retail adds in the derived classes.

#include "EventManager.h"

extern "C" void *memset(void *destination, int value, unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int type);

#define SCRIPT_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Scripts/Script.cpp"

template <class T> class GameAllocator;

namespace std {
template <class T> struct char_traits;
template <class C, class Traits, class Allocator> class basic_string {
public:
    int compare(const C *text) const;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

extern bool gDebugAllScripts;
extern bool gDebugOnScreen;

struct ObjectTypeInfo {
    int unknown_00[6];
    unsigned long long flags;
};

class Character;
class LevelObject;
class Vehicle;
namespace Structs {
class GameObjectBasic;
}
namespace glf {
class Rtti;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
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
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float amount);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual LevelObject *getVehicle();

    bool isCharacter() const { return (typeInfo->flags & 2) != 0; }

    unsigned char unknown_004[72];
    ObjectTypeInfo *typeInfo;
};

class Character : public LevelObject {
public:
    LevelObject *getGuardZone();
    bool hasStateFlags(unsigned long long mask) const { return (stateFlags & mask) == mask; }
    void setNameStrID(int id);

    unsigned char unknown_050[1580];
    int level;
    unsigned char unknown_680[436];
    LevelObject *source;
    LevelObject *destination;
    LevelObject *vehicle;
    unsigned char unknown_840[16];
    Character *followTarget;
    unsigned char unknown_854[48];
    int unknown_884;
    unsigned char unknown_888[48];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[160];
    LevelObject *target;
};

class Player : public Character {
public:
    enum eContext { CONTEXT_ANY = -1, CONTEXT_FORCE_32BIT = 0x7fffffff };

    static Player *s_player;

    unsigned char unknown_964[648];
    LevelObject *teleport;
    unsigned char unknown_bf0[36];
    eContext context;
};

class LevelObjectOwner;

class GameObjectManager {
public:
    void ReleaseOwnedObjects(LevelObjectOwner *owner);

    static GameObjectManager sGom;
};

class InGameTextLayout {
public:
    void setRacePosition(const char *text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
};

class IStreamBase;

class IScriptCommand {
public:
    virtual void setup();
    virtual void skip();
    virtual void skipInGame();
    virtual bool update(int elapsed);
    virtual void exit();
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    virtual int getType() const;
    virtual void readData(IStreamBase *stream);
    virtual const char *getName() const;
    virtual void print(int unknown, bool new_line) const;
};

namespace ScriptCommands {
class MissionStart : public IScriptCommand {
public:
    int getMissionID();
};

class MissionStoreID : public IScriptCommand {
public:
    int getMissionID();
};

class StoryWaitLevel : public IScriptCommand {
public:
    int getLevel() const;
};
}

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    static const char *GetDefaultScriptsFilename();
    void SampleAndSave(const char *filename);
    void SampleAndSaveScripts(const char *filename);

private:
    int unknown_00[2];
};

class Script {
public:
    enum eType { TYPE_MISSION = 0, TYPE_FORCE_32BIT = 0x7fffffff };
    enum eState {
        STATE_LOCKED = 0,
        STATE_FROZEN = 1,
        STATE_RUNNING = 2,
        STATE_BLOCKED = 3,
        STATE_SUSPENDED = 4,
        STATE_FORCE_32BIT = 0x7fffffff
    };
    enum {
        COMMAND_MISSION_START = 124,
        COMMAND_MISSION_END = 125,
        COMMAND_MISSION_STORE_ID = 129,
        COMMAND_STORY_WAIT_LEVEL = 212
    };

    Script(int capacity, eType type);
    ~Script();

    LevelObject *findObject(const GameString &name) const;
    LevelObject *findObject(int id) const;
    void addCommand(IScriptCommand *command);
    bool nextCommand();
    void skipInGame(int elapsed);
    void reset(eState state);
    void rewind(int commandType, bool fromEnd);
    void rewindTo(int commandType);
    void forward(int commandType);
    void updateAI();
    void update(int elapsed);
    void finalize();
    static const char *stateToString(eState state);
    void setState(eState state, Player::eContext context);
    void suspend();
    void resume();
    IScriptCommand *peekCommand(int offset) const;
    void playScript(int id);
    void lock();
    void freeze(int commandType);
    void run();
    void runNow();
    int getMissionID() const;
    int getMinimumLevel() const;

    bool ended() const { return current == count; }

private:
    int capacity;
    int count;
    int current;
    int timesPlayed;
    eType type;
    IScriptCommand **commands;
    Character *target;
    eState state;
    Script *parent;
    Player::eContext context;
    bool skippable;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    static LevelObject *findObject(const GameString &name);
    Script *getScript(int id, Script::eType type) const;
    const Script *getSaveOnScriptEnd() const;
    void setSaveOnScriptEnd(const Script *script);
    bool areBlockingCommandsSkipped() const;
    bool isInBdaeCinematic() const;
};

Script::Script(int capacity, eType type)
    : capacity(capacity), count(0), current(-1), timesPlayed(0), type(type), commands(0), target(0),
      state(STATE_LOCKED), parent(0), context(Player::CONTEXT_ANY), skippable(false)
{
    if (capacity > 0) {
        commands = static_cast<IScriptCommand **>(CustomAlloc(capacity * sizeof(int), SCRIPT_FILE, 76, 2));
        memset(commands, 0, this->capacity * sizeof(int));
    } else {
        this->capacity = 0;
    }
}

Script::~Script()
{
    if (commands) {
        for (int i = 0; i < count; ++i)
            delete commands[i];
        delete[] commands;
        commands = 0;
    }
}

LevelObject *Script::findObject(const GameString &name) const
{
    if (name.compare("Player") == 0)
        return Player::s_player;
    if (name.compare("Null") == 0)
        return 0;
    if (name.compare("Subject") == 0)
        return target;
    if (name.compare("Source") == 0)
        return target ? target->source : 0;
    if (name.compare("Destination") == 0)
        return target ? target->destination : 0;
    if (name.compare("GuardZone") == 0)
        return target && target->isCharacter() ? target->getGuardZone() : 0;
    if (name.compare("Cover") == 0)
        return 0;
    if (name.compare("Target") == 0) {
        if (target)
            return target->target;
        return 0;
    }
    if (name.compare("Vehicle") == 0)
        return target ? target->vehicle : 0;
    if (name.compare("FollowTarget") == 0) {
        if (target->isCharacter())
            return target->followTarget;
        return 0;
    }
    if (name.compare("FollowTargetVehicle") == 0) {
        if (target->isCharacter()) {
            Character *followed = target->followTarget;
            if (followed->isCharacter() && followed->unknown_884 && followed->hasStateFlags(256))
                return followed->getVehicle();
        }
        return 0;
    }
    if (name.compare("FollowTargetTarget") == 0) {
        if (target->isCharacter()) {
            Character *followed = target->followTarget;
            if (followed->isCharacter())
                return followed->target;
        }
        return 0;
    }
    if (name.compare("Teleport") == 0)
        return Player::s_player->teleport;
    return ScriptManager::findObject(name);
}

LevelObject *Script::findObject(int id) const
{
    if (!target)
        return 0;
    switch (id) {
    case 1:
        return target->source;
    case 2:
        return target->destination;
    case 3:
        return target->target;
    case 4:
        return target->vehicle;
    case 5:
        return Player::s_player;
    case 7:
        return target->isCharacter() ? target->followTarget : 0;
    case 9:
        return target->isCharacter() ? target->followTarget->vehicle : 0;
    case 10:
        return target->isCharacter() ? target->followTarget->target : 0;
    case 8:
        return target->isCharacter() ? target->followTarget->destination : 0;
    }
    return 0;
}

void Script::addCommand(IScriptCommand *command)
{
    if (count < capacity)
        commands[count++] = command;
}

void Script::skipInGame(int)
{
    if (ended())
        return;
    if (current < 0)
        current = 0;
    for (; current < count; ++current) {
        if (commands[current]) {
            if (commands[current]->getType() == COMMAND_MISSION_END)
                break;
            commands[current]->skipInGame();
        }
    }
    --current;
}

void Script::reset(eState newState)
{
    current = -1;
    setState(newState, Player::CONTEXT_ANY);
    GameObjectManager::sGom.ReleaseOwnedObjects(reinterpret_cast<LevelObjectOwner *>(this));
}

void Script::rewind(int commandType, bool fromEnd)
{
    if (fromEnd && (ended() || current < 0))
        current = count - 1;
    if (!ended()) {
        while (current >= 0) {
            int index = current--;
            if (commands[index]) {
                commands[index]->revert();
                if (commands[index]->getType() == commandType)
                    return;
            }
        }
    }
    reset(STATE_LOCKED);
}

void Script::forward(int)
{
    if (!ended()) {
        for (int i = 0; i < count; ++i)
            nextCommand();
    }
    reset(STATE_LOCKED);
}

void Script::updateAI()
{
    for (int i = 0; i < count; ++i) {
        if (commands[i])
            commands[i]->setup();
    }
}

void Script::finalize()
{
    ++timesPlayed;
    rewind(-1, false);
    setState(STATE_LOCKED, Player::CONTEXT_ANY);
    if (parent)
        parent->setState(STATE_RUNNING, Player::CONTEXT_ANY);
    if (this == ScriptManager::getInstance()->getSaveOnScriptEnd()) {
        ScriptManager::getInstance()->setSaveOnScriptEnd(0);
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
        save.SampleAndSaveScripts(SaveGame::GetDefaultScriptsFilename());
    }
}

const char *Script::stateToString(eState state)
{
    switch (state) {
    case STATE_LOCKED:
        return "LOCKED";
    case STATE_FROZEN:
        return "FROZEN";
    case STATE_RUNNING:
        return "RUNNING";
    case STATE_BLOCKED:
        return "BLOCKED";
    case STATE_SUSPENDED:
        return "SUSPENDED";
    default:
        return "UNKNOWN";
    }
}

void Script::setState(eState newState, Player::eContext newContext)
{
    if (newState == STATE_RUNNING) {
        if (newContext == Player::CONTEXT_ANY)
            newContext = Player::s_player->context;
        else if (newContext != Player::s_player->context)
            newState = STATE_FROZEN;
        context = newContext;
    }
    state = newState;
}

void Script::suspend()
{
    if (commands[current])
        commands[current]->suspend();
    setState(STATE_SUSPENDED, Player::CONTEXT_ANY);
}

void Script::resume()
{
    if (state == STATE_SUSPENDED) {
        if (commands[current])
            commands[current]->resume();
        setState(STATE_RUNNING, Player::CONTEXT_ANY);
    }
}

IScriptCommand *Script::peekCommand(int offset) const
{
    int index = current + offset;
    if (index < 0)
        index = 0;
    if (index < count)
        return commands[index];
    return 0;
}

void Script::playScript(int id)
{
    Script *child = ScriptManager::getInstance()->getScript(id, type);
    child->parent = this;
    child->setState(STATE_RUNNING, Player::CONTEXT_ANY);
    setState(STATE_BLOCKED, Player::CONTEXT_ANY);
}

void Script::lock()
{
    rewind(-1, false);
    setState(STATE_LOCKED, Player::CONTEXT_ANY);
}

void Script::freeze(int commandType)
{
    rewind(commandType, false);
    setState(STATE_FROZEN, Player::CONTEXT_ANY);
}

void Script::run()
{
    setState(STATE_RUNNING, Player::CONTEXT_ANY);
}

void Script::runNow()
{
    run();
    update(0);
}

int Script::getMissionID() const
{
    for (int i = 0; i < count; ++i) {
        if (commands[i] && commands[i]->getType() == COMMAND_MISSION_START)
            return static_cast<ScriptCommands::MissionStart *>(commands[i])->getMissionID();
    }
    for (int i = 0; i < count; ++i) {
        if (commands[i]) {
            switch (commands[i]->getType()) {
            case COMMAND_MISSION_STORE_ID:
                return static_cast<ScriptCommands::MissionStoreID *>(commands[i])->getMissionID();
            }
        }
    }
    return -1;
}

int Script::getMinimumLevel() const
{
    for (int i = 0; i < count; ++i) {
        if (commands[i]) {
            switch (commands[i]->getType()) {
            case COMMAND_STORY_WAIT_LEVEL:
                return static_cast<ScriptCommands::StoryWaitLevel *>(commands[i])->getLevel();
            }
        }
    }
    return -1;
}

void Script::rewindTo(int commandType)
{
    if (!ended()) {
        for (; current >= 0; --current) {
            if (commands[current]) {
                if (commands[current]->getType() == commandType)
                    return;
                commands[current]->revert();
            }
        }
    }
}
