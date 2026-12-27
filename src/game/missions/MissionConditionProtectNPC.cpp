// FLAGS: -fno-strict-aliasing
// Slots 0-37 are not observed here.
class NPC {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual bool isDead();
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

// Fails the mission when the protected character dies.
class MissionConditionProtectNPC : public IMissionCondition {
public:
    MissionConditionProtectNPC(NPC *npc, int failureCause);
    virtual ~MissionConditionProtectNPC();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    NPC *npc;
    int failureCause;
};

MissionConditionProtectNPC::MissionConditionProtectNPC(NPC *npc, int failureCause)
    : npc(npc), failureCause(failureCause)
{
}

MissionConditionProtectNPC::~MissionConditionProtectNPC()
{
}

bool MissionConditionProtectNPC::evaluate(int)
{
    return !npc->isDead();
}

void MissionConditionProtectNPC::draw()
{
}

int MissionConditionProtectNPC::cause() const
{
    return failureCause;
}
