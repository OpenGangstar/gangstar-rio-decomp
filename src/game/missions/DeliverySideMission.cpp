// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/missions/DeliverySideMission.cpp.
// Partial layouts; field names are provisional.
void CustomFree(void* memory, int flags);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d() {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}
}

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator&) {}
    ~GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;

// The reference-counted string, as far as it is used here.
template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        T* data() { return reinterpret_cast<T*>(this + 1); }
        void _M_dispose(const Allocator& allocator);

        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
    };

    basic_string() : text(reinterpret_cast<_Rep*>(_Rep::_S_empty_rep_storage)->data()) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

private:
    _Rep* rep() const { return reinterpret_cast<_Rep*>(text) - 1; }

    T* text;
};

template<class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    void clear() { finish = start; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

using glitch::core::vector3d;

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void slot18(); virtual void slot19(); virtual void slot20();
    virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual vector3d<float> GetPosition() const;                // +108
};

class Checkpoint : public LevelObject {
};

class TriangleUID {
public:
    TriangleUID() : value(-1) {}

private:
    int value;
};

typedef std::vector<Checkpoint*, GameAllocator<Checkpoint*> > CheckpointList;

class SideMission {
public:
    SideMission()
        : state(0), level(0), timer(0), reward(0.0f), result(0), npc(0), active(false), unknown32(0)
    {
    }
    virtual void begin(vector3d<float> origin, int newLevel, int& time, float& money) = 0;
    virtual bool pickUp(vector3d<float> position, int& time, float& money, int elapsed) = 0;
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
    static void getCheckpoints(int type, CheckpointList& checkpoints);
    static void enableCheckpoints(CheckpointList& checkpoints, vector3d<float> position);

    static void getRange(float& minDistance, float& maxDistance, int level, int range1,
        int range2, int range3, int range4);
    static Checkpoint* addCheckpoint(int metatype, vector3d<float> origin, float minDistance,
        float maxDistance, unsigned short zone, TriangleUID& triangle);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);
    static bool isInCheckpointsRange(vector3d<float> position,
        CheckpointList& checkpoints);
    static void disableCheckpoints(CheckpointList& checkpoints);
    static void removeCheckpoint(Checkpoint*& checkpoint);
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint* checkpoint);

protected:
    int state;
    int level;                      // +8
    int timer;                      // +12
    float reward;                   // +16
    int result;
    LevelObject* npc;               // +24
    bool active;                    // +28
    int unknown32;
    String text;                    // +36
};

class DeliverySideMission : public SideMission {
public:
    DeliverySideMission();
    ~DeliverySideMission();
    virtual void begin(vector3d<float> origin, int newLevel, int& time, float& money);
    virtual bool pickUp(vector3d<float> position, int& time, float& money, int elapsed);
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
    CheckpointList pickups;
    Checkpoint* checkpoint;           // +52
};

void DeliverySideMission::end()
{
}

int DeliverySideMission::getMoneyReward()
{
    return 2000;
}

int DeliverySideMission::getGoalMessage()
{
    return 12781;
}

int DeliverySideMission::getStartMessage()
{
    return 12780;
}

int DeliverySideMission::getEndMessage()
{
    return 12784;
}

int DeliverySideMission::getObj1Message()
{
    return 12782;
}

int DeliverySideMission::getObj2Message()
{
    return 12783;
}

void DeliverySideMission::clean()
{
    disableCheckpoints(pickups);
    removeCheckpoint(checkpoint);
}

bool DeliverySideMission::dropOff(vector3d<float> position, int)
{
    if (!checkpoint || !isInCheckpointRange(position, checkpoint))
        return false;
    removeCheckpoint(checkpoint);
    return true;
}

bool DeliverySideMission::pickUp(vector3d<float> position, int& time, float& money, int dt)
{
    if (!isInCheckpointsRange(position, pickups))
        return false;
    disableCheckpoints(pickups);
    float minDistance;
    float maxDistance;
    getRange(minDistance, maxDistance, level, 300, 400, 600, 700);
    TriangleUID triangle;
    checkpoint = addCheckpoint(100, position, minDistance, maxDistance, 1, triangle);
    int travelTime = calculateTime(position, checkpoint->GetPosition(), 80, level);
    float reward = calculateMoney(position, checkpoint->GetPosition(), 50, level);
    time = travelTime;
    money += reward;
    return true;
}

void DeliverySideMission::begin(vector3d<float> position, int startLevel, int& time, float& money)
{
    level = startLevel;
    enableCheckpoints(pickups, position);
    time = -9999;
    money = 0.0f;
}

DeliverySideMission::~DeliverySideMission()
{
    pickups.clear();
}

DeliverySideMission::DeliverySideMission()
{
    init();
    getCheckpoints(99, pickups);
    checkpoint = 0;
    active = false;
}
