// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/scripting/Script.cpp.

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

class LevelObject {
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
    virtual void slot_d0();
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
    virtual void slot_fc();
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

class EventManager {
public:
    static EventManager *getInstance();
    void refresh();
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

class IScriptCommand {
public:
    virtual void setup();
    virtual void skip();
    virtual void skipInGame();
    virtual bool update(int elapsed);
    virtual void end();
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    virtual int getType() const;
    virtual void slot_24();
    virtual const char *getDebugText();
    virtual void printDebug(bool unknown_1, bool unknown_2);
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
