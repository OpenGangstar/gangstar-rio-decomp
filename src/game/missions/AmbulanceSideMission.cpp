// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/missions/AmbulanceSideMission.cpp; the
// layout, constants and logic below follow Rio.
namespace glitch { namespace core {
template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
} }

using glitch::core::vector3d;

void CustomFree(void *memory, int hint);

class GameAllocatorBase {};
template <class T> class GameAllocator : public GameAllocatorBase {
public:
    GameAllocator() {}
    ~GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep()._M_refdata()) {}
    ~basic_string() { ((_Rep *)data - 1)->_M_dispose(Allocator()); }

private:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *(_Rep *)_S_empty_rep_storage; }

        T *_M_refdata() { return (T *)(this + 1); }
        void _M_dispose(const Allocator &allocator);

        unsigned int length;
        unsigned int capacity;
        int references;
    };

    T *data;
};

// The element destructors are trivial here, so only the storage is released.
template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        if (first)
            CustomFree(first, 0);
    }

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class LevelObject {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual vector3d<float> GetPosition() const;
};

class Checkpoint : public LevelObject {
};

typedef std::vector<Checkpoint *, GameAllocator<Checkpoint *> > CheckpointVector;

class Behavior;

class BehaviorManager {
public:
    static const Behavior *DIE;
};

class AIController {
public:
    void setBehavior(const Behavior *behavior);
};

class Character : public LevelObject {
public:
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual void slot_0a4();
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void slot_0fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c(int, int);
    virtual void slot_120();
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
    virtual AIController *getAIController();  // name inferred

    void setHealth(int health);
};

class NPC : public Character {
};

class TriangleUID {
public:
    explicit TriangleUID(int id) : id(id) {}
    TriangleUID(const TriangleUID &other) : id(other.id) {}

private:
    int id;
};

class SideMission {
public:
    SideMission()
        : unknown_04(0), level(0), unknown_0c(0), timer(0.0f), unknown_14(0), npc(0), active(false), state(0)
    {
    }
    ~SideMission() {}
    // Every virtual is pure, so SideMission has no key function.
    virtual void begin(vector3d<float> origin, int newLevel, int &time, float &money) = 0;
    virtual bool pickUp(vector3d<float> position, int &time, float &money, int elapsed) = 0;
    virtual bool dropOff(vector3d<float> position, int elapsed) = 0;
    virtual void end() = 0;
    virtual void clean() = 0;
    virtual int getMoneyReward() = 0;
    virtual int getGoalMessage() = 0;
    virtual int getStartMessage() = 0;
    virtual int getEndMessage() = 0;
    virtual int getObj1Message() = 0;
    virtual int getObj2Message() = 0;

    void init();
    static void getRange(float &minDistance, float &maxDistance, int level, int range1, int range2, int range3,
                         int range4);
    void addNPC(int type, int model, vector3d<float> position, TriangleUID triangle);
    void removeNPC();
    static Checkpoint *addCheckpoint(int metatype, vector3d<float> origin, float minDistance, float maxDistance,
                                     unsigned short unknown, TriangleUID &triangle);
    static void removeCheckpoint(Checkpoint *&checkpoint);
    static Checkpoint *pickRandomCheckpoint(CheckpointVector &checkpoints);
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint *checkpoint);
    static void getCheckpoints(int type, CheckpointVector &checkpoints);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);
    bool fadeOut(int duration);
    bool fadeIn(int duration);

protected:
    int unknown_04;
    int level;
    int unknown_0c;
    float timer;
    int unknown_14;
    NPC *npc;
    bool active;
    int state;  // 0 while fading out, 1 while fading in
    GameString unknown_24;
};

class AmbulanceSideMission : public SideMission {
public:
    AmbulanceSideMission();
    ~AmbulanceSideMission();
    virtual void begin(vector3d<float> origin, int newLevel, int &time, float &money);
    virtual bool pickUp(vector3d<float> position, int &time, float &money, int elapsed);
    virtual bool dropOff(vector3d<float> position, int elapsed);
    virtual void end();
    virtual void clean();
    virtual int getMoneyReward();
    virtual int getGoalMessage();
    virtual int getStartMessage();
    virtual int getEndMessage();
    virtual int getObj1Message();
    virtual int getObj2Message();

private:
    Checkpoint *checkpoint;
    CheckpointVector hospitals;
};

AmbulanceSideMission::AmbulanceSideMission()
{
    init();
    checkpoint = 0;
    active = false;
    getCheckpoints(101, hospitals);
}

AmbulanceSideMission::~AmbulanceSideMission()
{
}

void AmbulanceSideMission::begin(vector3d<float> origin, int newLevel, int &time, float &money)
{
    level = newLevel;
    active = false;
    float minDistance;
    float maxDistance;
    getRange(minDistance, maxDistance, newLevel, 300, 400, 600, 700);
    TriangleUID triangle(-1);
    checkpoint = addCheckpoint(133, origin, minDistance, maxDistance, 1, triangle);
    addNPC(-1, -1, checkpoint->GetPosition(), triangle);
    npc->getAIController()->setBehavior(BehaviorManager::DIE);
    npc->setHealth(0);
    npc->slot_11c(0, 0);
    time = -9999;
    money = 0.0f;
    state = 0;
}

// Fades out at the patient, replaces the patient by a random hospital, and fades back in.
// Returns true when that is done.
bool AmbulanceSideMission::pickUp(vector3d<float> position, int &time, float &money, int)
{
    switch (state) {
    case 0:
        if (isInCheckpointRange(position, checkpoint) && fadeOut(300)) {
            removeNPC();
            removeCheckpoint(checkpoint);
            checkpoint = pickRandomCheckpoint(hospitals);
            int travelTime = calculateTime(position, checkpoint->GetPosition(), 100, level);
            float reward = calculateMoney(position, checkpoint->GetPosition(), 75, level);
            time = travelTime;
            money += reward;
            state = 1;
        }
        break;
    case 1:
        if (fadeIn(300)) {
            state = 0;
            return true;
        }
        break;
    }
    return false;
}

// Fades out and in again at the hospital. Returns true when that is done.
bool AmbulanceSideMission::dropOff(vector3d<float> position, int)
{
    if (checkpoint && isInCheckpointRange(position, checkpoint)) {
        if (state == 0) {
            if (fadeOut(300))
                state = 1;
        } else if (state == 1) {
            if (fadeIn(300)) {
                removeCheckpoint(checkpoint);
                state = 0;
                return true;
            }
        }
    }
    return false;
}

void AmbulanceSideMission::end()
{
}

void AmbulanceSideMission::clean()
{
    removeCheckpoint(checkpoint);
    if (npc)
        removeNPC();
}

int AmbulanceSideMission::getMoneyReward()
{
    return 2000;
}

int AmbulanceSideMission::getGoalMessage()
{
    return 12777;
}

int AmbulanceSideMission::getStartMessage()
{
    return 12776;
}

int AmbulanceSideMission::getEndMessage()
{
    return 12786;
}

int AmbulanceSideMission::getObj1Message()
{
    return 12778;
}

int AmbulanceSideMission::getObj2Message()
{
    return 12779;
}
