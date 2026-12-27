// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// GSInGameMenu::stopGameAndGoToMainMenu, which runs one step of the way from the game to the main menu at each call.
// It is apart from GSInGameMenu.cpp because it needs the partial layouts of many other classes. The names of the members
// and of the virtual functions of these classes are inferred.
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

class LevelObject {
public:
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
    virtual void resetControls();
    virtual void removeFromGame();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void enableControls(bool enable);
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void slot_0fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void leaveVehicle(bool immediately);
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void setDead(bool dead);
    virtual Vehicle *getVehicle();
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
    virtual void slot_190();
    virtual void slot_194();
    virtual void slot_198();
    virtual void slot_19c();
    virtual void slot_1a0();
    virtual void slot_1a4();
    virtual void slot_1a8();
    virtual void slot_1ac();
    virtual void slot_1b0();
    virtual void slot_1b4();
    virtual void slot_1b8();
    virtual void slot_1bc();
    virtual void slot_1c0();
    virtual void slot_1c4();
    virtual void slot_1c8();
    virtual void slot_1cc();
    virtual void slot_1d0();
    virtual void slot_1d4();
    virtual void slot_1d8();
    virtual void slot_1dc();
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
