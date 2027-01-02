// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// GSInGameMenu::stopGameAndGoToMainMenu, which runs one step of the way from the game to the main menu at each call.
// It is apart from GSInGameMenu.cpp because it needs the partial layouts of many other classes. The names of the members
// and of the virtual functions of these classes are inferred.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
void *operator new(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

inline void operator delete(void *, const char *, int, int) {}

template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string();
    const T *c_str() const { return data; }

private:
    T *data;
};

template <class T> inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template <class T, class Allocator> class vector {
public:
    T &operator[](unsigned int index) { return first[index]; }
    unsigned int size() const { return last - first; }
    void clear()
    {
        std::_Destroy(first, last);
        last = first;
    }

private:
    T *first;
    T *last;
    T *limit;
};
}

struct vector3df {
    ~vector3df() {}

    float X, Y, Z;
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;
typedef std::vector<int, GameAllocator<int> > IntVector;

// The local copy of vector<int>::resize() at 0x419dec has the zero value folded in. It has no symbol; the name is
// inferred.
void resizeZeroed(IntVector &values, unsigned int count);

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[11];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();

    void stopAllSounds();
    void endCutscene();
    // At 0x41a1a0, without a symbol; the name is inferred.
    vox::EmitterHandle playMenuSound(const char *name, bool loop);
};

class Stream {
public:
    virtual ~Stream() {}
};

class ResStream : public Stream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_004[1052];
};

class DataStream : public Stream {
public:
    enum endian { LITTLE };

    DataStream(Stream &stream, endian order);

    void Skip(int count);
    int ReadInt();
    void ReadString(String &value);

private:
    int unknown_04[3];
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();

    static const char *GetDefaultFilename();
    void SampleAndSave(const char *name);

private:
    int unknown_00[4];
};

class Mission {
public:
    int getState() const;
    void idle();

    unsigned char unknown_00[56];
    int unknown_38;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    void missionAbort();
    void LockAllShopItem();
    void ThrowOutAllShopItem();
    void UnequipAllShopItem();
    void UnlockSafeHouse(const char *name) const;

    int unknown_00;
    Mission *mission;
};

class SideMissionManager {
public:
    static void stop(bool aborted);
};

class InGameTextLayout {
public:
    void setMissionComplete(int money, int duration);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *inGameText;
};

class Skill {
public:
    void UpgradeSkill();
};

class Skills {
public:
    void ResetSkills();
    Skill *GetSkill(const String &name) const;
};

struct ObjectType {
    unsigned char unknown_00[16];
    int category;
    int unknown_14;
    unsigned long long flags;
};

class Vehicle;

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

namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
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
    virtual void resetControls();
    virtual void removeFromGame();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void enableControls(bool enable);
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
    virtual void hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void leaveVehicle(bool immediately);
    virtual void getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setDead(bool dead);
    virtual Vehicle *getVehicle();
    virtual void isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual void getWeapon() const;
    virtual void debug();
    virtual void damageArmor(int damage);
    virtual void damageAbsorbtion(int damage);
    virtual void notifyAttacked(LevelObject *attacker);
    virtual void addHealth(int amount, bool raiseMaximum);
    virtual void getAIController() const;
    virtual void hasGun() const;
    virtual void isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float angle, float strength);
    virtual void isTargetable();
    virtual void canDetect(LevelObject *object);
    virtual void getThreatFactor(LevelObject *object);
    virtual void openVehicleDoor(Vehicle *car);
    virtual void closeVehicleDoor(Vehicle *car);
    virtual void forceVehicleDoor(Vehicle *target, int door);
    virtual void startEnterVehicle(Vehicle *vehicle, int door);
    virtual void endEnterVehicle(Vehicle *vehicle, int door);
    virtual void startExitVehicle(Vehicle *vehicle);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle *vehicle);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle *vehicle);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void endThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void startPushOutOfVehicle(Vehicle *car, int);
    virtual void endPushOutOfVehicle(Vehicle *, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle *vehicle, bool driving);
    virtual void exitVehicle();

    unsigned char unknown_04[16];
    LevelObject *next;
    unsigned char unknown_18[52];
    const ObjectType *type;
};

