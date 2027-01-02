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

// NONMATCHING: 1040 bytes, retail 1076; 39 lines differ. Retail copies the first pass of the resolveChild(owner, 1) loop
// in front of it (nine instructions), and keeps the count of the canExit() loop and the level in one register. An empty
// inline constructor behind that loop, as in Miami Vindication, or a do loop with the test of the child brings one of
// the two, but not both. Miami's own source gives 1068 bytes here with 48 lines different.
// Also tried: eight forms of the canExit() loop (with the level itself as the counter, 1048 to 1064 bytes) combined with
// nine of the resolveChild() loop (with the first pass written out, 1060 to 1096 bytes); none has fewer different lines.
// Rebuilds the decision stacks into subStacks, reusing last frame's stack while its root
// behavior is unchanged, leaves the behaviors that were dropped, updates the active ones
// and swaps the two sets.
// Round 12: the function uses no library containers. One attempt with the resolveChild(owner, 1) loop as an inline member
// of the stack that returns the child gave 1,056 bytes with more different lines.
void AIController::update(int)
{
    const Behavior* next = 0;
    if (behavior && behavior->canEnter(owner))
        next = behavior;

    while (next && subStackIndex < 2) {
        const Behavior::Child* child = 0;
        int level = 0;
        if (stackIndex > subStackIndex) {
            const Behavior* root = stacks[subStackIndex].states[0].behavior;
            if (next == root) {
                subStacks[subStackIndex] = stacks[subStackIndex];
                const Behavior* last = 0;
                unsigned int top = subStacks[subStackIndex].count;
                while (static_cast<int>(top) > 0) {
                    --top;
                    last = subStacks[subStackIndex].states[top].behavior;
                    if (!last->canExit(owner)) {
                        ++top;
                        break;
                    }
                }
                level = top;
                if (level != 0) {
                    child = last->resolveChild(owner, 0);
                    next = child ? child->behavior : 0;
                }
            }
        }

        while (next && level <= 10) {
            const Behavior* current = subStacks[subStackIndex].states[level].behavior;
            if (next != current) {
                while (subStacks[subStackIndex].count > level) {
                    subStacks[subStackIndex].top()->behavior->exit(owner);
                    subStacks[subStackIndex].pop();
                }
                if (child)
                    child->applyTransition(owner);
                next->enter(owner);
                subStacks[subStackIndex].push(next);
            }
            child = next->resolveChild(owner, 0);
            next = child ? child->behavior : 0;
            ++level;
        }

        while (subStacks[subStackIndex].count > level) {
            subStacks[subStackIndex].top()->behavior->exit(owner);
            subStacks[subStackIndex].pop();
        }

        child = 0;
        level = subStacks[subStackIndex].count - 1;
        if (level > 0) {
            for (;;) {
                child = subStacks[subStackIndex].states[level].behavior->resolveChild(owner, 1);
                --level;
                if (level <= 0)
                    break;
                if (!child)
                    continue;
                break;
            }
        }
        next = child ? child->behavior : 0;
        ++subStackIndex;
    }

    while (subStackIndex < stackIndex) {
        while (stacks[stackIndex - 1].count != 0) {
            stacks[stackIndex - 1].top()->behavior->exit(owner);
            stacks[stackIndex - 1].pop();
        }
        --stackIndex;
    }
    while (stackIndex != 0) {
        while (stacks[stackIndex - 1].count != 0)
            stacks[stackIndex - 1].pop();
        --stackIndex;
    }

    for (int i = 0; i < subStackIndex; ++i) {
        for (int j = 0; j < subStacks[i].count; ++j)
            subStacks[i].states[j].behavior->update(owner);
    }

    Decision* previous = stacks;
    stacks = subStacks;
    subStacks = previous;
    stackIndex = subStackIndex;
    subStackIndex = 0;
}
