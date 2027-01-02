// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "../core/Structs.h"

namespace gameswf {
class FunctionCall;
}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[44];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
};

// File-local in retail at 0x5b5af8, so its real name is unknown.
vox::EmitterHandle playSound(SoundManager *manager, const char *name);

class LevelObject;
class Vehicle;

class StateBase {
public:
    virtual ~StateBase();
};

class GSInGameMenu : public StateBase {
public:
    void askForClosing();
    static void skipFadeIn();

    unsigned char unknown_04[44];
    int unknown_30;
    unsigned char unknown_34[80];
    bool unknown_84;
};

namespace glf {
template <class To, class From>
To *DynamicCast(From *object);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
    StateBase *getTopState() const { return states.size() == 0 ? 0 : states.back(); } // Name inferred.

private:
    unsigned char unknown_00[16];
    std::vector<StateBase *> states;
};

class Mission {
public:
    int mission(int index) const;
    int failureCount() const;
    void setFailureCount(int count);

    unsigned char unknown_00[20];
    int unknown_14;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void missionAbort();
    void missionSkipFadeOut();

    int unknown_00;
    Mission *mission;
};

class SideMission {
public:
    bool inProgress();
    void stop(bool unknown);
    void init();
    void start();
};

class SideMissionManager {
public:
    static SideMission *s_currentMission;
};

class GS3DStuff {
public:
    static void SwitchLocation(int location);
};

class ScriptCommand {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual int getType(); // Name inferred.
};

namespace ScriptCommands {
class StoryWaitCheckpoint : public ScriptCommand {
public:
    enum { TYPE = 207 };

    const char *getCheckpointName() const;
};
}

class Script {
public:
    ScriptCommand *peekCommand(int index) const;
};

extern Script *g_missionHistory;

class ScriptManager {
public:
    static LevelObject *findObject(const String &name);
};

// Partial interface; only the slot that is called has a name.
class Player {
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
    virtual void moveTo(LevelObject *object);
    void miniReset();
    void setLastUsedVehicle(Vehicle *vehicle);

    static Player *s_player;
};

// Inferred: both tests below use it, and GCC keeps them apart only through the two returns.
static inline bool isCheckpoint(ScriptCommand *command)
{
    if (command->getType() == ScriptCommands::StoryWaitCheckpoint::TYPE)
        return true;
    return false;
}

void NativeRestartMission(const gameswf::FunctionCall &)
{
    GSInGameMenu *menu = glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getTopState());
    if (menu->unknown_30 == 2)
        return;
    playSound(SoundManager::getInstance(), "menu_ok");
    Mission *current = StoryManager::getInstance()->mission;
    if (current && current->mission(current->unknown_14)) {
        StoryManager *story = StoryManager::getInstance();
        Mission *mission = StoryManager::getInstance()->mission;
        mission->setFailureCount(mission->failureCount() + 1);
        story->missionAbort();
        GS3DStuff::SwitchLocation(2);
        // Send the player back to the checkpoint where the mission starts.
        int index = 0;
        ScriptCommand *command;
        while ((command = g_missionHistory->peekCommand(index++))) {
            if (isCheckpoint(command)) {
                LevelObject *checkpoint = ScriptManager::findObject(
                    static_cast<ScriptCommands::StoryWaitCheckpoint *>(command)->getCheckpointName());
                if (checkpoint) {
                    Player::s_player->miniReset();
                    Player::s_player->moveTo(checkpoint);
                    Player::s_player->setLastUsedVehicle(0);
                    GSInGameMenu::skipFadeIn();
                    StoryManager::getInstance()->missionSkipFadeOut();
                    break;
                }
            }
            if (isCheckpoint(command))
                break;
        }
    } else if (SideMissionManager::s_currentMission && SideMissionManager::s_currentMission->inProgress()) {
        SideMission *mission = SideMissionManager::s_currentMission;
        mission->stop(false);
        mission->init();
        mission->start();
        glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState())->unknown_84 = true;
        glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState())->askForClosing();
        return;
    }
    glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState())->askForClosing();
}