class Player : public LevelObject {
public:
    enum eContext { CONTEXT_NORMAL };

    void switchContext(eContext context, bool force);
    void setLastUsedVehicle(Vehicle *vehicle);
    void setLevel(int level, bool notify);
    void setOldLevelProgress(int progress);
    void setNewLevelProgress(int progress);
    void setCash(int cash);

    static Player *s_player;

    unsigned char unknown_050[1584];
    int unknown_680;
    unsigned char unknown_684[1164];
    Skills skills;
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    LevelObject *GetFirst(int list) const;
};

class GPS {
public:
    void clean();
};

class GPSManager {
public:
    static GPSManager *getInstance();

    void disableMissionGPS();
    void disableManualGPS();

    GPS *missionGPS;
    unsigned char unknown_04[64];
    std::vector<vector3df, GameAllocator<vector3df> > missionDestinations;
};

class CControlManager {
public:
    void exit();
};

class CameraManager {
public:
    static CameraManager *getInstance();

    void updateUpVector(float elapsed);
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();

    void resetWantedLevel();
};

class TouchScreenBase {
public:
    void disable();
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96980];
    TouchScreenBase *touchScreen;
    unsigned char unknown_17ad8[28];
    CControlManager *controlManager;
};

class Script {
public:
    enum eType { TYPE_ANY };

    void runNow();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();

    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class StateBase {
public:
    virtual ~StateBase();
};

class GSMain : public StateBase {
public:
    class IntraState {
    public:
        virtual ~IntraState();
    };

    class MainMenu : public IntraState {
    public:
        MainMenu();
        virtual ~MainMenu();

    private:
        int unknown_04[6];
    };

    GSMain();

    void playMainMenuMusic();

    IntraState *intraState;
    int unknown_08[2];
};

class StateMachine {
public:
    static StateMachine *getInstance();

    void popState();
    template <class State> State *pushState()
    {
        State *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) State;
        _pushState(state);
        return state;
    }

private:
    void _pushState(StateBase *state);
};

// The start of a game, which Level.gmap holds.
struct SpecialLevel {
    int level;
    int cash;
    String safeHouse;
    String secondSafeHouse;
    IntVector skills;
};

extern SpecialLevel specialLevel;
extern bool g_showNothingUntilFirstCinematicHasLoaded;
extern int gLastWantedLevelTime;
extern bool s_SaveLoadDoneIAP;

class GSInGameMenu {
public:
    void stopGameAndGoToMainMenu();
};

// The step, a static variable at 0xe8a348 that update() counts; its name comes from the message below.
extern __attribute__((visibility("hidden"))) int sbLoadMainMenu;

