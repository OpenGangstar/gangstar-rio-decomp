// FLAGS: -O3 -fno-strict-aliasing -fno-tree-vrp
// NOT MATCHING Script::update: 388 instead of 404 bytes. The instructions are the same, but retail places the first
// nextCommand call before the rest of the loop and repeats the final end test three times. Tried: while and for loops, the
// first call in a helper with or without the message, the state test in a helper, with and without -fno-tree-vrp.
// Also tried: six forms of the entry of the loop (a flag, a goto, the message first), each with four sets of flags.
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

void Script::update(int elapsed)
{
    EventManager *eventManager = EventManager::getInstance();
    ScriptManager *manager = ScriptManager::getInstance();
    if (state == STATE_RUNNING) {
        if (ended() || current != -1 || nextCommand()) {
            while (!ended()
                   && (state == STATE_RUNNING
                       || (state == STATE_BLOCKED && ScriptManager::getInstance()->areBlockingCommandsSkipped()))) {
                if (manager->areBlockingCommandsSkipped()) {
                    if (!skippable && !ScriptManager::getInstance()->isInBdaeCinematic())
                        break;
                    commands[current]->skip();
                } else if (!commands[current]->update(elapsed)) {
                    break;
                }
                commands[current]->end();
                nextCommand();
                eventManager->refresh();
            }
        } else {
            glf::Console::Println("It's required to have something log here. So I'm happy to announce that my little girl Candy would be deliverd soon today Jan 2nd, 2013. :x");
        }
    }
    if (ended())
        finalize();
}
