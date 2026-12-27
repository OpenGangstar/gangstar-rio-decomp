// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=455 --param inline-unit-growth=0
// The constructor of Behavior, apart from Behavior.cpp because retail kept two of its four string comparisons
// in line. The two limits are fitted: they stop GCC after the comparisons with "Player" and "Die".
#define GAME_INLINE_STRING_COMPARE
#include "../core/LibraryContainers.h"

extern "C" void *memcpy(void *destination, const void *source, unsigned int size);
extern "C" void *memset(void *destination, int value, unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);

inline void *operator new(unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

inline void *operator new[](unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

class Script;
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

#define BEHAVIOR_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/AI/Behavior.cpp"

class LevelObject;
class Behavior;

namespace Data {
struct BehaviorChild {
    int unknown_00;
    int behaviorId;             // +0x04
    unsigned int predicateSize; // +0x08
    int *predicate;             // +0x0c
    int scriptId;               // +0x10
    int list;                   // +0x14
};

struct Behavior {
    int unknown_00;
    int parentId;                    // +0x04
    GameString name;                 // +0x08
    unsigned int childCount;         // +0x0c
    BehaviorChild *children;         // +0x10
    int unknown_14;
    unsigned int enterPredicateSize; // +0x18
    int *enterPredicate;             // +0x1c
    unsigned int exitPredicateSize;  // +0x20
    int *exitPredicate;              // +0x24
    int enterScriptId;               // +0x28
    int exitScriptId;                // +0x2c
    int updateScriptId;              // +0x30
};
}

class BehaviorManager {
public:
    static BehaviorManager *getInstance();
    Behavior *getBehavior(int index) const;

    static Behavior *PLAYER;
    static Behavior *DIE;
    static Behavior *SHUTDOWN;
    static Behavior *CHARACTER;
};

class Behavior {
public:
    class Child {
    public:
        Child();
        ~Child();
        void applyTransition(LevelObject *object) const;

        int behaviorId;
        int scriptId;
        Behavior *behavior;
        int *predicate;
        Script *transition;
    };

    Behavior(const Data::Behavior &data);
    ~Behavior();
    bool canEnter(const LevelObject *object) const;
    bool canExit(const LevelObject *object) const;
    void enter(LevelObject *object) const;
    void update(LevelObject *object) const;
    void exit(LevelObject *object) const;

    const Child *resolveChild(const LevelObject *object, int list) const;
    void resolveScripts();
    void resolveChildren();

private:
    int *enterPredicate;  // +0x00
    int *exitPredicate;   // +0x04
    int childCount[2];    // +0x08
    Child **children[2];  // +0x10
    Script *enterScript;  // +0x18
    Script *updateScript; // +0x1c
    Script *exitScript;   // +0x20
    int parentId;         // +0x24
    Behavior *parent;     // +0x28
    int enterScriptId;    // +0x2c
    int updateScriptId;   // +0x30
    int exitScriptId;     // +0x34
    GameString name;      // +0x38
};

// A predicate whose first word is zero is empty and not copied.
Behavior::Behavior(const Data::Behavior &data)
    : enterPredicate(0), exitPredicate(0), enterScript(0), updateScript(0), exitScript(0),
      parentId(-1), parent(0)
{
    if (data.enterPredicateSize && data.enterPredicate[0]) {
        enterPredicate = new (BEHAVIOR_SOURCE, 35, 2) int[data.enterPredicateSize];
        memcpy(enterPredicate, data.enterPredicate, data.enterPredicateSize * sizeof(int));
    }
    if (data.exitPredicateSize && data.exitPredicate[0]) {
        exitPredicate = new (BEHAVIOR_SOURCE, 40, 2) int[data.exitPredicateSize];
        memcpy(exitPredicate, data.exitPredicate, data.exitPredicateSize * sizeof(int));
    }

    memset(childCount, 0, sizeof(childCount));
    for (int i = 0; i < data.childCount; ++i) {
        if (data.children[i].behaviorId != -1)
            ++childCount[data.children[i].list];
    }
    int filled[2];
    memset(children, 0, sizeof(children));
    memset(filled, 0, sizeof(filled));
    for (int list = 0; list < 2; ++list) {
        if (childCount[list])
            children[list] = new (BEHAVIOR_SOURCE, 65, 2) Child*[childCount[list]];
    }
    for (int i = 0; i < data.childCount; ++i) {
        if (data.children[i].behaviorId != -1) {
            Child *child = new (BEHAVIOR_SOURCE, 72, 1) Child();
            children[data.children[i].list][filled[data.children[i].list]++] = child;
            child->behaviorId = data.children[i].behaviorId;
            child->scriptId = data.children[i].scriptId;
            if (data.children[i].predicateSize && data.children[i].predicate[0]) {
                child->predicate = new (BEHAVIOR_SOURCE, 79, 2) int[data.children[i].predicateSize];
                memcpy(child->predicate, data.children[i].predicate, data.children[i].predicateSize * sizeof(int));
            }
        }
    }

    enterScriptId = data.enterScriptId;
    updateScriptId = data.updateScriptId;
    exitScriptId = data.exitScriptId;
    parentId = data.parentId;
    if (data.name == "Player")
        BehaviorManager::PLAYER = this;
    else if (data.name == "Die")
        BehaviorManager::DIE = this;
    else if (data.name == "Shutdown")
        BehaviorManager::SHUTDOWN = this;
    else if (data.name == "Character")
        BehaviorManager::CHARACTER = this;
}
