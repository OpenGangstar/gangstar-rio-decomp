// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/missions/TaxiSideMission.cpp.
template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;

// Reference-counted libstdc++ string; only the parts used here.
template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        void _M_dispose(const Allocator &allocator);
    };

public:
    basic_string() : data(reinterpret_cast<C *>(_Rep::_S_empty_rep_storage) + sizeof(_Rep)) {}
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }

private:
    C *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
}

using glitch::core::vector3d;

class TriangleUID {
public:
    TriangleUID() : id(-1) {}
    TriangleUID(const TriangleUID &other) : id(other.id) {}

private:
    int id;
};

class Vehicle {
public:
    void mobilize();
    void immobilize();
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
    virtual void slot_28(int unknown_1, int unknown_2);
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
    virtual vector3d<float> getPosition() const;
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
    virtual Vehicle *getVehicle();

    int unknown_04;
    unsigned int flags;
};

class Checkpoint : public LevelObject {
};

class Character;

class AnimationManager {
public:
    struct Clip {
        int unknown_00[8];
    };
};

class Character : public LevelObject {
public:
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
    virtual void slot_17c();
    virtual void slot_180();
    virtual void slot_184();
    virtual void slot_188();
    virtual void slot_18c();
    virtual void slot_190();
    virtual void slot_194();
    virtual void slot_198();
    virtual void slot_19c();
    virtual void slot_1a0();
    virtual void slot_1a4();
    virtual void slot_1a8();
    virtual void slot_1ac();
    virtual void slot_1b0();
    virtual void slot_1b4();
    virtual void slot_1b8();
    virtual void slot_1bc();
    virtual void slot_1c0();
    virtual void slot_1c4();
    virtual void slot_1c8();
    virtual void slot_1cc();
    virtual void slot_1d0();
    virtual void slot_1d4();
    virtual void slot_1d8();
    virtual void setVehicle(Vehicle *vehicle, bool unknown_2);
    virtual void slot_1e0();
    virtual void slot_1e4();
    virtual void slot_1e8(bool unknown_1, bool unknown_2);

    void setAnimation(int animation, float speed, int unknown_3,
                      bool (*onEnd)(Character *, AnimationManager::Clip), bool unknown_5);
    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
    bool hasStateFlags(unsigned long long mask) const { return (stateFlags & mask) == mask; }

    unsigned char unknown_00c[1788];
    int aiState;
    unsigned char unknown_70c[428];
    unsigned long long stateFlags;
};

class NPC : public Character {
};

class Player : public Character {
public:
    static Player *s_player;
};

class SideMission {
public:
    SideMission() : unknown_04(0), level(0), unknown_0c(0), timer(0.0f), unknown_14(0), npc(0), active(false), state(0)
    {
    }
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
    bool fadeIn(int duration);
    bool fadeOut(int duration);
    void addNPC(int type, int model, vector3d<float> position, TriangleUID triangle);

    static void getRange(float &minimum, float &maximum, int level, int range1, int range2, int range3, int range4);
    static Checkpoint *addCheckpoint(int type, vector3d<float> origin, float minimum, float maximum,
                                     unsigned short unknown_5, TriangleUID &triangle);
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint *checkpoint);
    static void removeCheckpoint(Checkpoint *&checkpoint);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);

protected:
    int unknown_04;
    int level;
    int unknown_0c;
    float timer;
    int unknown_14;
    NPC *npc;
    bool active;
    int state;
    GameString unknown_24;
};

class TaxiSideMission : public SideMission {
public:
    TaxiSideMission();
    ~TaxiSideMission();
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
};

TaxiSideMission::TaxiSideMission()
{
    init();
    checkpoint = 0;
    active = false;
}

TaxiSideMission::~TaxiSideMission()
{
}

void TaxiSideMission::begin(vector3d<float> origin, int newLevel, int &time, float &money)
{
    active = true;
    level = newLevel;
    float minimum, maximum;
    getRange(minimum, maximum, newLevel, 300, 400, 600, 700);
    TriangleUID triangle;
    checkpoint = addCheckpoint(133, origin, minimum, maximum, 1, triangle);
    addNPC(-1, -1, checkpoint->getPosition(), triangle);
    time = -9999;
    money = 0.0f;
    state = 0;
}

bool TaxiSideMission::pickUp(vector3d<float> position, int &time, float &money, int)
{
    switch (state) {
    case 0:
        npc->setAnimation(221, 1.0f, 125, Character::onAnimationEnd, false);
        if (isInCheckpointRange(position, checkpoint)) {
            active = false;
            if (fadeOut(300)) {
                npc->aiState = 3;
                npc->setVehicle(Player::s_player->getVehicle(), false);
                removeCheckpoint(checkpoint);

                float minimum, maximum;
                getRange(minimum, maximum, level, 300, 400, 600, 700);
                TriangleUID triangle;
                checkpoint = addCheckpoint(100, position, minimum, maximum, 1, triangle);
                int travelTime = calculateTime(position, checkpoint->getPosition(), 120, level);
                float reward = calculateMoney(position, checkpoint->getPosition(), 100, level);
                time = travelTime;
                money += reward;
                state = 1;
            }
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

bool TaxiSideMission::dropOff(vector3d<float> position, int)
{
    switch (state) {
    case 0:
        if (checkpoint && isInCheckpointRange(position, checkpoint)) {
            Player::s_player->getVehicle()->immobilize();
            removeCheckpoint(checkpoint);
            state = 1;
        }
        break;
    case 1:
        npc->slot_1e8(true, false);
        npc->flags |= 128;
        state = 2;
        break;
    case 2:
        if (!npc->hasStateFlags(256) || npc->aiState <= 0) {
            npc->slot_28(120, 0);
            Player::s_player->getVehicle()->mobilize();
            state = 0;
            return true;
        }
        break;
    }
    return false;
}

void TaxiSideMission::end()
{
}

void TaxiSideMission::clean()
{
    removeCheckpoint(checkpoint);
    if (npc) {
        if (npc->hasStateFlags(256) && npc->aiState > 0)
            npc->slot_1e8(true, false);
        npc->flags |= 128;
        npc->slot_28(120, 0);
    }
}

int TaxiSideMission::getMoneyReward()
{
    return 3000;
}

int TaxiSideMission::getGoalMessage()
{
    return 12773;
}

int TaxiSideMission::getStartMessage()
{
    return 12772;
}

int TaxiSideMission::getEndMessage()
{
    return 12785;
}

int TaxiSideMission::getObj1Message()
{
    return 12774;
}

int TaxiSideMission::getObj2Message()
{
    return 12775;
}
