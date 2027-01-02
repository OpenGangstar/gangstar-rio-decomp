// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Structure compared with gangstar-mv-decomp and gangstar-wch menu states.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

class IReferenceCounted;

void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            glitch::intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    void reset()
    {
        T *previous = px;
        px = 0;
        if (previous)
            glitch::intrusive_ptr_release(previous);
    }

    T *px;
};

}


namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    T X;
    T Y;
    T Z;
};

}

namespace scene {

class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};

class ICameraSceneNode : public ISceneNode {
};

class CSceneManager {
public:
    unsigned char unknown_00[216];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};

}

}

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    long long unknown_00[5];
};

}

struct Rtti;
class StateMachine;
class WeaponInfos;

struct Device {
    unsigned char unknown_00[24];
    glitch::scene::CSceneManager *sceneManager;
};

class Application {
public:
    static Application *s_application;

unsigned char unknown_00[96956];
Device *device;;
};

class World {
public:
    static World sWorld;

    void UpdateStreaming(glitch::core::vector3d<float> &position, float nearDistance, float farDistance);
};

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle playInterfaceSound(const char *name, int unknown); // unnamed in retail
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    void forceWantedLevel(int level);
};

class Player {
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
    virtual void Stop();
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
    virtual void setControllable(bool controllable); // name uncertain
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
    virtual void slot_1e0();
    virtual void slot_1e4();
    virtual void slot_1e8();
    virtual void slot_1ec();
    virtual void slot_1f0();
    virtual void slot_1f4();
    virtual void slot_1f8();
    virtual void slot_1fc();
    virtual void slot_200();
    virtual void setBusted(bool busted); // name uncertain

    void Respawn(int reason, bool wasted);
    void clearGoto();
    void setArmor(int armor);

    static Player *s_player;

unsigned char unknown_04[1544];
int unknown_60c;;
unsigned char unknown_610[240];
WeaponInfos *weaponInfos;;
unsigned char unknown_704[1005];
bool unknown_af1;;
bool unknown_af2;;
};

struct PhonePerf {
    unsigned char unknown_00[212];
    int streamingNear; // both distances have inferred names
    unsigned char unknown_d8[12];
    int streamingFar;
    unsigned char unknown_e8[38];
    bool usesPostEffect; // name inferred from the call it guards
};

extern PhonePerf *gPhonePerf;

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;

    void clear();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void pause();
    void resume();

    static int s_failure;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void activateScreen();
    void show();
};

class InGameTextLayout {
public:
    void showBribeBox(int textId, int cost);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    static void ApplyPostEffect();

unsigned char unknown_00[4];
InGameTextLayout *textLayout;;
unsigned char unknown_08[180];
bool boxClosed;; // both box names inferred
int boxAnswer;;
unsigned char unknown_c4[52];
bool unknown_f8;;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    int getKeepWeaponsWhenBustedCost(Player *player);
    void lockWeaponInCarryingList(WeaponInfos &infos, bool locked);
};

class GSFailure {
public:
    static int s_fine;
    static int s_bustedFineTimer;
};

class GS3DStuff {
public:
    static void streamingInit();
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    void popState();

    static bool s_isInBlockingtuto;
    static bool s_isBeingBusted;
    static bool s_wasArrested;
};

class GSBustedMenu : public StateBase {
public:
    static const Rtti sRtti;

    GSBustedMenu();
    virtual const Rtti *GetRtti() const;
    virtual ~GSBustedMenu();
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
};

const Rtti *GSBustedMenu::GetRtti() const
{
    return &sRtti;
}

GSBustedMenu::GSBustedMenu()
{
}

GSBustedMenu::~GSBustedMenu()
{
}

void GSBustedMenu::ctor(const StateMachine *)
{
    if (gPhonePerf && gPhonePerf->usesPostEffect) {
        MenuMgr::getInstance()->ApplyPostEffect();
    }
    StateMachine::s_isInBlockingtuto = true;
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->hide();
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->showBribeBox(
            12528, WeaponManager::getInstance()->getKeepWeaponsWhenBustedCost(Player::s_player) + GSFailure::s_fine);
    StateMachine::s_isBeingBusted = false;
    Player::s_player->clearGoto();
}

void GSBustedMenu::dtor(const StateMachine *)
{
    StateMachine::s_isInBlockingtuto = false;
    CHudManager::getInstance()->show();
    ScriptManager::getInstance()->resume();
    if (StateMachine::s_wasArrested) {
        Player::s_player->Respawn(387, false);
        GS3DStuff::streamingInit();
    }
    StateMachine::s_wasArrested = false;
}

void GSBustedMenu::update(StateMachine *)
{
    glitch::core::vector3d<float> position =
        Application::s_application->device->sceneManager->activeCamera->getAbsolutePosition();
    World::sWorld.UpdateStreaming(position, gPhonePerf->streamingNear, gPhonePerf->streamingFar);
    if (!MenuMgr::getInstance()->boxClosed)
        return;
    if (MenuMgr::getInstance()->boxAnswer == 2) {
        SoundManager::getInstance()->playInterfaceSound("menu_ok", 0);
        Player::s_player->setBusted(false);
        Player::s_player->unknown_af1 = false;
        WantedLevelManager::getInstance()->forceWantedLevel(0);
        GSFailure::s_bustedFineTimer = 2000;
    } else {
        SoundManager::getInstance()->playInterfaceSound("menu_back", 0);
        WeaponManager::getInstance()->lockWeaponInCarryingList(*Player::s_player->weaponInfos, false);
        Player::s_player->setArmor(0);
        Player::s_player->unknown_60c = 0;
        Player::s_player->setBusted(false);
        StateMachine::s_isBeingBusted = false;
        if (!StateMachine::s_wasArrested)
            Player::s_player->unknown_af2 = true;
        GSFailure::s_bustedFineTimer = -9999;
    }
    MenuMgr *menu = MenuMgr::getInstance();
    menu->boxClosed = false;
    menu->boxAnswer = 0;
    menu->unknown_f8 = false;
    ScriptManager::s_failure = 0;
    CHudManager::getInstance()->activateScreen();
    Player::s_player->setControllable(true);
    Player::s_player->Stop();
    StateMachine::getInstance()->popState();
}

void GSBustedMenu::draw(const StateMachine *)
{
}

void GSBustedMenu::draw2d(const StateMachine *)
{
}
