// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/missions/MissionConditionSetUsUpTheBomb.cpp.

// Partial view: explode() is virtual slot 100; the other slots are not declared.
struct Vehicle {
    struct Functions {
        void* unknown_000[100];
        void (*explode)(Vehicle* vehicle, bool, bool);
    };

    void explode(bool first, bool second) { functions->explode(this, first, second); }

    const Functions* functions;
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionBeQuick : public IMissionCondition {
public:
    virtual bool evaluate(int elapsed);
    MissionConditionBeQuick(int duration, int unknown = -1);
    virtual ~MissionConditionBeQuick();
    virtual void draw();
    virtual int cause() const;

private:
    int duration; // +4
    int unknown_08;
};

class MissionConditionSetUsUpTheBomb : public MissionConditionBeQuick {
public:
    virtual bool evaluate(int elapsed);
    MissionConditionSetUsUpTheBomb(int duration, Vehicle* vehicle);
    virtual ~MissionConditionSetUsUpTheBomb();
    virtual void draw();

private:
    Vehicle* vehicle; // +12
};

void MissionConditionSetUsUpTheBomb::draw()
{
    MissionConditionBeQuick::draw();
}

bool MissionConditionSetUsUpTheBomb::evaluate(int elapsed)
{
    if (MissionConditionBeQuick::evaluate(elapsed))
        return true;
    vehicle->explode(true, true);
    return false;
}

MissionConditionSetUsUpTheBomb::~MissionConditionSetUsUpTheBomb()
{
}

MissionConditionSetUsUpTheBomb::MissionConditionSetUsUpTheBomb(int duration, Vehicle* vehicle)
    : MissionConditionBeQuick(duration), vehicle(vehicle)
{
}
