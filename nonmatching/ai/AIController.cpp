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

// NONMATCHING: 1,076 bytes, the right size; 7 of 269 words differ (+0x388 to +0x3b4), which hold subStackIndex in r2 where
// retail has ip. Every block and branch is retail's. That needs the inferred trace() behind the outer test, which raises the
// estimate of `stackIndex > subStackIndex`: without it the function has 1,072 bytes, because GCC makes the zero of `last`
// at +0x39c a conditional instruction, and retail sets it in a block of its own at +0x42c. The local `isInside` corrected
// the branch at +0x3f4.
// The conversion of `top` to unsigned keeps GCC from replacing the sum with the value before the subtraction; retail has
// the addition.
// Earlier rounds: eight forms of the canExit() loop, nine of the resolveChild() loop, that loop as an inline member of the
// stack. The function uses no library containers.
// Round 13, six attempts (the limit), each a search of 40 to 48 forms: empty helpers that GCC inlines early; the first pass
// of the resolveChild() loop written out; the helpers of Miami Vindication, which gave the copy of that pass; the
// arithmetic of the counter; a counter apart from `level`; and the place where `last` gets its zero.
// Round 14, six attempts (the limit). The pass ce3 makes the zero conditional because its block stands directly before the
// loop and ends with a jump. If `last = 0` stands after the loop (for (;;) with the test and the zero inside, or goto out
// of the loop), the block is retail's, but then the exit of the loop with top == 0 goes through it too, and the block at
// +0x414 loses its zero of `level` and follows the test directly.
// Round 15, two attempts (the limit): hints on each of five tests with three sets of flags (44 forms), which found one on
// the outer test, and 48 forms of the copy of the stack, the locals of the first loop and `root` on top of it, which leave
// the register as it is.
// Round 16, three attempts (the limit): forms of the first loop and of both tests (48), places for trace() (48), which made
// the hint unnecessary, and forms of the code behind the loop (48). As soon as the block at +0x42c stands alone, the index
// gets r2; no form has both.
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
        } else {
            trace(AIControllerTrace<int>::event); // Inferred.
        }

        for (;;) {
            const bool isInside = next && level <= 10;
            if (!isInside)
                break;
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
