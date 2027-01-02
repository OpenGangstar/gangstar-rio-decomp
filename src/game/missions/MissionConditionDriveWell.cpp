// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/missions/MissionConditionDriveWell.cpp.
// Rio adds the reward scripts, a time bonus, a penalty for destroyed objects
// and console output.

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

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
    virtual float getSpeed() const;   // slot 160
};

class Vehicle : public LevelObject {
public:
    bool isAirborne() const;

    unsigned char unknown_004[248];
    unsigned char eventFlags;  // bit 1: a pedestrian was run over
    unsigned char unknown_0fd[3];
    float driftAmount;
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
    WantedLevelManager();
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager;
        return sWlm;
    }
    int getWantedLevel() const { return wantedLevel; }

private:
    int unknown_00;
    int wantedLevel;
    unsigned char unknown_08[120];

    static WantedLevelManager *sWlm;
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

MissionConditionDriveWell::MissionConditionDriveWell(Vehicle *vehicle, int *scripts, int scriptCount)
    : vehicle(vehicle)
{
    vehicleHealth = vehicle->getHealth();
    this->scripts = scripts;
    this->scriptCount = scriptCount;
    wantedLevel = WantedLevelManager::getInstance()->getWantedLevel();
    destroyedObjects = AchievementManager::getInstance()->getDestroyedDestructiblesCount();
    remainingScore = 1000.0f;
    speedPenalty = 0.0f;
    jumpPenalty = 0.0f;
    driftPenalty = 0.0f;
    wantedOvertimePenalty = 0.0f;
    maximumScore = 1000.0f;
    CHudManager::getInstance()->showSpyGauge(true);
    CHudManager::getInstance()->useDriveWellBGInSpyGauge();
}

MissionConditionDriveWell::~MissionConditionDriveWell()
{
    CHudManager::getInstance()->showSpyGauge(false);
    CHudManager::getInstance()->useSpyBGInSpyGauge();
}

void MissionConditionDriveWell::draw() {}
