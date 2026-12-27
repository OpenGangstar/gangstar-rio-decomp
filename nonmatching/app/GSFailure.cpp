// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// All functions here, update included, also exist in src/game/app/GSFailure.cpp and match.
// Adapted from gangstar-mv-decomp, src/game/app/GSFailure.cpp.
// StateBase's virtuals are declared here but defined in StateBase's own file.
// Class views are partial; unknown slots follow the retail vtables.
void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    double getTimeStamp() const;
    void popState();

    static bool s_isFailure;
    static bool s_isBeingBusted;
    static bool s_wasArrested;
};

struct Rtti;

class StateBase {
public:
    StateBase() : unknown_04(0) {}
    virtual ~StateBase() {}
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *);
    virtual void dtor(const StateMachine *);
    virtual void pause(const StateMachine *);
    virtual void resume(const StateMachine *);
    virtual void update(StateMachine *);
    virtual void draw(const StateMachine *);
    virtual void draw2d(const StateMachine *);
    virtual void sleep(const StateMachine *);
    virtual void wakeup(const StateMachine *);
    virtual bool isDrawable();

private:
    int unknown_04;
};

namespace glitch {
class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime() const = 0;
};
}

struct Device {
    unsigned char unknown_00[28];
    glitch::ITimer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    static unsigned int getTime() { return GetInstance()->device->timer->getTime(); }
    void GetScreenDimensions(int &width, int &height) const;
    bool getPowerAConnected();

    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

namespace glf {
class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    void pauseAllSfx();
    void resumeAllSfx();
    void stop(const char *name, float fadeOut);
    void stopRadio();
    void endCutscene();

    unsigned char unknown_00[196];
    unsigned int radioFlags; // bit 0: the radio plays
};

class Vehicle {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void Stop();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void UpdateCarSounds();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void startDriving();
    virtual void stopDriving();
};

class WeaponInfos;

class Player {
public:
    enum eContext { CONTEXT_NONE = -1 };

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual bool isDead() const;
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual Vehicle *getVehicle() const;
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual void unknown_164();
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void unknown_178();
    virtual void unknown_17c();
    virtual void unknown_180();
    virtual void unknown_184();
    virtual void unknown_188();
    virtual void unknown_18c();
    virtual void unknown_190();
    virtual void unknown_194();
    virtual void unknown_198();
    virtual void unknown_19c();
    virtual void unknown_1a0();
    virtual void unknown_1a4();
    virtual void unknown_1a8();
    virtual void unknown_1ac();
    virtual void unknown_1b0();
    virtual void unknown_1b4();
    virtual void unknown_1b8();
    virtual void unknown_1bc();
    virtual void unknown_1c0();
    virtual void unknown_1c4();
    virtual void unknown_1c8();
    virtual void unknown_1cc();
    virtual void unknown_1d0();
    virtual void unknown_1d4();
    virtual void unknown_1d8();
    virtual void unknown_1dc();
    virtual void unknown_1e0();
    virtual void unknown_1e4();
    virtual void unknown_1e8();
    virtual void unknown_1ec();
    virtual void unknown_1f0();
    virtual void unknown_1f4();
    virtual void unknown_1f8();
    virtual void unknown_1fc();
    virtual void unknown_200();
    virtual void setBusted(bool busted);

    static Player *s_player;
    static bool s_minisaveTutoPopped;

    void clearGoto();
    void Respawn(int animation, bool unknown);
    int getCash();
    void setArmor(int armor);
    bool isBusted() const { return unknown_8fa && unknown_af0; }

    unsigned char unknownData_04[1544];
    int unknown_60c;
    unsigned char unknown_610[240];
    WeaponInfos *weaponInfos;
    unsigned char unknown_704[502];
    bool unknown_8fa;
    unsigned char unknown_8fb[501];
    bool unknown_af0;
    unsigned char unknown_af1;
    bool wasBusted;
    unsigned char unknown_af3[289];
    eContext context;
};

class Script {
public:
    enum eType { TYPE_0 = 0 };
    enum eState { STATE_2 = 2 };
    void setState(eState state, Player::eContext context);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    static int getFailureCause();
    void pause();
    void resume();
    bool isChapterStartup(const Script *script) const;
    void freezeRunningScripts(const Script *except, Player::eContext context, int flags);
    Script *getScriptFromName(const char *name, Script::eType type) const;

    static int s_failure;

    unsigned char unknown_00[20];
    Script *currentScript;
};

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;
    void clear();
};

struct Minimap {
    unsigned char unknown_00[132];
    Player *followedObject;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void show();
    void hide();
    void activateScreen();
    void deactivateScreen();
    void showMinisave();
    void blink(int item);
    void follow(Player *player)
    {
        if (minimap)
            minimap->followedObject = player;
    }

    unsigned char unknown_00[200];
    Minimap *minimap;
};

class CameraManager {
public:
    static CameraManager *getInstance();
};

class Mission {
public:
    int getState() const;
    void idle();
    void fail();

    unsigned char unknown_00[64];
    bool unknown_40;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    bool isInMission() const;

    static int s_bribeTimer;

