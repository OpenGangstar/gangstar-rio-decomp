// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Checkpoint;
class Vehicle;

// Partial interfaces. A slot without a known name carries its vtable offset.
class LevelObject {
public:
    virtual void slot_000(); virtual void slot_004(); virtual void slot_008();
    virtual void slot_00c(); virtual void slot_010(); virtual void slot_014();
    virtual void slot_018(); virtual void slot_01c(); virtual void slot_020();
    virtual void slot_024(); virtual void slot_028(); virtual void slot_02c();
    virtual void slot_030(); virtual void slot_034(); virtual void slot_038();
    virtual void slot_03c(); virtual void slot_040(); virtual void slot_044();
    virtual void slot_048(); virtual void slot_04c(); virtual void slot_050();
    virtual void slot_054(); virtual void slot_058(); virtual void slot_05c();
    virtual void slot_060(); virtual void slot_064(); virtual void slot_068();
    virtual void slot_06c(); virtual void slot_070(); virtual void slot_074();
    virtual void slot_078(); virtual void slot_07c(); virtual void slot_080();
    virtual void slot_084();
    virtual void moveTo(LevelObject *target);
};

class Character : public LevelObject {
public:
    virtual void slot_08c(); virtual void slot_090(); virtual void slot_094();
    virtual void slot_098(); virtual void slot_09c(); virtual void slot_0a0();
    virtual void slot_0a4(); virtual void slot_0a8(); virtual void slot_0ac();
    virtual void slot_0b0(); virtual void slot_0b4(); virtual void slot_0b8();
    virtual void slot_0bc(); virtual void slot_0c0(); virtual void slot_0c4();
    virtual void slot_0c8(); virtual void slot_0cc(); virtual void slot_0d0();
    virtual void slot_0d4(); virtual void slot_0d8(); virtual void slot_0dc();
    virtual void slot_0e0(); virtual void slot_0e4(); virtual void slot_0e8();
    virtual void slot_0ec(); virtual void slot_0f0(); virtual void slot_0f4();
    virtual void slot_0f8(); virtual void slot_0fc(); virtual void slot_100();
    virtual void slot_104(); virtual void slot_108(); virtual void slot_10c();
    virtual void slot_110(); virtual void slot_114(); virtual void slot_118();
    virtual void slot_11c(); virtual void slot_120(); virtual void slot_124();
    virtual void slot_128(); virtual void slot_12c(); virtual void slot_130();
    virtual void slot_134(); virtual void slot_138(); virtual void slot_13c();
    virtual Vehicle *getVehicle() const;
    virtual void slot_144(); virtual void slot_148(); virtual void slot_14c();
    virtual void slot_150(); virtual void slot_154(); virtual void slot_158();
    virtual void slot_15c(); virtual void slot_160(); virtual void slot_164();
    virtual void slot_168(); virtual void slot_16c(); virtual void slot_170();
    virtual void slot_174(); virtual void slot_178(); virtual void slot_17c();
    virtual void slot_180(); virtual void slot_184(); virtual void slot_188();
    virtual void slot_18c(); virtual void slot_190(); virtual void slot_194();
    virtual void slot_198(); virtual void slot_19c(); virtual void slot_1a0();
    virtual void slot_1a4(); virtual void slot_1a8(); virtual void slot_1ac();
    virtual void slot_1b0(); virtual void slot_1b4(); virtual void slot_1b8();
    virtual void slot_1bc(); virtual void slot_1c0(); virtual void slot_1c4();
    virtual void slot_1c8(); virtual void slot_1cc(); virtual void slot_1d0();
    virtual void slot_1d4(); virtual void slot_1d8();
    virtual void moveToVehicle(Vehicle *vehicle, bool immediately); // Argument name inferred.
    void aiSetDestination(LevelObject *destination);
};

class Vehicle : public LevelObject {
};

class Checkpoint : public LevelObject {
};

class Player : public Character {
public:
    static Player *s_player;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Checkpoint *getFirstAvailableCheckpoint() const;
    Vehicle *getVehicleToSteal() const;
    bool isInBdaeCinematic() const;
    bool isInCinematic() const;
    void skipCutscene();
};

class Race {
public:
    Checkpoint *getCheckpoint() const;
};

// Partial layout.
class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00[2];
    Race *race;
};

class GS3DStuff {
public:
    static void streamingInit();
};

class GSCashShopMenu {
public:
    void askForClosing();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State> State *getStateT();
};

// Debug command: takes the player to the next goal of the mission, or skips the cutscene.
void nextCheckpoint(bool)
{
    Checkpoint *checkpoint = ScriptManager::getInstance()->getFirstAvailableCheckpoint();
    Vehicle *vehicle = ScriptManager::getInstance()->getVehicleToSteal();
    Player *player = Player::s_player;

    if (checkpoint && player) {
        if (player->getVehicle()) {
            player->getVehicle()->moveTo(checkpoint);
        } else {
            player->moveTo(checkpoint);
            player->aiSetDestination(0);
        }
        GS3DStuff::streamingInit();
    } else if (vehicle && player) {
        player->moveToVehicle(vehicle, true);
        player->aiSetDestination(0);
        GS3DStuff::streamingInit();
    } else if (player && player->getVehicle() && StoryManager::getInstance()->race
               && StoryManager::getInstance()->race->getCheckpoint()) {
        player->getVehicle()->moveTo(StoryManager::getInstance()->race->getCheckpoint());
        GS3DStuff::streamingInit();
    } else if (ScriptManager::getInstance()->isInBdaeCinematic() || ScriptManager::getInstance()->isInCinematic()) {
        ScriptManager::getInstance()->skipCutscene();
    }
    StateMachine::getInstance()->getStateT<GSCashShopMenu>()->askForClosing();
}
