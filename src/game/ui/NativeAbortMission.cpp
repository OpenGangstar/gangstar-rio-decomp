// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Members without a retail symbol are named after their use.
namespace gameswf {
struct FunctionCall;
}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    long long unknown_00[5];
};
} // namespace vox

namespace glf {
template <typename To, typename From> To *DynamicCast(From *object);
}

class StateBase;
class Vehicle;
class Script;

class GSInGameMenu {
public:
    void askForClosing();

    int unknown_00[12];
    int unknown_30;
    int unknown_34[20];
    bool unknown_84;
};

class StateMachine {
public:
    unsigned int count() const { return stateEnd - stateBegin; }
    static StateMachine *getInstance();
    StateBase *getState();
    StateBase *getTopState() const { return count() == 0 ? 0 : stateEnd[-1]; }

private:
    int unknown_00[4];
    StateBase **stateBegin; // 0x10
    StateBase **stateEnd;
};

class SideMission {
public:
    bool inProgress();
};

class SideMissionManager {
public:
    static void stop(bool aborted);

    static SideMission *s_currentMission;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name); // Unnamed in retail.
};

class Mission {
public:
    int failureCount() const;
    void setFailureCount(int count);
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void missionAbort();

    int unknown_00;
    Mission *currentMission;
};

class Player {
public:
    void miniReset();
    void MoveTo(int place);
    void setLastUsedVehicle(Vehicle *vehicle);

    static Player *s_player;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[221];
    bool unknown_dd;
};

extern Script *g_missionHistory;
extern bool race_isInRaceMission;

void NativeAbortMission(const gameswf::FunctionCall &)
{
    if (glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getTopState())->unknown_30 == 2)
        return;
    if (SideMissionManager::s_currentMission && SideMissionManager::s_currentMission->inProgress()) {
        SideMissionManager::stop(true);
        glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState())->unknown_84 = true;
    } else {
        SoundManager::getInstance()->play("menu_ok");
        StoryManager *const story = StoryManager::getInstance();
        Mission *const mission = StoryManager::getInstance()->currentMission;
        mission->setFailureCount(mission->failureCount() + 1);
        story->missionAbort();
        g_missionHistory = 0;
        Player::s_player->miniReset();
        Player::s_player->MoveTo(386);
        Player::s_player->setLastUsedVehicle(0);
    }
    glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getTopState())->unknown_84 = true;
    MenuMgr::getInstance()->unknown_dd = true;
    glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getTopState())->askForClosing();
    race_isInRaceMission = false;
}
