class Behavior;

class BehaviorState {
public:
    BehaviorState();
    ~BehaviorState();
    void reset(const Behavior *newBehavior);

private:
    const Behavior *behavior;
    int unknown_04;
};

BehaviorState::BehaviorState()
    : behavior(0), unknown_04(0)
{
}

BehaviorState::~BehaviorState()
{
}

void BehaviorState::reset(const Behavior *newBehavior)
{
    behavior = newBehavior;
    unknown_04 = 0;
}
