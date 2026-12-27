// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The part of StoryManager that calls vector::size out of line.
#include "StoryManager.h"

namespace std {
// Retail reached the inlining limit here and calls this function.
template <> unsigned int StoryManager::IntList::size() const;
}

// A level above the last one gives the reputation of the last level.
int StoryManager::getReputation(int level) const
{
    if (level < 0)
        return 0;
    if (!reputationLevels.contains(level)) {
        level = reputationLevels.size() - 1;
        if (!reputationLevels.contains(level))
            return reputationLevels[reputationLevels.size()];
    }
    return reputationLevels[level];
}