    int unknown_00;
    Mission *mission;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    int getKeepWeaponsWhenBustedCost(Player *player);
    void lockWeaponInCarryingList(WeaponInfos &weapons, bool unknown);
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordNbArrests();
};

class InGameTextLayout {
public:
    void clearAllText();
    void showTutorial(int title, int text, int unknown);
};

class SpecialFlashLayout {
public:
    virtual ~SpecialFlashLayout();
    virtual void Update(int elapsed);
    virtual void Render();

private:
    void *flash;
    bool loaded;
};

class DeathScreenLayout : public SpecialFlashLayout {
public:
    DeathScreenLayout();
    virtual ~DeathScreenLayout();
    virtual void Update(int elapsed);
    virtual void Render();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void openDeathScreen()
    {
        inGameText->clearAllText();
        if (!deathScreen)
            deathScreen = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1176, 1) DeathScreenLayout;
    }
    void closeDeathScreen()
    {
        delete deathScreen;
        deathScreen = 0;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[24];
    DeathScreenLayout *deathScreen;
    unsigned char unknown_24[152];
    bool answered;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    bool MiniSaveExists() const;

private:
    int unknown_00[2];
};

class GS3DStuff {
public:
    static void streamingInit();
};

extern bool XPERIAisSTU;
extern bool keyPressed;
extern bool keyRelease;
extern bool isPlayerDie;
extern bool isFlagPowerAOnGSFailure;

class GSFailure : public StateBase {
public:
    GSFailure();
    virtual ~GSFailure();
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    void Run();

    static Rtti sRtti;
    static bool s_bCutsceneDie;
    static bool s_bCutsceneBusted;
    static bool s_bCutsceneMissionFailed;
    static int s_deadFineTimer;
    static int s_fine;

private:
    static bool isBustedCutsceneDue() { return !s_bCutsceneBusted && Player::s_player->isBusted(); }
    static bool isKeyPressed() { return XPERIAisSTU && keyPressed && keyRelease; }

    void leave()
    {
        keyPressed = false;
        isPlayerDie = false;
        Run();
        StateMachine::getInstance()->popState();
    }

    int timer;
    Vehicle *vehicle;
    bool radioWasOn;
    bool screenPressed;
    bool canLeave;
    unsigned int timeout;
};

const Rtti &GSFailure::GetRtti() const
{
    return sRtti;
}

GSFailure::GSFailure() : timer(0), vehicle(0), radioWasOn(false), screenPressed(false), canLeave(false), timeout(0)
{
    if (Player::s_player->getVehicle())
        Player::s_player->getVehicle()->stopDriving();
    SoundManager::getInstance()->pauseAllSfx();
    StateMachine::s_isFailure = true;
}

GSFailure::~GSFailure()
{
    if (Player::s_player->getVehicle())
        Player::s_player->getVehicle()->startDriving();
    SoundManager::getInstance()->resumeAllSfx();
    StateMachine::s_isFailure = false;
}

void GSFailure::ctor(const StateMachine *)
{
    if (XPERIAisSTU) {
        keyRelease = false;
        keyPressed = false;
    }
    TouchScreenBase::s_touchScreenBase->clear();
    CHudManager::getInstance()->hide();
    CHudManager::getInstance();
    ScriptManager::getInstance()->pause();
    if (ScriptManager::getFailureCause() & 2)
        timeout = Application::GetInstance()->device->timer->getTime() + 3000;
    MenuMgr::getInstance()->openDeathScreen();
    CHudManager::getInstance()->deactivateScreen();
    timer = 1000;
    if (!(ScriptManager::getFailureCause() & 2)) {
        Mission *mission = StoryManager::getInstance()->mission;
        if (mission->getState() == 6)
            mission->idle();
        else
            mission->fail();
    }
    vehicle = Player::s_player->getVehicle();
    if (vehicle) {
        radioWasOn = SoundManager::getInstance()->radioFlags & 1;
        if (radioWasOn)
            SoundManager::getInstance()->stopRadio();
        vehicle->Stop();
    }
    Player::s_player->clearGoto();
}

void GSFailure::dtor(const StateMachine *)
{
    MenuMgr::getInstance()->closeDeathScreen();
    SoundManager::getInstance()->stop("mission_failed", 0.5f);
    SoundManager::getInstance()->stop("mission_die", 0.5f);
    CHudManager::getInstance()->show();
    ScriptManager::getInstance()->resume();

    SaveGame save;
    if (save.MiniSaveExists()
        && !ScriptManager::getInstance()->isChapterStartup(ScriptManager::getInstance()->currentScript)) {
        CHudManager::getInstance()->showMinisave();
        if (!Player::s_minisaveTutoPopped) {
            if (MenuMgr::getInstance()->inGameText) {
                if (Application::GetInstance()->getPowerAConnected()) {
                    MenuMgr::getInstance()->inGameText->showTutorial(12596, 12937, 0);
                } else if (!isFlagPowerAOnGSFailure) {
                    if (glf::App::GetInstance()->isXperia())
                        MenuMgr::getInstance()->inGameText->showTutorial(12596, 12909, 0);
                    else
                        MenuMgr::getInstance()->inGameText->showTutorial(12596, 12597, 0);
                }
                isFlagPowerAOnGSFailure = false;
            }
            CHudManager::getInstance()->blink(11);
            Player::s_minisaveTutoPopped = true;
        }
    }
    if (StoryManager::getInstance()->s_bribeTimer <= 0 && !Player::s_player->wasBusted)
        GS3DStuff::streamingInit();
    vehicle = 0;
}

