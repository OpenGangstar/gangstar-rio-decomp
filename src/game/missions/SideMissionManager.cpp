// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp src/game/missions/SideMissionManager.cpp, adapted to
// Rio: the timer goes to InGameTextLayout and the mission GPS is hidden and restored.

extern "C" long lrand48();
void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define SIDE_MISSION_MANAGER_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/SideMissions/SideMissionManager.cpp"

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    long long unknown_00[5];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle playInterfaceSound(const char *name, int unknown); // unnamed in retail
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
    virtual void stopEngine();

    unsigned char unknown_04[76];
    int metatype;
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

    void addCash(int amount, int duration);

    static Player *s_player;
};

class InGameTextLayout {
public:
    void setTimer(bool visible, int minutes, int seconds, int hundredths);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[4];
    InGameTextLayout *textLayout;
};

class ScriptManager {
public:
    static bool s_isInMenu;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    void recordMissionCash(int amount);

private:
    unsigned char unknown_00[4]; // the full size is unknown
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void toggleRadioCB(bool enabled);
};

class GPS {
public:
    void clean();
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void hideMissionGPS(bool hide);
    void showMissionGPS(bool show);

    void clearPath()
    {
        gps->clean();
        pathEnd = pathBegin;
    }

private:
    GPS *gps;
    unsigned char unknown_04[64];
    void *pathBegin; // names inferred from the clear operation
    void *pathEnd;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *mission;
};

class StateBase {
public:
    virtual ~StateBase();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    void _pushState(StateBase *state);

    template<class T> T *pushState()
    {
        T *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) T();
        _pushState(state);
        return state;
    }
};

class GSSideMissionMenu : public StateBase {
public:
    GSSideMissionMenu();
    virtual ~GSSideMissionMenu();

private:
    unsigned char unknown_04[8];
};

class SideMission {
public:
    void stop(bool success);
    bool inProgress();
    void init();
    void start();
    void update(int elapsed);
    int getReward();
    bool finished();
    int getTimer();
    void notifyDespawned(LevelObject *object);
};

class AmbulanceSideMission : public SideMission {
public:
    AmbulanceSideMission();
    ~AmbulanceSideMission();

private:
    unsigned char storage[56];
};

class DeliverySideMission : public SideMission {
public:
    DeliverySideMission();
    ~DeliverySideMission();

private:
    unsigned char storage[56];
};

class TaxiSideMission : public SideMission {
public:
    TaxiSideMission();
    ~TaxiSideMission();

private:
    unsigned char storage[44];
};

class SideMissionManager {
public:
    static void init();
    static void clean();
    static void initMission();
    static bool isMissionAvailable();
    static void stop(bool success);
    static void start();
    static void confirm();
    static bool isInSideMission();
    static void update(unsigned int elapsed);
    static void debug();
    static void draw();
    static void setNextMissionTimer();
    static void notifyDespawned(LevelObject *object);

    static AmbulanceSideMission *s_ambulanceSideMission;
    static DeliverySideMission *s_deliverySideMission;
    static TaxiSideMission *s_taxiSideMission;
    static SideMission *s_currentMission;
    static int s_step;
    static int s_nextMissionTimer;
};

void SideMissionManager::confirm()
{
    s_step = 4;
}

void SideMissionManager::debug()
{
}

void SideMissionManager::setNextMissionTimer()
{
    s_nextMissionTimer = 2000 + lrand48() % 1000;
}

void SideMissionManager::init()
{
    s_ambulanceSideMission = new (SIDE_MISSION_MANAGER_FILE, 27, 1) AmbulanceSideMission();
    s_deliverySideMission = new (SIDE_MISSION_MANAGER_FILE, 28, 1) DeliverySideMission();
    s_taxiSideMission = new (SIDE_MISSION_MANAGER_FILE, 29, 1) TaxiSideMission();
    s_currentMission = 0;
    s_step = 0;
}

bool SideMissionManager::isInSideMission()
{
    return s_currentMission && s_currentMission->inProgress();
}

