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

// Inferred: an object with an empty inline constructor. Its label keeps the test after the canExit() loop apart from the
// exits of the loop, as in retail.
struct ResumeScope {
    ResumeScope() {}
};

// Inferred only from the branch estimates that retail's block order needs; retail holds no trace of these names. GCC
// inlines the empty function after it has estimated the branches, so a call leaves no code but makes its branch less
// likely.
template <typename T> struct AIControllerTrace {
    static void event() {}
};
extern template struct AIControllerTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

// NONMATCHING: 1,080 bytes, retail 1,076; two places differ (4 lines after alignment). At +0x39c GCC makes the zero of
// `last` a conditional instruction, retail sets it in a block of its own at +0x42c. At +0x3f4 retail branches to the load
// of subStackIndex that the second loop already has at +0x294, and this code to a copy of that load. With `level` itself as
// the counter that copy disappears, but then the zero of `level` at +0x418 is missing too.
// The conversion of `top` to unsigned keeps GCC from replacing the sum with the value before the subtraction; retail has
// the addition.
// Earlier rounds: eight forms of the canExit() loop, nine of the resolveChild() loop, that loop as an inline member of the
// stack. The function uses no library containers.
// Round 13, six attempts (the limit), each a search of 40 to 48 forms: empty helpers that GCC inlines early; the first pass
// of the resolveChild() loop written out; the helpers of Miami Vindication, which gave the copy of that pass; the
// arithmetic of the counter; a counter apart from `level`; and the place where `last` gets its zero.
// Rebuilds the decision stacks into subStacks, reusing last frame's stack while its root
// behavior is unchanged, leaves the behaviors that were dropped, updates the active ones
// and swaps the two sets.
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
                int top = subStacks[subStackIndex].count;
                while (top > 0) {
                    --top;
                    last = subStacks[subStackIndex].states[top].behavior;
                    if (!last->canExit(owner)) {
                        top = static_cast<unsigned int>(top) + 1;
                        break;
                    }
                }
                ResumeScope scope;
                if (top != 0) {
                    level = top;
                    child = last->resolveChild(owner, 0);
                    next = child ? child->behavior : 0;
                } else {
                    trace(AIControllerTrace<int>::event); // Inferred.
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
                trace(AIControllerTrace<int>::event); // Inferred.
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
