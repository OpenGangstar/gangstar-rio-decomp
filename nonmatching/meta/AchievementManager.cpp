// FLAGS: -O3 -fno-tree-copy-prop -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=0
// AchievementManager::init at 0x45df70.
#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

namespace std {
// Retail calls this instance, which is defined in another file.
template <> size_t vector<int>::_M_check_len(size_t count, const char *message) const;
}

class AchievementManager {
public:
    class Stat {
    public:
        void addRule(int rule) { rules.push_back(rule); }

        int unknown_00;
        int format;
        int unknown_08;
        int key;
        int encoded;
        int value;
        std::vector<int> rules;
    };

    struct AchievementRule {
        unsigned int operation;
        int statId;
        int threshold;
        unsigned int flags; // 2 when the rule is fulfilled
        std::vector<int> achievements;
    };

    struct Achievement {
        int unknown_00;
        int unknown_04;
        std::vector<int> rules;
        int unknown_14;
        int unknown_18;
        int unknown_1c;
        int trophy;
        unsigned int flags; // 2 when the achievement is completed
    };

    void init();

    static int s_statCount;
    static int s_ruleCount;
    static int s_achievementCount;
    static Stat *s_stats;
    static AchievementRule *s_rules;
    static Achievement *s_achievements;
};

// NONMATCHING: 744 bytes, retail 748, with these flags. One instruction is missing (add r6, r1, r3 at +0x1e4) and two
// stack slots are exchanged; everything else agrees.
//
// Retail does not know that the end of the list equals the end of its storage while it grows the second vector: value
// numbering kept the loads of push_back() and _M_insert_aux() apart. Here value numbering merges them, the first range
// pass then puts the end of the storage in place of the position, and the end of the first copy loop is not
// computed again. Without -fno-tree-copy-prop the instruction is there, but the block that calls _M_check_len() keeps a low
// frequency (65 instead of 965) and the registers differ (800 bytes). With -fno-tree-fre in its place the whole growth
// agrees with retail, but the unsigned copy of j is gone (736 bytes).
// The two --param values reproduce the inlining: push_back() is a call in the first loop and expanded in the second.
// Tried: both orders of the two comparisons, signed and unsigned counters, a reference to the list, addRule() and
// addAchievement(), and the vector without scalar replacement.
// Round 12, a scratch copy against the original libstdc++ 4.4.3 headers, with -O3 and tree-copy-prop on: 1,324 bytes; with
// _M_check_len() only declared and the inlining limited by --param, 784 bytes with the same calls as retail. The missing
// add is there, but the registers and stack slots of the whole second loop differ.
void AchievementManager::init()
{
    for (int i = 0; i < s_ruleCount; ++i) {
        int statId = s_rules[i].statId;
        if (statId >= 0 && statId < s_statCount)
            s_stats[statId].addRule(i);
    }
    for (int i = 0; i < s_achievementCount; ++i) {
        Achievement &achievement = s_achievements[i];
        for (int j = 0; j < achievement.rules.size(); ++j)
            s_rules[achievement.rules[j]].achievements.push_back(i);
    }
}
