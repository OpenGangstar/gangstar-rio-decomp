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

// NONMATCHING: 1,064 bytes, retail has 1,076; 204 of 269 instructions are equal. The branch estimates at two places are not
// explained. Up to round 16 this draft had calls of an invented empty function trace() in the else branch of `top != 0` and
// before the last break of the second resolveChild() loop, as the matched file of Miami Vindication still has. They gave
// the right size and every block and branch, with 7 of 269 words left (+0x388 to +0x3b4, subStackIndex in r2 where retail
// has ip). Neither game holds evidence for such a function, so round 17 removed it; the cause of these estimates is open.
// Round 18 removed an invented class with an empty constructor (ResumeScope) before the last test of `top` for the same
// reason. Its label kept that test apart from the exits of the canExit() loop.
// Up to round 23 there was also a hint on `stackIndex > subStackIndex` and a conversion of `top` to unsigned before the
// addition; round 24 removed both. The local `isInside` corrected the branch at +0x3f4.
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
// Round 16, three attempts (the limit): forms of the first loop and of both tests (48), places for trace() (48), one of
// which could replace the hint, and forms of the code behind the loop (48). As soon as the block at +0x42c stands alone, the index
// gets r2; no form has both.
// Round 24, two open differences. (1) The canExit() loop, four attempts. With `while (top > 0)` the pass vrp1 knows that top + 1
// is not zero and sends the break edge past the test `top != 0`; then gcse1 moves the load of subStacks (+0x88) in front of the
// loop below, which cost 130 equal instructions. Retail's break edge reaches the test (+0x3d4, +0x3d8). The bottom test `top != 0`
// hides the range and corrects this, but retail's loop has its test at the top (+0x3a4) and its block for top == 0 (+0x414) at the
// end. Tried: 18 loop forms, seven forms of the test, both orders of its sides, and the step as an inline member that returns
// the child, the behavior or a bool (171 masked differences and more, because its reference parameters stay on the stack).
// (2) The resolveChild(owner, 1) loop, four attempts: retail keeps a second copy of the call at +0x33c. It appears when the block
// that leaves the loop with a child holds a call that GCC expands only after the branch estimates. As a diagnosis,
// -fno-early-inlining with an accessor for child->behavior in that block gives everything behind the canExit() loop except the
// operand order at +0x2a8 (1,072 bytes, 228 equal). No flag or stand-in was added for it. Tried: accessors for the child, the state and the
// count, the three steps as private members, and 16 forms of the loop.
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
                if (top > 0) {
                    do {
                        --top;
                        last = subStacks[subStackIndex].states[top].behavior;
                        if (!last->canExit(owner)) {
                            ++top;
                            break;
                        }
                    } while (top != 0);
                }
                if (top != 0) {
                    level = top;
                    child = last->resolveChild(owner, 0);
                    next = child ? child->behavior : 0;
                }
            }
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
