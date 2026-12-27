// FLAGS: -fno-strict-aliasing
class CHudManager {
public:
    static CHudManager *getInstance();
    void useDriveBadBGInSpyGauge();
    void useSpyBGInSpyGauge();
};

class Vehicle {
public:
    // Slot names follow the exported Vehicle virtual table where it names them.
    virtual ~Vehicle();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual void unknownSlot44();
    virtual void unknownSlot48();
    virtual void unknownSlot4c();
    virtual void unknownSlot50();
    virtual void unknownSlot54();
    virtual void unknownSlot58();
    virtual void unknownSlot5c();
    virtual void unknownSlot60();
    virtual void unknownSlot64();
    virtual void unknownSlot68();
    virtual void unknownSlot6c();
    virtual void unknownSlot70();
    virtual void unknownSlot74();
    virtual void unknownSlot78();
    virtual void unknownSlot7c();
    virtual void unknownSlot80();
    virtual void unknownSlot84();
    virtual void unknownSlot88();
    virtual void unknownSlot8c();
    virtual void unknownSlot90();
    virtual void unknownSlot94();
    virtual bool isDead() const;

    unsigned char unknown_004[1385];
    bool unknown_56d;
};

class MissionCondition {
public:
    virtual ~MissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

class MissionConditionProtectCar : public MissionCondition {
public:
    MissionConditionProtectCar(Vehicle *vehicle, int cause);
    virtual ~MissionConditionProtectCar();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    Vehicle *vehicle;
    int failureCause;
};

MissionConditionProtectCar::MissionConditionProtectCar(Vehicle *vehicle, int cause)
    : vehicle(vehicle), failureCause(cause)
{
    CHudManager::getInstance()->useDriveBadBGInSpyGauge();
}

MissionConditionProtectCar::~MissionConditionProtectCar()
{
    CHudManager::getInstance()->useSpyBGInSpyGauge();
}

bool MissionConditionProtectCar::evaluate(int)
{
    return !vehicle->isDead() || !vehicle->unknown_56d;
}

void MissionConditionProtectCar::draw()
{
}

int MissionConditionProtectCar::cause() const
{
    return failureCause;
}
