// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished parts of src/game/ai/Behavior.cpp, which holds the declarations.
#include "../../src/game/ai/Behavior.cpp"

// Behavior::Behavior at 0x44e9a0 (C2) and 0x44ed90 (C1): 1024 bytes, retail 1008. GCC
// inlines the comparison with "Shutdown", which retail calls out of line, and the two
// loops over the children compare (count, index) where retail compares (index, count).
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
