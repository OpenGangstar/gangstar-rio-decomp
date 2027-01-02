// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Script::update: runs the commands of a script until one of them has to wait.
// The loop tests "advanced" first, so GCC does not copy its head in front of the loop.
// Adapted from gangstar-mv-decomp src/game/scripting/Script.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// LevelObject also holds slots that retail adds in the derived classes.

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

class IStreamBase;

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

    bool start();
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
        if (!ended() && current == -1) {
            if (!nextCommand()) {
                glf::Console::Println("It's required to have something log here. So I'm happy to announce that my little girl Candy would be deliverd soon today Jan 2nd, 2013. :x");
                goto finished;
            }
        }
        {
            bool advanced = true;
            while (advanced && !ended()
                   && (state == STATE_RUNNING
                       || (state == STATE_BLOCKED && ScriptManager::getInstance()->areBlockingCommandsSkipped()))) {
                if (manager->areBlockingCommandsSkipped()) {
                    if (!skippable && !ScriptManager::getInstance()->isInBdaeCinematic()) {
                        advanced = false;
                        continue;
                    }
                    commands[current]->skip();
                } else {
                    advanced = commands[current]->update(elapsed);
                    if (!advanced)
                        continue;
                }
                commands[current]->end();
                nextCommand();
                eventManager->refresh();
            }
        }
    }
finished:
    if (ended())
        finalize();
}
