// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=0
// Adapted from gangstar-mv-decomp src/game/missions/MissionConditionDriveWell.cpp.
// Rio adds the reward scripts, a time bonus, a penalty for destroyed objects and console output.
// The inliner parameters stand for the size of the retail unit: with them GCC expands ScriptManager::getInstance only in
// the last loop, as in retail. The "used" attribute keeps the separate copy that the other calls need.
// The constructor and the destructor are not here.

void operator delete(void *memory);

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

#define UNKNOWN_SLOT(n) virtual void unknown_slot##n();
#define UNKNOWN_SLOTS10(t)                                                                                    \
    UNKNOWN_SLOT(t##0) UNKNOWN_SLOT(t##1) UNKNOWN_SLOT(t##2) UNKNOWN_SLOT(t##3) UNKNOWN_SLOT(t##4)            \
    UNKNOWN_SLOT(t##5) UNKNOWN_SLOT(t##6) UNKNOWN_SLOT(t##7) UNKNOWN_SLOT(t##8) UNKNOWN_SLOT(t##9)

class LevelObject {
public:
    UNKNOWN_SLOTS10()
    UNKNOWN_SLOTS10(1)
    UNKNOWN_SLOTS10(2)
    UNKNOWN_SLOT(30) UNKNOWN_SLOT(31) UNKNOWN_SLOT(32) UNKNOWN_SLOT(33) UNKNOWN_SLOT(34) UNKNOWN_SLOT(35)
    UNKNOWN_SLOT(36)
    virtual int getHealth() const;    // slot 148
    virtual bool isDead() const;
    UNKNOWN_SLOT(39)
    virtual float GetSpeed() const;   // slot 160
};

class Vehicle : public LevelObject {
public:
    bool isAirborne() const;

    unsigned char unknown_004[248];
    unsigned char eventFlags;  // bit 1: a pedestrian was run over
    unsigned char unknown_0fd[3];
    float skidAmount;
};

class Character : public LevelObject {
public:
    UNKNOWN_SLOT(41) UNKNOWN_SLOT(42) UNKNOWN_SLOT(43) UNKNOWN_SLOT(44) UNKNOWN_SLOT(45) UNKNOWN_SLOT(46)
    UNKNOWN_SLOT(47) UNKNOWN_SLOT(48) UNKNOWN_SLOT(49)
    UNKNOWN_SLOTS10(5)
    UNKNOWN_SLOTS10(6)
    UNKNOWN_SLOTS10(7)
    virtual Vehicle *getVehicle();    // slot 320
};

class Player : public Character {
public:
    static Player *s_player;
};

class Gauge {
public:
    void setPercentage(float percentage);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void showSpyGauge(bool show);
    void useSpyBGInSpyGauge();
    void useDriveWellBGInSpyGauge();

    unsigned char unknown_00[224];
    Gauge *spyGauge;
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    int getWantedLevel() const { return wantedLevel; }

private:
    int unknown_00;
    int wantedLevel;
    unsigned char unknown_08[120];

    static WantedLevelManager *sWlm;
};

class Script {
public:
    enum eType { Type0 };

    void run();
    void update(int elapsed);
    void rewind(int position, bool unknown);

    unsigned char unknown_00[28];
    int state;
};

class ScriptManager {
public:
    ScriptManager();
    ~ScriptManager();
    __attribute__((used)) static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }
    bool isInCinematic() const;
    Script *getScript(int id, Script::eType type) const;

private:
    int unknown_00;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    int getDestroyedDestructiblesCount();
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionDriveWell : public IMissionCondition {
public:
    MissionConditionDriveWell(Vehicle *vehicle, int *scripts, int scriptCount);
    virtual ~MissionConditionDriveWell();
    virtual bool evaluate(int elapsed);
    virtual void draw();

private:
    Vehicle *vehicle;
    int vehicleHealth;
    int scriptCount;
    int *scripts;
    int wantedLevel;
    int destroyedObjects;
    float remainingScore;
    float speedPenalty;
    float jumpPenalty;
    float driftPenalty;
    float wantedOvertimePenalty;
    float maximumScore;
};

bool MissionConditionDriveWell::evaluate(int elapsed)
{
    if (ScriptManager::getInstance()->isInCinematic())
        return true;

    CHudManager::getInstance()->useDriveWellBGInSpyGauge();
    CHudManager::getInstance()->showSpyGauge(vehicle == Player::s_player->getVehicle());

    const int health = vehicle->getHealth();
    const float previousScore = remainingScore;
    if (health != vehicleHealth) {
        if (health < vehicleHealth) {
            const float penalty = (vehicleHealth - health) * 5;
            if (penalty > 0.0f) {
                glf::Console::Println("Health penalty: %.02f)\n", penalty);
                remainingScore -= penalty;
            }
        }
        vehicleHealth = health;
    }

    if (vehicle->eventFlags & 2) {
        vehicle->eventFlags &= ~2;
        glf::Console::Println("Run-over pedestrian penalty: %.02f)\n", 25.0f);
        remainingScore -= 25.0f;
    }

    if (destroyedObjects != AchievementManager::getInstance()->getDestroyedDestructiblesCount()) {
        remainingScore -= (AchievementManager::getInstance()->getDestroyedDestructiblesCount() - destroyedObjects) * 10;
        destroyedObjects = AchievementManager::getInstance()->getDestroyedDestructiblesCount();
    }

    if (vehicle->GetSpeed() > 75.0f) {
        const float penalty = (elapsed * 25) / 1000.0f;
        if (penalty > 0.0f) {
            speedPenalty += penalty;
            remainingScore -= penalty;
        }
    } else if (speedPenalty > 0.0f) {
        glf::Console::Println("Speed penalty: %.02f\n", speedPenalty);
        speedPenalty = 0.0f;
    }

    if (vehicle->isAirborne()) {
        const float penalty = (elapsed * 50) / 1000.0f;
        if (penalty > 0.0f) {
            jumpPenalty += penalty;
            remainingScore -= penalty;
        }
    } else if (jumpPenalty > 0.0f) {
        glf::Console::Println("Jump penalty: %.02f\n", jumpPenalty);
        jumpPenalty = 0.0f;
    }

    if (vehicle->skidAmount > 0.0f) {
        const float penalty = (elapsed * 50) / 1000.0f;
        if (penalty > 0.0f) {
            driftPenalty += penalty;
            remainingScore -= penalty;
        }
    } else if (driftPenalty > 0.0f) {
        glf::Console::Println("Drift penalty: %.02f\n", driftPenalty);
        driftPenalty = 0.0f;
    }

    const int currentWantedLevel = WantedLevelManager::getInstance()->getWantedLevel();
    if (currentWantedLevel) {
        const float scaledElapsed = elapsed * 10;
        const float penalty = scaledElapsed / 1000.0f;
        if (penalty > 0.0f) {
            wantedOvertimePenalty += penalty;
            remainingScore += scaledElapsed / -1000.0f;
        }
    } else if (wantedOvertimePenalty > 0.0f) {
        glf::Console::Println("Wanted level penalty (OT): %.02f\n", wantedOvertimePenalty);
        wantedOvertimePenalty = 0.0f;
    }

    if (wantedLevel != currentWantedLevel) {
        if (wantedLevel < currentWantedLevel) {
            const float penalty = (currentWantedLevel - wantedLevel) * 100;
            if (penalty > 0.0f) {
                glf::Console::Println("Wanted level penalty (gain): %.02f\n", penalty);
                remainingScore -= penalty;
            }
        }
        wantedLevel = currentWantedLevel;
    }

    CHudManager::getInstance()->spyGauge->setPercentage((1000.0f - remainingScore) / 1000.0f);

    // The score recovers slowly, but never past the next third of the range.
    remainingScore += elapsed * 0.02f;
    const float third = 1000.0f / 3.0f;
    const float limit = static_cast<int>(remainingScore / third + 1.0f) * third;
    if (maximumScore > limit)
        maximumScore = limit;
    if (remainingScore > maximumScore)
        remainingScore = maximumScore;
    else if (remainingScore > 1000.0f)
        remainingScore = 1000.0f;

    if (previousScore > remainingScore && scriptCount > 0) {
        const int step = 1000 / (scriptCount + 1);
        int reached = 0;
        for (int i = scriptCount - 1; i >= 0; --i) {
            reached += step;
            const float limit = reached;
            if (limit >= remainingScore && previousScore > limit) {
                Script *script = ScriptManager::getInstance()->getScript(scripts[i], Script::Type0);
                script->run();
                script->update(0);
                break;
            }
        }
    }

    if (!(remainingScore <= 0.0f))
        return true;

    for (int i = 0; i < scriptCount; ++i) {
        if (ScriptManager::getInstance()->getScript(scripts[i], Script::Type0)->state == 2)
            ScriptManager::getInstance()->getScript(scripts[i], Script::Type0)->rewind(-1, false);
    }
    return false;
}