void SideMissionManager::notifyDespawned(LevelObject *object)
{
    if (s_currentMission)
        s_currentMission->notifyDespawned(object);
}

void SideMissionManager::draw()
{
    if (!s_currentMission)
        return;
    if (StoryManager::getInstance()->mission->getState() == 5)
        return;
    if (isInSideMission()) {
        const int timer = s_currentMission->getTimer();
        if (MenuMgr::getInstance()->textLayout) {
            if (timer >= 0 && !ScriptManager::s_isInMenu)
                MenuMgr::getInstance()->textLayout->setTimer(true, timer / 60000, (timer / 1000) % 60,
                                                             (timer % 1000) / 10);
            else
                MenuMgr::getInstance()->textLayout->setTimer(false, 0, 0, 0);
        }
    }
}

bool SideMissionManager::isMissionAvailable()
{
    if (isInSideMission())
        return false;
    if (StoryManager::getInstance()->mission->getState() == 5)
        return false;
    return s_nextMissionTimer <= 0;
}

void SideMissionManager::initMission()
{
    LevelObject *vehicle = Player::s_player->getVehicle();
    if (vehicle) {
        switch (vehicle->metatype) {
        case 11:
            s_currentMission = s_ambulanceSideMission;
            break;
        case 404:
            s_currentMission = s_deliverySideMission;
            break;
        case 496:
            s_currentMission = s_taxiSideMission;
            break;
        }
    }
}

void SideMissionManager::stop(bool success)
{
    if (isInSideMission()) {
        if (s_currentMission) {
            s_currentMission->stop(success);
            s_currentMission = 0;
        }
        if (MenuMgr::getInstance()->textLayout)
            MenuMgr::getInstance()->textLayout->setTimer(false, 0, 0, 0);
        CHudManager::getInstance()->toggleRadioCB(false);
        GPSManager::getInstance()->clearPath();
        GPSManager::getInstance()->showMissionGPS(false);
        s_step = 0;
    }
}

void SideMissionManager::start()
{
    if (isMissionAvailable() && s_step == 2) {
        CHudManager::getInstance()->toggleRadioCB(false);
        LevelObject *vehicle = Player::s_player->getVehicle();
        if (vehicle)
            vehicle->stopEngine();
        StateMachine::getInstance()->pushState<GSSideMissionMenu>();
        GPSManager::getInstance()->hideMissionGPS(false);
    }
}

void SideMissionManager::clean()
{
    delete s_ambulanceSideMission;
    s_ambulanceSideMission = 0;
    delete s_deliverySideMission;
    s_deliverySideMission = 0;
    delete s_taxiSideMission;
    s_taxiSideMission = 0;
    s_currentMission = 0;
}

void SideMissionManager::update(unsigned int elapsed)
{
    switch (s_step) {
    case 0:
        initMission();
        if (s_currentMission) {
            setNextMissionTimer();
            s_step = 1;
        }
        break;
    case 1:
        s_nextMissionTimer -= elapsed;
        if (isMissionAvailable()) {
            SoundManager::getInstance()->playInterfaceSound("car_cb", 0);
            CHudManager::getInstance()->toggleRadioCB(true);
            s_currentMission->init();
            s_step = 2;
        }
        // Falls through, as in retail.
    case 2:
        initMission();
        if (s_currentMission)
            s_currentMission->init();
        break;
    case 3:
        s_step = 4;
        break;
    case 4:
        s_currentMission->start();
        s_step = 5;
        break;
    case 5:
        s_currentMission->update(elapsed);
        if (!isInSideMission())
            s_step = 6;
        break;
    case 6: {
        const int reward = s_currentMission->getReward();
        Player::s_player->addCash(reward, 3000);
        AchievementManager::getInstance()->recordMissionCash(reward);
        if (s_currentMission->finished()) {
            s_step = 0;
            stop(false);
        } else {
            setNextMissionTimer();
            s_step = 3;
        }
        break;
    }
    }
    draw();
}
