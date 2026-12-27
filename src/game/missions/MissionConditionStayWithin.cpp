// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/missions/MissionConditionStayWithin.cpp.
// The condition fails when the player strays too far from the target for too
// long. Class views are partial; unknown slots follow the retail vtables.
void operator delete(void *memory);
void CustomFree(void *memory, int flags);

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T getDistanceFromSQ(const vector3d &other) const;

    T X, Y, Z;
};
}
}

struct LevelObjectType {
    enum { KIND_VEHICLE = 11 };
    enum { FLAG_CHARACTER = 2 };

    unsigned char unknown_00[16];
    int kind;
    int unknown_14;
    unsigned long long flags;
};

struct LevelObjectState {
    enum { FLAGS_HIGHLIGHTED = 24 };

    unsigned char unknown_00[248];
    unsigned int flags;
};

class LevelObject {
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
    virtual glitch::core::vector3d<float> GetPosition() const;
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
    // Only characters have this slot.
    virtual LevelObject *getVehicle() const;

    void showHighlight(int duration);
    bool isHighlighted() const
    {
        return state && (state->flags & LevelObjectState::FLAGS_HIGHLIGHTED) == LevelObjectState::FLAGS_HIGHLIGHTED;
    }
    bool isCharacter() const { return type->flags & LevelObjectType::FLAG_CHARACTER; }
    bool hasPosition() const { return type->kind == LevelObjectType::KIND_VEHICLE || sceneNode != 0; }

    unsigned char unknownData_04[32];
    void *sceneNode;
    LevelObjectState *state;
    unsigned char unknownData_2c[32];
    LevelObjectType *type;
};

class Player : public LevelObject {
public:
    enum { FLAG_IN_VEHICLE = 256 };

    static Player *s_player;

    bool hasFlags(unsigned long long mask) const { return (flags & mask) == mask; }
    bool isInAVehicle() const { return vehicle && hasFlags(FLAG_IN_VEHICLE); }

    unsigned char unknownData_50[2100];
    LevelObject *vehicle;
    unsigned char unknown_888[48];
    unsigned long long flags;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject *object, bool display, bool blink);
};

class InGameTextLayout {
public:
    void setTimer(bool visible, int minutes, int seconds, int hundredths);
    void setWarning(int message);
};

struct TrackingSpotLink {
    void unhook(); // not named in retail

    TrackingSpotLink *next;
    TrackingSpotLink *previous;
};

struct TrackingSpot : TrackingSpotLink {
    LevelObject *object;
};

class TrackingSpotList {
public:
    void remove(LevelObject *object)
    {
        TrackingSpotLink *link = end.next;
        for (TrackingSpotLink *last = &end; link != last;) {
            TrackingSpotLink *next = link->next;
            if (static_cast<TrackingSpot *>(link)->object == object) {
                link->unhook();
                CustomFree(link, 0);
            }
            link = next;
        }
    }

private:
    TrackingSpotLink end;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void removeTrackingSpot(LevelObject *object) { trackingSpots.remove(object); }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[244];
    TrackingSpotList trackingSpots;
};

class ScriptManager {
public:
    static void setFailureScriptID(int script);

    static bool s_isInMenu;
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

class Mission {
public:
    void removeCondition(IMissionCondition *condition);
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *mission;
};

class MissionConditionStayWithin : public IMissionCondition {
public:
    MissionConditionStayWithin(LevelObject *target, int distance, int message, int failureScript, bool showsTimer,
                               int failureCause);
    virtual ~MissionConditionStayWithin();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    static MissionConditionStayWithin *s_shortestTimerCondition;

    LevelObject *target;
    int distanceSquared;
    int timer;
    int timerLimit;
    int message;
    int failureScript;
    int failureCause;
    int warning;
    int shownTime;
    bool showsTimer;
    bool timerVisible;
};

MissionConditionStayWithin::MissionConditionStayWithin(LevelObject *target, int distance, int message,
                                                       int failureScript, bool showsTimer, int failureCause)
    : target(target), distanceSquared(0), timer(10000), timerLimit(10000), failureScript(failureScript),
      failureCause(failureCause), warning(-1), shownTime(-1), showsTimer(showsTimer), timerVisible(false)
{
    target->showHighlight(1);
    if (this->target->type->kind != LevelObjectType::KIND_VEHICLE) {
        CHudManager::displayOnMinimap(this->target, true, true);
        MenuMgr::getInstance()->AddTrackingSpot(this->target);
    }
    int radius = distance / 100;
    this->message = message;
    distanceSquared = radius * radius;
    s_shortestTimerCondition = 0;
}

MissionConditionStayWithin::~MissionConditionStayWithin()
{
    CHudManager::displayOnMinimap(target, false, true);
    MenuMgr::getInstance()->removeTrackingSpot(target);
    target->showHighlight(-1);
    if (target->isCharacter()) {
        LevelObject *character = target;
        if (character->getVehicle())
            character->getVehicle()->showHighlight(-1);
    }
    if (MenuMgr::getInstance()->inGameText) {
        MenuMgr::getInstance()->inGameText->setTimer(false, 0, 0, 0);
        MenuMgr::getInstance()->inGameText->setWarning(-1);
    }
    s_shortestTimerCondition = 0;
}

bool MissionConditionStayWithin::evaluate(int elapsed)
{
    if (target->isCharacter()) {
        if (target->isDead()) {
            StoryManager::getInstance()->mission->removeCondition(this);
            return true;
        }
    }

    int distance = -1;
    if (target->hasPosition()) {
        if (Player::s_player->isInAVehicle())
            distance = static_cast<int>(
                Player::s_player->getVehicle()->GetPosition().getDistanceFromSQ(target->GetPosition()) / 10000.0f);
        else
            distance = static_cast<int>(
                Player::s_player->GetPosition().getDistanceFromSQ(target->GetPosition()) / 10000.0f);
    }

    if (distance > distanceSquared) {
        timer -= elapsed;
        warning = message;
    } else {
        timer = timerLimit;
        warning = -1;
    }

    if (timer != timerLimit && !ScriptManager::s_isInMenu) {
        if (timer < 0)
            timer = 0;
        if (showsTimer) {
            timerVisible = true;
            shownTime = timer;
        }
    } else if (showsTimer) {
        timerVisible = false;
    }
    if (timer <= 0)
        ScriptManager::setFailureScriptID(failureScript);
    if (s_shortestTimerCondition) {
        if (s_shortestTimerCondition->timer > timer)
            s_shortestTimerCondition = this;
    } else {
        s_shortestTimerCondition = this;
    }
    return timer > 0;
}

void MissionConditionStayWithin::draw()
{
    if (this == s_shortestTimerCondition && MenuMgr::getInstance()->inGameText) {
        if (timerVisible)
            MenuMgr::getInstance()->inGameText->setTimer(true, timer / 60000, timer / 1000 % 60, timer % 1000 / 10);
        else
            MenuMgr::getInstance()->inGameText->setTimer(false, 0, 0, 0);
        MenuMgr::getInstance()->inGameText->setWarning(warning);
    }
    if (!target->isCharacter())
        return;
    LevelObject *character = target;
    if (character->getVehicle()) {
        if (target->isHighlighted()) {
            target->showHighlight(-1);
            character->getVehicle()->showHighlight(1);
        }
    } else if (!target->isHighlighted()) {
        target->showHighlight(1);
    }
}

int MissionConditionStayWithin::cause() const
{
    return failureCause;
}
