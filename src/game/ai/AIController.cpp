// FLAGS: -O3 -fno-strict-aliasing
// Adapted from the matched Miami Vindication AIController.cpp. An owner runs up
// to two behavior stacks; two sets of stacks are swapped on every update.
class LevelObject;

class Behavior {
public:
    struct Child {
        int behaviorId;             // +0x00
        int scriptId;               // +0x04
        const Behavior* behavior;   // +0x08
        int* predicate;             // +0x0c
        void* transition;           // +0x10

        void applyTransition(LevelObject* object) const;
    };

    bool canEnter(const LevelObject* object) const;
    bool canExit(const LevelObject* object) const;
    void enter(LevelObject* object) const;
    void update(LevelObject* object) const;
    void exit(LevelObject* object) const;

    const Child* resolveChild(const LevelObject* object, int list) const;
};

class BehaviorState {
public:
    BehaviorState();
    ~BehaviorState();
    void reset(const Behavior* behavior);

private:
    friend class AIController;

    const Behavior* behavior;   // +0x00
    int elapsed;                // +0x04
};

class AIController {
public:
    class Decision {
    public:
        Decision();

        const BehaviorState* top() const;
        BehaviorState* top();
        bool push(const Behavior* behavior);
        bool pop();

        BehaviorState states[11];   // +0x00
        int count;                  // +0x58
    };

    AIController(LevelObject* owner);
    ~AIController();

    void setBehavior(const Behavior* value);
    const Behavior* getBehavior() const;
    bool hasBehavior();
    void reset();
    void update(int elapsed); // elapsed is unused

private:
    LevelObject* owner;             // +0x000
    const Behavior* behavior;       // +0x004
    Decision primary[2];            // +0x008
    int stackIndex;                 // +0x0c0
    Decision secondary[2];          // +0x0c4
    int subStackIndex;              // +0x17c
    Decision* stacks;               // +0x180, set to secondary
    Decision* subStacks;            // +0x184, set to primary
};

const BehaviorState* AIController::Decision::top() const
{
    return count > 0 ? &states[count - 1] : 0;
}

BehaviorState* AIController::Decision::top()
{
    return count > 0 ? &states[count - 1] : 0;
}

void AIController::setBehavior(const Behavior* value) { behavior = value; }
const Behavior* AIController::getBehavior() const { return behavior; }
bool AIController::hasBehavior() { return behavior != 0; }

bool AIController::Decision::push(const Behavior* value)
{
    if (count > 10)
        return false;
    states[count++].reset(value);
    return true;
}

bool AIController::Decision::pop()
{
    if (count <= 0)
        return false;
    states[count - 1].reset(0);
    --count;
    return true;
}

void AIController::reset()
{
    while (stackIndex != 0) {
        while (stacks[stackIndex - 1].count != 0)
            stacks[stackIndex - 1].pop();
        --stackIndex;
    }
    while (subStacks[subStackIndex].count > 0)
        subStacks[subStackIndex].pop();
    subStackIndex = 0;
}

AIController::Decision::Decision()
{
    count = 0;
}

AIController::AIController(LevelObject* value)
    : owner(value), behavior(0), stackIndex(0), subStackIndex(0)
{
    subStacks = primary;
    stacks = secondary;
}

AIController::~AIController()
{
}