void GSInGameMenu::stopGameAndGoToMainMenu()
{
    glf::Console::Println("GSInGameMenu::stopGameAndGoToMainMenu(), sbLoadMainMenu = %d", sbLoadMainMenu);
    if (sbLoadMainMenu == 0) {
        g_showNothingUntilFirstCinematicHasLoaded = true;
        if (StoryManager::getInstance()->mission->getState() == 5) {
            StoryManager::getInstance()->missionAbort();
        } else {
            SaveGame save;
            save.SampleAndSave(SaveGame::GetDefaultFilename());
        }
    } else if (sbLoadMainMenu == 1) {
        SideMissionManager::stop(true);
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->setMissionComplete(-1, 3000);
        StoryManager::getInstance()->mission->idle();
    } else if (sbLoadMainMenu == 2) {
        Player::s_player->switchContext(Player::CONTEXT_NORMAL, false);
    } else if (sbLoadMainMenu == 3) {
        SoundManager::getInstance()->stopAllSounds();
        SoundManager::getInstance()->endCutscene();
    } else if (sbLoadMainMenu == 4) {
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
    } else if (sbLoadMainMenu == 5) {
        if (Player::s_player->getVehicle())
            Player::s_player->exitVehicle();
    } else if (sbLoadMainMenu == 6) {
        for (LevelObject *object = GameObjectManager::sGom.GetFirst(2); object; object = object->next) {
            if (object->type->category == 13)
                object->removeFromGame();
            if (object->type->flags & 8)
                object->setDead(true);
        }
    } else if (sbLoadMainMenu == 7) {
        StoryManager::getInstance()->mission->unknown_38 = 0;
        Player::s_player->leaveVehicle(true);
        Player::s_player->setLastUsedVehicle(0);
        Player::s_player->setLevel(-1, false);
        Player::s_player->unknown_680 = -1;
        Player::s_player->setOldLevelProgress(0);
        Player::s_player->setNewLevelProgress(0);
    } else if (sbLoadMainMenu == 8) {
        ResStream file("Level.gmap", 1);
        DataStream stream(file, DataStream::LITTLE);
        stream.Skip(8);
        specialLevel.level = stream.ReadInt();
        specialLevel.cash = stream.ReadInt();
        stream.ReadString(specialLevel.safeHouse);
        stream.ReadString(specialLevel.secondSafeHouse);
        resizeZeroed(specialLevel.skills, stream.ReadInt());
        for (int i = 0; i < specialLevel.skills.size(); ++i)
            specialLevel.skills[i] = stream.ReadInt();
    } else if (sbLoadMainMenu == 9) {
        StoryManager::getInstance()->LockAllShopItem();
        Player::s_player->setCash(specialLevel.cash);
    } else if (sbLoadMainMenu == 10) {
        Player::s_player->skills.ResetSkills();
        Skill *skill = Player::s_player->skills.GetSkill("health");
        for (int i = 0; i < specialLevel.skills[0]; ++i)
            skill->UpgradeSkill();
    } else if (sbLoadMainMenu == 11) {
        Skill *skill = Player::s_player->skills.GetSkill("strength");
        for (int i = 0; i < specialLevel.skills[1]; ++i)
            skill->UpgradeSkill();
    } else if (sbLoadMainMenu == 12) {
        Skill *skill = Player::s_player->skills.GetSkill("driving");
        for (int i = 0; i < specialLevel.skills[2]; ++i)
            skill->UpgradeSkill();
    } else if (sbLoadMainMenu == 13) {
        Skill *skill = Player::s_player->skills.GetSkill("shooting");
        for (int i = 0; i < specialLevel.skills[3]; ++i)
            skill->UpgradeSkill();
    } else if (sbLoadMainMenu == 14) {
        StoryManager::getInstance()->LockAllShopItem();
        StoryManager::getInstance()->ThrowOutAllShopItem();
    } else if (sbLoadMainMenu == 15) {
        StoryManager::getInstance()->UnequipAllShopItem();
        StoryManager::getInstance()->UnlockSafeHouse(specialLevel.safeHouse.c_str());
        StoryManager::getInstance()->UnlockSafeHouse(specialLevel.secondSafeHouse.c_str());
    } else if (sbLoadMainMenu == 16) {
        GPSManager *manager = GPSManager::getInstance();
        manager->missionGPS->clean();
        manager->missionDestinations.clear();
        manager->disableMissionGPS();
        manager->disableManualGPS();
    } else if (sbLoadMainMenu == 17) {
        Player::s_player->resetControls();
        Player::s_player->enableControls(true);
        Application::s_application->controlManager->exit();
        CameraManager::getInstance()->updateUpVector(0.0f);
    } else if (sbLoadMainMenu == 18) {
        SoundManager::getInstance()->playMenuSound("menu_ok", false);
        WantedLevelManager::getInstance()->resetWantedLevel();
        gLastWantedLevelTime = 0;
        g_showNothingUntilFirstCinematicHasLoaded = true;
        s_SaveLoadDoneIAP = false;
        Application::s_application->touchScreen->disable();
    } else if (sbLoadMainMenu == 19) {
        StateMachine::getInstance()->popState();
        ScriptManager::getInstance()->getScriptFromName("FromInGameMenuToMainMenu", Script::TYPE_ANY)->runNow();
        GSMain *state = StateMachine::getInstance()->pushState<GSMain>();
        delete state->intraState;
        state->intraState = new GSMain::MainMenu;
        state->playMainMenuMusic();
    }
}