// Leaves the state on a press. After an arrest or a death it also leaves when
// the time is over; otherwise the menu must have been answered.
void GSFailure::update(StateMachine *machine)
{
    if (vehicle)
        vehicle->UpdateCarSounds();
    MenuMgr::getInstance()->deathScreen->Update((int)machine->getTimeStamp());
    if (ScriptManager::getFailureCause() & 2) {
        if (Application::getTime() > timeout
            || (Player::s_player->wasBusted && (isKeyPressed() || screenPressed)))
            leave();
    } else if (canLeave
               && (isKeyPressed() || screenPressed
                   || (Player::s_player->isBusted() && !MenuMgr::getInstance()->answered))) {
        leave();
    }
}

void GSFailure::Run()
{
    CameraManager::getInstance();
    CHudManager::getInstance()->activateScreen();
    SoundManager::getInstance()->endCutscene();
    if (!StoryManager::getInstance()->mission->unknown_40) {
        if (!s_bCutsceneDie && Player::s_player->isDead()) {
            ScriptManager::getInstance()->freezeRunningScripts(0, Player::s_player->context, 193);
            ScriptManager::getInstance()->getScriptFromName("firstTimeDead", Script::TYPE_0)
                ->setState(Script::STATE_2, Player::CONTEXT_NONE);
            s_bCutsceneDie = true;
        } else if (isBustedCutsceneDue()) {
            ScriptManager::getInstance()->getScriptFromName("firstTimeBusted", Script::TYPE_0)
                ->setState(Script::STATE_2, Player::CONTEXT_NONE);
            s_bCutsceneBusted = true;
        } else if (!s_bCutsceneMissionFailed) {
            ScriptManager::getInstance()->freezeRunningScripts(0, Player::s_player->context, 193);
            ScriptManager::getInstance()->getScriptFromName("firstTimeMissionFailed", Script::TYPE_0)
                ->setState(Script::STATE_2, Player::CONTEXT_NONE);
            s_bCutsceneMissionFailed = true;
        }
    }
    if (Player::s_player->isDead()) {
        if (!StoryManager::getInstance()->mission->unknown_40)
            s_deadFineTimer = 2000;
        CHudManager::getInstance()->follow(Player::s_player);
        Player::s_player->Respawn(388, false);
    }
    if (Player::s_player->isBusted()) {
        CHudManager::getInstance()->deactivateScreen();
        AchievementManager::getInstance()->recordNbArrests();
        if (StoryManager::getInstance()->mission->unknown_40)
            return;
        int cost = WeaponManager::getInstance()->getKeepWeaponsWhenBustedCost(Player::s_player);
        if (!StoryManager::getInstance()->isInMission() && Player::s_player->getCash() >= cost + s_fine) {
            StoryManager::getInstance()->s_bribeTimer = 1;
        } else {
            Player::s_player->setBusted(false);
            StateMachine::s_isBeingBusted = false;
            ScriptManager::s_failure = 0;
            Player::s_player->wasBusted = true;
        }
    } else if (Player::s_player->wasBusted) {
        ScriptManager::getInstance()->freezeRunningScripts(0, Player::s_player->context, 193);
        Player::s_player->Respawn(387, false);
        if (StoryManager::getInstance()->isInMission()) {
            int cost = WeaponManager::getInstance()->getKeepWeaponsWhenBustedCost(Player::s_player);
            if (cost > 0 && Player::s_player->getCash() >= cost + s_fine) {
                Player::s_player->wasBusted = false;
                StateMachine::s_wasArrested = true;
                StoryManager::getInstance()->s_bribeTimer = 100;
            } else {
                WeaponManager::getInstance()->lockWeaponInCarryingList(*Player::s_player->weaponInfos, true);
                Player::s_player->setArmor(0);
                Player::s_player->unknown_60c = 0;
            }
        } else {
            WeaponManager::getInstance()->lockWeaponInCarryingList(*Player::s_player->weaponInfos, true);
            Player::s_player->setArmor(0);
            Player::s_player->unknown_60c = 0;
        }
        CHudManager::getInstance()->follow(Player::s_player);
        StateMachine::s_isBeingBusted = false;
    }
}

// The fade that these values once drove is no longer drawn; only the query of
// the failure cause is left.
void GSFailure::draw2d(const StateMachine *)
{
    int width, height;
    Application::GetInstance()->GetScreenDimensions(width, height);
    if (ScriptManager::getFailureCause() & 38) {
        if (timer <= 0 || 128 - timer * 128 / 1000 > 0)
            ScriptManager::getFailureCause();
    }
    MenuMgr::getInstance()->deathScreen->Render();
}
