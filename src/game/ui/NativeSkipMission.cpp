// FLAGS: -fno-strict-aliasing
extern "C" long lrand48();

namespace gameswf { struct FunctionCall; }
namespace glf { template <class To, class From> To *DynamicCast(From *object); }

class StateBase {
};

class GSInGameMenu : public StateBase {
public:
    void askForClosing();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
};

class CControlManager {
public:
    void resetToPlayer();
    void exitVehicle(bool immediately, bool force); // parameter names are uncertain
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17af4];
    CControlManager *controlManager;
};

class Player {
public:
    static Player *s_player;

    void clearGoto();
    void miniReset();
};

// Mission progress is kept multiplied by a random key while it is not in use.
class Mission {
public:
    static int s_lastSkippedMission;

    void decode();
    void encode()
    {
        int keys[] = { 13, 17, 19, 29, 31, 57, 97 };
        key = keys[lrand48() % 7];
        encoded_08 = unknown_2c * key;
        encoded_0c = unknown_34 * key;
        encodedSkips = skips * key;
    }

    int getSkips()
    {
        decode();
        return skips;
    }

    void useSkip()
    {
        decode();
        if (--skips < 0)
            skips = 0;
        encode();
    }

    int unknown_00;
    int key;
    int encoded_08;
    int encoded_0c;
    int encodedSkips;
    int id;
    unsigned char unknown_18[20];
    int unknown_2c;
    int unknown_30;
    int unknown_34;
    int skips;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void clearFailConditions();

    void *unknown_00;
    Mission *currentMission;
};

class Script {
public:
    unsigned char unknown_00[41];
    bool skipped; // uncertain
};

class ScriptManager {
public:
    static ScriptManager *getInstance();

    unsigned char unknown_000[20];
    Script *currentScript; // uncertain
    unsigned char unknown_018[1375];
    bool missionSkipped; // uncertain
};

extern bool isNeedClearGoto;
extern int g_missionHistory;

void NativeSkipMission(const gameswf::FunctionCall &)
{
    if (isNeedClearGoto)
        Player::s_player->clearGoto();

    if (StoryManager::getInstance()->currentMission->getSkips() > 0) {
        Application::s_application->controlManager->resetToPlayer();
        Application::s_application->controlManager->exitVehicle(true, true);
        Player::s_player->miniReset();
        StoryManager::getInstance()->clearFailConditions();
        g_missionHistory = 0;
        StoryManager::getInstance()->currentMission->useSkip();
        Mission::s_lastSkippedMission = StoryManager::getInstance()->currentMission->id;
        ScriptManager::getInstance()->currentScript->skipped = true;
        ScriptManager::getInstance()->missionSkipped = true;
        glf::DynamicCast<GSInGameMenu, StateBase>(StateMachine::getInstance()->getState())->askForClosing();
    }
}
