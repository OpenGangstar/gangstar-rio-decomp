// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/ui/GSSideMissionMenu.cpp.
// StateBase's virtuals are declared here but defined in StateBase's own file.
// Class views are partial; unknown slots follow the retail vtables.
void operator delete(void *memory);

class StateMachine {
public:
    static StateMachine *getInstance();
    void popState();

    static bool s_isInBlockingtuto;
};

// Run-time type record; the parent link is followed by glf::DynamicCast.
struct Rtti {
    const char *name;
    const Rtti *parent;
};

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

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle playMenuSound(const char *name, bool looping); // not named in retail
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void pause();
    void resume();
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void show();
};

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;
    void clear();
};

class InGameTextLayout {
public:
    void showConfirmBox(int message);
};

class MenuMgr {
public:
    enum Answer { ANSWER_NONE = 0, ANSWER_YES = 2 };

    static MenuMgr *getInstance();
    void ApplyPostEffect();
    void clearAnswer()
    {
        answered = false;
        answer = ANSWER_NONE;
        unknown_f8 = false;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[180];
    bool answered;
    int answer;
    unsigned char unknown_c4[52];
    bool unknown_f8;
};

struct PhonePerf {
    unsigned char unknown_00[270];
    bool postEffect;
};

extern PhonePerf *gPhonePerf;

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
};

class Player {
public:
    static Player *s_player;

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
};

class SideMission {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual int getStartMessage() = 0;
};

class SideMissionManager {
public:
    static SideMission *s_currentMission;
    static void confirm();
    static void stop(bool reset);
};

class GSSideMissionMenu : public StateBase {
public:
    GSSideMissionMenu();
    virtual ~GSSideMissionMenu();
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

    static Rtti sRtti;

private:
    Vehicle *stoppedVehicle;
};

const Rtti &GSSideMissionMenu::GetRtti() const
{
    return sRtti;
}

GSSideMissionMenu::GSSideMissionMenu() : stoppedVehicle(0)
{
}

GSSideMissionMenu::~GSSideMissionMenu()
{
}

void GSSideMissionMenu::ctor(const StateMachine *)
{
    if (gPhonePerf && gPhonePerf->postEffect)
        MenuMgr::getInstance()->ApplyPostEffect();
    StateMachine::s_isInBlockingtuto = true;
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->hide();
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->showConfirmBox(SideMissionManager::s_currentMission->getStartMessage());
    stoppedVehicle = Player::s_player->getVehicle();
    if (stoppedVehicle)
        stoppedVehicle->Stop();
}

void GSSideMissionMenu::dtor(const StateMachine *)
{
    StateMachine::s_isInBlockingtuto = false;
    CHudManager::getInstance()->show();
    ScriptManager::getInstance()->resume();
}

void GSSideMissionMenu::update(StateMachine *)
{
    if (!MenuMgr::getInstance()->answered)
        return;
    if (MenuMgr::getInstance()->answer == MenuMgr::ANSWER_YES) {
        SoundManager::getInstance()->playMenuSound("menu_ok", false);
        StateMachine::getInstance()->popState();
        SideMissionManager::confirm();
    } else {
        SoundManager::getInstance()->playMenuSound("menu_back", false);
        SideMissionManager::stop(true);
        StateMachine::getInstance()->popState();
    }
    MenuMgr::getInstance()->clearAnswer();
}

void GSSideMissionMenu::draw(const StateMachine *)
{
}

void GSSideMissionMenu::draw2d(const StateMachine *)
{
}
